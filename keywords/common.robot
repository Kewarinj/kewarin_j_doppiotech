*** Settings ***
Resource    ${CURDIR}/import.robot

*** Keywords ***
Open website
    [Arguments]    ${url}=${url_bitazza}    ${browser}=${base_browser}
    SeleniumLibrary.Open browser    ${url}    ${browser}
    SeleniumLibrary.Maximize browser window

Change language TH or EN
    IF    '${LANG}'=='en'
        Click element when element is ready             ${common_locator.ddl_lang}
        ${opt_lang_locator}    String.Replace string    ${common_locator.opt_lang}    ***replace***    ${web_lang.opt_lang}
        Click element when element is ready             ${opt_lang_locator}
    ELSE IF    '${LANG}'=='th'
        Click element when element is ready             ${common_locator.ddl_lang}
        ${opt_lang_locator}    String.Replace string    ${common_locator.opt_lang}    ***replace***    ${web_lang.opt_lang}
        Click element when element is ready             ${opt_lang_locator}
    END

Click element when element is ready
    [Arguments]    ${locator}
    SeleniumLibrary.Wait until element is enabled    ${locator}
    SeleniumLibrary.Click element                    ${locator}