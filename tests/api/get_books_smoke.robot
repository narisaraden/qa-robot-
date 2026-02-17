*** Settings ***
Resource    ${CURDIR}/../../resources/variables.robot
Resource    ${CURDIR}/../../resources/api_keywords.robot
Library     Collections
Library     BuiltIn

Suite Setup     Create API Session
Force Tags      api    books    smoke

*** Test Cases ***
TC-BOOKS-001 - GET /api/books returns 200
    [Tags]    TC-BOOKS-001
    ${res}=    Get Books Response
    Should Be Equal As Integers    ${res.status_code}    200

TC-BOOKS-002 - Response message is correct
    [Tags]    TC-BOOKS-002
    ${body}=    Get Books Json
    Dictionary Should Contain Key    ${body}    message

TC-BOOKS-003 - Response structure fields exist
    [Tags]    TC-BOOKS-003
    ${body}=    Get Books Json
    Dictionary Should Contain Key    ${body}    total
    Dictionary Should Contain Key    ${body}    currentPage
    Dictionary Should Contain Key    ${body}    books

TC-BOOKS-004 - books must be an array
    [Tags]    TC-BOOKS-004
    ${body}=    Get Books Json
    Should Not Be Empty    ${body['books']}
