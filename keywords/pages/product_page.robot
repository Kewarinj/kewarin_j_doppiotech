*** Settings ***
Library    SeleniumLibrary
Resource    ${CURDIR}/../../resources/locators/product_locator.robot

*** Keywords ***
Close popup product
    ${Product_popup}=    Run Keyword And Return Status    wait until element is visible    ${ClosePopUpProduct}
    IF    ${Product_popup} == $True
        SeleniumLibrary.Click Element    ${ClosePopUpProduct}
    ELSE
        Log To Console    Product popup is not visible
    END   

Product display
    [Arguments]    ${TextSearch}
    SeleniumLibrary.Wait Until Element Contains    ${ProductNeed}    ${TextSearch}

Get product name
    [Arguments]    ${Product}
    ${ProductName}=    Get Text    ${Product}    
    RETURN     ${ProductName}

Click product
    [Arguments]    ${Product}
    Click Element    ${Product}

Verify product name
    [Arguments]    ${Product_1}    ${Product_2}
    Should Be Equal    ${Product_1}    ${Product_2}

