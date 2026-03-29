*** Settings ***
Library    SeleniumLibrary


*** Test Cases ***
Test01
    Open Browser    https://www.google.com/    gc
    Click Button    locator

Test02
    Open Browser    file:///Users/kewarin.j/Downloads/Cart.html    gc
    # Click Element    //a[//div[text()="Mobile X1"]]    
    Click Element    xpath=//div[text()="Mobile X1"]/following-sibling::a
    Click Element    xpath=//div[text()="Mobile X1"]/preceding-sibling::img

