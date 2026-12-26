# Command-line demo for ARA 4309 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4309"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4309.summary(lang)
puts Ara4309.privacy_note(lang)
puts
puts "== Ideas =="
Ara4309::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4309.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4309.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4309.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4309::Task.new("venue", true), Ara4309::Task.new("cake")]
guests = [Ara4309::Guest.new("Ana", 1, true), Ara4309::Guest.new("Bob", 1)]
moments = [Ara4309::Moment.new("19:00", "arrival"), Ara4309::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4309.tasks_done(tasks)}/#{tasks.size} (#{Ara4309.progress(Ara4309.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4309.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4309.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4309.budget_share(195.5, guests.size)}"
puts Ara4309.retrospective(moments, lang)
puts Ara4309.welcome("Allyson", lang)
