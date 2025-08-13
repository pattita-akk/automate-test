*** Settings ***
Resource    ../resource/resource.robot

*** Keywords ***
Input message
    [Arguments]     ${locator}  ${message}
    Wait Until Element Is Visible   ${locator}
    Input Text      ${locator}   ${message}

Click ${ButtonName} button
    Wait Until Element Is Visible   ${ButtonName}
    Click Element   ${ButtonName}
