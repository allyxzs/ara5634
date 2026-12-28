# Command-line demo for ARA 5634 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5634"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5634.summary(lang)
puts Ara5634.privacy_note(lang)
puts
puts "== Ideas =="
Ara5634::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5634.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5634.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5634.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5634::Task.new("venue", true), Ara5634::Task.new("cake")]
guests = [Ara5634::Guest.new("Ana", 1, true), Ara5634::Guest.new("Bob", 1)]
moments = [Ara5634::Moment.new("19:00", "arrival"), Ara5634::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5634.tasks_done(tasks)}/#{tasks.size} (#{Ara5634.progress(Ara5634.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5634.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5634.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5634.budget_share(195.5, guests.size)}"
puts Ara5634.retrospective(moments, lang)
puts Ara5634.welcome("Allyson", lang)
