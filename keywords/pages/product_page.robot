*** Keywords ***
Close popup product
    ${Product_popup}=    BuiltIn.Run keyword and return status    Wait until element is visible    ${product_page}[ClosePopUpProduct]
    IF    ${Product_popup} == $True
        SeleniumLibrary.Click element    ${product_page}[ClosePopUpProduct]
    ELSE
        Log To Console    Product popup is not visible
    END   

Verify product display
    [Arguments]    ${TextSearch}
    SeleniumLibrary.Wait until element is enabled       ${product_page}[Product_need]
    SeleniumLibrary.Element text should not be    ${product_page}[Product_need]    ${TextSearch}

Get product name
    [Arguments]    ${Product}
    # ${Product_locator}    String.Replace string    ${Product}    ***Replace***    ${DataProduct}[Product_1]
    ${ProductName}=    SeleniumLibrary.Get text    ${Product}    
    RETURN     ${ProductName}

Click product
    [Arguments]    ${Product}
    SeleniumLibrary.Click element    ${Product}

Verify product name
    [Arguments]    ${Product_1}    ${Product_2}
    BuiltIn.Should be equal    ${Product_1}    ${Product_2}



