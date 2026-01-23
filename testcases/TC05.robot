*** Settings ***
Resource    ${CURDIR}/../keywords/import.robot
Variables    ${CURDIR}/../resources/data/test_data.yaml
Test Setup    common.Open website    ${url_bitazza}
Test Teardown   close browser
*** Variables ***
@{TC05_coin}    Bitcoin    Ethereum    Moo Deng    USD Tether
${btn_lang}    //div[@class="HeaderNav_DropdownItemWrapper__DBUa6"]//div[text()="***replace***"]
*** Test Cases ***
TC05 - bitazza
    Maximize Browser Window
    IF    '${LANG}'=='en'
        Wait Until Element Is Enabled    //div[@class="dropdown"]//span[@class="dropdown_DropdownIcon__yo2ux"]
        Click Element    //div[@class="dropdown"]//span[@class="dropdown_DropdownIcon__yo2ux"]
        Wait Until Element Is Enabled    //a[@class="dropdown-item" and text()="English"]
        Click Element    //a[@class="dropdown-item" and text()="English"]
    END
    Wait Until Element Is Enabled    dropdown-basic
    Click Element    dropdown-basic
    ${btn_change_lang}    Replace String    ${btn_lang}    ***replace***    ${web_${LANG}.btn_market}
    Click Element    ${btn_change_lang}
    Wait Until Element Is Enabled    header_market
    Click Element    header_market
    Wait Until Element Is Visible    //table[@class="hidden md:table bg-color_semantic_background_color_950 w-full"]
    ${row}    Get WebElements    //table[contains(@class,"table")]//tr
    ${count_row}    Get Length    ${row}
    ${count_coins}    Evaluate    ${count_row}-1
    # Log To Console    ${count_coins}
    ${table}    Create List
    FOR    ${coin}    IN RANGE   1  ${count_coins}
        ${coin_name}    Get Text    //table[contains(@class,"table")]//tr[${coin}]/td[1]
        ${coin_name}=    split String    ${coin_name}    \n
        ${coin_name}=    strip String    ${coin_name}[0]
        Append To List    ${table}    ${coin_name}
        ${price}    Get Text    //table[contains(@class,"table")]//tr[${coin}]/td[2]
        ${price}=    Replace String    ${price}    THB    ${EMPTY}
        ${price}=    Replace String    ${price}    ,    ${EMPTY}
        Append To List    ${table}    ${price}
        IF    '${coin_name}' == 'Ethereum'    
            ${price_num}    Convert To Number    ${price}    
            IF    ${price_num} >= 30000
                Log    Price of Ethereum more than or eqaul 30000
            ELSE
                Log    Price of Ethereum less than 30000
            END
        END
    END
    FOR    ${coin}    IN    @{TC05_coin}
        List Should Contain Value    ${table}    ${coin}
        # Log To Console    ${coin}
    END