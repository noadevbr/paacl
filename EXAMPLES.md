# PAACL Usage Examples

This document shows basic examples of how to use the **Pterodactyl Application API Consumer Library (PAACL)**.

The examples below assume that you already have:

* A **Pterodactyl Application API Key**
* Your panel **Base URL**

---

## Initializing the client

```ruby
require_relative './pterodactyl_service'

client = PterodactylService.new(
  apiKey: "YOUR_API_KEY_HERE",
  baseUrl: "https://your-panel.com"
)
```

If `apiKey` or `baseUrl` are not provided, the library will automatically raise specific errors.

---

## Listing all servers (guilds)

```ruby
puts client.guilds.all
```

This method returns all servers registered in the panel, formatted as readable JSON.
It **must be used with `puts`**, since the response is not parsed into an object structure and its properties cannot be accessed directly.

---

## Fetching a specific server

```ruby
puts client.guilds.find(1)
```

Replace `1` with the desired server ID.

---

## Listing all users

```ruby
puts client.users.all
```

Returns all users registered in the panel.

---

## Fetching a specific user

```ruby
puts client.users.find(1)
```

Replace `1` with the desired user ID.

---

## Creating a new user

```ruby
user = client.users.create(
  email: "user@email.com",
  username: "user123",
  first_name: "User",
  last_name: "Test"
)

puts user
```

### Required fields

* `email`
* `username`
* `first_name`
* `last_name`

If any required field is missing, the library will raise a `RequiredField` error.

---

## Error handling

The library may raise the following errors:

* `APIKeyNotFound` — when the API key is not provided
* `BaseURLNotFound` — when the Base URL is missing or invalid
* `RequiredField` — when a required field is not provided

Example:

```ruby
begin
  client.users.create({})
rescue RequiredField => e
  puts e.message
end
```

---

## Final notes

* This library consumes only the **Application API**
* The project is still evolving
* New services and methods will be added in the future

Contributions are welcome.