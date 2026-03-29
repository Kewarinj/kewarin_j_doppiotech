*** Settings ***
Resource    ${CURDIR}/../import.robot
*** Keywords ***
Get all cryto's name and verify cryto's price 
    [Arguments]    ${cryto_name}    ${cryto_price}
    ${count_coins}    markets_page.Count cryptocurrency coin
    ${table}    BuiltIn.Create list
    FOR    ${coin}    IN RANGE   1  ${count_coins}
        ${coin_name_locator}    String.Replace string    ${markets_locator.lbl_cryto_name}    ***replace***    ${coin}
        ${coin_name}     SeleniumLibrary.Get text    ${coin_name_locator}
        ${coin_name}=    String.Split string         ${coin_name}    \n
        ${coin_name}=    String.Strip string         ${coin_name}[0]
        Collections.Append to list    ${table}       ${coin_name}
        ${coin_price_locator}    String.Replace string    ${markets_locator.lbl_cryto_price}    ***replace***    ${coin}
        ${price}    SeleniumLibrary.Get text    ${coin_price_locator}
        ${price}=    String.Replace string      ${price}    THB    ${EMPTY}
        ${price}=    String.Replace string      ${price}    ,      ${EMPTY}
        IF    '${coin_name}' == '${cryto_name}'
            ${price_num}    BuiltIn.Convert to number    ${price}
            IF    ${price_num} >= ${cryto_price}
                Log   Test Case is Passed (Price of ${cryto_name} more than or equal ${cryto_price})
            ELSE
                Log   Test Case is Failed (Price of ${cryto_name} less than ${cryto_price})
            END
        END
    END
    RETURN    ${table}

Verify cryto's name displayed correctly
    [Arguments]    ${table}
    FOR    ${coin}    IN    @{TC05.expected_coin_name}
        Collections.List should contain value    ${table}    ${coin}
    END