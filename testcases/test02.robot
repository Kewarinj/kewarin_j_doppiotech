*** Settings ***
Library    SeleniumLibrary
Library    Screenshot
Test Teardown    Teardown With Screenshot On Fail

*** Keywords ***
Teardown With Screenshot On Fail
    Run Keyword If Test Failed    Capture Page Screenshot
    Close Browser

*** Test Cases ***
TC01 - Verify Fail with Screenshot
    Open Browser    https://training-platform.doppio-tech.com/    gc
    ${x}=    Evaluate    2 == 3
    Should Be Equal   ${x}    1
    
TC02 - Verify Pass without Screenshot
    Open Browser    https://training-platform.doppio-tech.com/    gc
    ${x}=    Evaluate    2 == 3
    Should Be Equal   ${x}    1