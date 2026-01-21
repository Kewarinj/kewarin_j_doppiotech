*** Keywords ***
Verify lotus category
    [Arguments]     ${category}
    home_page.Click dropdown category
    home_page.Verify list category    ${category}
