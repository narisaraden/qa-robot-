*** Settings ***
Library    RequestsLibrary

*** Keywords ***
Create API Session
    Create Session    api    ${BASE_URL}    verify=${VERIFY_SSL}    timeout=${TIMEOUT}

Get Books Response
    ${res}=    GET On Session    api    ${BOOKS_EP}    timeout=${TIMEOUT}
    RETURN    ${res}

Get Books Json
    ${res}=    Get Books Response
    Should Be Equal As Integers    ${res.status_code}    200
    ${body}=    Set Variable    ${res.json()}
    RETURN    ${body}
