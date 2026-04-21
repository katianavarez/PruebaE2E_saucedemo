*** Settings ***
Library         SeleniumLibrary
Resource        ../Data/Variables.robot
Resource        ../Resources/Keywords.robot

*** Test Cases ***
TC_001 E2E Compra
    Abrir navegador
    Page Should Contain    Swag Labs
    Login    ${valid_user}    ${valid_pwd}
    Page Should Contain Element    xpath=//span[@class='title']
    Click Element    xpath=(//img[@class='inventory_item_img'])[5]
    Page Should Contain Element    id=back-to-products
    Click Button    name=add-to-cart
    Page Should Contain Element    css=span[class='shopping_cart_badge']
    Click Element    css=a[class='shopping_cart_link']
    Page Should Contain    Sauce Labs Onesie
    Click Button    id=checkout
    Checkout
    [Teardown]  Close All Browsers