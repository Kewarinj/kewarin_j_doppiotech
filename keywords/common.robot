*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../resources/locators/common_locator.robot

*** Keywords ***
Open lotus website
    SeleniumLibrary.Open Browser    ${URL}    gc

Check and accept cookie
    ${policy_is_visible}=    Run Keyword And Return Status    wait until element is visible    ${Policy_Cookie}
    IF    ${policy_is_visible} == $True
        SeleniumLibrary.Click Button    ${btn_AcceptCookie}
    ELSE
        Log To Console    Policy Cookie is not visible
    END

Search product
    [Arguments]    ${TextSearch}
    SeleniumLibrary.Click Element    ${btn_Search}
    SeleniumLibrary.Input Text    ${SearchInput}    ${TextSearch}
    SeleniumLibrary.Press Keys    ${SearchInput}    RETURN
    RETURN    ${TextSearch}
