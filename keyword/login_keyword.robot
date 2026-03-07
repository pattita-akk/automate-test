*** Settings ***
Resource    ../resource/resource.robot

*** Keywords ***
Open website success
    Open Browser    ${websiteUrl}/login     ${browser}
    Wait Until Element Is Visible   ${loginPage}

Login with username is ${username} and password is ${password}
    Input message   ${inputFieldUsername}   ${username}
    Input message   ${inputFieldPassword}   ${password}
    Click ${loginButton} button

Login success and message is shown
    Wait Until Page Contains    You logged into a secure area!

Logout success and message is shown
    Click ${logoutButton} button
    Wait Until Element Is Visible   ${loginPage}
    Wait Until Page Contains    You logged out of the secure area!

Login unsuccessfully because password incorrect
    Wait Until Page Contains    Your password is invalid!

Login unsuccessfully because username incorrect
    Wait Until Page Contains    Your username is invalid!
