# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
professors = [
  { name: "Dr. Amara Patel", department: "Computer Science" },
  { name: "Prof. Luis Rivera", department: "Business" },
  { name: "Dr. Hannah Lee", department: "Psychology" },
  { name: "Prof. Mark Bennett", department: "Mathematics" },
  { name: "Dr. Nia Carter", department: "Information Systems" }
]

professors.each do |data|
  Professor.find_or_create_by!(name: data[:name]) do |professor|
    professor.department = data[:department]
  end
end

course_catalog = [
  { code: "CS 112", title: "Introduction to Computer Programming", professor: "Dr. Amara Patel" },
  { code: "CS 310", title: "Data Structures", professor: "Dr. Amara Patel" },
  { code: "BUS 210", title: "Business Decision Making", professor: "Prof. Luis Rivera" },
  { code: "PSYC 100", title: "General Psychology", professor: "Dr. Hannah Lee" },
  { code: "MATH 125", title: "Discrete Mathematics I", professor: "Prof. Mark Bennett" },
  { code: "MIS 303", title: "Data Analytics for Business", professor: "Dr. Nia Carter" }
]

course_catalog.each do |data|
  professor = Professor.find_by!(name: data[:professor])
  Course.find_or_create_by!(code: data[:code]) do |course|
    course.title = data[:title]
    course.professor = professor
    course.description = "GMU course covering core concepts in #{data[:title]}."
  end
end
