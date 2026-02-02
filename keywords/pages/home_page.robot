*** Settings ***
Resource    ${CURDIR}/../import.robot
*** Keywords ***
Select markets option
    common.Click element when element is ready         ${home_locator.ddl_markets}
    ${ddl_markets_locator}    String.Replace string    ${home_locator.opt_markets}    ***replace***    ${web_lang.btn_market}
    common.Click element when element is ready         ${ddl_markets_locator}