require_relative './services/pterodactyl_service.rb'

service = PterodactylService.new({
  apiKey: "ptla_your_api_key_here",
  baseUrl: "https://your-panel.com"
})

puts service.users.all