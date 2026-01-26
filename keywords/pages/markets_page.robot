*** Keywords ***
Count cryptocurrency coin
    SeleniumLibrary.Wait until element is enabled        ${markets_locator.tbl_cryto}
    ${row}    SeleniumLibrary.Get webelements    ${markets_locator.lbl_cryto_row}
    ${count_row}    BuiltIn.Get length    ${row}
    ${count_coins}    Evaluate    ${count_row}-1
    RETURN    ${count_coins}

Create cryptocurrency list
    ${table}    BuiltIn.Create list
    RETURN    ${table}