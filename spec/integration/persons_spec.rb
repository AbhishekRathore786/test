# spec/integration/persons_spec.rb
require 'swagger_helper'

RSpec.describe 'Persons API', type: :request do
  # create a user and token to be used for protected endpoints
  let!(:user) { User.create!(email: 'test@example.com', password: 'password', password_confirmation: 'password') }
  let(:token) { JsonWebToken.encode(user_id: user.id) }
  # rswag supports providing headers via lets named after the parameter (here Authorization)
  let(:Authorization) { "Bearer #{token}" }

  path '/persons' do
    get 'Retrieves all persons' do
      tags 'Persons'
      produces 'application/json'

      response '200', 'persons found' do
        # Setup DB state for test
        schema type: :array,
               items: {
                 type: :object,
                 properties: {
                   id: { type: :integer },
                   name: { type: :string },
                   phone: { type: :string },
                   address: { type: :string }
                 },
                 required: %w[id name phone address]
               }

        before do
          Person.create!(name: "A", phone: "111", address: "Addr1")
          Person.create!(name: "B", phone: "222", address: "Addr2")
        end

        run_test! do |response|
          data = JSON.parse(response.body)
          expect(data.length).to be >= 2
        end
      end
    end

    post 'Creates a person' do
      tags 'Persons'
      consumes 'application/json'
      produces 'application/json'
      # require bearer auth for creation
      security [ bearerAuth: [] ]

      parameter name: :person, in: :body, schema: {
        type: :object,
        properties: {
          person: {
            type: :object,
            properties: {
              name: { type: :string },
              phone: { type: :string },
              address: { type: :string }
            },
            required: %w[name phone address]
          }
        },
        required: [ 'person' ]
      }

      response '201', 'person created' do
        let(:person) { { person: { name: 'New Name', phone: '1234567890', address: 'Mumbai' } } }
        # set the Authorization header for the request
        let(:Authorization) { "Bearer #{token}" }

        run_test! do |response|
          data = JSON.parse(response.body)
          expect(data['name']).to eq('New Name')
        end
      end

      response '401', 'unauthorized' do
        let(:person) { { person: { name: 'X', phone: '1', address: 'Y' } } }
        # no Authorization header here => should return 401 (if controller protected)
        let(:Authorization) { nil }
        run_test!
      end

      response '422', 'invalid request' do
        let(:person) { { person: { name: '', phone: '', address: '' } } }
        let(:Authorization) { "Bearer #{token}" }
        run_test!
      end
    end
  end

  path '/persons/{id}' do
    parameter name: :id, in: :path, type: :integer, description: 'person id'

    get 'Retrieves a person' do
      tags 'Persons'
      produces 'application/json'
      security [ bearerAuth: [] ]   # protected endpoint

      response '200', 'person found' do
        let(:person_obj) { Person.create!(name: "ShowName", phone: "999", address: "ShowAddr") }
        let(:id) { person_obj.id }
        let(:Authorization) { "Bearer #{token}" }

        run_test! do |response|
          data = JSON.parse(response.body)
          expect(data['name']).to eq("ShowName")
        end
      end

      response '404', 'person not found' do
        let(:id) { 999_999 }
        let(:Authorization) { "Bearer #{token}" }
        run_test!
      end

      response '401', 'unauthorized' do
        let(:person_obj) { Person.create!(name: "ShowName", phone: "999", address: "ShowAddr") }
        let(:id) { person_obj.id }
        let(:Authorization) { nil } # missing token
        run_test!
      end
    end
  end
end
