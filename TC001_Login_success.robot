*** Settings ***
Library           SeleniumLibrary

*** Variables ***
${TEXTBOX_USERNAME}     id=username
${TEXTBOX_PASSWORD}     id=password
${BTN_LOGIN}            xpath=//button[@type='submit' and contains(., 'Login')]
${TEXT_WELCOME}         xpath=//div[contains(., 'You logged into a secure area!')]
${BTN_LOGOUT}           xpath=//a[contains(., 'Logout')]
${TEXT_LOGOUT}         xpath=//div[@id='flash' and contains(., 'You logged out of the secure area!')]

${url_login}            http://the-internet.herokuapp.com/login
${browser_chrome}       chrome
${username_valid}             tomsmith
${password_valid}             SuperSecretPassword!


*** Keywords ***
Open Login Page
    [Arguments]    ${URL}    ${BROWSER_NAME}
    Open Browser    ${URL}    ${BROWSER_NAME}

Input valid username
    [Arguments]    ${username}
    Wait Until Element Is Visible    ${TEXTBOX_USERNAME}    timeout=5s
    Input Text                       ${TEXTBOX_USERNAME}    ${username}
    
Input valid password
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${TEXTBOX_PASSWORD}    timeout=5s
    Input Text                       ${TEXTBOX_PASSWORD}    ${password}    

Verify that login button displays successfully
    Wait Until Element Is Visible    ${BTN_LOGIN}    timeout=5s
    
Click login button
    Click Element                   ${BTN_LOGIN}

Verify that welcome text displays successfully
    Wait Until Element Is Visible    ${TEXT_WELCOME}    timeout=5s
    
Verify that logout button displays successfully
    Wait Until Element Is Visible    ${BTN_LOGOUT}    timeout=5s

Click logout button
    Click Element                   ${BTN_LOGOUT}

Verify that logout text displays successfully
    Wait Until Element Is Visible    ${TEXT_LOGOUT}    timeout=5s
  

*** Test Cases ***
TC001 Login success.
    Open Login Page                                                 ${url_login}    ${browser_chrome}
    Input valid username                                            ${username_valid}
    Input valid password                                            ${password_valid}
    Verify that login button displays successfully
    Click login button
    Verify that welcome text displays successfully
    Verify that logout button displays successfully
    Click logout button
    Verify that logout text displays successfully