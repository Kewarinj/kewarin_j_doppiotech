*** Settings ***
Resource    ${CURDIR}/../keywords/import.robot
Test Setup    Run Keywords
...    common.Open website    AND
...    Maximize Browser Window
Test Teardown   Close Browser
*** Test Cases ***
TC05 - bitazza
    common.Change language TH to EN
    home_page.Select markets option
    home_page.Click markets page
    markets_page.Create cryptocurrency list
    markets_feature.Verify cryto's name and price    ${TC05.expected.cryto_name}    ${TC05.expected.cryto_price}
    markets_feature.Verify crytocerrency name displayed correctly