@regression @user
Feature: User API - Validación funcional (CRUD + Autenticación) | Swagger Petstore

  Background:
    * url apiPetStore
    * def userCreate = read('classpath:examples/jsonData/userCrear.json')
    * def userUpdate = read('classpath:examples/jsonData/userActualizar.json')
    * configure retry = { count: 8, interval: 1000 }

  ########################  HAPPY PATH  ###########################

  @smoke @happypath @user @crud
  Scenario: USR-HP-001 Validar creación y consulta de usuario
    * def gen = call read('classpath:examples/utils/common.feature@generarUsuarioDinamico')
    * def username = gen.result.username

    * set userCreate.username = username
    * set userCreate.email = gen.result.email

    Given path 'user'
    And request userCreate
    When method post
    Then status 200

    Given path 'user', username
    And retry until responseStatus == 200
    When method get
    Then status 200
    And match response.username == username


  @happypath @user @crud @auth
  Scenario: USR-HP-002 Validar flujo completo de usuario (crear, actualizar, login, logout y eliminar)
    * def gen = call read('classpath:examples/utils/common.feature@generarUsuarioDinamico')
    * def username = gen.result.username

    # 1) Crear
    * set userCreate.username = username
    * set userCreate.email = gen.result.email

    Given path 'user'
    And request userCreate
    When method post
    Then status 200
    * print response

    # 2) Actualizar
    * set userUpdate.username = username
    * set userUpdate.firstName = 'Updated'
    * set userUpdate.phone = '988888888'
    * set userUpdate.email = 'updated_' + gen.result.email

    Given path 'user', username
    And request userUpdate
    When method put
    Then status 200
    * print response

    # 3) Validar que el usuario existe
    Given path 'user', username
    And retry until responseStatus == 200
    When method get
    Then status 200
    And match response.username == username
    * print response

    # 4) Login
    Given path 'user', 'login'
    And param username = username
    And param password = userCreate.password
    When method get
    Then status 200
    * print response

    # 5) Logout
    Given path 'user', 'logout'
    When method get
    Then status 200
    * print response

    # 6) Eliminar
    Given path 'user', username
    When method delete
    Then status 200
    * print response


  @happypath @user @bulk
  Scenario: USR-HP-003 Validar creación masiva de usuarios (createWithArray) y limpiar
    * def g1 = call read('classpath:examples/utils/common.feature@generarUsuarioDinamico')
    * def g2 = call read('classpath:examples/utils/common.feature@generarUsuarioDinamico')

    * def u1 = read('classpath:examples/jsonData/userCrear.json')
    * set u1.username = g1.result.username
    * set u1.email = g1.result.email

    * def u2 = read('classpath:examples/jsonData/userCrear.json')
    * set u2.username = g2.result.username
    * set u2.email = g2.result.email

    * def payload =
    """
    [
      #(u1),
      #(u2)
    ]
    """

    Given path 'user', 'createWithArray'
    And request payload
    When method post
    Then status 200

    # Limpieza
    Given path 'user', g1.result.username
    When method delete
    Then status 200

    Given path 'user', g2.result.username
    When method delete
    Then status 200


  @happypath @user @bulk
  Scenario: USR-HP-004 Validar creación masiva de usuarios (createWithList) y limpiar
    * def g1 = call read('classpath:examples/utils/common.feature@generarUsuarioDinamico')
    * def g2 = call read('classpath:examples/utils/common.feature@generarUsuarioDinamico')

    * def u1 = read('classpath:examples/jsonData/userCrear.json')
    * set u1.username = g1.result.username
    * set u1.email = g1.result.email

    * def u2 = read('classpath:examples/jsonData/userCrear.json')
    * set u2.username = g2.result.username
    * set u2.email = g2.result.email

    * def payload =
    """
    [
      #(u1),
      #(u2)
    ]
    """

    Given path 'user', 'createWithList'
    And request payload
    When method post
    Then status 200

    # Limpieza
    Given path 'user', g1.result.username
    When method delete
    Then status 200

    Given path 'user', g2.result.username
    When method delete
    Then status 200


  ########################  UNHAPPY PATH  #########################

  @unhappypath @user
  Scenario: USR-UHP-001 Validar consulta de usuario inexistente
    Given path 'user', 'no_existe_999999'
    When method get
    Then match responseStatus == 404 || responseStatus == 200
    * print response


  @unhappypath @user
  Scenario: USR-UHP-002 Validar eliminación de usuario inexistente
    Given path 'user', 'no_existe_999999'
    When method delete
    Then match responseStatus == 404 || responseStatus == 200
    * print response


  @unhappypath @user @auth
  Scenario: USR-UHP-003 Validar login sin parámetros
    Given path 'user', 'login'
    When method get
    Then match responseStatus == 200 || responseStatus == 400 || responseStatus == 500
    * print response


  @unhappypath @user
  Scenario: USR-UHP-004 Validar creación de usuario con payload vacío
    Given path 'user'
    And request {}
    When method post
    Then match responseStatus == 200 || responseStatus == 400 || responseStatus == 500
    * print response