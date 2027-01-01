class ActionsJob < Jobly::Job
  before { $stdout.puts 'before' }
  after  { $stdout.puts 'after' }

  on_success { $stdout.puts 'on_success' }
  on_failure { $stdout.puts 'on_failure' }

  after :after_party

  def execute(fail: false)
    $stdout.puts 'execute 1/2'
    raise 'RAISED' if fail

    $stdout.puts 'execute 2/2'
  end

  def after_party
    $stdout.puts 'after_party'
  end
end
