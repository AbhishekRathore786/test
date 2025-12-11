# class PersonsController < ApplicationController
#   protect_from_forgery with: :null_session, only: [:create, :update, :destroy]
#   before_action :set_person, only: [:show]
#   after_action :send_allert, only: [:create]

#   def index
#     @persons = Person.all 
#   end

#   def new
#     @person = Person.new
#   end

#   def create
#     @person = Person.new(person_params)
#     # puts "Done--------------====================="
#     # puts "The name of the person is #{@person.name} and the phone number is  #{@person.phone}"
#     # HardJob.perform_async(@person.name,@person.phone)
#   end

#   def show
#   end

#   private

#   def set_person
#     @person = Person.find(params[:id])
#   end

#   def person_params 
#     params.require(:person).permit(:name, :phone, :address)
#   end

#   def send_allert
#      # HardJob.perform_async(@person.name,@person.phone)
#      HardJob.perform_at(1.minute.from_now, @person.name,@person.phone)
#   end
# end


class PersonsController < ApplicationController
  protect_from_forgery with: :null_session, only: [:create]
  # before_action :set_person
  after_action :send_allert, only: [:create]
  before_action :authorize_request, only: [:create, :show]
  def index
    @persons = Person.all
    render json: @persons, status: :ok
  end

  def new
    @person = Person.new
    render json: @person, status: :ok
  end

  def create
    @person = Person.new(person_params)
    if @person.save
      render json: @person, status: :created
    else
      render json: { errors: @person.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    render json: @person, status: :ok
  end

  private

  def set_person
    @person = Person.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Person not found" }, status: :not_found
  end

  def person_params
    params.require(:person).permit(:name, :phone, :address)
  end

  def send_allert
    HardJob.perform_at(1.minute.from_now, @person.name, @person.phone)
  end
end
