*** Settings ***
Library         SeleniumLibrary
Library         DateTime
Library         OperatingSystem
Library         ../Common/functions.py
Resource        ../Common/Common.robot
Resource        CreateTestPlan.robot
Resource        ../Pages/CreateProjectPage.robot

*** Variables ***
${env_variable}    {"NTA_LICENSE": "${env_license}"}

*** Keywords ***
Open And Create Test Session
    [Arguments]    
    ...    ${test_session_name}    
    ...    ${tp_session_name}    
    ...    ${ts_type}    
    ...    ${ts_reason}    
    ...    ${ts_purpose}    
    ...    ${ts_rdp_id}=${None}    
    ...    ${input_ts_rdp_id}=${None}
    ...    ${ts_var}=${None}

    ${testSessionSelectAllTestCases}    GET IDENTIFIERS    createTestSession    testSessionSelectAllTestCases

    Click Element By Locator    createTestSession    createSessionButton
    Select Dropdown Option    createTestSession    testSessionPlanlist    ${tp_session_name}
    Input Field    createTestSession    testSessionNameInput    ${test_session_name}
    
    Select Dropdown Option    createTestSession    testSessionType    ${ts_type}
    Select Dropdown Option    createTestSession    testSessionReason    ${ts_reason}
    Select Dropdown Option    createTestSession    testSessionPurpose    ${ts_purpose}

    IF    '${ts_rdp_id}' != 'None'
        Click Element By Locator    createTestSession    sessionRdpID
        Select Dropdown Option    createTestSession    sessionRdpID    ${ts_rdp_id}
        Wait Until Page Contains    ${ts_rdp_id}    timeout=5s
    END

    IF    '${input_ts_rdp_id}' != 'None'
        Input Field    createTestSession    sessionRdpIDinput    ${input_ts_rdp_id}
        Click Element By Locator    createTestSession    sessionRdpIDRefresh
        Wait Until Page Contains    ${input_ts_rdp_id}    timeout=5s
    END

    IF    '${ts_var}' != 'None'
        Input Field    createTestSession    testSessionVar    ${ts_var}
        Click Element    xpath=(//div[@role='option'])[1]
    END

    Wait Until Page Contains Element    ${testSessionSelectAllTestCases}    timeout=30s
    Click Element    ${testSessionSelectAllTestCases}
    sleep    2s
    Click Test Session Add Button
    Wait Until Page Contains    ${test_session_name}    timeout=30s
    Log To Console    Test Session ${test_session_name} Added Successfully

Create Test Session With Test Set
    [Arguments]
    ...    ${test_session_name}
    ...    ${tp_session_name}
    ...    ${ts_type}
    ...    ${ts_reason}
    ...    ${ts_purpose}
    ...    ${ts_testset}
    ...    ${ts_rdp_id}=${None}
    ...    ${input_ts_rdp_id}=${None}
    ...    ${ts_var}=${None}
    Click Element By Locator    createTestSession    createSessionButton
    Select Dropdown Option    createTestSession    testSessionPlanlist    ${tp_session_name}
    Input Field    createTestSession    testSessionNameInput    ${test_session_name}
    
    Select Dropdown Option    createTestSession    testSessionType    ${ts_type}
    Select Dropdown Option    createTestSession    testSessionReason    ${ts_reason}
    Select Dropdown Option    createTestSession    testSessionPurpose    ${ts_purpose}

    IF    '${ts_rdp_id}' != 'None'
        Click Element By Locator    createTestSession    sessionRdpID
        Select Dropdown Option    createTestSession    sessionRdpID    ${ts_rdp_id}
        Wait Until Page Contains    ${ts_rdp_id}    timeout=5s
    END

    IF    '${input_ts_rdp_id}' != 'None'
        Input Field    createTestSession    sessionRdpIDinput    ${input_ts_rdp_id}
        Click Element By Locator    createTestSession    sessionRdpIDRefresh
        Wait Until Page Contains    ${input_ts_rdp_id}    timeout=5s
    END

    IF    '${ts_var}' != 'None'
        Input Field    createTestSession    testSessionVar    ${ts_var}
        Click Element    xpath=(//div[@role='option'])[1]
    END
    Click Element By Locator    createTestSession    testSessionTestSet
    Click Element Until Enabled    xpath=//span[text()='${ts_testset}']/ancestor::div[@class='pt-2 pb-1 col-12']
    Click Element Until Enabled    xpath=//input[@id='${ts_testset}']
    Click Element By Locator    createTestSession    testSessionAddButton
    Wait Until Page Contains    Test session added successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test session added successfully.    timeout=10s
    Log To Console    Test Session ${test_session_name} Added Successfully

Open And Verify Test Session RDP ID Not Exist
    [Arguments]    
    ...    ${test_session_name}    
    ...    ${tp_session_name}    
    ...    ${input_ts_rdp_id}
    ...    ${err_msg}

    Click Element By Locator    createTestSession    createSessionButton
    Select Dropdown Option    createTestSession    testSessionPlanlist    ${tp_session_name}
    Input Field    createTestSession    testSessionNameInput    ${test_session_name}
    
    Input Field    createTestSession    sessionRdpIDinput    ${input_ts_rdp_id}
    Click Element By Locator    createTestSession    sessionRdpIDRefresh
    Wait Until Page Contains    ${err_msg}    timeout=60s
    
    Click Element By Locator    createTestSession    testSessionCloseButton

Open And Verify Test Session RDP ID Invalid
    [Arguments]    
    ...    ${test_session_name}    
    ...    ${tp_session_name}    
    ...    ${input_ts_rdp_id}
    ...    ${err_msg}

    Click Element By Locator    createTestSession    createSessionButton
    Select Dropdown Option    createTestSession    testSessionPlanlist    ${tp_session_name}
    Input Field    createTestSession    testSessionNameInput    ${test_session_name}
    
    Input Field    createTestSession    sessionRdpIDinput    ${input_ts_rdp_id}
    Click Element By Locator    createTestSession    sessionRdpIDRefresh
    Wait Until Page Contains    ${err_msg}    timeout=60s
    
    Click Element By Locator    createTestSession    alertOKButton
    Click Element By Locator    createTestSession    testSessionCloseButton

Open Remote Session View
    [Arguments]    ${var_map}=None
    Select And Click Tab By Name    ${te_tab_name}

    # Choose test session from dropdown option
    Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    # Click Element By Locator    createTestSession    viewTestSessionBtn

    ${listRemoteExecution}    GET IDENTIFIERS    remoteExecution    listRemoteExecution
    Wait Until Page Contains Element    ${listRemoteExecution}    timeout=30s
    # Click list Remote test session
    ${listRemoteExecution}    GET IDENTIFIERS    remoteExecution    listRemoteExecution
    Wait Until Page Contains Element    ${listRemoteExecution}
    Click Element    ${listRemoteExecution}
    Sleep    3s

Open Remote Session
    [Arguments]    ${test_session_name}    ${var_map}=None
    Select And Click Tab By Name    ${te_tab_name}

    # Choose test session from dropdown option
    Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    # Click Element By Locator    createTestSession    viewTestSessionBtn

    Click Element By Locator    remoteExecution    listRemoteExecution
    Click Element By Locator    remoteExecution    createRemoteExecution


Create Remote Session
    [Arguments]    ${remote_session_name}    ${execute_env_option}    ${env_license}    ${execute_env_mode}=Sequential    ${execute_env_order}=Manifest

    # Add remote session name
    Input Field    remoteExecution    remoteSessionNameInput    ${remote_session_name}

    # Select execution env from drop down
    Select Dropdown Option    remoteExecution    testSessionEnv    ${execute_env_option}
    Sleep    1s
    
    # Select execution environment mode
    Select Dropdown Option    remoteExecution    executeEnvModeDropdown    ${execute_env_mode}
    Sleep    1s

    # Select execution environment order
    Select Dropdown Option    remoteExecution    executeEnvOrderDropdown    ${execute_env_order}
    Sleep    1s
    
    # Add license
    Click Element    xpath=//button[@id="editEnvVarsButton"]
    Wait Until Element Is Visible    xpath=//div[@class="env-vars-input-wrapper"]//textarea[@placeholder="Enter value"]
    Input Text    xpath=//div[@class="env-vars-input-wrapper"]//textarea[@placeholder="Enter value"]    ${env_license}
    Click Element    xpath=//button[@id="saveEnvVarsDialog"]

    Sleep    3s

    Click Test Session Add Button    remoteExecution    saveRemoteButton
    Sleep    2s
    # Verify creation is completed.
    Wait Until Page Contains    Remote execution created successfully    timeout=30s
    Wait Until Page Does Not Contain    Remote execution created successfully    timeout=30s
    ${cancelRemoteButton}    GET IDENTIFIERS    remoteExecution    cancelRemoteButton
    ${status}    Run Keyword And Return Status    Page Should Not Contain Element    ${cancelRemoteButton}
    IF    not ${status}
        Click Element    ${cancelRemoteButton}
    END
    
Select Test Plan From Dropdown
    [Documentation]    Select a test plan from the dropdown list.
    [Arguments]    ${test_plan_name}
    # Click Element    //div[@data-component-id='nokia-react-components-dropdown']//div[1]
    # Click Element    //div[normalize-space(text())='Sample Test Plan']
    Select Dropdown Option    createTestSession    selectTestPlan    ${test_plan_name}    

Handle Dev Or QA Environment
    ${testSessionType}    GET IDENTIFIERS    createTestSession    testSessionType
    Wait Until Page Contains Element    ${testSessionType}
    Click Element    ${testSessionType}
    Sleep    2s
    ${testSessionTypeSelect1}    GET IDENTIFIERS    createTestSession    testSessionTypeSelect1
    Wait Until Page Contains Element    ${testSessionTypeSelect1}
    Click Element    ${testSessionTypeSelect1}

    ${testSessionReason}    GET IDENTIFIERS    createTestSession    testSessionReason
    Wait Until Page Contains Element    ${testSessionReason}
    Click Element    ${testSessionReason}
    Sleep    2s
    ${testSessionReasonSelect1}    GET IDENTIFIERS    createTestSession    testSessionReasonSelect1
    Wait Until Page Contains Element    ${testSessionReasonSelect1}
    Click Element    ${testSessionReasonSelect1}

    ${testSessionPurpose}    GET IDENTIFIERS    createTestSession    testSessionPurpose
    Wait Until Page Contains Element    ${testSessionPurpose}
    Click Element    ${testSessionPurpose}
    Sleep    2s
    ${testSessionPurposeSelect1}    GET IDENTIFIERS    createTestSession    testSessionPurposeSelect1
    Wait Until Page Contains Element    ${testSessionPurposeSelect1}
    Click Element    ${testSessionPurposeSelect1}

Handle Prod Environment
    ${testSessionPurpose}    GET IDENTIFIERS    createTestSession    testSessionPurpose
    Wait Until Page Contains Element    ${testSessionPurpose}
    Click Element    ${testSessionPurpose}
    Sleep    2s
    ${testSessionPurposeSelect1}    GET IDENTIFIERS    createTestSession    testSessionPurposeSelect1
    Wait Until Page Contains Element    ${testSessionPurposeSelect1}
    Click Element    ${testSessionPurposeSelect1}

Click Test Session Add Button
    [Arguments]    ${identifier}=createTestSession    ${locator}=testSessionAddButton    ${timeout}=30s
    ${element}    GET IDENTIFIERS    ${identifier}    ${locator}
    Wait Until Element Is Visible    ${element}    timeout=${timeout}
    Wait Until Element Is Enabled    ${element}    timeout=${timeout}
    Click Button    ${element}

Filter Test Session By Name
    [Arguments]    ${session_name}
    ${testSessionFilterInput}    GET IDENTIFIERS    createTestSession    testSessionFilterInput
    Wait Until Page Contains Element    ${testSessionFilterInput}    timeout=35s
    ${filter_field}    Get WebElement    ${testSessionFilterInput}
    Input Text    ${filter_field}    ${session_name}

Verify Test Session Created
    [Arguments]    ${session_name}
#    Filter Test Session By Name    ${session_name}
    Sleep    5s
    ${result}    Run Keyword And Return Status
    ...    Page Should Contain Element
#    ...    xpath=//div[normalize-space(text())='${session_name}']
    ...    xpath=//span[normalize-space(text())='${session_name}']
    ...    timeout=5s
    IF    not ${result}
        Fail    Could not filter session name: ${session_name}
    END
    Log    Filtered session name found: ${session_name}

Filter Remote Session By Name
    [Arguments]    ${session_name}
    ${remoteSessionFilterInput}    GET IDENTIFIERS    remoteExecution    remoteSessionFilterInput
    Wait Until Page Contains Element    ${remoteSessionFilterInput}    timeout=35s
    ${filter_field}    Get WebElement    ${remoteSessionFilterInput}
    Input Text    ${filter_field}    ${session_name}

Verify Remote Session Created
    [Arguments]    ${session_name}
    Filter Remote Session By Name    ${session_name}
    ${result}    Run Keyword And Return Status
    ...    Page Should Contain Element
    ...    xpath=//span[normalize-space(text())='${session_name}']
    IF    not ${result}
        Fail    Could not filter session name: ${session_name}
    END
    Log    Filtered session name found: ${session_name}

Click More Button
    [Arguments]    ${retry_count}=4
    ${testSessionMoreButton}    GET IDENTIFIERS    createTestSession    testSessionMoreButton
    ${element_present}    Run Keyword And Return Status
    ...    Wait Until Element Is Visible
    ...    ${testSessionMoreButton}
    ...    timeout=40s
    Press Key    xpath=//body    TAB
    IF    ${element_present}    Click Element    ${testSessionMoreButton}
    IF    ${element_present} != 'False'
        Log    Failed to find or click the element
    END

Open And Edit Test Remote Session
    [Arguments]    ${updated_session_name}
    ${testSessionEditButton}    GET IDENTIFIERS    createTestSession    testSessionEditButton
    ${testSessionNameInput}    GET IDENTIFIERS    createTestSession    testSessionNameInput
    ${testSessionSaveButton}    GET IDENTIFIERS    createTestSession    testSessionSaveButton

    Click More Button

    Wait Until Element Is Enabled    ${testSessionEditButton}    timeout=20s
    Wait Until Element Is Visible    ${testSessionEditButton}    timeout=20s
    Click Element    ${testSessionEditButton}

    Wait Until Element Is Visible    ${testSessionNameInput}    timeout=20s
    Clear Element Text    ${testSessionNameInput}
    Input Field    createTestSession    testSessionNameInput    ${updated_session_name}
    Select Dropdown Option    createTestSession    testSessionPurpose    ${update_purpose}
    Click Test Session Add Button
    Sleep    4s

 Verify Test Session Updated
    [Arguments]    ${session_name}
    Filter Test Session By Name    ${session_name}
    ${result}    Run Keyword And Return Status
    ...    Page Should Contain Element
    ...    xpath=//div[normalize-space(text())='${session_name}']
    IF    not ${result}
        Fail    Could not filter session name: ${session_name}
    END
    Log    Filtered session name found: ${session_name}

Open And Delete Test Remote Session
    [Arguments]    ${updated_session_name}
    ${testSessionConfirmDelete}    GET IDENTIFIERS    createTestSession    testSessionConfirmDelete
    ${testSessionDeleteButton}    GET IDENTIFIERS    createTestSession    testSessionDeleteButton
    Sleep    4s
    Click More Button

    Wait Until Page Contains Element    ${testSessionDeleteButton}    timeout=40s
    Sleep    4s
    Click Element    ${testSessionDeleteButton}

    Wait Until Page Contains Element    ${testSessionConfirmDelete}    timeout=20s
    Click Element    ${testSessionConfirmDelete}
    Sleep    4s

 Verify Test Session Deleted
    [Arguments]    ${updated_session_name}
    Filter Test Session By Name    ${updated_session_name}
    ${result}    Run Keyword And Return Status
    ...    Page Should Not Contain Element
    ...    xpath=//div[contains(text(),'${updated_session_name}')]
    IF    ${result}
        Log    Remote session entry ${updated_session_name} was successfully deleted.
    END
    IF    '${result}' == 'False'
        Fail    Remote session entry ${updated_session_name} was NOT deleted.
    END
    Log    Filtered session name found: ${updated_session_name}

Create Test Run
    [Arguments]    ${test_session_name}    ${testRunName}=autorun1
    Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    # Click Element By Locator    createTestSession    viewTestSessionBtn
    Sleep    2s

    # Select "Execute Test Run" button
    Click Element By Locator    createTestResult    addRunButton
    Sleep    2s

    # Input test run name
    # Click Element By Locator    createTestResult    testRunNameInput
    # Update Field    createTestResult    testRunNameInput    ${testRunName}
    Input Field    createTestResult    testRunNameInput    ${testRunName}
    Sleep    2s

    # Confirm create run
    Click Element By Locator    createTestResult    confirmCreateRun
    Sleep    2s
    Wait Until Page Contains    Test run added successfully.    timeout=10s
    #Wait Until Page Does Not Contain    Test run added successfully.    timeout=10s
    #Log To Report    Test run added successfully.

Create Test Run Without Create Test Result
    [Arguments]    ${test_session_name}    ${testRunName}=autorun1
    Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    Click Element By Locator    createTestResult    addRunButton
    Input Field    createTestResult    testRunNameInput    ${testRunName}
    Click Element By Locator    createTestResult    confirmCreateRun

    Wait Until Page Contains    Test run added successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test run added successfully.    timeout=10s
    Log To Report    Test run added successfully.
    Click Element By Locator    createTestResult    backFromExecute

Extract Test Case IDs
    Wait Until Element Is Visible    xpath=//div[@data-rbd-draggable-id]    10s
    ${element_locator}    Set Variable    xpath=//div[@data-rbd-draggable-id]
    ${elements}    Get WebElements    ${element_locator}
    Log To Console    Elements: ${elements}
    ${TestCase_ids}    Create List
    FOR    ${element}    IN    @{elements}
        ${id}=    Get Element Attribute    ${element}    data-rbd-draggable-id
        Log To Console    Found ID: ${id}
        Append To List    ${TestCase_ids}    ${id}
        Sleep    2s
    END
    Log To Console    All IDs: ${TestCase_ids}
    RETURN    ${TestCase_ids}

Verify no Test Session Found
    Select And Click Tab By Name    ${te_tab_name}
    ${isexe_found}    Run Keyword And Return Status    Wait Until Page Contains     No Test Session    timeout=10s
    Sleep    2s
    IF    not ${isexe_found}    Fail    Test Session was still existed

Set Results For Test Cases Items Add Logs
    [Arguments]    ${result_mapping}    @{addLogs}    ${image}    ${file}
    ${first_item_processed}    Set Variable    False
    # ${TestCase_ids}    Extract Test Case IDs
    ${TestCase_ids}    Create List
    FOR    ${i}    IN RANGE    1    4
        # ${pj_prefix}   Set Variable    _PRO_2025-10-20_09-10-56-149475
        ${item}    Set Variable    ${pj_prefix}-${i}
        Append To List    ${TestCase_ids}    ${item}
    END
    Log To Console    ${TestCase_ids}

    FOR    ${TestCase_id}    IN    @{TestCase_ids}
        IF    not ${first_item_processed}
            # Wait Until Element Is Visible    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']    timeout=15
            Sleep    5
            Click Element    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']
            ${first_item_processed}    Set Variable    True
        END

        ${result}    Set Variable    ${result_mapping}[${TestCase_id}]
        Set Specific Result Add Logs    ${result}    @{addLogs}   image=${image}    file=${file} 
    END

Set Specific Result Add Logs
    [Arguments]    ${result}    @{addLogs}    ${image}    ${file}
    # Step 1: Select the random result from the dropdown
    Select Dropdown Option    createTestResult    testCaseResultDropdown    ${result}

    # Add logs for 'Text' 'Image' or 'File' (optional)
    FOR    ${LogsType}    IN    @{addLogs}
        IF    '${LogsType}' == 'Text'
            Click Element By Locator    createTestResult    addLogsTextBtn
            Input Field    createTestResult    addLogsTextContent    The log is automated generated/该日志为系统自动生成.
            Click Element By Locator    createTestResult    addLogsOKBtn
        END
        IF    '${LogsType}' == 'Image'
            Click Element By Locator    createTestResult    addLogsImageBtn
            Attach Robot File    ${image}
        END
        IF    '${LogsType}' == 'File'
            Click Element By Locator    createTestResult    addLogsFileBtn
            Attach Robot File    ${file}
        END
    END

    # Step 2: Click the execute button
    Click Element By Locator    createTestResult    executeResultButton
    Sleep    1

Set Results For Test Cases Items
    [Arguments]    ${result_mapping}    ${TestCase_ids}
    ${first_item_processed}    Set Variable    False
    # ${TestCase_ids}    Extract test case IDs
    FOR    ${TestCase_id}    IN    @{TestCase_ids}
        IF    not ${first_item_processed}
            # Wait Until Element Is Visible    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']    timeout=15
            Sleep    5s
            Click Element    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']
            ${first_item_processed}    Set Variable    True
        END

        ${result}    Set Variable    ${result_mapping}[${TestCase_id}]
        Set Specific Result   ${result}
        Sleep    3s
    END
    
    ${createSessionButton}    GET IDENTIFIERS    createTestSession    createSessionButton
    # ${returnTestSession}    GET IDENTIFIERS    createTestResult    returnTestSession
    ${isVisible}  Run Keyword And Return Status  Wait Until Element Is Enabled  ${createSessionButton}    timeout=5s
    IF    not ${isVisible}
        Click Element By Locator    createTestResult    returnTestSession
        Wait Until Element Is Enabled  ${createSessionButton}    timeout=5s   
    END
    
Set Specific Result
    [Arguments]    ${result}

    # Step 1: Open the test result dropdown
    Click Element By Locator    createTestResult    testCaseResultDropdown
    Sleep    2

    ${is_result_present}=    Run Keyword And Return Status    Wait Until Page Contains    PASS
    Run Keyword If    not ${is_result_present}    Click Result Button    

    # Step 2: Select the random result from the dropdown
    Click Element    xpath=//*[contains(text(), '${result}')]
    Sleep    2

    # Step 3: Click the execute button
    Click Element By Locator    createTestResult    executeResultButton
    Sleep    2

Click Result Button
    Click Element By Locator    createTestResult    testCaseResultDropdown
    Sleep    2

Create Test Result For Test Case In Test Run
    [Arguments]    ${test_session_name}    ${test_run_name}    ${test_case_name}    ${result}    ${defect_id}    ${notes}
    Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    Click Element By Locator    createTestResult    listRunsButton
    Click Element Until Enabled    xpath=//span[normalize-space(text())='${test_run_name}']
    Filter Test Case In Test Run    ${test_case_name}
    Set Test Result With Defect And Notes In Test Run    ${result}    ${defect_id}    ${notes}


Filter Test Case In Test Run
    [Arguments]    ${test_case_name}
    Input Field    createTestResult    filterTestCase    ${test_case_name}
    Click Element By Locator    createTestResult    filterTestCaseApplyBtn
    Click Element By Locator    createTestResult    executeTestCaseBtn

Set Test Result With Defect And Notes In Test Run
    [Arguments]    ${result}    ${defect_id}    ${notes}
    Select Dropdown Option    createTestResult    testCaseResultDropdown    ${result}

    Click Element By Locator    createTestResult    testResultDefectRefID
    Input Field    createTestResult    defectRefIDInput    ${defect_id}
    Click Element By Locator    createTestResult    testResultNotes
    Input Field    createTestResult    notesInput    ${notes}

    Click Element By Locator    createTestResult    executeResultButton
    Wait Until Page Contains    Test result created successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test result created successfully.    timeout=10s

Edit Test Session Type
    [Arguments]    ${testSessionType} 
    Click Element By Locator    createTestSession    testSessionMoreEdit
    Click Element By Locator    createTestSession    testSessionEditButton
    Select Dropdown Option    createTestSession    testSessionType    ${testSessionType}
    Click Test Session Add Button
    Wait Until Page Contains    Test session updated successfully    timeout=20s
    Wait Until Page Does Not Contain    Test session updated successfully    timeout=20s

Sync Manifest in Test Session
    Click Element By Locator    createTestSession    testSessionMoreEdit
    Click Element By Locator    createTestSession    testSessionEditButton
    # sync
    Click Element By Locator    createTestSession    testSessionSyncManifest

    Click Test Session Add Button
    Wait Until Page Contains    Test session updated successfully    timeout=20s
    Wait Until Page Does Not Contain    Test session updated successfully    timeout=20s

Set Results For Test Cases Items For Unsupport File
    [Arguments]    ${result_mapping}    @{addLogs}    ${image}    ${file}
    ${first_item_processed}    Set Variable    False
    # ${TestCase_ids}    Extract Test Case IDs
    ${TestCase_ids}    Create List
    FOR    ${i}    IN RANGE    1    4
        # ${pj_prefix}   Set Variable    _PRO_2025-10-20_09-10-56-149475
        ${item}    Set Variable    ${pj_prefix}-${i}
        Append To List    ${TestCase_ids}    ${item}
    END
    Log To Console    ${TestCase_ids}
    
    FOR    ${TestCase_id}    IN    @{TestCase_ids}
        IF    not ${first_item_processed}
            # Wait Until Element Is Visible    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']    timeout=15
            Sleep    5
            Click Element    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']
            ${first_item_processed}    Set Variable    True
            # Process the first TestCase_id
            ${result}    Set Variable    ${result_mapping}[${TestCase_id}]
            Set Specific Result For Unsupport File    ${result}    @{addLogs}   image=${image}    file=${file}
            Exit For Loop
        END
    END

Set Specific Result For Unsupport File
    [Arguments]    ${result}    @{addLogs}    ${image}    ${file}
    # Step 1: Select the random result from the dropdown
    Select Dropdown Option    createTestResult    testCaseResultDropdown    ${result}

    # Add logs for 'Text' 'Image' or 'File' (optional)
    FOR    ${LogsType}    IN    @{addLogs}
        IF    '${LogsType}' == 'Text'
            Click Element By Locator    createTestResult    addLogsTextBtn
            Input Field    createTestResult    addLogsTextContent    The log is automated generated.
            Click Element By Locator    createTestResult    addLogsOKBtn
        END
        IF    '${LogsType}' == 'Image'
            Click Element By Locator    createTestResult    addLogsImageBtn
            Attach Robot File    ${image}
        END
        IF    '${LogsType}' == 'File'
            Click Element By Locator    createTestResult    addLogsFileBtn
            Attach Invalid File    ${file}
        END
    END

    Click Element By Locator    createTestResult    executeResultButton
    Sleep    2

Set Results For Test Cases Items For Two Images
    [Arguments]    ${result_mapping}    @{addLogs}    ${image1}    ${image2}    ${file}
    ${first_item_processed}    Set Variable    False
    # ${TestCase_ids}    Extract Test Case IDs
    ${TestCase_ids}    Create List
    FOR    ${i}    IN RANGE    1    4
        # ${pj_prefix}   Set Variable    _PRO_2025-10-20_09-10-56-149475
        ${item}    Set Variable    ${pj_prefix}-${i}
        Append To List    ${TestCase_ids}    ${item}
    END
    Log To Console    ${TestCase_ids}
    
    FOR    ${TestCase_id}    IN    @{TestCase_ids}
        IF    not ${first_item_processed}
            # Wait Until Element Is Visible    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']    timeout=15
            Sleep    5
            Click Element    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']
            ${first_item_processed}    Set Variable    True
        END

        ${result}    Set Variable    ${result_mapping}[${TestCase_id}]
        Set Specific Result For Two Images    ${result}    @{addLogs}   image1=${image1}    image2=${image2}    file=${file} 
    END

Set Specific Result For Two Images
    [Arguments]    ${result}    @{addLogs}    ${image1}    ${image2}    ${file}
    # Step 1: Select the random result from the dropdown
    Select Dropdown Option    createTestResult    testCaseResultDropdown    ${result}

    # Add logs for 'Text' 'Image' or 'File' (optional)
    FOR    ${LogsType}    IN    @{addLogs}
        IF    '${LogsType}' == 'Text'
            Click Element By Locator    createTestResult    addLogsTextBtn
            Input Field    createTestResult    addLogsTextContent    The log is automated generated.
            Click Element By Locator    createTestResult    addLogsOKBtn
        END
        IF    '${LogsType}' == 'Image'
            Click Element By Locator    createTestResult    addLogsImageBtn
            Attach Robot File    ${image1}
            sleep    3s
            Click Element By Locator    createTestResult    addLogsImageBtn
            Attach Robot File    ${image2}
        END
        IF    '${LogsType}' == 'File'
            Click Element By Locator    createTestResult    addLogsFileBtn
            Attach Robot File    ${file}
        END
    END

    # Step 2: Click the execute button
    Click Element By Locator    createTestResult    executeResultButton
    Sleep    1

Upload Attachments On Test Run
    [Arguments]    ${result_mapping}    ${file_extensions_1}    ${file_extensions_2}    ${file_extensions_3}
    ${first_item_processed}    Set Variable    False
    # ${TestCase_ids}    Extract Test Case IDs
    
    ${TestCase_ids}    Create List
    FOR    ${i}    IN RANGE    1    4
        # ${pj_prefix}   Set Variable    _PRO_2025-10-20_09-10-56-149475
        ${item}    Set Variable    ${pj_prefix}-${i}
        Append To List    ${TestCase_ids}    ${item}
    END
    Log To Console    ${TestCase_ids}
    FOR    ${TestCase_id}    IN    @{TestCase_ids}
        IF    not ${first_item_processed}
            # Wait Until Element Is Visible    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']    timeout=15
            Sleep    5
            Click Element    xpath=//*[@data-rbd-draggable-id='${TestCase_id}']
            ${first_item_processed}    Set Variable    True
        END

        ${result}    Set Variable    ${result_mapping}[${TestCase_id}]
        Add Attachments On Test Run      ${file_extensions_1}    ${file_extensions_2}    ${file_extensions_3}  
    END

Add Attachments On Test Run
    [Documentation]    Upload attachments on test run.
    [Arguments]    ${file_extensions_1}    ${file_extensions_2}    ${file_extensions_3}    
    Upload Attachments    ${file_extensions_1}
    Upload Attachments    ${file_extensions_2}
    Upload Attachments    ${file_extensions_3}
    Click Element By Locator    createTestResult    executeResultButton
    Sleep    1


Filter Test Result And Get Table
    [Arguments]    ${result}
    Select Dropdown Option   createTestSession    resultFilter    ${result}
    Log     Sleep for test result filter
    Sleep    2s
    ${filtertablepath}    GET IDENTIFIERS    createTestSession    filtertable
    ${filtertable}    Get Text    ${filtertablepath}
    RETURN    ${filtertable}

Filter Test Run And Get Table
    [Arguments]    ${test_run_name}
    ${testRunFilterInput}    GET IDENTIFIERS    createTestSession    testRunFilterInput
    Scroll Element Into View    ${testRunFilterInput}

    Update Field   createTestSession    testRunFilterInput    ${test_run_name}
    Log     Sleep for test run filter
    Sleep    2s
    ${filtertablepath}    GET IDENTIFIERS    createTestSession    filtertable
    ${filtertable}    Get Text    ${filtertablepath}
    RETURN    ${filtertable}

Select Status From Menu
    [Arguments]    ${item_index}  

    Wait Until Element Is Visible    xpath=//div[@data-component-id="nokia-react-components-dropdown-item${item_index}"]    10s
    Click Element    xpath=//div[@data-component-id="nokia-react-components-dropdown-item${item_index}"]
    Click Element By Locator    createTestSession    testRunApply