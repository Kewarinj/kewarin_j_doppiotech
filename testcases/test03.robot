*** Settings ***
Resource    ${CURDIR}/../keywords/import.robot

*** Variables ***
@{name}
...    Mook
...    Munggon
...    Tos
...    Ben
...    Ap
...    Ton

${myname}    mook

@{number}
...    1
...    2
...    3
...    4
...    5
...    6
...    7
...    8
...    9
...    10
...    11
...    12

*** Keywords ***
Count your name
    ${count_name}=    BuiltIn.Get length    ${name}
    Log to console    ${count_name}
    FOR    ${i}    IN RANGE    ${count_name}
        Log To Console    ${name}[${i}]
    END

Log your name
    FOR    ${i}    IN    @{name}
        Log to console    ${i}
    END

Multiplication
    FOR    ${i}    IN    @{number}
        FOR    ${j}    IN    @{number}
            ${result}=    Evaluate    ${i} * ${j}
            Log To Console    ${i} x ${j} = ${result}
        END
    END

Split my name
    ${split_name}    String.Split string to characters     ${myname}
    ${count_myname}=    BuiltIn.Get length    ${myname}
    FOR    ${i}    IN RANGE   ${count_myname}
        Log to console     ${split_name}[${i}]
    END

Check version chrome driver
    ${chrome}=    Run Process    /Applications/Google Chrome.app/Contents/MacOS/Google Chrome    --version    stdout=PIPE
    ${driver}=    Run Process    /usr/local/bin/chromedriver    --version    stdout=PIPE
    Log to console     ${chrome.stdout}, ${driver.stdout}
    IF   ${chrome} == ${driver}
        Log to console    ChromeDriver version match
    END
    
Open wrong version chrome driver 
    Open Browser        https://www.google.com    chrome    
    ...    executable_path=/Users/kewarin.j/Downloads/chromedriver-mac-arm64/chromedriver

Open right version chrome driver 
    Open Browser        https://www.google.com    chrome    
    ...    executable_path=/usr/local/bin/chromedriver
      
*** Test Cases ***
TC01 - Count and log name
    Count your name
    # Debug    # control+D = exit
    Log your name
    
TC02 - สูตรคูณ
    Multiplication

TC03 - Split Name
    Split my name

TC04 - Open right version chrome driver
    [Tags]    CD
    Open right version chrome driver

TC05 - Open wrong version chrome driver
    [Tags]    CD
    Open wrong version chrome driver