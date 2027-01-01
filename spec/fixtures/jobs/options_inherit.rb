class OptionsInheritJob < JobWithoptions
  default_options

  def execute
    $stdout.puts "options: #{options}"
    $stdout.puts "isolated: #{isolated?}"
    $stdout.puts "solo: #{solo?}"
  end
end
