*** Settings ***
Resource    ${CURDIR}/../keywords/import.robot
Test Teardown   close browser

*** Test Cases ***
TC01 - Verify Product Name on Lotus Website again

    #Hello world
    common.Open lotus website
    common.Check and accept cookie
    home_feature.Verify lotus category  ${home_locator}[category]
    ${Product_need}=    common.Search product     ${DataProduct}[Product_1]
    product_page.Close popup product
    product_page.Verify product display    ${Product_need}
    ${Product_need_1}=    product_page.Get product name    ${product_page}[Product_in_product_page]
    product_page.Click product    ${product_page}[Product_in_product_page]
    ${Product_need_2}=    product_page.Get product name    ${product_page}[Product_in_productdetail_page]
    product_page.Verify product name    ${Product_need_1}    ${Product_need_2}