# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
professors = [
  { name: "Dr. David A. Joyner", department: "Computer Science" },
  { name: "Dr. David J. Miller", department: "Computer Science" },
  { name: "Dr. Sue Jung", department: "Computer Science" },
  { name: "Dr. Hassan Gomaa", department: "Computer Science" },
  { name: "Dr. Maria Fox", department: "Systems Engineering" },
  { name: "Dr. Fernando Jaramillo", department: "Economics" },
  { name: "Dr. Sophia Atkinson", department: "Psychology" },
  { name: "Dr. Jonathan Levy", department: "Biology" },
  { name: "Dr. Jeffrey D. Schroeder", department: "Physics" },
  { name: "Dr. Karen Rosenberg", department: "Sociology" },
  { name: "Dr. James Fielder", department: "Mathematics" },
  { name: "Dr. Erin M. Neff", department: "Government" },
  { name: "Dr. Michael Holcomb", department: "Information Sciences and Technology" },
  { name: "Dr. Tina Freeman", department: "English" },
  { name: "Dr. Carlos Alvarez", department: "Business" }
]

professors.each do |data|
  Professor.find_or_create_by!(name: data[:name]) do |professor|
    professor.department = data[:department]
  end
end

course_catalog = [
  { code: "CS 112", title: "Introduction to Computer Programming", professor: "Dr. David A. Joyner" },
  { code: "CS 211", title: "Object-Oriented Programming", professor: "Dr. David J. Miller" },
  { code: "CS 262", title: "Low-Level Programming", professor: "Dr. Sue Jung" },
  { code: "CS 310", title: "Data Structures", professor: "Dr. David A. Joyner" },
  { code: "CS 330", title: "Formal Methods and Models", professor: "Dr. Hassan Gomaa" },
  { code: "CS 367", title: "Computer Systems and Programming", professor: "Dr. Sue Jung" },
  { code: "CS 471", title: "Operating Systems", professor: "Dr. David J. Miller" },
  { code: "CS 475", title: "Concurrent and Distributed Systems", professor: "Dr. Hassan Gomaa" },
  { code: "CS 483", title: "Analysis of Algorithms", professor: "Dr. David A. Joyner" },
  { code: "CS 487", title: "Introduction to Data Mining", professor: "Dr. David A. Joyner" },
  { code: "CS 499", title: "Senior Capstone", professor: "Dr. Hassan Gomaa" },
  { code: "STAT 344", title: "Probability and Statistics for Engineers", professor: "Dr. James Fielder" },
  { code: "MATH 125", title: "Discrete Mathematics I", professor: "Dr. James Fielder" },
  { code: "MATH 203", title: "Linear Algebra", professor: "Dr. James Fielder" },
  { code: "MATH 214", title: "Elementary Differential Equations", professor: "Dr. James Fielder" },
  { code: "ENGH 101", title: "Composition", professor: "Dr. Tina Freeman" },
  { code: "ENGH 302", title: "Advanced Composition", professor: "Dr. Tina Freeman" },
  { code: "PSYC 100", title: "General Psychology", professor: "Dr. Sophia Atkinson" },
  { code: "PSYC 211", title: "Developmental Psychology", professor: "Dr. Sophia Atkinson" },
  { code: "ECON 103", title: "Principles of Microeconomics", professor: "Dr. Fernando Jaramillo" },
  { code: "ECON 104", title: "Principles of Macroeconomics", professor: "Dr. Fernando Jaramillo" },
  { code: "GOVT 133", title: "Introduction to Comparative Politics", professor: "Dr. Erin M. Neff" },
  { code: "GOVT 300", title: "Research Methods", professor: "Dr. Erin M. Neff" },
  { code: "IT 102", title: "Introduction to Computing", professor: "Dr. Michael Holcomb" },
  { code: "IT 214", title: "Database Fundamentals", professor: "Dr. Michael Holcomb" },
  { code: "IT 223", title: "Information Security Fundamentals", professor: "Dr. Michael Holcomb" },
  { code: "SYST 100", title: "Systems Engineering Concepts", professor: "Dr. Maria Fox" },
  { code: "SYST 301", title: "Systems Analysis and Design", professor: "Dr. Maria Fox" },
  { code: "BIOL 103", title: "Organisms", professor: "Dr. Jonathan Levy" },
  { code: "PHYS 243", title: "University Physics I", professor: "Dr. Jeffrey D. Schroeder" },
  { code: "SOCI 101", title: "Introduction to Sociology", professor: "Dr. Karen Rosenberg" },
  { code: "ACCT 203", title: "Financial Accounting", professor: "Dr. Carlos Alvarez" },
  { code: "MKTG 303", title: "Principles of Marketing", professor: "Dr. Carlos Alvarez" }
]

course_catalog.each do |data|
  professor = Professor.find_by!(name: data[:professor])
  Course.find_or_create_by!(code: data[:code]) do |course|
    course.title = data[:title]
    course.professor = professor
    course.description = "GMU course covering core concepts in #{data[:title]}."
  end
end
