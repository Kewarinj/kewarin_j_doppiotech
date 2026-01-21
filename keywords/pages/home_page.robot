*** Keywords ***
Click dropdown category
    SeleniumLibrary.Click button    ${home_locator}[btn_category]

Verify list category
    [Arguments]     ${category}
    FOR    ${i}    IN RANGE    0    8
        ${i_str}=            BuiltIn.Convert to string    ${i}
        ${category_locator}=    String.Replace string    ${category}    ***replace***    ${i_str}
        SeleniumLibrary.Wait until element is enabled    ${category_locator}    
        ${category_name}=    SeleniumLibrary.Get text    ${category_locator}
        SeleniumLibrary.Element should contain    ${category_locator}    ${category_name}
        # Log To Console    ${category_name}
    END

