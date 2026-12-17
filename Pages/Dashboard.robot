*** Comments ***
# This file holds the basic functions for projects


*** Settings ***
Library     SeleniumLibrary
Library     DateTime
Library     OperatingSystem
Library     ../Common/functions.py
Library     nta_base.NtaCommon
Library     ../Common/CustomSeleniumActions.py
Resource    ../Common/Common.robot
Resource    ../Common/CommonKeywords.robot
Resource    CreateProjectPage.robot


*** Keywords ***
Edit Project JPC Artifact ID And Expect Error
    [Documentation]    Edits the JPC Project ID or Scope Package ID of an existing project.
    [Arguments]    ${jpc_artifact_id}    ${errormsg}
    sleep   3s
    Click Element By Locator    dashboard    editProject
    Wait Until Element Is Visible
    ...    xpath=//div[@data-component-id="nokia-react-components-dialogcontent"]
    ...    timeout=30s
    
    Log    Update JPC project ID
    Update Field    createProject    jpcArtifactId    ${jpc_artifact_id}
    Click Element By Locator    createProject    checkButton
    # check the Error prompted, don't check the error message
    Wait Until Page Contains    Error
    #Wait Until Page Contains    ${errormsg}    timeout=10s
    Click Element By Locator    dashboard    RDPidAlertOK
    Click Element By Locator    dashboard    cancelEditProject

Edit Project JPC Artifact ID
    [Documentation]    Edits the JPC Artifact ID of an existing project.
    [Arguments]    ${jpc_artifact_id}    ${jpc_pro_name} 
    sleep    3s
    Click Element By Locator    dashboard    editProject
    Wait Until Element Is Visible
    ...    xpath=//div[@data-component-id="nokia-react-components-dialogcontent"]
    ...    timeout=30s
    Update Field    createProject    jpcArtifactId    ${jpc_artifact_id}
    Click Element By Locator    createProject    checkButton
    Wait Until Page Contains    ${jpc_pro_name}    timeout=20s
    ${JPCinfo}    GET IDENTIFIERS    createProject    JPCinfo
    Wait Until Element Is Visible    ${JPCinfo}    timeout=10s
    Click Create Button    createProject    projectNextButton

Verify Invalid Scope Package ID Update Error
    [Documentation]    Error showed up for Scope Package RDP ID update. 
    [Arguments]    ${errormsg}
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=10s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=10s
    Click Button    ${duplicateRDPAlert}
    
    Wait Until Page Contains    Error
    Wait Until Page Contains    ${errormsg}    timeout=10s
    Click Element By Locator    dashboard    RDPidAlertOK
    Click Element By Locator    dashboard    cancelEditProject

Verify Duplicate RDP ID Update Successfully
    [Documentation]    Project updated successfully with Duplicate RDP ID.
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=10s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=10s
    Click Button    ${duplicateRDPAlert}
    Wait Until Page Contains    Project updated successfully
    Wait Until Page Does Not Contain    Project updated successfully    timeout=30s
    Log To Console    Project updated successfully
    Log To Report    Project updated successfully

Verify Valid JPC Update Successfully
    [Documentation]    Project updated successfully with Valid JPC And Scope Options.
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=10s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=10s
    Click Button    ${duplicateRDPAlert}
    Wait Until Page Contains    Project updated successfully    timeout=10s
    Wait Until Page Does Not Contain    Project updated successfully    timeout=30s
    Log To Console    Project updated successfully
    # Log To Report    Project updated successfully

Verify Not Allowed To Edit Project
    [Documentation]    Unable To Edit Project
    [Arguments]    ${projectName}
    HomePageFunctions-Search-For-A-Project    ${projectName}
    ${is_pj_visible}  Run Keyword And Return Status    Wait Until Element Is Visible    //div[@role="row" and .//div[text()="${projectName}"]]    timeout=10s
    IF    not ${is_pj_visible}
        Click Element By Locator    myProjectsPage    clearInputSearchBtn
        HomePageFunctions-Search-For-A-Project    ${projectName}
        Wait Until Element Is Visible    //div[@role="row" and .//div[text()="${projectName}"]]    timeout=10s
    END
    
    ${row_id}    Get Element Attribute     //div[@role="row" and .//div[text()="${projectName}"]]    row-index
    ProjectFucntions-Press-Project-Card-Options    ${row_id}

    ${editProjectdisabled}    GET IDENTIFIERS    homePage    editProjectdisabled    
    Wait Until Element Is Visible    ${editProjectdisabled}    timeout=10s

Click On Edit Project In Dashboard
    [Documentation]    Click on Edit Project for the existing project.
    Click Element By Locator    dashboard    editProject
    Wait Until Element Is Visible
    ...    xpath=//div[@data-component-id="nokia-react-components-dialogcontent"]
    ...    timeout=30s
    Sleep    2s

Edit Project Name Field
    [Documentation]    Edit only the project name field
    [Arguments]    ${project_name}
    Update Field    createProject    projectNameInput    ${project_name}
    Sleep    1s

Edit Project Summary Field
    [Documentation]    Edit only the project summary field
    [Arguments]    ${summary}
    ${projectsummary}    GET IDENTIFIERS    createProject    projectSummary
    Wait Until Element Is Visible    ${projectsummary}    timeout=5s
    Click Element    ${projectsummary}
    Press Keys    None    CTRL+a
    Press Keys    None    DELETE
    Input Text    ${projectsummary}    ${summary}
    Sleep    1s

Edit Project Domain Field
    [Documentation]    Edit only the project domain field
    [Arguments]    ${domain}
    Wait Until Page Contains    Domain    timeout=10s
    Check And Verify Checkbox    ${domain}
    Sleep    1s

Edit Project Tag Field
    [Documentation]    Edit project tags - create new tag if needed and add to project
    [Arguments]    ${tag}
    # Try to create tag, if already exists, just skip and continue
    Create Tags    ${tag}

    # Check if tag was created or already existed
    ${tag_created}=    Run Keyword And Return Status
    ...    Wait Until Page Contains    Tag Created Successfully    timeout=5s
    Set Suite Variable    ${TAG_WAS_CREATED}    ${tag_created}

    Run Keyword If    ${tag_created}
    ...    Wait Until Page Does Not Contain    Tag Created Successfully    timeout=20s
    ...    ELSE
    ...    Run Keywords
    ...    Run Keyword And Ignore Error    Wait Until Page Contains    Tag already existed    timeout=5s
    ...    AND    Run Keyword And Ignore Error    Click Element By Locator    createProject    tagErrOKBtn
    ...    AND    Run Keyword And Ignore Error    Click Element By Locator    createProject    tagCancelBtn

    # Now select the tag (whether it was just created or already existed)
    Update Tags    ${tag}
    Sleep    1s

Edit Project State Field
    [Documentation]    Edit project state in the edit dialog
    [Arguments]    ${state}
    # Locate the state dropdown by its label "State"
    ${stateDropdown}    Set Variable    xpath=//label[normalize-space(text())='State']/following-sibling::div[@data-component-id='nokia-react-components-dropdown']
    Wait Until Element Is Visible    ${stateDropdown}    timeout=10s
    Click Element    ${stateDropdown}
    Sleep    1s

    # Select the state option from dropdown menu
    ${stateOption}    Set Variable    xpath=//div[contains(@class, 'MenuItem__DefaultLabel') and normalize-space(text())='${state}']
    Wait Until Element Is Visible    ${stateOption}    timeout=5s
    Click Element    ${stateOption}
    Sleep    0.5s

Save Project Changes
    [Documentation]    Save all project changes and handle duplicate RDP dialog if appears
    Click Create Button    createProject    projectNextButton

    # Handle possible duplicate RDP dialog (may or may not appear)
    ${dialog_present}=    Run Keyword And Return Status
    ...    Wait Until Page Contains Element
    ...    xpath=//*[@data-component-id="nokia-react-components-dialogcontent-label" and contains(text(), 'Duplicate JPC Project ID')]
    ...    timeout=3s

    Run Keyword If    ${dialog_present}    Click Element    xpath=//*[@data-component-id="nokia-react-components-modalalertwarn-okay"]

    # Wait for success message
    Wait Until Page Contains    Project updated successfully    timeout=20s
    Wait Until Page Does Not Contain    Project updated successfully    timeout=20s
    Log To Console    Project updated successfully
    Sleep    2s

Edit Project Multiple Fields
    [Documentation]    Edit project name, summary, domain, tags, start/end dates, and state in one dialog
    [Arguments]    ${project_name}    ${summary}    ${domain}    ${tag}    ${state}
    # Open edit project dialog
    Click Element By Locator    dashboard    editProject
    Wait Until Element Is Visible
    ...    xpath=//div[@data-component-id="nokia-react-components-dialogcontent"]
    ...    timeout=30s
    Sleep    2s

    # Edit all fields using individual keywords
    Edit Project Name Field    ${project_name}
    Edit Project Summary Field    ${summary}
    Edit Project Domain Field    ${domain}
    Edit Project Tag Field    ${tag}

    # Edit start and end dates using new keywords from CreateProjectPage
    Edit Start Date To Next Month
    Sleep    1s
    Edit End Date To Two Months Later
    Sleep    1s

    # Change project state
    Edit Project State Field    ${state}
    Sleep    1s

    # Save all changes
    Save Project Changes

Verify Users Role In Dashboard
    [Documentation]    Verify user role in Dashboard
    [Arguments]    ${user_name}    ${userRole}
    ${user_xpath}=    Set Variable    //div[contains(@class, 'card-content')]//span[contains(text(), '${user_name}') and contains(@class, 'text-truncate')]
    Page Should Contain Element    ${user_xpath}    timeout=10s

    ${role_xpath}=    Set Variable    //div[contains(@class, 'card-content')]//span[text()='${userRole}' and contains(@class, 'label')]
    Page Should Contain Element    ${role_xpath}    timeout=10s
