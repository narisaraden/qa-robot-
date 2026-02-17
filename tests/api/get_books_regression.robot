*** Settings ***
Resource    ${CURDIR}/../../resources/variables.robot
Resource    ${CURDIR}/../../resources/api_keywords.robot
Library     Collections
Library     BuiltIn

Suite Setup     Create API Session
Force Tags      api    books    regression

*** Test Cases ***
TC-BOOKS-005 - total must be number
    [Tags]    TC-BOOKS-005
    ${body}=    Get Books Json
    ${is_int}=    Evaluate    isinstance($body['total'], int)
    Should Be True    ${is_int}

TC-BOOKS-006 - Each book has required fields
    [Tags]    TC-BOOKS-006
    ${body}=    Get Books Json
    FOR    ${b}    IN    @{body['books']}
        Dictionary Should Contain Key    ${b}    _id
        Dictionary Should Contain Key    ${b}    title
        Dictionary Should Contain Key    ${b}    author
        Dictionary Should Contain Key    ${b}    category
        Dictionary Should Contain Key    ${b}    publishedYear
    END

TC-BOOKS-007 - Titles are not empty & unique
    [Tags]    TC-BOOKS-007
    ${body}=    Get Books Json
    ${titles}=    Evaluate    [b['title'] for b in $body['books']]
    Should Not Be Empty    ${titles}
    ${unique}=    Evaluate    len(set($titles)) == len($titles)
    Should Be True    ${unique}
