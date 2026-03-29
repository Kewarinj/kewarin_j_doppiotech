*** Variables ***
${LANG}    th

*** Settings ***
Library    SeleniumLibrary
Library    XML
Library    String
Library    Collections

# Pages
Resource    ${CURDIR}/common.robot
Resource    ${CURDIR}/pages/home_page.robot
Resource    ${CURDIR}/pages/markets_page.robot
Resource    ${CURDIR}/pages/spot_page.robot

# Features
Resource    ${CURDIR}/features/markets_feature.robot

# #Locators
Resource    ${CURDIR}/../resources/locators/common_locator.robot
Resource    ${CURDIR}/../resources/locators/home_locator.robot
Resource    ${CURDIR}/../resources/locators/markets_locator.robot
Resource    ${CURDIR}/../resources/locators/spot_locator.robot

# Data
Variables    ${CURDIR}/../resources/data/test_data.yaml

# Settings
Variables    ${CURDIR}/../resources/settings/setting.yaml
Variables    ${CURDIR}/../resources/settings/setting_${LANG}.yaml