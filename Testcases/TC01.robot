*** Settings ***
Resource    ${CURDIR}/../keywords/import.robot
Test Teardown   close browser

*** Keywords ***


*** Test Cases ***
TC01 - Verify Product Name on Lotus Website
    common.Open lotus website
    common.Check and accept cookie
    home_feature.Verify lotus category  ${categoty} 
    ${ProductNeed}=    common.Search product     ${productPage}[productName]
    product_page.Product display    ${ProductNeed}
    product_page.Close popup product
    ${ProductName_1}=    product_page.Get product name    ${Product_1}
    product_page.Click product    ${Product_1}
    ${ProductName_2}=    product_page.Get product name    ${Product_2}
    product_page.Verify product name    ${ProductName_1}    ${ProductName_2}