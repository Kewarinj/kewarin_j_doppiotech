*** Settings ***
Resource    ${CURDIR}/../keywords/import.robot
Variables    ${CURDIR}/../resources/data/test_data.yaml
Test Setup    common.Open website    ${url_bitazza}
Test Teardown   close browser

*** Variables ***
@{TC05_coin}    Bitcoin    Ethereum    Moo Deng    USD Tether

*** Test Cases ***
TC05 - bitazza
    Maximize Browser Window
    Wait Until Element Is Enabled    dropdown-basic
    Click Element    dropdown-basic
    Click Element    //div[@class="HeaderNav_DropdownItemWrapper__DBUa6"]//div[text()="ตลาดซื้อขาย"]
    Wait Until Element Is Enabled    header_market
    Click Element    header_market
    Wait Until Element Is Visible    //table[@class="hidden md:table bg-color_semantic_background_color_950 w-full"]
    ${row}    Get WebElements    //table[contains(@class,"table")]//tr
    ${count_row}    Get Length    ${row}
    ${count_coins}    Evaluate    ${count_row}-1
    Log To Console    ${count_coins}
    ${table}    Create List
    FOR    ${coin}    IN RANGE   1  ${count_coins}
        ${coin_name}    Get Text    //table[contains(@class,"table")]//tr[${coin}]/td[1]
        # ${coin_name}=    Replace String    ${coin_name}    \n    ${SPACE}
        # ${coin_name}=    Replace String    ${coin_name}    /THB    ${EMPTY}
        Append To List    ${table}    ${coin_name}
    END
    FOR    ${coin}    IN    @{TC05_coin}
        List Should Contain Value    ${coin_name}    ${coin}
        Log To Console    ${coin}
    END
    Log To Console    ${table}