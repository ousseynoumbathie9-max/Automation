*** Settings ***
Library    Browser

Resource    ../Resources/Common.robot
Resource    ../Resources/PageObjects/Login_page.robot

Variables   ../Data/jdd.yaml



*** Variables ***


*** Test Cases ***
Login With User Standard
    [Tags]    TC-AUTH-001    auth    smock
    Common.Open Browser     url=${BASE_URL}
    Login_page.Login        username=standard_user    password=secret_sauce
    Get Url     contains    ${URL_C}
    Wait For Elements State    selector=${PRODUCTS}    state=visible    timeout=5s
    Wait For Elements State    selector=${CART_LINK}    state=visible    timeout=5s
    Get Element Count    selector=${PRODUCT_LIST}    assertion_operator=>=    assertion_expected=6
    Take Screenshot

Login With blocked User
    [Tags]  TC-AUTH-002
    Common.Open Browser    url=${BASE_URL}
    Login_page.Login    username=locked_out_user    password=secret_sauce
    Wait For Elements State    selector=${BACK_GROUND_COLOR}    state=visible    timeout=5s
    Wait For Elements State    selector=${ERROR_BUTTON}    state=visible    timeout=5s
    Get Text    selector=${MESSAGE_TEXTE}
    Take Screenshot

Disconnected To App
    [Tags]    TC-AUTH-003
    Common.Open Browser     url=${BASE_URL}
    Login_page.Login        username=standard_user    password=secret_sauce
    Get Url     contains    ${URL_C}
    Wait For Elements State    selector=${MENU_BURGER}    state=visible    timeout=5S
    click    selector=${MENU_BURGER}
    Wait For Elements State    selector=${LOGOUT_BUTTON}    state=visible    timeout=5s
    Click    selector=${LOGOUT_BUTTON}
    Get Url    equal    assertion_expected=${BASE_URL}
    Login_page.Verify Input Username    username_empty=${EMPTY}
    Login_page.Verify Input Password    password_empty=${EMPTY}
    Login_page.Verify Login Button    
    Login_page.Can't Go To Protected Page    url_protected=${URL_INVENTORY} 

Login With Missing Username
    [Tags]    TC-AUTH-004
    Common.Open Browser     url=${BASE_URL}
    Login_page.Login        username=${EMPTY}    password=secret_sauce
    Wait For Elements State    selector=${BACK_GROUND_COLOR}    state=visible    timeout=5s
    Wait For Elements State    selector=${ERROR_BUTTON}    state=visible    timeout=5s
    Get Text    selector=${MESSAGE_TEXTE}
    Take Screenshot

Login With Missing Password
    [Tags]    TC-AUTH-005   
    Common.Open Browser     url=${BASE_URL}
    Login_page.Login        username=standard_user    password=${EMPTY}
    Wait For Elements State    selector=${BACK_GROUND_COLOR}    state=visible    timeout=5s
    Wait For Elements State    selector=${ERROR_BUTTON}    state=visible    timeout=5s
    Get Text    selector=${MESSAGE_TEXTE}
    Take Screenshot

Login With Missing Username And Password
    [Tags]    TC-AUTH-006
    Common.Open Browser     url=${BASE_URL}
    Login_page.Login        username=${EMPTY}    password=${EMPTY}
    Wait For Elements State    selector=${BACK_GROUND_COLOR}    state=visible    timeout=5s
    Wait For Elements State    selector=${ERROR_BUTTON}    state=visible    timeout=5s
    Get Text    selector=${MESSAGE_TEXTE}
    Take Screenshot

Login With Problem User
    [Tags]    TC-AUTH-007
    Common.Open Browser     url=${BASE_URL}
    Login_page.Login        username=problem_user    password=secret_sauce
    Get Url     contains    ${URL_C}
    Wait For Elements State    selector=${PRODUCTS}    state=visible    timeout=5s
    Wait For Elements State    selector=${CART_LINK}    state=visible    timeout=5s
    Get Element Count    selector=${PRODUCT_LIST}    assertion_operator=>=    assertion_expected=6
    Take Screenshot

Login With Performance Glitch User
    [Tags]    TC-AUTH-008
    Common.Open Browser     url=${BASE_URL}
    Login_page.Login        username=performance_glitch_user    password=secret_sauce
    Get Url     contains    ${URL_C}
    Wait For Elements State    selector=${PRODUCTS}    state=visible    timeout=10s
    Wait For Elements State    selector=${CART_LINK}    state=visible    timeout=10s
    Get Element Count    selector=${PRODUCT_LIST}    assertion_operator=>=    assertion_expected=6
    Take Screenshot  
    




    
