class SoloJob < Jobly::Job
  solo

  before  { $stdout.puts 'before called' }
  after   { $stdout.puts 'after called' }

  on_skip { $stdout.puts 'on_skip called' }

  def execute
    $stdout.puts 'execute called'
    $stdout.puts "solo_locked? returned #{solo_locked?}"
  end
end
