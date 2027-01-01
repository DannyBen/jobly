class SoloOptionsJob < Jobly::Job
  solo expire: 5.minutes, key: 'inigo:montoya'

  before  { $stdout.puts 'before called' }
  after   { $stdout.puts 'after called' }

  on_skip { $stdout.puts 'on_skip called' }

  def execute
    # simplecov:disable
    $stdout.puts 'execute called'
    $stdout.puts "solo_locked? returned #{solo_locked?}"
    # simplecov:enable
  end
end
