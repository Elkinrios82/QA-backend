Feature: Products API Automation

  Background:
    * url baseUrl

  Scenario: Get all products
    Given path '/products'
    When method GET
    Then status 200
    And match response[0] == read('classpath:schemas/productSchema.json')

  Scenario: Get product by id
    Given path '/products/1'
    When method GET
    Then status 200
    And match response.id == 1

  Scenario: Create product
    Given path '/products'
    And request read('classpath:data/product.json')
    When method POST
    Then status 201
    And match response.title == 'QA Product'

  Scenario: Update product
    Given path '/products/1'
    And request
    """
    {
      "title": "Updated Product",
      "price": 200
    }
    """
    When method PUT
    Then status 200

  Scenario: Delete product
    Given path '/products/1'
    When method DELETE
    Then status 200

  Scenario: Negative test invalid product
    Given path '/products/999999'
    When method GET
    Then status 404