*** Settings ***
Resource    ../keywords/user_keywords.robot

*** Test Cases ***

GET User List - Success
    Given API Session Is Created
    When I Send GET Request For User List
    Then Response Status Code Should Be 200
    And Response Should Contain User List

POST Create User - Success
    Given API Session Is Created
    When I Send POST Request To Create User
    Then Response Status Code Should Be 201
    And Response Should Contain Created User Data