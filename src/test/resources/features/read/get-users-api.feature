@Test
Feature: Get Users

  Background:
    * url baseUrl
    #* configure headers = {Authorization: 'Bearer ' + token}
    * header Content-Type = 'application/json'

  Scenario: Get - All Users
    Given path 'users'
    When method GET
    Then status 200

  Scenario: Get - User By valid ID
    Given path 'users'
    #to navigate to next page
    And param page = 1
    When method GET
    Then status 200
    #match to assert
    And match response[0].id == 1
    And match response[0].email == 'Sincere@april.biz'

  Scenario: Get - Users By invalid ID
    Given path 'users'
    And param page = 22
    When method GET
    Then status 404

  Scenario: Get - Validate All User Fields
    Given path 'users'
    When method GET
    Then status 200
    #fazymatcher= type de données
    And match each response[*].id == '#number'
    And match each response[*].name == '#string'
    And match each response[*].email == '#string'
    And match each response[*].address.street == '#string'
    And match each response[*].address.suite == '#notnull'