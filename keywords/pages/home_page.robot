*** Keywords ***
Select markets option
    SeleniumLibrary.Wait until element is enabled    ${home_locator.ddl_markets}
    SeleniumLibrary.Click element    ${home_locator.ddl_markets}
    ${ddl_markets_locator}    String.Replace string    ${home_locator.opt_markets}    ***replace***    ${web_${LANG}.btn_market}
    SeleniumLibrary.Wait until element is enabled    ${ddl_markets_locator}
    SeleniumLibrary.Click element    ${ddl_markets_locator}

Click markets page
    SeleniumLibrary.Wait until element is enabled    ${home_locator.btn_markets}
    SeleniumLibrary.Click element    ${home_locator.btn_markets}