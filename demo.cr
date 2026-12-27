# Command-line demo for ARA 5225 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5225"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5225.summary(lang)
puts Ara5225.privacy_note(lang)
puts
puts "== Ideas =="
Ara5225::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5225.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5225.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5225.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5225::Task.new("venue", true), Ara5225::Task.new("cake")]
guests = [Ara5225::Guest.new("Ana", 1, true), Ara5225::Guest.new("Bob", 1)]
moments = [Ara5225::Moment.new("19:00", "arrival"), Ara5225::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5225.tasks_done(tasks)}/#{tasks.size} (#{Ara5225.progress(Ara5225.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5225.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5225.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5225.budget_share(195.5, guests.size)}"
puts Ara5225.retrospective(moments, lang)
puts Ara5225.welcome("Allyson", lang)
