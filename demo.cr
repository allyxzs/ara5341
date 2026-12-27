# Command-line demo for ARA 5341 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5341"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5341.summary(lang)
puts Ara5341.privacy_note(lang)
puts
puts "== Ideas =="
Ara5341::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5341.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5341.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5341.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5341::Task.new("venue", true), Ara5341::Task.new("cake")]
guests = [Ara5341::Guest.new("Ana", 1, true), Ara5341::Guest.new("Bob", 1)]
moments = [Ara5341::Moment.new("19:00", "arrival"), Ara5341::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5341.tasks_done(tasks)}/#{tasks.size} (#{Ara5341.progress(Ara5341.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5341.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5341.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5341.budget_share(195.5, guests.size)}"
puts Ara5341.retrospective(moments, lang)
puts Ara5341.welcome("Allyson", lang)
