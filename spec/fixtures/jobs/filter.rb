class FilterJob < Jobly::Job
  before do
    $stdout.puts 'before'
    skip_job
  end

  after do
    $stdout.puts 'after'
  end

  on_skip    { $stdout.puts 'on_skip' }
  on_success { $stdout.puts 'on_success' }
  on_failure { $stdout.puts 'on_failure' }

  def execute
    # simplecov:disable
    $stdout.puts 'execute'
    # simplecov:enable
  end
end
