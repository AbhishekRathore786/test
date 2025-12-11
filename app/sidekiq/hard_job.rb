class HardJob
  include Sidekiq::Job

  def perform(name, age)
    puts "Here the data is comming dynamically =================================================="
    puts "We welcome you to our first background job Mr.#{name} and your age is #{age}"
    puts "The task is done at #{Time.now}"
    puts "task done=============================================================================="
    # Do something
  end
end

