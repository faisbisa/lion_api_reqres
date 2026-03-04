*** Settings ***
Library     RequestsLibrary
Library     Collections
Resource    ../variables/api_variables.robot

*** Keywords ***

Given API Session Is Created
    ${headers}=    Create Dictionary
    ...    Accept=application/json
    ...    Content-Type=application/json
    ...    User-Agent=Mozilla/5.0

    Create Session    reqres    ${BASE_URL}    headers=${headers}    verify=${False}

# ==============================
# GET USER LIST
# ==============================

When I Send GET Request For User List
    ${params}=    Create Dictionary
    ...    page=${PAGE}

    ${response}=    GET On Session
    ...    reqres
    ...    url=/api/users
    ...    params=${params}

    Set Test Variable    ${response}

Then Response Status Code Should Be 200
    Should Be Equal As Integers    ${response.status_code}    200

And Response Should Contain User List
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    data
    Length Should Be    ${json["data"]}    6

# ==============================
# POST CREATE USER
# ==============================

When I Send POST Request To Create User
    ${body}=    Create Dictionary
    ...    name=${CREATE_NAME}
    ...    job=${CREATE_JOB}

    ${response}=    POST On Session
    ...    reqres
    ...    url=/api/users
    ...    json=${body}

    Set Test Variable    ${response}

Then Response Status Code Should Be 201
    Should Be Equal As Integers    ${response.status_code}    201

And Response Should Contain Created User Data
    ${json}=    Set Variable    ${response.json()}
    Should Be Equal    ${json["name"]}    ${CREATE_NAME}
    Should Be Equal    ${json["job"]}     ${CREATE_JOB}
    Dictionary Should Contain Key    ${json}    id