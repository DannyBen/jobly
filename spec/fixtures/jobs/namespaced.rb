module Namespaced
  class Hello < Jobly::Job
    def execute(name: 'there')
      # simplecov:disable
      $stdout.puts "Hi #{name}, I am namspaced as #{self.class.name}"
      # simplecov:enable
    end
  end
end
