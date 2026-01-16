*** Settings ***
Library    SeleniumLibrary
Library    XML
Library    String
Resource    ${CURDIR}/../Resource/Data/TestData.robot

*** Keywords ***
Check and Accept Cookie
    ${policy_is_visible}=    Run Keyword And Return Status    wait until element is visible    //*[@id="onetrust-policy-title"]
    IF    ${policy_is_visible} == $True
        Click Button    //*[@id="onetrust-accept-btn-handler"]
    ELSE
        Log To Console    Policy Cookie is not visible
    END

Check Category
    Click Button    //*[@id="product-category-header"]

Get and Verify Category
    [Arguments]     ${category}
    FOR    ${i}    IN RANGE    0    8
        ${i_str}=            Convert To String    ${i}
        ${category_locator}=    Replace String    ${category}    ${index}    ${i_str}    
        ${category_name}=    Get Text    ${category_locator}
        Element Should Contain    ${category_locator}    ${category_name}
        # Log To Console    ${category_name}
    END

Search product
    [Arguments]    ${TextSearch}
    Click Element    //*[@id="search-bar-input"]
    Input Text    //*[@id="search-bar-input"]    ${TextSearch}
    Press Keys    //*[@id="search-bar-input"]    RETURN
    Wait Until Element Contains    //*[@id="product-result-title"]    ${TextSearch}

Get Product Name
    [Arguments]    ${Product}
    ${ProductName}=    Get Text    ${Product}    
    RETURN     ${ProductName}

Click Product
    [Arguments]    ${Product}
    Click Element    ${Product}

Verify Product Name
    [Arguments]    ${Product_1}    ${Product_2}
    Should Be Equal    ${Product_1}    ${Product_2}

*** Test Cases ***
TC01 - Verify Product Name on Lotus Website
    Open Browser    ${URL_1}    gc
    Check and Accept Cookie
    Check Category
    Get and Verify Category    ${categoty}
    Search product     Xiaomi
    Click Element    //img[@alt="close"]
    ${ProductName_1}=    Get Product Name    ${Product_1}
    Click Product    ${Product_1}
    ${ProductName_2}=    Get Product Name    ${Product_2}
    Verify Product Name    ${ProductName_1}    ${ProductName_2}
    Close Browser

# TC02 - CardX
#     Open Browser    ${URL_2}    gc
#     ${Cookie_Url}    Get Element Attribute    //*[@class="CookieConsent"]//a    href
#     Should Contain    ${Cookie_Url}    /cookies-policy
#     ${Cookie_is_visible}=    Run Keyword And Return Status    wait until element is visible    //*[@class="CookieConsent"]
#     IF    ${Cookie_is_visible} == $True
#         Click Button    //*[@id="rcc-confirm-button"]
#     ELSE
#         Log To Console    Cookie is not visible
#     END
#     Scroll Element Into View    //h6[contains(text(),"คำนวณสินเชื่อ")]
#     Click Element    //h6[contains(text(),"คำนวณสินเชื่อ")]
#     Wait Until Element Is Visible    //p[contains(text(),"อาชีพของคุณ")]
#     Click Element    //div[@data-testid="dropdown_loancal"]
#     Click Element    //li[contains(text(),"พนักงานประจำ")]
#     Click Element    //span[contains(text(),"กรุณาเลือกประเภทผลลัพท์ที่คุณต้องการ")]
#     Click Element    //li[contains(text(),"รายได้เท่านี้ อัตราผ่อนต่อเดือนเท่าไหร่")]
#     Click Element    //span[contains(text(),"กรุณาเลือกประเภทสินเชื่อที่คุณสนใจ")]
#     Click Element    //li[contains(text(),"CardX SPEEDY LOAN")]
#     Scroll Element Into View    //p[contains(text(),"ผลการคำนวณ")]
#     Click Element    locator
#     Clear Element    source








