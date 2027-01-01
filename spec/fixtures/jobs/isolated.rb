class IsolatedJob < Jobly::Job
  isolated

  def execute
    $stdout.puts Dir.pwd
  end
end
