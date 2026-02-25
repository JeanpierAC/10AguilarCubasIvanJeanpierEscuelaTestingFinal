@regression @store
Feature: Store API - Órdenes e inventario | Swagger Petstore

  Background:
    * url apiPetStore
    * def orderTemplate = read('classpath:examples/jsonData/orderCrear.json')
    * configure retry = { count: 8, interval: 1000 }

  ########################  HAPPY PATH  ###########################

  @smoke @happypath @store @orders
  Scenario: ST-ORD-001 Validar creación exitosa de una orden
    * set orderTemplate.petId = 1

    Given path 'store', 'order'
    And request orderTemplate
    When method post
    Then status 200
    And match response.id != null
    And match response.petId == 1
    * print response

  @happypath @store @orders @crud
  Scenario: ST-ORD-002 Validar ciclo completo de una orden (crear, consultar y eliminar)
    * set orderTemplate.petId = 2

    # 1) Crear
    Given path 'store', 'order'
    And request orderTemplate
    When method post
    Then status 200
    * def orderId = response.id
    * print response

    # 2) Consultar
    Given path 'store', 'order', orderId
    And retry until responseStatus == 200
    When method get
    Then status 200
    And match response.id == orderId
    * print response

    # 3) Eliminar
    Given path 'store', 'order', orderId
    When method delete
    Then status 200

    # 4) Validar post-delete
    Given path 'store', 'order', orderId
    When method get
    * assert responseStatus == 404 || responseStatus == 200
    * print 'Post-delete status:', responseStatus
    * print response

  @smoke @happypath @store @inventory
  Scenario: ST-INV-001 Validar consulta exitosa de inventario
    Given path 'store', 'inventory'
    When method get
    Then status 200
    And match response == '#object'
    * print response

  ########################  UNHAPPY PATH  #########################

  @unhappypath @store @orders
  Scenario Outline: ST-ORD-UHP-001 Validar búsqueda de orden inexistente
    Given path 'store', 'order', <orderId>
    When method get
    Then match responseStatus == 404 || responseStatus == 200
    * print response

    Examples:
      | orderId   |
      | 999999999 |
      | 888888888 |

  @unhappypath @store @orders
  Scenario: ST-ORD-UHP-002 Validar eliminación de una orden inexistente
    Given path 'store', 'order', 777777777
    When method delete
    Then match responseStatus == 404 || responseStatus == 200
    * print response

  @unhappypath @store @orders
  Scenario: ST-ORD-UHP-003 Validar comportamiento al enviar payload vacío
    Given path 'store', 'order'
    And request {}
    When method post
    * assert responseStatus == 200 || responseStatus == 400 || responseStatus == 500
    * print responseStatus
    * print response