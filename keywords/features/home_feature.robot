*** Settings ***
Library    SeleniumLibrary
Library    String
Resource    ${CURDIR}/../pages/home_page.robot

*** Keywords ***
Verify lotus category
    [Arguments]     ${category}
    home_page.Click category
    home_page.Get and verify category    ${category}
