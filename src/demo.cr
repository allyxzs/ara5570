# Command-line demo for ARA 5570 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5570"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5570.summary(lang)
puts Ara5570.privacy_note(lang)
puts
puts "== Ideas =="
Ara5570::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5570.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5570.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5570.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5570::Task.new("venue", true), Ara5570::Task.new("cake")]
guests = [Ara5570::Guest.new("Ana", 1, true), Ara5570::Guest.new("Bob", 1)]
moments = [Ara5570::Moment.new("19:00", "arrival"), Ara5570::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5570.tasks_done(tasks)}/#{tasks.size} (#{Ara5570.progress(Ara5570.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5570.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5570.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5570.budget_share(195.5, guests.size)}"
puts Ara5570.retrospective(moments, lang)
puts Ara5570.welcome("Allyson", lang)
