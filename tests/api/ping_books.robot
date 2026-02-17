*** Settings ***
Resource    ${CURDIR}/../../resources/variables.robot
Resource    ${CURDIR}/../../resources/api_keywords.robot
Library     Collections
Library     BuiltIn

Suite Setup     Create API Session
Force Tags      api    books    smoke

*** Test Cases ***
PING-BOOKS-001 - Books API should be reachable
    [Tags]    PING-BOOKS-001
    ${res}=    Get Books Response
    Should Be Equal As Integers    ${res.status_code}    200
