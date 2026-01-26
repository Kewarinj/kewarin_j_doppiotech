*** Keywords ***
Open website
    [Arguments]    ${url}=${url_bitazza}    ${browser}=${base_browser}
    SeleniumLibrary.Open browser    ${url}    ${browser}

Change language TH to EN
    IF    '${LANG}'=='en'
        Wait Until Element Is Enabled    //div[@class="dropdown"]//span[@class="dropdown_DropdownIcon__yo2ux"]
        Click Element    //div[@class="dropdown"]//span[@class="dropdown_DropdownIcon__yo2ux"]
        Wait Until Element Is Enabled    //a[@class="dropdown-item" and text()="English"]
        Click Element    //a[@class="dropdown-item" and text()="English"]
    END