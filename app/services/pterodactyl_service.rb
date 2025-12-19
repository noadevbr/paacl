require_relative '../utils/errors'
require 'faraday'

class GuildsSubService

  def initialize(apiClient)
    @api = apiClient
  end

  def all

    response = @api.get("servers")

    raw = response.body

    parsed_once = JSON.parse(raw)

    parsed_twice = parsed_once.is_a?(String) ? JSON.parse(parsed_once) : parsed_once

    JSON.pretty_generate(parsed_twice)

  end

  def find(id)
    response = @api.get("servers/#{id}")

    raw = response.body

    parsed_once = JSON.parse(raw)

    parsed_twice = parsed_once.is_a?(String) ? JSON.parse(parsed_once) : parsed_once

    JSON.pretty_generate(parsed_twice)
  end

end

class UsersSubService

  def initialize(apiClient)
    @api = apiClient
  end

  def all

    response = @api.get("users")

    raw = response.body

    parsed_once = JSON.parse(raw)

    parsed_twice = parsed_once.is_a?(String) ? JSON.parse(parsed_once) : parsed_once

    JSON.pretty_generate(parsed_twice)

  end

  def find(id)
    response = @api.get("users/#{id}")

    raw = response.body

    JSON.parse(raw)
  end


  def create(options)

    if !options[:email]
      raise RequiredField.new("email")
    end

    if !options[:username]
      raise RequiredField.new("username")
    end

    if !options[:first_name]
      raise RequiredField.new("first_name")
    end

    if !options[:last_name]
      raise RequiredField.new("last_name")
    end


    response = @api.post("users") do |req|
      req.body = JSON.parse(options)
    end

    raw = response.body

    JSON.parse(raw)

  end
end

class PterodactylService

  attr_reader :guilds
  attr_reader :users

  def initialize(config) 
    
    if !config[:apiKey]
      raise APIKeyNotFound
    end

    if !config[:baseUrl]
      raise BaseURLNotFound
    end

    unless config[:baseUrl].start_with?("https://", "http://")
      raise BaseURLNotFound.new("A BaseURL deve começar com um protocolo HTTP")
    end

    @api_client = Faraday.new(
      url: "#{config[:baseUrl]}/api/application",
      headers: {
        'Authorization': "Bearer #{config[:apiKey]}",
        'Accept': "Application/vnd.pterodactyl.v1+json"
      }
    )

    @guilds = GuildsSubService.new(@api_client)
    @users = UsersSubService.new(@api_client)

    'Client initialized!'
  end

end 