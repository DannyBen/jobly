class NotIsolatedJob < Jobly::Job
  def execute
    $stdout.puts Dir.pwd
  end
end
