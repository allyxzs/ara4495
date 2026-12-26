# Command-line demo for ARA 4495 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4495"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4495.summary(lang)
puts Ara4495.privacy_note(lang)
puts
puts "== Ideas =="
Ara4495::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4495.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4495.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4495.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4495::Task.new("venue", true), Ara4495::Task.new("cake")]
guests = [Ara4495::Guest.new("Ana", 1, true), Ara4495::Guest.new("Bob", 1)]
moments = [Ara4495::Moment.new("19:00", "arrival"), Ara4495::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4495.tasks_done(tasks)}/#{tasks.size} (#{Ara4495.progress(Ara4495.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4495.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4495.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4495.budget_share(195.5, guests.size)}"
puts Ara4495.retrospective(moments, lang)
puts Ara4495.welcome("Allyson", lang)
