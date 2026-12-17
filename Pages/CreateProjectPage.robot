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
Resource    CreateTestCase.robot


*** Variables ***
${TIMEOUT}      30


*** Keywords ***
Click Create New Project Button
    [Documentation]    Clicks on the 'Create New Project' button on the My Projects page.
    # Retrieve the identifier for the button
    ${newProjectButton}    GET IDENTIFIERS    myProjectsPage    newProjectButton
    ${addProjectButton}    GET IDENTIFIERS    myProjectsPage    createNewProjectButton

    # Wait for the button to be visible and clickable
    ${button_present}    Run Keyword And Return Status
    ...    Wait Until Page Contains Element
    ...    ${newProjectButton}
    ...    timeout=20s
    IF    not ${button_present}
        Fail    'New Project' button not found or not visible within the timeout.
    END

    Click Element    ${newProjectButton}

    # Wait for the button to be visible and clickable
    ${button_present}    Run Keyword And Return Status
    ...    Wait Until Page Contains Element
    ...    ${addProjectButton}
    ...    timeout=20s
    IF    not ${button_present}
        Fail    'Create a new project' button not found or not visible within the timeout.
    END

    # Attempt to click the button
    Sleep    1s
    ${click_success}    Run Keyword And Return Status    Click Element    ${addProjectButton}
    IF    not ${click_success}
        Fail    Failed to click 'Create New Project' button.
    END

    # Provide a delay to ensure subsequent actions are not rushed
    Sleep    4s
    Log    Successfully clicked 'Create New Project' button.    INFO

#Click Request A Project Button
#    [Documentation]    Clicks on the 'Reuest A Project' button on the My Projects page.
#    # Retrieve the identifier for the button
#    ${requestProjectButton}    GET IDENTIFIERS    myProjectsPage    requestProjectButton
#
#    # Wait for the button to be visible and clickable
#    ${button_present}    Run Keyword And Return Status
#    ...    Wait Until Page Contains Element
#    ...    ${requestProjectButton}
#    ...    timeout=20s
#    IF    not ${button_present}
#        Fail    'Reuest A Project' button not found or not visible within the timeout.
#    END
#
#    # Attempt to click the button
#    ${click_success}    Run Keyword And Return Status    Click Element    ${requestProjectButton}
#    IF    not ${click_success}
#        Fail    Failed to click 'Reuest A Project' button.
#    END
#
#    # Provide a delay to ensure subsequent actions are not rushed
#    Sleep    4s
#    Log    Successfully clicked 'Reuest A Project' button.    INFO

Click Request A Project Button
    [Documentation]    Clicks on the 'Reuest A Project' button on the My Projects page.
    # Retrieve the identifier for the button
    Click Element By Locator    myProjectsPage    newProjectButton
    Click Element By Locator    myProjectsPage    requestProjectButton
    Log    Successfully clicked 'Reuest A Project' button.    INFO

Click X Icon On Request A Project
    [Documentation]    Clicks on the X Icon on the Request A Project page.
    Click Element By Locator    myProjectsPage    XiconOnRequestProj
    ${requestProjectDialog}    GET IDENTIFIERS    myProjectsPage    requestProjectDialog
    Wait Until Element Is Not Visible    ${requestProjectDialog}    timeout=10s
    ${newProjectButton}    GET IDENTIFIERS    myProjectsPage    newProjectButton
    Wait Until Element Is Visible    ${newProjectButton}    timeout=10s
    Wait Until Element Is Enabled    ${newProjectButton}    timeout=10s

Click Import New Project Button
    [Documentation]    Clicks on the 'Import Project' button on the My Projects page.
    # Retrieve the identifier for the button
    ${newProjectButton}    GET IDENTIFIERS    myProjectsPage    newProjectButton
    ${importProjectButton}    GET IDENTIFIERS    myProjectsPage    importProjectButton

    # Wait for the button to be visible and clickable
    ${button_present}    Run Keyword And Return Status
    ...    Wait Until Page Contains Element
    ...    ${newProjectButton}
    ...    timeout=20s
    IF    not ${button_present}
        Fail    'New Project' button not found or not visible within the timeout.
    END

    Click Element    ${newProjectButton}

    Click Element By Locator    myProjectsPage    importProjectButton

    # Provide a delay to ensure subsequent actions are not rushed
    Sleep    4s
    Log    Successfully clicked 'Import Project' button.    INFO

Create New Project With Details
    [Documentation]    Automates the process of creating a project by filling out the required fields.
    [Arguments]    ${projectPrefix}    ${projectName}    ${template}    ${visibility}    ${domain}    ${summary}
    Log To Console    "create new project: ${projectName}"
    Input Field    createProject    projectPrefixInput    ${projectPrefix}
    Input Field    createProject    projectNameInput    ${projectName}
    Select Dropdown Option    createProject    templateDropdown    ${template}
    # Select Dropdown Option    createProject    projectVisibility    ${visibility}
    Input Field    createProject    projectSummaryInput    ${summary}
    Select Start Dates
    Select End Dates
    Check And Verify Checkbox    ${domain}

Create New Project With RDP
    [Documentation]    Automates the process of creating a project by filling out the required fields.
    [Arguments]    ${projectPrefix}    ${projectName}    ${template}    ${domain}    ${summary}    ${jpc_artifact_id}    ${jpc_pro_name}    
    Log To Console    "create new project: ${projectName}"
    Select Dropdown Option    createProject    templateDropdown    ${template}
    Input Field    createProject    projectPrefixInput    ${projectPrefix}
    Input Field    createProject    projectNameInput    ${projectName}
    Check And Verify Checkbox    ${domain}
    Input Field    createProject    projectSummaryInput    ${summary}
    
    Input Field    createProject    jpcArtifactId    ${jpc_artifact_id}
    Click Element By Locator    createProject    checkButton
    Wait Until Page Contains    ${jpc_pro_name}    timeout=20s
    ${JPCinfo}    GET IDENTIFIERS    createProject    JPCinfo
    Wait Until Element Is Visible    ${JPCinfo}    timeout=20s
    
    Select Start Dates
    Select End Dates
    Sleep    3s

    Click Create Button    createProject    projectNextButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=20s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=20s
    Click Button    ${duplicateRDPAlert}    
    Wait Until Page Contains    Project added successfully    timeout=20s
    Wait Until Page Does Not Contain    Project added successfully    timeout=30s
    Log To Console    Project ${projectName} added successfully
    Log To Report    Project ${projectName} added successfully

Create New Project With Tag Creation
    [Documentation]    Automates the process of creating a project by filling out the required fields.
    [Arguments]    ${projectPrefix}    ${projectName}    ${template}    ${domain}    ${summary}    ${jpc_artifact_id}    ${jpc_pro_name}    ${tag}    
    Log To Console    "create new project: ${projectName}"
    Select Dropdown Option    createProject    templateDropdown    ${template}
    Input Field    createProject    projectPrefixInput    ${projectPrefix}
    Input Field    createProject    projectNameInput    ${projectName}
    Check And Verify Checkbox    ${domain}
    Input Field    createProject    projectSummaryInput    ${summary}
    Select Start Dates
    Select End Dates
    
    # Create tags and choose the newly creation tag.
    Click Element By Locator    createProject    addTag
    Input Field    createProject    tagName    ${tag}
    Click Element By Locator    createProject    createtagSaveBtn
    Wait Until Page Contains    Tag Created Successfully
    Wait Until Page Does Not Contain    Tag Created Successfully
    Update Tags    ${tag}

    Input Field    createProject    jpcArtifactId    ${jpc_artifact_id}
    Click Element By Locator    createProject    checkButton
    Wait Until Page Contains    ${jpc_pro_name}    timeout=20s
    ${JPCinfo}    GET IDENTIFIERS    createProject    JPCinfo
    Wait Until Element Is Visible    ${JPCinfo}    timeout=20s
    Sleep    3s

    Click Create Button    createProject    projectNextButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=20s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=20s
    Click Button    ${duplicateRDPAlert}
    Wait Until Page Contains    Project added successfully    timeout=20s
    Wait Until Page Does Not Contain    Project added successfully    timeout=30s
    Log To Console    Project ${projectName} added successfully
    Log To Report    Project ${projectName} added successfully

Create New Project With Custom Fields
    [Documentation]    Automates the process of creating a project by filling out the required fields.
    [Arguments]    ${projectPrefix}    ${projectName}    ${template}    ${visibility}    ${domain}    ${summary}    &{fields}
    Log To Console    "create new project: ${projectName}"
    Select Dropdown Option    createProject    templateDropdown    ${template}
    Input Field    createProject    projectPrefixInput    ${projectPrefix}
    Input Field    createProject    projectNameInput    ${projectName}
    Check And Verify Checkbox    ${domain}
    Input Field    createProject    projectSummaryInput    ${summary}
    Select Dropdown Option    createProject    projectVisibility    ${visibility}
    Select Start Dates
    Select End Dates
    FOR    ${field}    ${value}    IN    &{fields}
        ${element}    Get WebElement    xpath=//input[@name='${field}']
        Wait Until Element Is Enabled    ${element}
        Scroll Element Into View    ${element}
        Input Text    ${element}    ${value}
    END
    
    Click Create Button    createProject    projectNextButton
    Wait Until Page Contains    Project added successfully    timeout=20s
    Wait Until Page Does Not Contain    Project added successfully    timeout=30s
    Log To Console    Project ${projectName} added successfully

Create New Project With Remote Repository
    [Documentation]    Automates the process of creating a project by filling out the required fields.
    [Arguments]    ${projectPrefix}    ${projectName}    ${template}    ${domain}    ${summary}    ${rdp_id}    ${RemoteRepository}
    Log To Console    "create new project: ${projectName}"
    Select Dropdown Option    createProject    templateDropdown    ${template}
    Input Field    createProject    projectPrefixInput    ${projectPrefix}
    Input Field    createProject    projectNameInput    ${projectName}
    Check And Verify Checkbox    ${domain}
    Input Field    createProject    projectSummaryInput    ${summary}
    Select Start Dates
    Select End Dates
    Click Element By Locator    createProject    addRemoteRepository
    Input Field    createProject    searchRemoteRepository    ${RemoteRepository}

    ${checkbox}    Set Variable    xpath=//input[@name='${RemoteRepository}']
    Wait Until Page Contains Element    ${checkbox}    timeout=10s
    Wait Until Element Is Visible    ${checkbox}
    Wait Until Element Is Enabled    ${checkbox}
    Click Element    ${checkbox}
    Click Element By Locator    createProject     addConfirmBtn
    Wait Until Page Contains    ${RemoteRepository}    timeout=10s

    Input Field    createProject    projectRDPID    ${rdp_id}
    Click Create Button    createProject    projectNextButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=20s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=20s
    Click Button    ${duplicateRDPAlert}
    Wait Until Page Contains    Project added successfully    timeout=20s
    Wait Until Page Does Not Contain    Project added successfully    timeout=30s
    Log To Console    Project ${projectName} added successfully
    Log To Report    Project ${projectName} added successfully

Request A Project And Expect Error
    [Documentation]    Automates the process of creating a project by filling out the required fields and Expect Duplicate Prefix Error.
    [Arguments]
    ...    ${projectPrefix}
    ...    ${projectName}
    ...    ${template}
    ...    ${visibility}
    ...    ${domain}
    ...    ${summary}
    ...    ${jpc_artifact_id}
    ...    ${jpc_pro_name}
    ...    ${error_msg}

    Log To Console    "Request a project: ${projectName}"
    Select Dropdown Option                  createProject       templateDropdown        ${template}
    Input Field                             createProject       projectPrefixInput      ${projectPrefix}
    Input Field                             createProject       projectNameInput        ${projectName}
    Check And Verify Checkbox    ${domain}
    Input Field                             createProject       projectSummaryInput     ${summary}
    
    Input Field    createProject    jpcArtifactId    ${jpc_artifact_id}
    Click Element By Locator    createProject    checkButton
    Wait Until Page Contains    ${jpc_pro_name}    timeout=20s
    ${JPCinfo}    GET IDENTIFIERS    createProject    JPCinfo
    Wait Until Element Is Visible    ${JPCinfo}    timeout=20s
    
    Select Start Dates
    Select End Dates
    Sleep    3s
    Click Create Button    createProject    projectSubmitButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=20s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=20s
    Click Button    ${duplicateRDPAlert}

    Wait Until Page Contains    ${error_msg}    timeout=20s
    Click Element By Locator    createProject    prefixDuplicateErrorOk
    Click Element By Locator    createProject    projectRequestCancelBtn

Request A Project With RDP
    [Documentation]    Automates the process of creating a project by filling out the required fields.
    [Arguments]
    ...    ${projectPrefix}
    ...    ${projectName}
    ...    ${template}
    ...    ${visibility}
    ...    ${domain}
    ...    ${summary}
    ...    ${jpc_artifact_id}
    ...    ${jpc_pro_name}
    ...    ${tags}=${None}

    Log To Console    "Request a project: ${projectName}"
    Sleep    1s
    Select Dropdown Option                  createProject       templateDropdown        ${template}
    Input Field                             createProject       projectPrefixInput      ${projectPrefix}
    Input Field                             createProject       projectNameInput        ${projectName}
    Check And Verify Checkbox    ${domain}
    Input Field                             createProject       projectSummaryInput     ${summary}
    IF    '${template}' == 'Sandbox' or '${template}' == 'Internal' or '${template}' == 'Commercial'
        Select Dropdown Option              createProject       projectVisibility       ${visibility}
    END

    IF    '${tags}' != 'None'
        Update Tags    ${tags}
    END
    
    IF   '${template}' == 'JPC Project'
        Input Field    createProject    jpcArtifactId    ${jpc_artifact_id}
        Click Element By Locator    createProject    checkButton
        sleep    5s
        Wait Until Page Contains    ${jpc_pro_name}    timeout=20s
        ${JPCinfo}    GET IDENTIFIERS    createProject    JPCinfo
        Wait Until Element Is Visible    ${JPCinfo}    timeout=20s
    END
    
    Select Start Dates
    Select End Dates
    Sleep    3s
    Click Create Button    createProject    projectSubmitButton
    IF   '${template}' == 'JPC Project'
        ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
        Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=20s
        ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
        Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=20s
        Click Button    ${duplicateRDPAlert}
    END
    Wait Until Page Contains    Project Request has been created.    timeout=20s
    Wait Until Page Does Not Contain    Project Request has been created.    timeout=20s
    Log To Console    Project Request Has been Created
    # Log To Report    Project Request Has been Created    

Request A Project With Remote Repo
    [Documentation]    Automates the process of creating a project by filling out the required fields.
    [Arguments]
    ...    ${projectPrefix}
    ...    ${projectName}
    ...    ${template}
    ...    ${visibility}
    ...    ${domain}
    ...    ${summary}
    ...    ${jpc_artifact_id}
    ...    ${jpc_pro_name}
    ...    ${repoName}
    ...    ${repoURL}
    ...    ${repoType}
    ...    ${branch}
    ...    ${vcstoken}
    ...    ${tags}=${None}

    Log To Console    "Request a project: ${projectName}"
    Select Dropdown Option                  createProject       templateDropdown        ${template}
    Input Field                             createProject       projectPrefixInput      ${projectPrefix}
    Input Field                             createProject       projectNameInput        ${projectName}
    Check And Verify Checkbox    ${domain}
    Input Field                             createProject       projectSummaryInput     ${summary}
    IF    '${template}' == 'Sandbox'
        Select Dropdown Option              createProject       projectVisibility       ${visibility}
    END

    IF    '${tags}' != 'None'
        Update Tags    ${tags}
    END
    
    Input Field    createProject    jpcArtifactId    ${jpc_artifact_id}
    Click Element By Locator    createProject    checkButton
    Wait Until Page Contains    ${jpc_pro_name}    timeout=20s
    ${JPCinfo}    GET IDENTIFIERS    createProject    JPCinfo
    Wait Until Element Is Visible    ${JPCinfo}    timeout=20s
    
    Select Start Dates
    Select End Dates

    Add Remote Repository
    ...    ${repoName}
    ...    ${repoURL}
    ...    ${repoType}
    ...    ${branch}
    ...    ${vcstoken}   

    Sleep    3s
    Click Create Button    createProject    projectSubmitButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=20s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=20s
    Click Button    ${duplicateRDPAlert}
    Wait Until Page Contains    Project Request has been created.    timeout=20s
    Wait Until Page Does Not Contain    Project Request has been created.    timeout=20s
    Log To Console    Project Request Has been Created
    Log To Report    Project Request Has been Created

Add Remote Repository
    [Documentation]    Add Remote Repository by filling out the required fields.
    [Arguments]
    ...    ${repoName}
    ...    ${repoURL}
    ...    ${repoType}
    ...    ${branch}
    ...    ${vcstoken}
    Click Element By Locator    createProject    addRemoteRepository

    Input Field    createProject    repoName    ${repoName}
    Input Field    createProject    repoURL    ${repoURL}  
    Select Dropdown Option    createProject    repoType    ${repoType}
    Input Field    createProject    branch    ${branch}
    Input Field    createProject    vcstoken    ${vcstoken}
    Click Element By Locator    createProject    addRepoConfirm
    ${repoDeleteBtn}    GET IDENTIFIERS    createProject    repoDeleteBtn
    Wait Until Element Is Enabled    ${repoDeleteBtn}    timeout=5s

Select Templates In Request A Project
    [Documentation]    Fill Template fields in Request A Project.
    [Arguments]    ${template}
    Click Element By Locator    createProject    templateDropdown
    Select Dropdown Option    createProject    templateDropdown    ${template}

Verify JPC ID Greyout In Edit Project
    [Documentation]    Verify JPC ID Field is greyout in edit project when test plan existed.
    ${JPC_ID_disabled}    GET IDENTIFIERS    createProject    projectJPCIDgreyout
    Wait Until Element Is Visible    ${JPC_ID_disabled}    timeout=5s
    Click Element By Locator    dashboard    cancelEditProject

Get Template List
    [Documentation]    Get all supported templates in "request a project".
    Click Element By Locator    createProject       templateDropdown
    Click Element By Locator    createProject    templateDropdown
    ${template_name}=    Get WebElements    //div[@data-component-id='nokia-react-components-dropdown-menu']//div[contains(@class, 'MenuItem__DefaultLabel')]
    @{template_list}=    Create List
    FOR    ${template_name}    IN    @{template_name}
        ${text}=    Get Text    ${template_name}
        Append To List    ${template_list}    ${text}
    END
    RETURN    @{template_list}    

Import New Project With Details
    [Documentation]    Automates the process of creating a project by filling out the required fields.
    [Arguments]    ${projectName}    ${visibility}    ${domain}    ${summary}    ${importFileName}
    Log To Console    "Import new project: ${projectName}"
    Input Field    importProject    projectNameInput    ${projectName}
    Select Dropdown Option    importProject    projectVisibility    ${visibility}
    Input Field    importProject    projectSummaryInput    ${summary}
    Check And Verify Checkbox    ${domain}
    Attach Robot File    tc_auto_file_name=${importFileName}
    Click Element By Locator    createTestCase    importButton
    Wait Until Page Contains    Project imported successfully    timeout=20s
    Wait Until Page Does Not Contain    Project imported successfully    timeout=20s
    Log to console    Project imported successfully

Select Template
    [Arguments]    ${template}
    ${dropdown}    GET IDENTIFIERS    createProjectPage    templateDropdown
    Wait Until Element Is Visible    ${dropdown}    timeout=${TIMEOUT}
    Select From List By Label    ${dropdown}    ${template}

Select Start Dates
    ${projectStartDate}    GET IDENTIFIERS    createProject    projectStartDate
    Wait Until Page Contains Element    ${projectStartDate}
    Click Element    ${projectStartDate}
    ${projectSelectCurrentDate}    GET IDENTIFIERS    createProject    projectSelectCurrentDate
    Wait Until Page Contains Element    ${projectSelectCurrentDate}
    Click Element    ${projectSelectCurrentDate}

    ${projectDateClose}    GET IDENTIFIERS    createProject    projectDateClose
    Wait Until Page Contains Element    ${projectDateClose}
    Click Element    ${projectDateClose}  

Select End Dates
    ${projectEndDate}    GET IDENTIFIERS    createProject    projectEndDate
    Wait Until Page Contains Element    ${projectEndDate}
    Click Element    ${projectEndDate}
    ${projectSelectNextMonth}    GET IDENTIFIERS    createProject    projectSelectNextMonth
    Wait Until Page Contains Element    ${projectSelectNextMonth}
    Click Element    ${projectSelectNextMonth}
    ${projectSelectEndDate}    GET IDENTIFIERS    createProject    projectSelectEndDate
    Wait Until Page Contains Element    ${projectSelectEndDate}
    Click Element    ${projectSelectEndDate}

    ${projectDateClose}    GET IDENTIFIERS    createProject    projectDateClose
    Wait Until Page Contains Element    ${projectDateClose}
    Click Element    ${projectDateClose}

Edit Start Date To Next Month
    [Documentation]    Edit Start Date by selecting day 15 of next month (for Edit Project scenarios)
    ${projectStartDate}    GET IDENTIFIERS    createProject    projectStartDate
    Wait Until Element Is Visible    ${projectStartDate}    timeout=10s
    Click Element    ${projectStartDate}
    Sleep    0.5s

    # Click next month button to move to next month
    ${projectSelectNextMonth}    GET IDENTIFIERS    createProject    projectSelectNextMonth
    Wait Until Element Is Visible    ${projectSelectNextMonth}    timeout=10s
    Click Element    ${projectSelectNextMonth}
    Sleep    0.5s

    # Select day 15 of next month (using dynamic xpath to find available day)
    ${selectDay15}    Set Variable    xpath=//*[contains(@class, 'react-datepicker__day') and contains(@class, '--015') and not(contains(@class, '--outside-month'))]
    Wait Until Element Is Visible    ${selectDay15}    timeout=10s
    Click Element    ${selectDay15}
    Sleep    0.5s

    # Close date picker
    ${projectDateClose}    GET IDENTIFIERS    createProject    projectDateClose
    Wait Until Element Is Visible    ${projectDateClose}    timeout=10s
    Click Element    ${projectDateClose}

Edit End Date To Two Months Later
    [Documentation]    Edit End Date by selecting first day of two months later (for Edit Project scenarios)
    ${projectEndDate}    GET IDENTIFIERS    createProject    projectEndDate
    Wait Until Element Is Visible    ${projectEndDate}    timeout=10s
    Click Element    ${projectEndDate}
    Sleep    0.5s

    # Click next month button twice to move to two months later
    ${projectSelectNextMonth}    GET IDENTIFIERS    createProject    projectSelectNextMonth
    Wait Until Element Is Visible    ${projectSelectNextMonth}    timeout=10s
    Click Element    ${projectSelectNextMonth}
    Sleep    0.5s
    Click Element    ${projectSelectNextMonth}
    Sleep    0.5s

    # Select first available date (day 01 of that month)
    ${projectSelectEndDate}    GET IDENTIFIERS    createProject    projectSelectEndDate
    Wait Until Element Is Visible    ${projectSelectEndDate}    timeout=10s
    Click Element    ${projectSelectEndDate}
    Sleep    0.5s

    # Close date picker
    ${projectDateClose}    GET IDENTIFIERS    createProject    projectDateClose
    Wait Until Element Is Visible    ${projectDateClose}    timeout=10s
    Click Element    ${projectDateClose}

Edit Start Date With Custom Day And Month Offset
    [Documentation]    Edit Start Date with custom day and month offset (flexible date selection)
    [Arguments]    ${month_offset}=1    ${day}=15
    ${projectStartDate}    GET IDENTIFIERS    createProject    projectStartDate
    Wait Until Element Is Visible    ${projectStartDate}    timeout=10s
    Click Element    ${projectStartDate}
    Sleep    0.5s

    # Click next month button based on month_offset
    ${projectSelectNextMonth}    GET IDENTIFIERS    createProject    projectSelectNextMonth
    Wait Until Element Is Visible    ${projectSelectNextMonth}    timeout=10s
    FOR    ${i}    IN RANGE    ${month_offset}
        Click Element    ${projectSelectNextMonth}
        Sleep    0.3s
    END

    # Format day to 3 digits (e.g., 15 -> 015)
    ${day_formatted}    Evaluate    str(${day}).zfill(3)

    # Select specific day using dynamic xpath
    ${selectDay}    Set Variable    xpath=//*[contains(@class, 'react-datepicker__day') and contains(@class, '--${day_formatted}') and not(contains(@class, '--outside-month'))]
    Wait Until Element Is Visible    ${selectDay}    timeout=10s
    Click Element    ${selectDay}
    Sleep    0.5s

    # Close date picker
    ${projectDateClose}    GET IDENTIFIERS    createProject    projectDateClose
    Wait Until Element Is Visible    ${projectDateClose}    timeout=10s
    Click Element    ${projectDateClose}

Edit End Date With Custom Day And Month Offset
    [Documentation]    Edit End Date with custom day and month offset (flexible date selection)
    [Arguments]    ${month_offset}=2    ${day}=1
    ${projectEndDate}    GET IDENTIFIERS    createProject    projectEndDate
    Wait Until Element Is Visible    ${projectEndDate}    timeout=10s
    Click Element    ${projectEndDate}
    Sleep    0.5s

    # Click next month button based on month_offset
    ${projectSelectNextMonth}    GET IDENTIFIERS    createProject    projectSelectNextMonth
    Wait Until Element Is Visible    ${projectSelectNextMonth}    timeout=10s
    FOR    ${i}    IN RANGE    ${month_offset}
        Click Element    ${projectSelectNextMonth}
        Sleep    0.3s
    END

    # Format day to 3 digits (e.g., 1 -> 001, 15 -> 015)
    ${day_formatted}    Evaluate    str(${day}).zfill(3)

    # Select specific day using dynamic xpath
    ${selectDay}    Set Variable    xpath=//*[contains(@class, 'react-datepicker__day') and contains(@class, '--${day_formatted}') and not(contains(@class, '--outside-month'))]
    Wait Until Element Is Visible    ${selectDay}    timeout=10s
    Click Element    ${selectDay}
    Sleep    0.5s

    # Close date picker
    ${projectDateClose}    GET IDENTIFIERS    createProject    projectDateClose
    Wait Until Element Is Visible    ${projectDateClose}    timeout=10s
    Click Element    ${projectDateClose}

Update Project Status
    [Documentation]    Updates the project status by selecting the appropriate option from the dropdown.
    [Arguments]    ${project}    ${status}

    HomePageFunctions-Search-For-A-Project    ${project}
    ${row_id} =    Get Element Attribute     //div[@role="row" and .//div[text()="${project}"]]    row-index
    ProjectFucntions-Press-Project-Card-Options    ${row_id}
    Click Element By Locator    homePage    changeStatusButton
    Click Element By Locator    homePage    currentStatusDropdown

    IF    '${status}' == 'Active'
        ${status_index}    Set Variable    0
    ELSE IF    '${status}' == 'Inactive'
        ${status_index}    Set Variable    1
    ELSE IF    '${status}' == 'Blocked'
        ${status_index}    Set Variable    2
    ELSE
        ${status_index}    Fail    Invalid status: ${status}
    END
#    Sleep    2s    # Wait briefly to ensure the selection registers
    Select Dropdown Option By Index    ${status_index}

#    Sleep    2s    # Wait briefly to ensure the selection registers
    Click Element By Locator    homePage    saveChangeStatus
    Wait Until Page Contains    Project status updated successfully    timeout=15s
    Wait Until Page Does Not Contain    Project status updated successfully    timeout=15s

Get Element Background Colour
    [Documentation]    Retrieves the background colour of a given element by its ID.
    [Arguments]    ${element_id}
    Sleep    5s
    ${updated_element_id}    Catenate    ${element_id}
    # Construct the JavaScript code to fetch the background colour
    ${js_code}    Set Variable
    ...    return document.defaultView.getComputedStyle(document.getElementById("${updated_element_id}"), null)['background']

    # Execute the JavaScript and store the resulting colour
    ${colour}    Execute JavaScript    ${js_code}

    # Log the colour for debugging purposes
    Log    Retrieved colour: ${colour}

    # Return the retrieved colour
    RETURN    ${colour}

Get Project State Color
    [Documentation]    Get the project state colour, Active is green, Inactive is yellow, Blocked is red
    [Arguments]    ${project}
    ${color}    Execute Javascript    return window.getComputedStyle(document.querySelector('svg.KpiStatusFault__NSPSvgIcon-sc-1xlgodq-0'), null).getPropertyValue('fill');
    log    The project state color is: ${color}
    RETURN    ${color}

Add New User to Project
    [Documentation]    Add new user and its role to an existing project. 
    [Arguments]    ${user_name}    ${user_email}    ${user_role}
    Click Element By Locator    dashboard    editUsers
    Input Field    usersPage    searchUser    ${user_name}

    Select Dropdown Option    usersPage    userRoleDropdown    ${user_role}
    # click the + button to add the user
    Click Element By Locator    usersPage    addUserRole
    Click Element By Locator    usersPage    saveButton
    Wait Until Page Contains   Update users in project successfully    timeout=20s
    Wait Until Page Does Not Contain    Update users in project successfully    timeout=20s
    Log To Console    User ${user_name} added as ${user_role} successfully

Remove User From Project
    [Documentation]    Remove user from an existing project. 
    [Arguments]    ${user_name}
    Click Element By Locator    dashboard    editUsers
    Input Field    usersPage    searchUser    ${user_name}

    Click Element By Locator    usersPage    removeUserRole
    Click Element By Locator    usersPage    saveButton
    Wait Until Page Contains   Update users in project successfully    timeout=20s
    Wait Until Page Does Not Contain    Update users in project successfully    timeout=20s
    Log To Console    User ${user_name} removed successfully

Verify User Role In Edit Users
    [Documentation]    Verify user role for an existing project
    [Arguments]    ${user_name}    ${userRole}
    Click Element By Locator    dashboard    editUsers
    Input Field    usersPage    searchUser    ${user_name}
    Page Should Contain    ${userRole}

    Click Element By Locator    usersPage    closeButton
    Log To Report    User Role is verified.

Verify User Ownership
    [Documentation]    Verify user ownership for an existing project. 
    Click Element By Locator    dashboard    editUsers
    ${transOwnerBtn}    GET IDENTIFIERS    usersPage    transOwnerBtn

    Wait Until Element Is Visible    ${transOwnerBtn}    timeout=15s
    Wait Until Element Is Enabled    ${transOwnerBtn}    timeout=15s
    Click Element By Locator    usersPage    closeButton
    Log To Report    User Ownership is verified.

Transfer Ownership To User
    [Documentation]    Transfer ownership to new user, and select new role for current owner. 
    [Arguments]    ${new_user_name}    ${new_role_current_user}
    Click Element By Locator    dashboard    editUsers

    # Select new owner:
    Click Element By Locator    usersPage    transOwnerBtn
    Wait Until Page Contains    Please select a user to transfer ownership.    timeout=10s
    Update Field    usersPage       searchUser    ${new_user_name}
    Click Element By Locator    usersPage    setAsUserBtn
    Wait Until Page Contains    Confirm Transfer Ownership    timeout=10s

    # Select new role for current owner:
    ${new_role}    Set Variable    xpath=//input[@name="new_owner_role" and @value="${new_role_current_user}"]
    Wait Until Element Is Enabled    ${new_role}    timeout=10s
    Wait Until Element Is Visible    ${new_role}    timeout=10s
    Click Element    ${new_role}
    Click Element By Locator    usersPage    okButton
    Wait Until Page Contains   Transfer ownership successfully
    Wait Until Page Does Not Contain    Transfer ownership successfully

Check Project Request Received
    [Arguments]    ${project}
    Click Element By Locator    myProjectsPage    projectRequestsButton
    Sleep    2s
    Input Field    projectRequrest    projectFilter    ${project}
    Sleep    3s

    Run Keyword And Continue On Failure    Page Should Contain    ${project}
    ${approveButton}    GET IDENTIFIERS    projectRequrest    approveButton
    Wait Until Element Is Visible    ${approveButton}    timeout=10s
    Wait Until Element Is Enabled    ${approveButton}    timeout=10s
    Click Element By Locator    projectRequrest    closeButton
    Log To Console    Project Request ${project} Received Successfully
    Log To Report    Project Request ${project} Received Successfully  

Approve Project Request
    [Arguments]    ${project}
    Click Element By Locator    myProjectsPage    projectRequestsButton
    Sleep    1s
    Input Field    projectRequrest    projectFilter    ${project}
    Sleep    1s
    Click Element By Locator    projectRequrest    approveButton
    Click Element By Locator    projectRequrest    confirmButton
    Click Element By Locator    projectRequrest    closeButton

Check Project Request Approved
    [Documentation]    Check project requests have been approved.
    [Arguments]    ${project}
    Click Element By Locator    myProjectsPage    projectRequestsButton
    Sleep    2s
    Click Element By Locator    projectRequrest    filterApproved
    Sleep    2s
    Input Field    projectRequrest    projectFilter    ${project}
    Sleep    2s
    Run Keyword And Continue On Failure    Wait Until Page Contains    ${project}    timeout=10s
    Click Element By Locator    projectRequrest    closeButton
    Log To Console    Approve Project Request ${project} Successfully
    # Log To Report    Approve Project Request ${project} Successfully

Reject Project Request
    [Arguments]    ${project}
    Click Element By Locator    myProjectsPage    projectRequestsButton
    Sleep    1s
    Input Field    projectRequrest    projectFilter    ${project}
    Sleep    1s
    Click Element By Locator    projectRequrest    rejectButton
    Click Element By Locator    projectRequrest    confirmButton
    Input Field    projectRequrest    rejectReason    Reject project request
    Click Element By Locator    projectRequrest    saveButton
    Click Element By Locator    projectRequrest    closeButton

Check Project Request Rejected
    [Documentation]    Check project requests have been rejected.
    [Arguments]    ${project}
    Click Element By Locator    myProjectsPage    myProjectRequestsButton
    Sleep    1s
    Click Element By Locator    projectRequrest    filterRejected
    Sleep    1s
    Input Field    projectRequrest    projectFilter    ${project}
    Sleep    3s
    Run Keyword And Continue On Failure    Page Should Contain    ${project}
    Click Element By Locator    projectRequrest    closeButton
    Log To Console    Project Request ${project} was Rejected

Edit Project Name 
    [Documentation]    Edits the project name of an existing project.
    [Arguments]    ${projectName}
    Click Element By Locator    dashboard    editProject
    Wait Until Element Is Visible
    ...    xpath=//div[@data-component-id="nokia-react-components-dialogcontent"]
    ...    timeout=30s
    Update Field    createProject    projectNameInput    ${projectName}
    Click Create Button    createProject    projectNextButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=10s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=10s
    Click Button    ${duplicateRDPAlert}
    Wait Until Page Contains    Project updated successfully    timeout=20s
    Wait Until Page Does Not Contain    Project updated successfully    timeout=20s
    Log To Console    Project Has been Updated

Edit Project With Domain And Tag
    [Documentation]    Edits the details of an existing project.
    [Arguments]    ${domain}    ${tag}
    Click Element By Locator    dashboard    editProject
    Wait Until Element Is Visible
    ...    xpath=//div[@data-component-id="nokia-react-components-dialogcontent"]
    ...    timeout=30s
    Sleep    2s
    Wait Until Page Contains    Domain    timeout=10s
    Check And Verify Checkbox    ${domain}
    Update Tags    ${tag}
    Click Create Button    createProject    projectNextButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=10s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=10s
    Click Button    ${duplicateRDPAlert}
    Wait Until Page Contains    Project updated successfully    timeout=20s
    Wait Until Page Does Not Contain    Project updated successfully    timeout=20s
    Log To Console    Project Has been Updated

Edit Project With Tag Creation
    [Documentation]    Edits the details of an existing project.
    [Arguments]    ${tag}
    Click Element By Locator    dashboard    editProject
    Wait Until Element Is Visible
    ...    xpath=//div[@data-component-id="nokia-react-components-dialogcontent"]
    ...    timeout=30s
    Sleep    2s
    
    # Create tags and choose the newly creation tag.
    Create Tags    ${tag}
    Wait Until Page Contains    Tag Created Successfully    timeout=20s
    Wait Until Page Does Not Contain    Tag Created Successfully    timeout=20s
    Update Tags    ${tag}

    Click Create Button    createProject    projectNextButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=20s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=20s
    Click Button    ${duplicateRDPAlert}
    Wait Until Page Contains    Project updated successfully    timeout=20s
    Wait Until Page Does Not Contain    Project updated successfully    timeout=20s
    Log To Console    Project has been updated

Update Tags
    [Documentation]    Update tags in an existing project.
    [Arguments]    ${tag}
    # Ensure dropdown is visible and click it (click two times)
    Click Element By Locator    createProject    projectTags
    # Click Element By Locator    createProject    projectTags

    Update Field    createProject    projectTagsInput    ${tag}
    ${tagElement}    Get WebElement    xpath=//*[normalize-space(text())='${tag}']
    Wait Until Element Is Visible    ${tagElement}    timeout=10s
    Wait Until Element Is Enabled    ${tagElement}    timeout=10s
    Click Element    ${tagElement}
    Page Should Contain    ${tag}

Create Tags
    [Documentation]    Create new tags in an existing project.
    [Arguments]    ${tag}
    Click Element By Locator    createProject    addTag
    Input Field    createProject    tagName    ${tag}
    Click Element By Locator    createProject    tagSaveBtn

Verify Tag Already Exist Error
    [Documentation]    Verify Tag Already Exist Error and cancel project editing.
    Wait Until Page Contains    Tag already existed    timeout=10s
    Click Element By Locator    createProject    tagErrOKBtn
    Click Element By Locator    createProject    tagCancelBtn
    Click Element By Locator    dashboard    cancelEditProject

Archive Project
    [Documentation]    Archive project from My Projects homepage
    [Arguments]    ${project}

    HomePageFunctions-Search-For-A-Project    ${project}
    # Click Element By Locator    homePage    editProjectManuButton
    # ProjectFucntions-Press-Project-Card-Options    ${project}
    ${row_id} =    Get Element Attribute     //div[@role="row" and .//div[text()="${project}"]]    row-index
    ProjectFucntions-Press-Project-Card-Options    ${row_id}
    Click Element By Locator    homePage    archiveButton
    Wait Until Page Contains    Archived project successfully.    timeout=10s
    Wait Until Page Does Not Contain    Archived project successfully.    timeout=10s
    Log To Console    Project ${project} achived successfully

Check Archived Project
    [Documentation]    Check the project is achived
    [Arguments]    ${project}
    Click Element By Locator    navigationBar    archivedProjectsButton
    Sleep    2s
    Page Should Contain    ${project}
    Log To Report    Project ${project} is achived

Set Achived Project Active
    [Documentation]    Set archived project to Active
    [Arguments]    ${project}
    Click Element By Locator    navigationBar    archivedProjectsButton
    Sleep    2s
    Input Field    achivedProjectPage    projectFilter    ${project}
    Sleep    2s
    Click Element By Locator    achivedProjectPage    setActive
    Wait Until Page Contains    Project activated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Project activated successfully.    timeout=10s
    Log To Console    Project ${project} activated sussfully

Verify My Project Requests
    [Documentation]    Check that the requested project is shown in my project requests.
    [Arguments]    ${projectName}
    Click Element By Locator    myProjectsPage     myProjectRequestsButton
    Sleep    2s
    Input Field    projectRequrest    projectFilter    ${ProjectName}
    Sleep    2s
    Wait Until Page Contains    ${projectName}    timeout=20s
    Run Keyword And Continue On Failure    Page Should Contain    ${projectName}
    Click Element By Locator    projectRequrest    closeButton

Verify Project Request Is Exist
    [Arguments]    ${error_message}
    Wait Until Element Is Visible    xpath=//div[@data-component-id='nokia-react-components-dialogcontent-container' and contains(text(), '${error_message}')]    timeout=10s

    ${error_text}=    Get Text    xpath=//div[@data-component-id='nokia-react-components-dialogcontent-container' and contains(text(), '${error_message}')]
    Should Be Equal As Strings    ${error_text}    Project request already existed by name    msg=Error message does not match.

Verify Modal Alert Message
    [Documentation]    Verify the project requests cannot be submitted due to expected alert message.
    [Arguments]    ${expected_message}
    ${ModalAlertMessage}    GET IDENTIFIERS    createProject    ModalAlertMessage
    ${actual_message}=    Get Text    ${ModalAlertMessage}
    Should Contain    ${actual_message}    ${expected_message}

Close Alert Modal
    [Documentation]    Close alert message for project requests.
    Click Element By Locator    createProject    CloseAlertModal
    ${Modalalertwarn}    GET IDENTIFIERS    createProject    Modalalertwarn
    Wait Until Element Is Not Visible    ${Modalalertwarn}     timeout=3s

Upload Attachments 
    [Documentation]    Attach a attachment to the file uploader.
    [Arguments]    ${attachment_file_name}    ${sub_directory}=Resources/Project Attachments
    ${path}    Set Variable    ${EXECDIR}${/}${sub_directory}
    ${import_file_path}    Set Variable    ${path}${/}${attachment_file_name}
    OperatingSystem.File Should Exist    ${import_file_path}
    # Get the full path of the attachment to upload
    Log    File path: ${import_file_path}
    # Upload the robot file
    ${uploadFile}    GET IDENTIFIERS    createTestCase    uploadFile
    Upload File    locator_type=xpath    locator_value=${uploadFile}    file_path=${import_file_path}
    Sleep    1s
    ${success_message_xpath}    Set Variable    //label[contains(text(), ${attachment_file_name})]
    Wait Until Element Is Visible    xpath=${success_message_xpath}    30s
    Log    robot file added!

Upload Attachment On Project
    [Documentation]    Edit project and upload attachments.
    [Arguments]    ${file_extensions_1}    ${file_extensions_2}    ${file_extensions_3}    
    ...    ${file_extensions_4}    ${file_extensions_5}    ${file_extensions_6}    
    ...    ${file_extensions_7}    ${file_extensions_8}    ${file_extensions_9}    
    ...    ${file_extensions_10}    ${file_extensions_11}    ${file_extensions_12}    
    ...    ${file_extensions_13}    ${file_extensions_14}    ${file_extensions_15}    
    ...    ${file_extensions_16}    ${file_extensions_17}    ${file_extensions_18}    ${file_extensions_19}
    sleep    5s
    Select And Click Tab By Name    ${dashboard_tab_name}    
    Click Element By Locator    dashboard    editProject
    sleep    5s
    ${uploadFile}    GET IDENTIFIERS    createProject    ProjectFileButton
    Scroll Element Into View    ${uploadFile}
    Upload Attachments    ${file_extensions_1}
    Upload Attachments    ${file_extensions_2}
    Upload Attachments    ${file_extensions_3}
    Upload Attachments    ${file_extensions_4}
    Upload Attachments    ${file_extensions_5}
    Upload Attachments    ${file_extensions_6}
    Upload Attachments    ${file_extensions_7}
    Upload Attachments    ${file_extensions_8}
    Upload Attachments    ${file_extensions_9}
    Upload Attachments    ${file_extensions_10}
    Upload Attachments    ${file_extensions_11}
    Upload Attachments    ${file_extensions_12}
    Upload Attachments    ${file_extensions_13}
    Upload Attachments    ${file_extensions_14}
    Upload Attachments    ${file_extensions_15}
    Upload Attachments    ${file_extensions_16}
    Upload Attachments    ${file_extensions_17}
    Upload Attachments    ${file_extensions_18}
    Upload Attachments    ${file_extensions_19}
    Scroll Element Into View    ${uploadFile}
    Click Element    ${uploadFile}
    Click Element By Locator    createProject    EditProjectCreateButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=10s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=10s
    Click Button    ${duplicateRDPAlert}
    Wait Until Page Contains    Project updated successfully    timeout=20s
    Wait Until Page Does Not Contain    Project updated successfully    timeout=20s

Verify The Only User And The Owner Of The Project
    [Documentation]    Verify the only user and the owner of the project.
    [Arguments]    ${user} 
    # Verify there is exactly one user entry
    ${user_count_identifier}    GET IDENTIFIERS    createProject    userCount
    ${user_count}    Get Element Count    ${user_count_identifier}
    Should Be Equal As Numbers    ${user_count}    1    msg=There should be only one user displayed
    
    # Verify the user is "${user}"
    ${ownerRole}    GET IDENTIFIERS    createProject    ownerRole
    Element Should Be Visible    ${ownerRole}    msg="${user}" does NOT have the Owner role

Edit Project Summary  
    [Documentation]    Edits the project summary of an project.
    [Arguments]    ${text}
    Click Element By Locator    dashboard    editProject
    ${projectsummary}    GET IDENTIFIERS    createProject   projectSummary
    Wait Until Element Is Visible    ${projectsummary}    timeout=5s
    Click Element    ${projectsummary}
    # Clear existing content by selecting all and deleting
    Press Keys    None    CTRL+a
    Press Keys    None    DELETE
    Input Text    ${projectsummary}    ${text}
    Click Create Button    createProject    projectNextButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=10s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=10s
    Click Button    ${duplicateRDPAlert}
    ${editProjectButton}    GET IDENTIFIERS    dashboard    editProject
    Wait Until Page Contains Element    ${editProjectButton}    timeout=15s
    Log To Console    Project Has been Updated

Leave Project
    [Documentation]    Leave an project.
    HomePageFunctions-Search-And-Open-Project    ${pj_name}
    ${leaveProject}    GET IDENTIFIERS    createProject    leaveProjectBtn
    Wait Until Element Is Visible    ${leaveProject}    timeout=10s
    Click Element    ${leaveProject}

    ${leaveProjectConfirm}    GET IDENTIFIERS    createProject    leaveProjectConfirmBtn
    Wait Until Element Is Visible    ${leaveProjectConfirm}    timeout=10s
    Click Element    ${leaveProjectConfirm}

Upload Bulk Images
    [Arguments]    ${file_pattern}=*.png  
    
    ${folder_path}=    Set Variable    ${EXECDIR}${/}Resources${/}Images_TestBench  
    @{file_list}=    OperatingSystem.List Files In Directory    ${folder_path}    ${file_pattern}  
     
    ${file_input}=    Set Variable    //input[@type='file']
    FOR    ${file}    IN    @{file_list}  
        ${full_path}=    Join Path    ${folder_path}    ${file} 
        Upload File    locator_type=xpath    locator_value=${file_input}    file_path=${full_path}
        Sleep    0.5s  
    END  

    FOR    ${file}    IN    @{file_list}  
        Wait Until Page Contains Element    //*[contains(text(),'${file}')]  
    END  

Select Start Date To Next Month
    [Documentation]    Edit Start Date by selecting day 15 of next month
    Click Element By Locator    createProject    projectStartDate
    Sleep    0.5s

    # Click next month button to move to next month
    Click Element By Locator    createProject    projectSelectNextMonth
    Sleep    0.5s

    # Select day 15 of next month (using dynamic xpath to find available day)
    ${selectDay15}    Set Variable    xpath=//*[contains(@class, 'react-datepicker__day') and contains(@class, '--015') and not(contains(@class, '--outside-month'))]
    Wait Until Element Is Visible    ${selectDay15}    timeout=10s
    Click Element    ${selectDay15}
    Sleep    0.5s

    # Close date picker
    Click Element By Locator    createProject    projectDateClose

Select End Date To Two Months Later
    [Documentation]    Edit End Date by selecting first day of two months later
    Click Element By Locator    createProject    projectEndDate
    Sleep    0.5s

    # Click next month button twice to move to two months later
    Click Element By Locator    createProject    projectSelectNextMonth
    Sleep    0.5s
    Click Element By Locator    createProject    projectSelectNextMonth
    Sleep    0.5s

    # Select first available date (day 01 of that month)
    Click Element By Locator    createProject    projectSelectEndDate
    Sleep    0.5s

    # Close date picker
    Click Element By Locator    createProject    projectDateClose

Edit Project Multiple Fields
    [Documentation]    Edit project name, summary, domain, tags, start/end dates, and state in one dialog
    [Arguments]    ${project_name}    ${summary}    ${domain}    ${tag}    ${state}    ${file_name}
    # Open edit project dialog
    Click Element By Locator    dashboard    editProject
    Wait Until Element Is Visible
    ...    xpath=//div[@data-component-id="nokia-react-components-dialogcontent"]
    ...    timeout=30s
    Sleep    2s

    #Edit name
    Update Field    createProject    projectNameInput    ${projectName}

    #Edit summary
    ${projectsummary}    GET IDENTIFIERS    createProject   projectSummary
    Wait Until Element Is Visible    ${projectsummary}    timeout=5s
    Click Element    ${projectsummary}
    # Clear existing content by selecting all and deleting
    Press Keys    None    CTRL+a
    Press Keys    None    DELETE
    Input Text    ${projectsummary}    ${summary}

    #Edit domain
    Check And Verify Checkbox    ${domain}
    Sleep    5s
    Update Tags    ${tag}

    # Edit start and end dates
    Select Start Date To Next Month
    Sleep    1s
    Select End Date To Two Months Later
    Sleep    1s

    # Change project state
    Select Dropdown Option    createProject    projectState    ${state}
    Sleep    1s

    #upload attachment
    ${uploadFile}    GET IDENTIFIERS    createProject    ProjectFileButton
    Scroll Element Into View    ${uploadFile}
    Upload Attachments    ${file_name}
    Click Element    ${uploadFile}

    # Save all changes
    Click Create Button    createProject    projectNextButton
    ${duplicateRDPDialog}    GET IDENTIFIERS    createProject    duplicateRDPDialog
    Wait Until Page Contains Element    ${duplicateRDPDialog}    timeout=10s
    ${duplicateRDPAlert}    GET IDENTIFIERS    createProject    duplicateRDPAlert
    Wait Until Page Contains Element    ${duplicateRDPAlert}    timeout=10s
    Click Button    ${duplicateRDPAlert}
    ${editProjectButton}    GET IDENTIFIERS    dashboard    editProject
    Wait Until Page Contains Element    ${editProjectButton}    timeout=15s
    Log To Console    Project Has been Updated