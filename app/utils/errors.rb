class APIKeyNotFound < StandardError
  def initialize(message = "The API key has not been configured in the settings")
    super(message)
  end
end

class BaseURLNotFound < StandardError
  def initialize(message = "The Base URL has not been configured in the settings")
    super(message)
  end
end

class RequiredField < StandardError
  def initialize(field)
    super("The required field #{field} was not provided")
  end
end
