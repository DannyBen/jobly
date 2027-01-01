class OptionsJob < Jobly::Job
  queue 'are-as-tea'
  backtrace 11
  retries 3
  solo
  isolated

  def execute
    $stdout.puts "options: #{options}"
    $stdout.puts "isolated: #{isolated?}"
    $stdout.puts "solo: #{solo?}"
  end
end
