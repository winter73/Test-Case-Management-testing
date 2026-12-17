# This file holds the basic functions for projects

*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    ../Common/functions.py
Resource    ../Common/Common.robot



*** Keywords ***
Search All Projects And Open Project by Prefix
    [Documentation]    Search and open project by prefix on All project page.
    [Arguments]    ${projectPrefix}
    ${prefix_search}    GET IDENTIFIERS    allProjectsPage    prefixInput
    Wait Until Page Contains Element    ${prefix_search}    timeout=20s

    # Clear Element Text    ${prefix_search}
    Run Keyword And Ignore Error    Click Element By Locator    allProjectsPage    DePrefixbtn
    Input Field    allProjectsPage    prefixInput    ${projectPrefix}
    Sleep    2s
    Click Element By Locator    allProjectsPage    selectProject
    Sleep    4s

Search All Projects And Check Result by Prefix
    [Documentation]    Search and open project by prefix on All project page.
    [Arguments]    ${projectPrefix}
    ${prefix_search}    GET IDENTIFIERS    allProjectsPage    prefixInput
    Wait Until Page Contains Element    ${prefix_search}    timeout=20s
    # Clear Element Text    ${prefix_search}
    Run Keyword And Ignore Error    Click Element By Locator    allProjectsPage    DePrefixbtn
    Input Field    allProjectsPage    prefixInput    ${projectPrefix}
    Sleep    2s
    ${is_visible}  Run Keyword And Return Status    Wait Until Element Is Visible    //div[@role="row" and .//div[text()="${projectPrefix}"]]    timeout=10s
    RETURN    ${is_visible}
    
Search All Projects And Open Project by TagsAndName
    [Documentation]    Search and open project by tags and name on All project page.
    [Arguments]    ${projectName}    ${tags}
    ${pjname_search}    GET IDENTIFIERS    allProjectsPage    projectNameInput
    Wait Until Page Contains Element    ${pjname_search}    timeout=30s
    ${tags_search}    GET IDENTIFIERS    allProjectsPage    TagsInput
    Wait Until Page Contains Element    ${tags_search}    timeout=30s

    Log To Console    Remove existing search context
    Run Keyword And Ignore Error    Click Element By Locator    allProjectsPage    DeTagsbtn
    Run Keyword And Ignore Error    Click Element By Locator    allProjectsPage    DePJNamebtn
    Log To Console    Search for project
    Input Field    allProjectsPage    TagsInput    ${tags}
    Sleep    2s
    Input Field    allProjectsPage    projectNameInput    ${projectName}
    Sleep    2s
    Click Element By Locator    allProjectsPage    selectProject
    Sleep    4s

Refresh Milestone Schedule
    [Documentation]    Refresh milestone schedule.
    Click Element By Locator    dashboard    editMilestone
    ${refreshMilestone}    GET IDENTIFIERS    dashboard    RefreshMilestone
    Wait Until Element Is Visible    ${refreshMilestone}    timeout=10s
    Click Element    ${refreshMilestone}
    Wait Until Page Contains    Milestone status successfully refreshed.    timeout=5s
    sleep    10s
    # Click Element    xpath=//button[text()='Cancel']

    ${cancelMilestone}     GET IDENTIFIERS     dashboard        cancelMilestone
    Wait Until Page Contains Element    ${cancelMilestone}     timeout=15s
    Wait Until Element Is Visible       ${cancelMilestone}
    Click Element    ${cancelMilestone}

Send Private Project Access Request
    [Arguments]    ${reason}
    Click Element By Locator    allProjectsPage    privateProjRequestBtn
    Input Field    allProjectsPage    reasonForAccessText    ${reason}
    Click Element By Locator    allProjectsPage    requestAccessbtn
    Wait Until Page Contains    The access request was sent successfully.    timeout=5s