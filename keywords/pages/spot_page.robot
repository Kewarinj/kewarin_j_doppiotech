*** Settings ***
Resource    ${CURDIR}/../import.robot
*** Keywords ***
Go to markets page
    common.Click element when element is ready    ${spot_locator.btn_markets}