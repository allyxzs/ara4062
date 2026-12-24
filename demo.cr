# Command-line demo for ARA 4062 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4062"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4062.summary(lang)
puts Ara4062.privacy_note(lang)
puts
puts "== Ideas =="
Ara4062::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4062.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4062.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4062.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4062::Task.new("venue", true), Ara4062::Task.new("cake")]
guests = [Ara4062::Guest.new("Ana", 1, true), Ara4062::Guest.new("Bob", 1)]
moments = [Ara4062::Moment.new("19:00", "arrival"), Ara4062::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4062.tasks_done(tasks)}/#{tasks.size} (#{Ara4062.progress(Ara4062.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4062.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4062.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4062.budget_share(195.5, guests.size)}"
puts Ara4062.retrospective(moments, lang)
puts Ara4062.welcome("Allyson", lang)
