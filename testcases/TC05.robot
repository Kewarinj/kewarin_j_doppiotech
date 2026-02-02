*** Settings ***
Resource        ${CURDIR}/../keywords/import.robot
Test Setup      Common.Open website
Test Teardown   SeleniumLibrary.Close browser
*** Test Cases ***
TC05: Verify cryptocurrency name and price are displayed correctly
    Common.Change language TH or EN
    Home_page.Select markets option
    Spot_page.Go to markets page
    ${all_cryto_name}    Markets_feature.Get all cryto's name and verify cryto's price
    ...    ${TC05.expected.cryto_name}    ${TC05.expected.cryto_price}
    Markets_feature.Verify cryto's name displayed correctly    ${all_cryto_name}