# Command-line demo for ARA 5456 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5456"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5456.summary(lang)
puts Ara5456.privacy_note(lang)
puts
puts "== Ideas =="
Ara5456::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5456.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5456.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5456.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5456::Task.new("venue", true), Ara5456::Task.new("cake")]
guests = [Ara5456::Guest.new("Ana", 1, true), Ara5456::Guest.new("Bob", 1)]
moments = [Ara5456::Moment.new("19:00", "arrival"), Ara5456::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5456.tasks_done(tasks)}/#{tasks.size} (#{Ara5456.progress(Ara5456.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5456.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5456.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5456.budget_share(195.5, guests.size)}"
puts Ara5456.retrospective(moments, lang)
puts Ara5456.welcome("Allyson", lang)
