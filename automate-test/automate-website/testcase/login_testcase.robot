*** Settings ***
Resource    ../resource/resource.robot

Test Teardown   Close Browser

*** Test Cases ***
Login success
    [Documentation]     To verify that users can login successfully when input a correct username and password.
    [Tags]  TC_1
    Open website success
    Login with username is ${validUsername} and password is ${validPassword}
    Login success and message is shown
    Logout success and message is shown

Login failed - Password incorrect
    [Documentation]     To verify that users can login unsuccessfully when they input a correct username but wrong password.
    [Tags]  TC_2
    Open website success
    Login with username is ${validUsername} and password is ${invalidPassword}
    Login unsuccessfully because password incorrect

Login failed - Username not found
    [Documentation]     To verify that users can login unsuccessfully when they input a username that did not exist.
    [Tags]  TC_3
    Open website success
    Login with username is ${invalidUsername} and password is ${invalidPassword}
    Login unsuccessfully because username incorrect