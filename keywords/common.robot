*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../resources/locators/common_locator.robot

*** Keywords ***
Open lotus website
    SeleniumLibrary.Open browser    ${common_locator}[url]    gc

Check and accept cookie
    ${policy_is_visible}=    builtIn.Run keyword and return status    SeleniumLibrary.Wait until element is visible    ${common_locator}[Policy_cookie]
    IF    ${policy_is_visible} == $True
        SeleniumLibrary.Click button    ${common_locator}[btn_AcceptCookie]
    ELSE
        Log to console    Policy Cookie is not visible
    END

Search product
    [Arguments]    ${search_txt}
    SeleniumLibrary.Click element    ${common_locator}[txt_Search]
    SeleniumLibrary.Input text    ${common_locator}[txt_Search]    ${search_txt}
    SeleniumLibrary.Press keys    ${common_locator}[txt_Search]    RETURN
    RETURN    ${search_txt}
