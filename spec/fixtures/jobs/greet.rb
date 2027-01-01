class Greet < Jobly::Job
  def execute(name: 'there')
    # simplecov:disable
    $stdout.puts "Hi #{name}!"
    # simplecov:enable
  end
end
