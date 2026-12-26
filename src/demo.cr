# Command-line demo for ARA 4362 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4362"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4362.summary(lang)
puts Ara4362.privacy_note(lang)
puts
puts "== Ideas =="
Ara4362::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4362.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4362.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4362.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4362::Task.new("venue", true), Ara4362::Task.new("cake")]
guests = [Ara4362::Guest.new("Ana", 1, true), Ara4362::Guest.new("Bob", 1)]
moments = [Ara4362::Moment.new("19:00", "arrival"), Ara4362::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4362.tasks_done(tasks)}/#{tasks.size} (#{Ara4362.progress(Ara4362.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4362.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4362.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4362.budget_share(195.5, guests.size)}"
puts Ara4362.retrospective(moments, lang)
puts Ara4362.welcome("Allyson", lang)
