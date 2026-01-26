*** Keywords ***
Verify cryto's name and price
    [Arguments]    ${cryto_name}    ${cryto_price}
    ${count_coins}    markets_page.Count cryptocurrency coin
    ${table}    markets_page.Create cryptocurrency list
    FOR    ${coin}    IN RANGE   1  ${count_coins}
        ${coin_name_locator}    String.Replace string    ${markets_locator.lbl_cryto_name}    ***replace***    ${coin}
        ${coin_name}    Get Text    ${coin_name_locator}
        ${coin_name}=    split String    ${coin_name}    \n
        ${coin_name}=    strip String    ${coin_name}[0]
        Append To List    ${table}    ${coin_name}
        ${coin_price_locator}    String.Replace string    ${markets_locator.lbl_cryto_price}    ***replace***    ${coin}
        ${price}    Get Text    ${coin_price_locator}
        ${price}=    Replace String    ${price}    THB    ${EMPTY}
        ${price}=    Replace String    ${price}    ,    ${EMPTY}
        Append To List    ${table}    ${price}
        IF    '${coin_name}' == '${cryto_name}'
            Log To Console    ${coin_name}
            ${price_num}    Convert To Number    ${price}
            IF    ${price_num} >= ${cryto_price}
                Log To Console   Test Case is Pessed (Price of Ethereum more than or equal ${cryto_price})
            ELSE
                Log To Console   Test Case is Failed (Price of Ethereum less than ${cryto_price})
            END
        END
    END
    RETURN    ${table}

Verify crytocerrency name displayed correctly
    ${table}    markets_feature.Verify cryto's name and price    ${TC05.expected.cryto_name}    ${TC05.expected.cryto_price}
    FOR    ${coin}    IN    @{TC05.expected_coin_name}
        List Should Contain Value    ${table}    ${coin}
    END