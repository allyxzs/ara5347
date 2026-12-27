# Command-line demo for ARA 5347 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5347"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5347.summary(lang)
puts Ara5347.privacy_note(lang)
puts
puts "== Ideas =="
Ara5347::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5347.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5347.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5347.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5347::Task.new("venue", true), Ara5347::Task.new("cake")]
guests = [Ara5347::Guest.new("Ana", 1, true), Ara5347::Guest.new("Bob", 1)]
moments = [Ara5347::Moment.new("19:00", "arrival"), Ara5347::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5347.tasks_done(tasks)}/#{tasks.size} (#{Ara5347.progress(Ara5347.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5347.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5347.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5347.budget_share(195.5, guests.size)}"
puts Ara5347.retrospective(moments, lang)
puts Ara5347.welcome("Allyson", lang)
