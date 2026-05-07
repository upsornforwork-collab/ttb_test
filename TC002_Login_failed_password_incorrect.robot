*** Settings ***
Library           SeleniumLibrary

*** Variables ***
${TEXTBOX_USERNAME}                 id=username
${TEXTBOX_PASSWORD}                 id=password
${BTN_LOGIN}                        xpath=//button[@type='submit' and contains(., 'Login')]
${TEXT_LOGIN_PASWWORD_INCORRECT}    xpath=//div[@id='flash' and contains(., 'Your password is invalid!')]

${url_login}                        http://the-internet.herokuapp.com/login
${browser_chrome}                   chrome
${username_valid}                   tomsmith
${password_incorrect}               Password!

*** Keywords ***
Open Login Page
    [Arguments]    ${URL}    ${BROWSER_NAME}
    Open Browser    ${URL}    ${BROWSER_NAME}

Input username
    [Arguments]    ${username}
    Wait Until Element Is Visible    ${TEXTBOX_USERNAME}    timeout=5s
    Input Text                       ${TEXTBOX_USERNAME}    ${username}
    
Input password
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${TEXTBOX_PASSWORD}    timeout=5s
    Input Text                       ${TEXTBOX_PASSWORD}    ${password}    

Verify that login button displays successfully
    Wait Until Element Is Visible    ${BTN_LOGIN}    timeout=5s
    
Click login button
    Click Element                   ${BTN_LOGIN}

Verify that error message when incorrect password
    Wait Until Element Is Visible    ${TEXT_LOGIN_PASWWORD_INCORRECT}    timeout=5s
    
*** Test Cases ***
TC002 Login failed password incorrect.
    Open Login Page                                                 ${url_login}    ${browser_chrome}
    Input username                                                  ${username_valid}
    Input password                                                  ${password_incorrect}
    Verify that login button displays successfully
    Click login button
    Verify that error message when incorrect password