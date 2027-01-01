# simplecov:disable (covered by external bin_spec)
class JobThatErrors < Jobly::Job
  def execute
    greet
  end

  def greet(name)
    $stdout.puts "hello #{name}"
  end
end

# simplecov:enable
