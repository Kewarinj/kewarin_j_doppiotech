*** Settings ***
Resource        ${CURDIR}/../keywords/import.robot
Test Setup      common.Open website
Test Teardown   SeleniumLibrary.Close browser
*** Test Cases ***
TC05: Verify cryptocurrency name and price are displayed correctly
    common.Change language TH to EN
    home_page.Select markets option
    spot_page.Go to markets page
    ${all_cryto_name}    markets_feature.Get all cryto's name and verify cryto's price    
    ...    ${TC05.expected.cryto_name}    ${TC05.expected.cryto_price}
    markets_feature.Verify cryto's name displayed correctly    ${all_cryto_name}