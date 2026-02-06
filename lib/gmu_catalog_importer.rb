require "open-uri"
require "nokogiri"

class GmuCatalogImporter
  CATALOG_BASE = "https://catalog.gmu.edu/courses".freeze

  def initialize(subject: "cs", rate_limit: 1.0, logger: Rails.logger)
    @subject = subject.to_s.downcase
    @rate_limit = rate_limit.to_f
    @logger = logger
  end

  def import!
    html = fetch_subject_page
    courses = parse_courses(html)
    upsert_courses!(courses)
  end

  private

  def fetch_subject_page
    url = "#{CATALOG_BASE}/#{@subject}/"
    @logger.info("[GMU Catalog] Fetching #{url}")
    sleep @rate_limit if @rate_limit.positive?
    URI.open(url, "User-Agent" => "CourseMatchGMU/1.0 (education)"){ |io| io.read }
  rescue OpenURI::HTTPError => e
    raise unless e.io&.status&.first == "404"

    suggestions = subject_suggestions(@subject)
    message = "Subject '#{@subject}' not found in GMU catalog. " \
              "Use a subject code from #{CATALOG_BASE}/ (e.g., cs for Computer Science)."
    message += " Did you mean: #{suggestions.join(', ')}?" if suggestions.any?
    raise ArgumentError, message
  end

  def parse_courses(html)
    doc = Nokogiri::HTML(html)
    courses = parse_courseblocks(doc)
    return courses if courses.any?

    parse_from_paragraphs(doc)
  end

  def parse_courseblocks(doc)
    doc.css(".courseblock").map do |block|
      title_text = block.at_css(".courseblocktitle")&.text&.strip
      desc_text = block.at_css(".courseblockdesc")&.text&.strip
      next if title_text.blank?

      build_course_from_text(title_text, desc_text.to_s)
    end.compact
  end

  def parse_from_paragraphs(doc)
    paragraphs = doc.css("p").map { |p| p.text.strip }.reject(&:empty?)
    courses = []
    current = nil

    paragraphs.each do |line|
      if course_title_line?(line)
        courses << current if current
        current = build_course_from_text(line, "")
        next
      end

      next unless current

      if line.include?("Offered by")
        current[:offered_by] = extract_offered_by(line) || current[:offered_by]
      elsif ignorable_line?(line)
        next
      else
        current[:description] = [current[:description], line].reject(&:blank?).join(" ")
      end
    end

    courses << current if current
    courses.compact
  end

  def course_title_line?(line)
    prefix = @subject.upcase
    line.match?(/\A#{Regexp.escape(prefix)}\s*\d+[A-Z]?:\s+/)
  end

  def ignorable_line?(line)
    line.start_with?("Mason Core:", "Registration Restrictions:", "Schedule Type:", "Grading:")
  end

  def build_course_from_text(title_text, desc_text)
    prefix = @subject.upcase
    match = title_text.match(/\A(#{Regexp.escape(prefix)}\s*\d+[A-Z]?):\s*(.+?)\.\s*(\d+|\d+\-\d+)\s*credits?/i)
    return if match.nil?

    {
      code: match[1].gsub(/\s+/, " ").strip,
      title: match[2].strip,
      description: desc_text.to_s.strip,
      offered_by: extract_offered_by([title_text, desc_text].join(" "))
    }
  end

  def extract_offered_by(text)
    text.match(/Offered by\s+([^\.]+)\./i)&.[](1)&.strip
  end

  def subject_suggestions(input)
    slugs = catalog_subject_slugs
    return [] if slugs.empty?

    input = input.to_s.downcase
    matches = slugs.select { |slug| slug.start_with?(input) }
    matches = slugs.select { |slug| slug.include?(input) } if matches.empty?
    matches.first(10)
  end

  def catalog_subject_slugs
    @catalog_subject_slugs ||= begin
      index_html = URI.open("#{CATALOG_BASE}/", "User-Agent" => "CourseMatchGMU/1.0 (education)"){ |io| io.read }
      doc = Nokogiri::HTML(index_html)
      doc.css("a[href]").map { |a| a["href"].to_s }.filter_map do |href|
        match = href.match(%r{\A/courses/([^/]+)/\z})
        match&.[](1)&.downcase
      end.uniq.sort
    rescue StandardError => e
      @logger.warn("[GMU Catalog] Unable to load subject list: #{e.class} #{e.message}")
      []
    end
  end

  def upsert_courses!(courses)
    return if courses.empty?

    courses.each do |data|
      offered_by = data[:offered_by].presence || "Computer Science"
      professor = Professor.find_or_create_by!(name: offered_by) do |record|
        record.department = offered_by
      end

      course = Course.find_or_initialize_by(code: data[:code])
      course.title = data[:title]
      course.description = data[:description]
      course.professor = professor
      course.save!
    end
  end
end
