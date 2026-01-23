*** Variables ***
${LANG}    th
*** Settings ***
Library    SeleniumLibrary
Library    XML
Library    String
Library    Collections

#Page
Resource    ${CURDIR}/../keywords/pages/product_page.robot
Resource    ${CURDIR}/../keywords/pages/home_page.robot
Resource    ${CURDIR}/common.robot

#Feature
Resource    ${CURDIR}/../keywords/features/home_feature.robot

#Locators
Resource    ${CURDIR}/../resources/locators/home_locator.robot
Resource    ${CURDIR}/../resources/locators/product_locator.robot
Resource    ${CURDIR}/../resources/locators/common_locator.robot

#Data
Variables    ${CURDIR}/../resources/data/test_data.yaml

# Setting
Variables    ${CURDIR}/../resources/settings/setting.yaml
Variables    ${CURDIR}/../resources/settings/setting_${LANG}.yaml