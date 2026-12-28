# Command-line demo for ARA 5765 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5765"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5765.summary(lang)
puts Ara5765.privacy_note(lang)
puts
puts "== Ideas =="
Ara5765::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5765.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5765.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5765.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5765::Task.new("venue", true), Ara5765::Task.new("cake")]
guests = [Ara5765::Guest.new("Ana", 1, true), Ara5765::Guest.new("Bob", 1)]
moments = [Ara5765::Moment.new("19:00", "arrival"), Ara5765::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5765.tasks_done(tasks)}/#{tasks.size} (#{Ara5765.progress(Ara5765.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5765.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5765.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5765.budget_share(195.5, guests.size)}"
puts Ara5765.retrospective(moments, lang)
puts Ara5765.welcome("Allyson", lang)
