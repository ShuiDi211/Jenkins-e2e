*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Open The SIMS Sign in Page
    Open Browser    https://sims-int.dsv.com   headlesschrome
    Wait Until Page Contains Element    xpath=//input[@id='identifier']    30
    Close Browser