# Command-line demo for ARA 4404 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4404"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4404.summary(lang)
puts Ara4404.privacy_note(lang)
puts
puts "== Ideas =="
Ara4404::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4404.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4404.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4404.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4404::Task.new("venue", true), Ara4404::Task.new("cake")]
guests = [Ara4404::Guest.new("Ana", 1, true), Ara4404::Guest.new("Bob", 1)]
moments = [Ara4404::Moment.new("19:00", "arrival"), Ara4404::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4404.tasks_done(tasks)}/#{tasks.size} (#{Ara4404.progress(Ara4404.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4404.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4404.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4404.budget_share(195.5, guests.size)}"
puts Ara4404.retrospective(moments, lang)
puts Ara4404.welcome("Allyson", lang)
