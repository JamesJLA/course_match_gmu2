namespace :gmu_catalog do
  desc "Import GMU catalog courses for a subject (default: cs)"
  task import: :environment do
    subject = ENV.fetch("SUBJECT", "cs")
    rate = ENV.fetch("RATE_LIMIT", "1.0")

    require Rails.root.join("lib/gmu_catalog_importer")
    importer = GmuCatalogImporter.new(subject:, rate_limit: rate.to_f)
    importer.import!
  end
end
