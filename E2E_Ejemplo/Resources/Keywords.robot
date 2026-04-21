*** Settings ***
Library         SeleniumLibrary
Resource        ../Data/Variables.robot

*** Keywords ***
Login
    [Arguments]         ${user}     ${password}
    Input Text          id=user-name    ${user}
    Input Password      id=password    ${password}
    Click Button        id=login-button

Checkout
    Input Text      id=first-name    ${nombre}
    Input Text      id=last-name     ${apellido}
    Input Text      id=postal-code   ${cp}
    Click Button    id=continue
    Click Button    id=finish
    Page Should Contain    Thank you for your order!

# Para poder cerrar el popup que impide que el flujo continúe corretamente
Abrir navegador
    ${prefs}=    Create Dictionary
    ...    credentials_enable_service=${False}
    ...    profile.password_manager_enabled=${False}
    ...    profile.password_manager_leak_detection=${False}
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys
    Call Method    ${options}    add_experimental_option    prefs    ${prefs}
    Open Browser    ${URL}    ${BROWSER}    options=${options}
    Maximize Browser Window