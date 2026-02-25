Feature: Helpers comunes

  @generarUsuarioDinamico
  Scenario: generarUsuarioDinamico
    * def uuid = java.util.UUID.randomUUID() + ''
    * def clean = uuid.replaceAll('-', '')
    * def username = 'user_' + clean
    * def email = username + '@mail.com'
    * def result = { username: '#(username)', email: '#(email)' }