*** Settings ***
Library    SeleniumLibrary
Library    String
Resource    ${CURDIR}/../../resources/locators/home_locator.robot


*** Keywords ***
Click category
    Click Button    ${btn_Category}

Get and verify category
    [Arguments]     ${category}
    FOR    ${i}    IN RANGE    0    8
        ${i_str}=            Convert To String    ${i}
        ${category_locator}=    Replace String    ${category}    ${index}    ${i_str}
        Wait Until Element Is Enabled    ${category_locator}    
        ${category_name}=    Get Text    ${category_locator}
        SeleniumLibrary.Element Should Contain    ${category_locator}    ${category_name}
        # Log To Console    ${category_name}
    END

