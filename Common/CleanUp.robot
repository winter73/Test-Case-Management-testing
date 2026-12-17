*** Settings ***
Library    functions.py
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Resource    CommonKeywords.robot
Resource    ../Pages/ProjectFunctions.robot

*** Keywords ***
DELETE PROJECT
    [Arguments]    ${projectName}
    Click Element By Locator    homePage    homeButton
    HomePageFunctions-Search-For-A-Project    ${projectName}
    ${is_pj_visible}  Run Keyword And Return Status    Wait Until Element Is Visible    //div[@role="row" and .//div[text()="${projectName}"]]    timeout=10s
    IF    not ${is_pj_visible}
        Click Element By Locator    myProjectsPage    clearInputSearchBtn
        HomePageFunctions-Search-For-A-Project    ${projectName}
        Wait Until Element Is Visible    //div[@role="row" and .//div[text()="${projectName}"]]    timeout=10s
    END
    
    ${row_id}    Get Element Attribute     //div[@role="row" and .//div[text()="${projectName}"]]    row-index
    ProjectFucntions-Press-Project-Card-Options    ${row_id}

    Click Element By Locator    homePage    deleteProjectButton
    CONFIRM DELETE
    Wait Until Page Contains    Project deleted successfully    timeout=15s
    Wait Until Page Does Not Contain    Project deleted successfully    timeout=15s
    Log To Console    Project ${projectName} deleted successfully