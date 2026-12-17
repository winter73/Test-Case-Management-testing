*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    ../Common/functions.py
Resource    ../Common/Common.robot
Resource    ProjectFunctions.robot
Resource    CreateTestCase.robot
Resource    CreateTestSet.robot


*** Keywords ***
#Create Test Plan Button
#    ${addProjectButton}=     GET IDENTIFIERS     createTestPlan        createTestPlanButton
#
#    # Wait for the button to be visible and clickable
#    ${button_present}=       Run Keyword And Return Status    Wait Until Page Contains Element    ${addProjectButton}    timeout=20s
#    Run Keyword If           not ${button_present}            Fail    'Create Test Plan' button not found or not visible within the timeout.
#
#    # Attempt to click the button
#    ${click_success}=        Run Keyword And Return Status    Click Element    ${addProjectButton}
#    Run Keyword If           not ${click_success}             Fail    Failed to click 'Create Test Plan' button.
#
#    # Provide a delay to ensure subsequent actions are not rushed
#    Sleep                    4s
#    Log                      Successfully clicked 'Create Test Plan' button.    INFO

Create Test Plan Button
    Click Element By Locator    createTestPlan    addTestPlanButton
    Click Element By Locator    createTestPlan    createTestPlanButton
    Log    Successfully clicked 'Create a test plan' button.

Click Import Test Plan Button
    [Documentation]    Clicks on the 'Import' button on the Test Plan page.
    Click Element By Locator    createTestPlan    addTestPlanButton
    Click Element By Locator    createTestPlan    importTestPlanButton
    Log    Successfully clicked 'Import a test plan by xml' button.

Import Test Plan With Details
    [Documentation]    Fill out the test plan form fields with provided values.
    [Arguments]    ${tpSummary}    ${importFileName}    ${RDP_ID}=${None}
    Input Field                     createTestPlan          testPlanSummaryInput              ${tpSummary}
    IF    ${RDP_ID} != ${None}
        Input Field                     createTestPlan          testPlanRDPid              ${RDP_ID}    
    END

    ${testPlanDate}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d")    modules=datetime
    # Set Start Date
    ${testPlanStartDate}     GET IDENTIFIERS     createTestPlan        testPlanStartDate
    Wait Until Page Contains Element  ${testPlanStartDate}
    Click Element    ${testPlanStartDate}
    Input Text    locator=${testPlanStartDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']
 
    Sleep   2s
    # Set End Date
    ${testPlanEndDate}     GET IDENTIFIERS     createTestPlan    testPlanEndDate
    Wait Until Page Contains Element    ${testPlanEndDate}
    Click Element    ${testPlanEndDate}
    Input Text    locator=${testPlanEndDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']

    Attach Robot File    tc_auto_file_name=${importFileName}
    Click Element By Locator    createTestCase    importButton

Select Target Test Plan
    [Arguments]    ${targetTPName}
    ${targetTP}    Set Variable    //*[contains(text(), '${targetTPName}')]
    ${Status}    Run Keyword And Return Status    Wait Until Element Is Visible    xpath=${targetTP}    timeout=30s
    Run Keyword If    not ${Status}    Run Keywords    Capture Page Screenshot    AND    Fail    No target test plan.
    Click Element    xpath=${targetTP}
    Wait For Page Load

Verify Test Case Version Warning
    Wait Until Page Contains    Warning    timeout=30s
    ${Status}    Run Keyword And Return Status    Wait Until Page Contains    Test case version does not exist    timeout=30s
    Run Keyword If    not ${Status}    Run Keywords    Capture Page Screenshot    AND    Fail
    Click Element By Locator    createTestPlan    importTestPlanWarnBtn
    Wait For Page Load

Select Test Plan Status
    [Arguments]    ${page}    ${dropdown}    ${activeOption}
    ${dropdownElement}=    GET IDENTIFIERS    ${page}    ${dropdown}
    Wait Until Page Contains Element    ${dropdownElement}
    Click Element    ${dropdownElement}
    ${activeElement}=    GET IDENTIFIERS    ${page}    ${activeOption}
    Wait Until Page Contains Element    ${activeElement}
    Click Element    ${activeElement}

Click Next Button
    [Arguments]    ${page}    ${button}
    ${nextButton}=    GET IDENTIFIERS    ${page}    ${button}
    Wait Until Page Contains Element    ${nextButton}        timeout=40s
    Click Element    ${nextButton}

Open Test Plan Burger Menu
    ${testPlanBurgerMenu}     GET IDENTIFIERS     createTestPlan        testPlanBurgerMenu
    Wait Until Page Contains Element  ${testPlanBurgerMenu}     timeout=40s
    Wait Until Element Is Visible       ${testPlanBurgerMenu}    timeout=40s
    Wait Until Element Is Enabled       ${testPlanBurgerMenu}    timeout=40s
    Click Element    ${testPlanBurgerMenu}

Verify No Rights To Edit Test Plan
    [Documentation]    verify the user doesn't have rights to edit test plan
    ${testPlanBurgerMenu}     GET IDENTIFIERS     createTestPlan        testPlanBurgerMenu
    ${button_present}    Run Keyword And Return Status
    ...    Wait Until Page Contains Element
    ...    ${testPlanBurgerMenu}
    ...    timeout=20s
    IF    not ${button_present}
        Log    Test plan 'More' button not found, no rights to edit test plan.
    ELSE
        Fail    The user can edit test plan, it's not as expected.
    END

Click On Edit Test Plan
    ${testPlanEditButton}     GET IDENTIFIERS     createTestPlan        testPlanEditButton
    Wait Until Page Contains Element    ${testPlanEditButton}     timeout=40s
    Wait Until Element Is Visible       ${testPlanEditButton}
    Click Element    ${testPlanEditButton}

Edit Users In Test Plan
    [Arguments]    ${user_guest}    ${user_engineer}
    Open Test Plan Burger Menu
    Click On Edit Test Plan
    Click Element By Locator    createTestPlan    expandAllBtn
    Click Element By Locator    createTestPlan    addUserToTestCaseBtn
    ${user_disable}    Set Variable    xpath=//label[contains(@class, 'TestPlanForm_user_item') and .//input[@value="${user_guest}" and @disabled=""]]    
    Wait Until Element Is Visible    ${user_disable}
    ${user_enable}    Set Variable    xpath=//label[contains(@class, 'TestPlanForm_user_item') and .//input[@value='${user_engineer}']]
    Wait Until Element Is Visible    ${user_enable}
    Wait Until Element Is Enabled    ${user_enable}
    Click Element    ${user_enable}
    Click Element By Locator    createTestPlan    AddButton
    Click Next Button    createTestPlan    testPlanNextButton
    Wait Until Page Contains    Test plan updated successfully.    timeout=10s

Edit Test Plan And Update Service Deliverable ID
    [Arguments]    ${service_id}
    Open Test Plan Burger Menu
    Click On Edit Test Plan
    Select Dropdown Option    createTestPlan    serviceDeliverID    ${service_id}
    ${checkbutton}    GET IDENTIFIERS    createTestPlan    checkRDPidButton
    Wait Until Page Contains Element   ${checkbutton}    timeout=20s
    Wait Until Element Is Visible    ${checkbutton}    timeout=20s
    Wait Until Element Is Enabled    ${checkbutton}    timeout=20s
    Click Next Button    createTestPlan    testPlanNextButton
    Wait Until Page Contains    Test plan updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test plan updated successfully.    timeout=10s

Edit Test Plan And Sort Test Case In Test Set
    [Arguments]    ${test_set}    ${sort_by}    ${order}=Ascending
    Open Test Plan Burger Menu
    Click On Edit Test Plan
    Click Element Until Enabled    xpath=//span[text()='${test_set}']/ancestor::div[@id='testSetCollapBtn']
    Click Element By Locator    createTestPlan    testSetSortBtn
    Select Dropdown Option    createTestPlan    testSetSortBy    ${sort_by}
    IF    '${order}' == 'Descending'
        Click Element By Locator    createTestPlan    testSetAscOrDesBtn
    END
    Click Element By Locator    createTestPlan    testSetSaveOrderBtn
    Click Next Button    createTestPlan    testPlanNextButton
    Wait Until Page Contains    Test plan updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test plan updated successfully.    timeout=10s    

Export Test Plan To Excel
    Open Test Plan Burger Menu
    Click Element By Locator    createTestPlan    testPlanReportExport
    Click Element By Locator    createTestPlan    testPlanExportExcel
    Wait Until Page Contains    Download test plan excel    timeout=10s
    Wait Until Page Does Not Contain    Download test plan excel    timeout=10s
    Log To Console    Export test plan to excel successfully

Generate Test Plan Report
    [Arguments]    ${report_title}
    Open Test Plan Burger Menu
    Click Element By Locator    createTestPlan    testPlanReportExport
    Click Element By Locator    createTestPlan    testPlanGenerateReport
    Input Field    createTestPlan    testPlanReportTitle    ${report_title}
    Click Element By Locator    createTestPlan    testPlanGenerateButton
    Wait Until Page Contains    Current Process    timeout=60s
    Wait Until Page Does Not Contain    Current Process    timeout=300s
    
Add Days To Date
    [Arguments]    ${date}    ${daysToAdd}
    
    # Validate input date format
    Run Keyword If    '${date}' == ''    Fail    Date input is empty.
    Run Keyword If    '${daysToAdd}' == ''    Fail    Days to add cannot be empty.
    
    # Validate if daysToAdd is an integer
    ${daysToAddInt}=    Convert To Integer    ${daysToAdd}
    Run Keyword If    ${daysToAddInt} != ${daysToAdd}    Fail    Days to add should be an integer.
    
    # Try parsing the date and calculate the new date
    ${newDate}=    Evaluate    str((datetime.datetime.strptime('${date}', '%Y-%m-%d') + datetime.timedelta(days=${daysToAddInt})).date())    modules=datetime
    
    # Return the new date
    RETURN    ${newDate}

Fill Test Plan Details
    [Documentation]    Fill out the test plan form fields with provided values.
    [Arguments]        ${testPlanName}    ${tpSummary}    ${RDP_ID}=${None}
    Input Field                     createTestPlan          testPlanNameInput                 ${testPlanName}
    Input Field                     createTestPlan          testPlanSummaryInput              ${tpSummary}
    IF    $RDP_ID != $None
        Click Element By Locator    createTestPlan    serviceDeliverID
        Click Element By Locator    createTestPlan    serviceDeliverID
        Select Dropdown Option    createTestPlan    serviceDeliverID    ${tp_sdp_id}
        Wait Until Page Contains    ${tp_sdp_id}    timeout=20s
    END   
    Select Test Plan Status         createTestPlan          testPlanStateDropdown             testPlanStateDropdownActive
    # Select Test Plan Status
    Select Test Plan Status    createTestPlan    testPlanStateDropdown    testPlanStateDropdownActive

    ${testPlanDate}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d")    modules=datetime

    # Set Start Date
    ${testPlanStartDate}     GET IDENTIFIERS     createTestPlan        testPlanStartDate
    Wait Until Page Contains Element  ${testPlanStartDate}
    Click Element    ${testPlanStartDate}
    Input Text    locator=${testPlanStartDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']
 
    # Set End Date
    ${testPlanEndDate}     GET IDENTIFIERS     createTestPlan    testPlanEndDate
    Wait Until Page Contains Element    ${testPlanEndDate}
    Click Element    ${testPlanEndDate}
    Input Text    locator=${testPlanEndDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']

    # Add Test Cases
    Add Test Cases

    # Click Next Button
    # Click Next Button    createTestPlan    testPlanNextButton 
    # Click Next Button Based on Browser  
    Run Keyword If    '${browser}' == 'firefox'  
    ...    Handle Next Button for Firefox  
    ...    ELSE  
    ...    Handle Next Button for Other Browsers  
 
    Wait Until Page Contains    Test plan added successfully    timeout=20s
    Wait Until Page Does Not Contain    Test plan added successfully    timeout=30s
    # Log To Report    Test plan ${testPlanName} added successfully
    Log To Console    Test plan ${testPlanName} added successfully

Fill Test Plan Details With Test Set
    [Documentation]    Fill out the test plan form fields with provided values.
    [Arguments]        ${testPlanName}    ${tpSummary}    ${RDP_ID}    ${testSetName}    @{testCaseList}
    Input Field    createTestPlan    testPlanNameInput    ${testPlanName}
    Input Field    createTestPlan    testPlanSummaryInput    ${tpSummary}
    Select Dropdown Option    createTestPlan    serviceDeliverID    ${tp_sdp_id}
    ${checkbutton}    GET IDENTIFIERS    createTestPlan    checkRDPidButton
    Wait Until Page Contains Element   ${checkbutton}    timeout=20s
    Wait Until Element Is Visible    ${checkbutton}    timeout=20s
    Wait Until Element Is Enabled    ${checkbutton}    timeout=20s    
    # Select Test Plan Status
    Select Test Plan Status    createTestPlan    testPlanStateDropdown    testPlanStateDropdownActive

    ${testPlanDate}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d")    modules=datetime

    # Set Start Date
    ${testPlanStartDate}     GET IDENTIFIERS     createTestPlan        testPlanStartDate
    Wait Until Page Contains Element  ${testPlanStartDate}
    Click Element    ${testPlanStartDate}
    Input Text    locator=${testPlanStartDate}    text=${testPlanDate}
    ${dateCloseBtn}    Set Variable    xpath=//button[@type='button' and normalize-space(text())='close']
    Click Element Until Enabled    ${dateCloseBtn}
 
    # Set End Date
    ${testPlanEndDate}     GET IDENTIFIERS     createTestPlan    testPlanEndDate
    Wait Until Page Contains Element    ${testPlanEndDate}
    Click Element    ${testPlanEndDate}
    Input Text    locator=${testPlanEndDate}    text=${testPlanDate}
    Click Element Until Enabled    ${dateCloseBtn}

    # Add Test Cases
    Add Test Cases
    Add Test Set    ${testSetName}    @{testCaseList}

    IF    '${browser}' == 'firefox'
        Handle Next Button for Firefox
    ELSE
        Handle Next Button for Other Browsers
    END

    Wait Until Page Contains    Test plan added successfully    timeout=20s
    Wait Until Page Does Not Contain    Test plan added successfully    timeout=30s
    Log To Console    Test plan ${testPlanName} added successfully

Fill Test Plan Details With Specific Test Case
    [Documentation]    Fill out the test plan form fields with provided values.
    [Arguments]    ${testPlanName}    ${tpSummary}    ${RDP_ID}=${None}    @{case list}    
    Input Field                     createTestPlan          testPlanNameInput                 ${testPlanName}
    Input Field                     createTestPlan          testPlanSummaryInput              ${tpSummary}
    IF    $RDP_ID != $None
        Click Element By Locator    createTestPlan    serviceDeliverID
        Click Element By Locator    createTestPlan    serviceDeliverID
        Select Dropdown Option    createTestPlan    serviceDeliverID    ${tp_sdp_id}
        Wait Until Page Contains    ${tp_sdp_id}    timeout=20s
    END   
    Select Test Plan Status         createTestPlan          testPlanStateDropdown             testPlanStateDropdownActive
    # Select Test Plan Status
    Select Test Plan Status    createTestPlan    testPlanStateDropdown    testPlanStateDropdownActive

    ${testPlanDate}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d")    modules=datetime

    # Set Start Date
    ${testPlanStartDate}     GET IDENTIFIERS     createTestPlan        testPlanStartDate
    Wait Until Page Contains Element  ${testPlanStartDate}
    Click Element    ${testPlanStartDate}
    Input Text    locator=${testPlanStartDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']
 
    # Set End Date
    ${testPlanEndDate}     GET IDENTIFIERS     createTestPlan    testPlanEndDate
    Wait Until Page Contains Element    ${testPlanEndDate}
    Click Element    ${testPlanEndDate}
    Input Text    locator=${testPlanEndDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']

    # Add Test Cases
    # @{case list}    Create List    6.1.1.1 Untagged U-interface SFU    setup SFU    teardown SFU
    FOR    ${casename}    IN    @{case list}
        Add Specific Test Cases    ${CaseName}      
    END
    
    # Click Next Button
    # Click Next Button    createTestPlan    testPlanNextButton 
    # Click Next Button Based on Browser  
    Run Keyword If    '${browser}' == 'firefox'  
    ...    Handle Next Button for Firefox  
    ...    ELSE  
    ...    Handle Next Button for Other Browsers  
 
    Wait Until Page Contains    Test plan added successfully    timeout=20s
    Wait Until Page Does Not Contain    Test plan added successfully    timeout=30s
    # Log To Report    Test plan ${testPlanName} added successfully
    Log To Console    Test plan ${testPlanName} added successfully

Handle Next Button for Firefox  
    ${next_button}    GET IDENTIFIERS    createTestPlan    testPlanNextButton  
    Mouse Down    ${next_button}   
    Sleep    0.001s
    Mouse Up    ${next_button}   

Handle Next Button for Other Browsers  
    Click Next Button    createTestPlan    testPlanNextButton  

Add Test Cases
    Click Element By Locator    createTestPlan    addTestCaseButton
    Click Element By Locator    createTestPlan    addTestCaseCheckbox
    Click Element By Locator    createTestPlan    addTestCaseClose

Add Specific Test Cases
    [Arguments]    ${CaseName}
    Click Element By Locator    createTestPlan    addTestCaseButton
    Input Field    createTestCase    search_Input    ${CaseName}
    Press Keys    None    RETURN
    Select Checkbox by Name     ${CaseName}
    Click Element By Locator    createTestPlan    addTestCaseClose

Add Test Set
    [Arguments]    ${testset_name}    @{testcase_list}
    Click Element By Locator    createTestPlan    addTestSetButton
    Input field    createTestPlan    testSetNameInput    ${testset_name}
    # add test case
    FOR    ${testcase}    IN    @{testcase_list}
        Select Checkbox by Name     ${testcase}
    END
    Click Element By Locator    createTestPlan    testSetAddButton
 
Remove Test Cases
    Click Element By Locator    createTestPlan    removeTestCaseButton
    Click Element By Locator    createTestPlan    addTestCaseCheckbox
    Click Element By Locator    createTestPlan    addTestCaseClose

Remove All Test Cases In Test Plan
    Open Test Plan Burger Menu
    Click On Edit Test Plan
    Log To Console    Untick all the cases in current test plan
    Remove Test Cases
    Wait Until Page Contains    
    ...    Unselected test cases that are currently in the Test Plan will be removed, along with all related execution results. Do you want to continue?
    Click Element By Locator    createTestPlan    RemoveTCbtn
    # Wait Until Page Contains    Test case list updated successfully.
    Click Next Button    createTestPlan    testPlanNextButton
    Sleep    15s
    Log To Console    Verify no cases in test plan
    Verify No Test Cases Added


Update SDid In Test Plan And Check Error
    [Documentation]    Update Test Plan with new Service Deliverable id and check error message.
    [Arguments]    ${SDid}
    Click Element By Locator    createTestPlan    testPlanBurgerMenu    
    Click Element By Locator    createTestPlan    testPlanEditButton
    Wait Until Page Contains    Update Test Plan    timeout=20s

    Click Element By Locator    createTestPlan    closeServiceID
    Update Field    createTestPlan    testPlanSDid    ${SDid}
    # Click Check Button
    Click Element By Locator    createTestPlan    checkRDPidButton
    Wait Until Page Contains    JPC data with id ${SDid} not found, please try with different artifact ID    timeout=30s
    Click Element By Locator    createTestPlan    RDPerrorOKbtn
    Sleep    5s
    Click Element By Locator    createTestPlan    cancelEditTestPlan
    ${testPlanEditButton}    GET IDENTIFIERS    createTestPlan    editTestPlanBtn
    Wait Until Element Is Visible    ${testPlanEditButton}    timeout=10s

Update Test Plan And Add Test Set
    [Documentation]    Update Test Plan with new Service Deliverable id and check error message.
    Click Element By Locator    createTestPlan    testPlanBurgerMenu    
    Click Element By Locator    createTestPlan    testPlanEditButton
    Wait Until Page Contains    Update Test Plan    timeout=20s

    # Add test set
    Create Test Set    ${test_set_name}   
    Wait Until Page Contains    Test plan updated successfully  timeout=20s 
    Sleep    3s


Update Test Plan And Sort Test Cases In Test Set
    [Documentation]    Update Test Plan And Sort Test Cases In Test Set
    [Arguments]    ${source_case}    ${dest_case}
    Click Element By Locator    createTestPlan    testPlanBurgerMenu    
    Click Element By Locator    createTestPlan    testPlanEditButton
    Wait Until Page Contains    Update Test Plan    timeout=20s

    # Sort Test Cases in Test Set 
    Sort Test Case in Test Set    ${test_set_name}    ${source_case}    ${dest_case}
    Wait Until Page Contains    Test plan updated successfully  timeout=20s

Add Test Bench By Name
    [Documentation]    Add test bench by its name in test plan creation.
    [Arguments]    ${TestBenchName}
    Click Element By Locator    createTestPlan    addTestBenchButton
    ${checkbox}=    Set Variable    xpath=//div[@id='testBenchList']//div[@id='${TestBenchName}']//input
    Wait Until Page Contains Element    ${checkbox}    timeout=40s
    Wait Until Element Is Visible    ${checkbox}
    Wait Until Element Is Enabled    ${checkbox}
    Click Element    ${checkbox}
    Click Element By Locator    createTestPlan    addtestBenchSaveButton

Get Plan ID
    [Documentation]    Get plan id from test plan details.
    ${testPlanid}    GET IDENTIFIERS    createTestPlan    testPlanID
    Wait Until Element Is Visible    ${testPlanid}    timeout=10s
    ${plan_id}=      Get Text    ${testPlanid}
    RETURN    ${plan_id}
	
Download Test Plan
    [Documentation]    Click on Test plan burger menu and download test plan.
    # Open Test Plan Burger Menu
    Click Element By Locator    createTestPlan        testPlanBurgerMenu
    Click Element By Locator    createTestPlan        testPlanDownloadButton
    Click Element By Locator    createTestPlan        downloadButton
    Wait Until Page Contains    Current Process    timeout=20s
    Wait Until Page Does Not Contain    Current Process    timeout=60s
    Log To Console   Test Plan Downloaded
    Log To Report   Test Plan Downloaded

Delete Test Plan
    [Documentation]    Click on Test plan burger menu and delete test plan.
    # Open Test Plan Burger Menu
    Click Element By Locator    createTestPlan        testPlanBurgerMenu
    Click Element By Locator    createTestPlan        testPlanDeleteButton
    CONFIRM DELETE
    Wait Until Page Contains    Test plan deleted successfully    timeout=20s
    Wait Until Page Does Not Contain    Test plan deleted successfully    timeout=10s
    Log To Console   Test plan deleted successfully
    Log To Report    Test plan deleted successfully

Verify No Test Cases Added
    ${isTestCaseRemove}=    Run Keyword And Return Status    Page Should Contain    There are no test cases yet
    Run Keyword If    not ${isTestCaseRemove}    Fail    Failed to Remove Test Case

Select Milestone Dropdown Option
    [Documentation]    Selects an option from a specific dropdown
    # The index is for which dropdown to target when there are multiple on a page
    # The option is for which option to pick from the dropdown
    [Arguments]    ${index}    ${option}
    Wait Until Element Is Visible    xpath=(//div[@data-component-id='nokia-react-components-dropdown'])[${index}]
    Click Element    xpath=(//div[@data-component-id='nokia-react-components-dropdown'])[${index}]
    Sleep    2s
    Wait Until Element Is Visible    xpath=//div[@data-component-id='nokia-react-components-dropdown-menu']//div[@data-component-id='nokia-react-components-dropdown-item${option}']
    Click Element    xpath=//div[@data-component-id='nokia-react-components-dropdown-menu']//div[@data-component-id='nokia-react-components-dropdown-item${option}']
    Sleep    2s

Add Milestone in test plans
    [Documentation]    Adds a new milestone to a test plan with specified criteria
    [Arguments]    ${tp_tab_name}    ${milestone_name}
    Select And Click Tab By Name    ${tp_tab_name}

    ${TODAY_DATE}=    Get Current Date    result_format=%Y-%m-%d

    ${viewTestPlanMore}     GET IDENTIFIERS     createTestPlan    testPlanBurgerMenu
    Wait Until Page Contains Element  ${viewTestPlanMore}
    Click Element  ${viewTestPlanMore}
    Sleep    2s

    ${viewMilestonesButton}     GET IDENTIFIERS     createTestPlan    testPlanAddMilestone
    Wait Until Page Contains Element  ${viewMilestonesButton}
    Click Element  ${viewMilestonesButton}
    Sleep    2s

    LOG    Filling out milestone form input    WARN
    Common-Input-Text    xpath=//input[@name="name"]    ${milestone_name}

    ${milestoneSelectdate}    GET IDENTIFIERS    createTestPlan    milestoneSelectdate
    Common-Input-Text    ${milestoneSelectdate}     ${TODAY_DATE}

    # Select Criterion  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Equals to    value2=Greater or equal to
    
    # Select EXPECTATION TYPE  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Number    value2=Number

    # Expectation
    ${milestoneExpectation}    GET IDENTIFIERS    createTestPlan    milestoneExpectation
    Input Text    ${milestoneExpectation}    1
    Sleep    2s

    # MODE
    Select-Dropdown-Option-By-Value    value1=Automated    value2=Automated

    Sleep    2s

    # PRIORITY
    Select-Dropdown-Option-By-Value    value1=Low    value2=High
    
    # STATUS
    Select-Dropdown-Option-By-Value    value1=Draft    value2=Draft
    
    # Wait for the Condition button to be enabled
    ${addConditionButton}     GET IDENTIFIERS     createTestPlan        addCondition
    Wait Until Page Contains Element    ${addConditionButton}     timeout=40s
    Wait Until Element Is Visible       ${addConditionButton}
    Click Element    ${addConditionButton}

    # Wait for the milestone button to be enabled
    ${addMilestoneButton}     GET IDENTIFIERS     createTestPlan        addMilestone
    Wait Until Page Contains Element    ${addMilestoneButton}     timeout=40s
    Wait Until Element Is Visible       ${addMilestoneButton}
    Click Element    ${addMilestoneButton}

    # Wait for the button to be enabled
    ${SubmitMilestoneButton}     GET IDENTIFIERS     createTestPlan        SubmitMilestone
    Wait Until Page Contains Element    ${SubmitMilestoneButton}     timeout=40s
    Wait Until Element Is Visible       ${SubmitMilestoneButton}
    Click Element    ${SubmitMilestoneButton}
    sleep    5s

Cancel Milestone in test plans
    [Documentation]    Adds a new milestone to a test plan with specified criteria
    [Arguments]    ${tp_tab_name}    ${milestone_name}
    Select And Click Tab By Name    ${tp_tab_name}

    ${TODAY_DATE}=    Get Current Date    result_format=%Y-%m-%d

    ${viewTestPlanMore}     GET IDENTIFIERS     createTestPlan    testPlanBurgerMenu
    Wait Until Page Contains Element  ${viewTestPlanMore}
    Click Element  ${viewTestPlanMore}
    Sleep    2s

    ${viewMilestonesButton}     GET IDENTIFIERS     createTestPlan    testPlanAddMilestone
    Wait Until Page Contains Element  ${viewMilestonesButton}
    Click Element  ${viewMilestonesButton}
    Sleep    2s

    LOG    Filling out milestone form input    WARN
    Common-Input-Text    xpath=//input[@name="name"]    ${milestone_name}

    ${milestoneSelectdate}    GET IDENTIFIERS    createTestPlan    milestoneSelectdate
    Common-Input-Text    ${milestoneSelectdate}     ${TODAY_DATE}

    # Select Criterion  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Equals to    value2=Greater or equal to
    
    # Select EXPECTATION TYPE  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Number    value2=Number

    # Expectation
    ${milestoneExpectation}    GET IDENTIFIERS    createTestPlan    milestoneExpectation
    Input Text    ${milestoneExpectation}    1
    Sleep    2s

    # MODE
    Select-Dropdown-Option-By-Value    value1=Automated    value2=Automated

    Sleep    2s

    # PRIORITY
    Select-Dropdown-Option-By-Value    value1=Low    value2=High
    
    # STATUS
    Select-Dropdown-Option-By-Value    value1=Draft    value2=Draft
    
    # Wait for the Condition button to be enabled
    ${addConditionButton}     GET IDENTIFIERS     createTestPlan        addCondition
    Wait Until Page Contains Element    ${addConditionButton}     timeout=40s
    Wait Until Element Is Visible       ${addConditionButton}
    Click Element    ${addConditionButton}

    # Wait for the milestone button to be enabled
    ${addMilestoneButton}     GET IDENTIFIERS     createTestPlan        addMilestone
    Wait Until Page Contains Element    ${addMilestoneButton}     timeout=40s
    Wait Until Element Is Visible       ${addMilestoneButton}
    Click Element    ${addMilestoneButton}

    # Wait for the button to be enabled
    ${CancelMilestoneButton}     GET IDENTIFIERS     createTestPlan        CancelMilestone
    Wait Until Page Contains Element    ${CancelMilestoneButton}     timeout=40s
    Wait Until Element Is Visible       ${CancelMilestoneButton}
    Click Element    ${CancelMilestoneButton}
    sleep    5s

Create Milestone in Dashboard
    [Documentation]    Creates a new milestone in the dashboard
    [Arguments]    ${milestone_name1}    ${Expection_Type}    ${expectation_value}

    Click Element By Locator    dashboard    editMilestone
    sleep    5s
    Click Element By Locator    dashboard    createMilestone
    sleep    5s

    ${TODAY_DATE}=    Get Current Date    result_format=%Y-%m-%d

    LOG    Filling out milestone form input    WARN
    Common-Input-Text    xpath=//input[@name="name"]    ${milestone_name1}

    ${milestoneSelectdate}    GET IDENTIFIERS    createTestPlan    milestoneSelectdate
    Common-Input-Text    ${milestoneSelectdate}     ${TODAY_DATE}

    # Select Criterion  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Equals to    value2=Greater or equal to

    # Select EXPECTATION TYPE  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Number    value2=${Expection_Type}
    
    # Expectation
    ${milestoneExpectation}    GET IDENTIFIERS    createTestPlan    milestoneExpectation
    Input Text    ${milestoneExpectation}    ${expectation_value}
    Sleep    2s

    # MODE
    Select-Dropdown-Option-By-Value    value1=Automated    value2=Automated

    # PRIORITY
    Select-Dropdown-Option-By-Value    value1=Low    value2=High

    # STATUS
    Select-Dropdown-Option-By-Value    value1=Draft    value2=Draft

    
    # Wait for the Condition button to be enabled
    ${addConditionButton}     GET IDENTIFIERS     createTestPlan    addCondition
    Wait Until Page Contains Element    ${addConditionButton}     timeout=40s
    Wait Until Element Is Visible       ${addConditionButton}
    Click Element    ${addConditionButton}

    ${saveMilestone}     GET IDENTIFIERS     dashboard        saveMilestone
    Wait Until Page Contains Element    ${saveMilestone}     timeout=15s
    Wait Until Element Is Visible       ${saveMilestone}
    Click Element    ${saveMilestone}

    # ${cancelMilestone}     GET IDENTIFIERS     dashboard        cancelMilestone
    # Wait Until Page Contains Element    ${cancelMilestone}     timeout=15s
    # Wait Until Element Is Visible       ${cancelMilestone}
    # Click Element    ${cancelMilestone}

    Execute JavaScript    document.evaluate('//button[contains(@class,"cancel-btn")]', document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()
Create Milestone in Dashboard with Error
    [Documentation]    Creates a new milestone in the dashboard
    [Arguments]    ${milestone_name1}    ${Expection_Type}    ${expectation_value}

    Click Element By Locator    dashboard    editMilestone
    sleep    5s
    Click Element By Locator    dashboard    createMilestone
    sleep    5s

    ${TODAY_DATE}=    Get Current Date    result_format=%Y-%m-%d

    LOG    Filling out milestone form input    WARN
    Common-Input-Text    xpath=//input[@name="name"]    ${milestone_name1}

    ${milestoneSelectdate}    GET IDENTIFIERS    createTestPlan    milestoneSelectdate
    Common-Input-Text    ${milestoneSelectdate}     ${TODAY_DATE}

    # Select Criterion  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Equals to    value2=Greater or equal to

    # Select EXPECTATION TYPE  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Number    value2=${Expection_Type}
    
    # Expectation
    ${milestoneExpectation}    GET IDENTIFIERS    createTestPlan    milestoneExpectation
    Input Text    ${milestoneExpectation}    ${expectation_value}
    Sleep    2s

    # MODE
    Select-Dropdown-Option-By-Value    value1=Automated    value2=Automated

    # PRIORITY
    Select-Dropdown-Option-By-Value    value1=Low    value2=High

    # STATUS
    Select-Dropdown-Option-By-Value    value1=Draft    value2=Draft

    
    # Wait for the Condition button to be enabled
    ${addConditionButton}     GET IDENTIFIERS     createTestPlan    addCondition
    Wait Until Page Contains Element    ${addConditionButton}     timeout=40s
    Wait Until Element Is Visible       ${addConditionButton}
    Click Element    ${addConditionButton}

    ${saveMilestone}     GET IDENTIFIERS     dashboard        saveMilestone
    Wait Until Page Contains Element    ${saveMilestone}     timeout=15s
    Wait Until Element Is Visible       ${saveMilestone}
    Click Element    ${saveMilestone}
    
Create Milestone With percentage
    [Documentation]    Creates a new milestone in the dashboard
    [Arguments]    ${milestone_name1}    ${Expection_Type}    ${expectation_value}

    Click Element By Locator    dashboard    editMilestone
    sleep    5s
    Click Element By Locator    dashboard    createMilestone
    sleep    5s

    ${TODAY_DATE}=    Get Current Date    result_format=%Y-%m-%d

    LOG    Filling out milestone form input    WARN
    Common-Input-Text    xpath=//input[@name="name"]    ${milestone_name1}

    ${milestoneSelectdate}    GET IDENTIFIERS    createTestPlan    milestoneSelectdate
    Common-Input-Text    ${milestoneSelectdate}     ${TODAY_DATE}

    # Select Criterion  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Equals to    value2=Greater or equal to

    # Select EXPECTATION TYPE  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Number    value2=${Expection_Type}
    
    # Expectation
    ${milestoneExpectation}    GET IDENTIFIERS    createTestPlan    milestoneExpectation
    Input Text    ${milestoneExpectation}    ${expectation_value}
    Sleep    2s

    # MODE;
    Select-Dropdown-Option-By-Value    value1=Automated    value2=Automated

    # PRIORITY
    Select-Dropdown-Option-By-Value    value1=Low    value2=High

    # STATUS
    Select-Dropdown-Option-By-Value    value1=Draft    value2=Draft

    
    # Wait for the Condition button to be enabled
    ${addConditionButton}     GET IDENTIFIERS     createTestPlan    addCondition
    Wait Until Page Contains Element    ${addConditionButton}     timeout=40s
    Wait Until Element Is Visible       ${addConditionButton}
    Click Element    ${addConditionButton}

    ${saveMilestone}     GET IDENTIFIERS     dashboard        saveMilestone
    Wait Until Page Contains Element    ${saveMilestone}     timeout=15s
    Wait Until Element Is Visible       ${saveMilestone}
    Click Element    ${saveMilestone}
    
Create Milestone In Dashboard With Execution Type  
    [Documentation]    Creates a new milestone in the dashboard with execution type
    [Arguments]    ${milestone_name1}    ${expectation_value}

    Click Element By Locator    dashboard    editMilestone
    Click Element By Locator    dashboard    createMilestone

    ${TODAY_DATE}=    Get Current Date    result_format=%Y-%m-%d

    LOG    Filling out milestone form input    WARN
    Common-Input-Text    xpath=//input[@name="name"]    ${milestone_name1}

    ${milestoneSelectdate}    GET IDENTIFIERS    createTestPlan    milestoneSelectdate
    Common-Input-Text    ${milestoneSelectdate}     ${TODAY_DATE}

    # Milestone TYPE
    Select Milestone Dropdown Option    1    1

    # Execution TYPE
    Select Milestone Dropdown Option    2    1

    # Execution Reason
    Select Milestone Dropdown Option    3    3

    # Execution Purpose
    Select Milestone Dropdown Option    4    1

    Scroll Down With Mouse  1000

    # Select Criterion  Dropdown Option 
    Select-Dropdown-Option-By-Value    value1=Equals to    value2=Greater or equal to
    
    # Expectation
    ${milestoneExpectation}    GET IDENTIFIERS    createTestPlan    milestoneExpectation
    Input Text    ${milestoneExpectation}    ${expectation_value}
    Sleep    2s

    # MODE
    Select-Dropdown-Option-By-Value    value1=Automated    value2=Automated

    # PRIORITY
    Select-Dropdown-Option-By-Value    value1=Low    value2=High
    
    # Wait for the Condition button to be enabled
    ${addConditionButton}     GET IDENTIFIERS     createTestPlan        addCondition
    Wait Until Page Contains Element    ${addConditionButton}     timeout=40s
    Wait Until Element Is Visible       ${addConditionButton}
    Click Element    ${addConditionButton}

    ${saveMilestone}     GET IDENTIFIERS     dashboard        saveMilestone
    Wait Until Page Contains Element    ${saveMilestone}     timeout=15s
    Wait Until Element Is Visible       ${saveMilestone}
    Click Element    ${saveMilestone}
    Wait Until Page Contains    Milestone added to project successfully    timeout=10s
    Wait Until Page Does Not Contain    Milestone added to project successfully    timeout=10s

    ${cancelMilestone}     GET IDENTIFIERS     dashboard        cancelMilestone
    Wait Until Page Contains Element    ${cancelMilestone}     timeout=15s
    Wait Until Element Is Visible       ${cancelMilestone}
    Click Element    ${cancelMilestone}

Verify Testplan Milestone Element Colour Green
    [Documentation]    Verifies if the milestone indicator in the test plan displays the correct color (green/red)
    [Arguments]    ${tp_tab_name}    ${ms_green_color}    ${ms_red_color}
    Select And Click Tab By Name    ${tp_tab_name}

    ${viewTestPlanList}     GET IDENTIFIERS     createTestSession    testPlanList
    Wait Until Page Contains Element  ${viewTestPlanList}
    Click Element  ${viewTestPlanList}
    Sleep    5s

    ${SVG_CSS_LOCATOR}=    Set Variable    css:svg[class*='Flag__NSPSvgIcon-sc-1ps45iq-0']
    Wait Until Element Is Visible    ${SVG_CSS_LOCATOR}    timeout=10s

    ${js_code}    Catenate
        ...    var svgElement = document.querySelector("div[data-component-id='nokia-react-components-tooltip'] svg[class*='Flag__NSPSvgIcon-sc-1ps45iq-0']");
        ...    if (svgElement) { 
        ...        return window.getComputedStyle(svgElement).getPropertyValue('fill'); 
        ...    } else { 
        ...        return 'Element not found'; 
        ...    }

    ${fill_color}=    Execute JavaScript    ${js_code}  

    Run Keyword If    '${fill_color}' == '${ms_green_color}'    Log    SVG is green, Test Passed
    ...    ELSE IF    '${fill_color}' == '${ms_red_color}'    Fail    SVG is red, Test Failed
    ...    ELSE    Fail    SVG color is neither green nor red

Verify Dashboard Milestone Element Colour Green
    [Documentation]    Verifies if the milestone status in dashboard indicator is displayed in the expected color
    [Arguments]    ${ms_green_color}    ${ms_red_color}

    Click Element By Locator    dashboard    editMilestone
    Sleep    5s

    ${SVG_CSS_LOCATOR}=    Set Variable    css:svg[class*='Flag__NSPSvgIcon']
    Wait Until Element Is Visible    ${SVG_CSS_LOCATOR}    timeout=20s

    ${js_code}=    Catenate
        ...    var svgElement = document.querySelector("svg[class*='Flag__NSPSvgIcon']");
        ...    if (svgElement) {
        ...        return window.getComputedStyle(svgElement).getPropertyValue('fill');
        ...    } else {
        ...        return 'Element not found';
        ...    }

    ${fill_color}=    Execute JavaScript    ${js_code}
    Log    SVG fill color: ${fill_color}

    Run Keyword If    '${fill_color}' == '${ms_green_color}'    Log    SVG is green, Test Passed
    ...    ELSE IF    '${fill_color}' == '${ms_red_color}'    Fail    SVG is red, Test Failed
    ...    ELSE    Fail    SVG color is neither green nor red
    ${cancelMilestone}     GET IDENTIFIERS     dashboard        cancelMilestone
    Wait Until Page Contains Element    ${cancelMilestone}     timeout=15s
    Wait Until Element Is Visible       ${cancelMilestone}
    Click Element    ${cancelMilestone}

Verify No rights to Update TP
    ${testPlanNoRights}     GET IDENTIFIERS     createTestPlan    testPlanNoRights
    ${isNoRightsToUpdate}    Run Keyword And Return Status    Wait until element is visible    ${testPlanNoRights}    timeout=10s
    Run Keyword If    not ${isNoRightsToUpdate}    Fail    Error: Guest user should have no rights to update!!
    Click Element By Locator    createTestPlan    testPlanNoRightsOKButton    

Extract Passed Counts
    ${passed_counts}=    Get Text    xpath=//div[contains(@class, 'Tooltip__ToolTipWrapperDiv-sc-bu3r4q-3')]//span
    Log    Passed Counts: ${passed_counts}
    RETURN    ${passed_counts}

Delete The Milestone In Dashboard
    [Documentation]    Deletes a milestone from the dashboard
    Click Element By Locator    dashboard    editMilestone
    sleep    5s
    Click Element    xpath=//button[contains(@class, 'MoreButton__StyledIconButton-sc-mi3d34-2')]
    Sleep    2s  
    Click Element    xpath=//div[contains(@id, 'deleteBtn')]//div[contains(text(), 'Delete')]
    Sleep    2s  
    Click Element    xpath=//button[text()='Delete']
    Sleep    2s  

Verify Test Cases Imported In TP
    [Arguments]    @{tc_list}
    # ${length}    Get Length    ${tc_list}
    FOR    ${test_case_name}    IN    @{tc_list}
        ${Status}    Run Keyword And Return Status    Wait Until Page Contains    ${test_case_name}    timeout=10s
        Run Keyword If    not ${Status}    Fail    Case ${test_case_name} is not imported.        
    END

Verify Template Used In Test Plan
    [Arguments]    @{custom_field}
    FOR    ${type}    IN    @{custom_field}
        Wait Until Page Contains    ${type}        
    END
    Log To Report    Template Used In Test Plan successfully.

Create Test Plan With Template
    [Documentation]    Fill out the test plan form fields with provided values.
    [Arguments]        ${testPlanName}    ${tpSummary}    ${testplantemp}    ${RDP_ID}=${None}
    Input Field                     createTestPlan          testPlanNameInput                 ${testPlanName}
    Input Field                     createTestPlan          testPlanSummaryInput              ${tpSummary}
    IF    $RDP_ID != $None
        Click Element By Locator    createTestPlan    serviceDeliverID
        Click Element By Locator    createTestPlan    serviceDeliverID
        Select Dropdown Option    createTestPlan    serviceDeliverID    ${tp_sdp_id}
        Wait Until Page Contains    ${tp_sdp_id}    timeout=20s
    END
    Select Dropdown Option    createTestPlan    testPlanTemplate    ${testplantemp}  
    Select Test Plan Status         createTestPlan          testPlanStateDropdown             testPlanStateDropdownActive
    # Select Test Plan Status
    Select Test Plan Status    createTestPlan    testPlanStateDropdown    testPlanStateDropdownActive

    ${testPlanDate}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d")    modules=datetime

    # Set Start Date
    ${testPlanStartDate}     GET IDENTIFIERS     createTestPlan        testPlanStartDate
    Wait Until Page Contains Element  ${testPlanStartDate}
    Click Element    ${testPlanStartDate}
    Input Text    locator=${testPlanStartDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']
 
    # Set End Date
    ${testPlanEndDate}     GET IDENTIFIERS     createTestPlan    testPlanEndDate
    Wait Until Page Contains Element    ${testPlanEndDate}
    Click Element    ${testPlanEndDate}
    Input Text    locator=${testPlanEndDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']

    # Click Next Button Based on Browser  
    Run Keyword If    '${browser}' == 'firefox'  
    ...    Handle Next Button for Firefox  
    ...    ELSE  
    ...    Handle Next Button for Other Browsers  
 
    Wait Until Page Contains    Test plan added successfully    timeout=20s
    Wait Until Page Does Not Contain    Test plan added successfully    timeout=20s
    Log To Report    Test plan ${testPlanName} added successfully
    Log To Console    Test plan ${testPlanName} added successfully

Review And Verify RDP ID Displayed In Test Plan
    [Documentation]    Verify RDP ID Displayed In Test Plan
    [Arguments]        ${testPlanName}    ${rdp_id}
    Select Target Test Plan    ${testPlanName}
    Wait Until Page Contains    ${rdp_id}    timeout=10s

Click On RDP ID View Button And Verify JPC Info
    [Documentation]    Click On RDP ID View Button And Verify JPC Info in selected test plan.
    Click Element By Locator    createTestPlan    RDPidViewBtn
    Wait Until Page Contains    JPC Information    timeout=10s
    Click Element By Locator    createTestPlan    JPCcloseBtn  

Edit Milestone in Dashboard
    [Documentation]    Edit a new milestone in the dashboard
    [Arguments]        ${Execution_name}    ${Execution_type}
    Click Element By Locator    dashboard    editMilestone
    sleep    5s
    Click Element By Locator    dashboard    DashboardMilestoneMore
    sleep    3s
    Wait Until Element Is Visible    xpath=//div[@id="${Execution_name}_editBtn"]
    Click Element    xpath=//div[@id="${Execution_name}_editBtn"]

    Click Element By Locator    dashboard    DashboardMilestoneType
    sleep    3s
    Wait Until Element Is Visible    xpath=//div[text()="${Execution_type}"]
    Click Element    xpath=//div[text()="${Execution_type}"]

    ${saveMilestone}     GET IDENTIFIERS     dashboard        saveMilestone
    Wait Until Page Contains Element    ${saveMilestone}     timeout=15s
    Wait Until Element Is Visible       ${saveMilestone}
    Click Element    ${saveMilestone}

Create Test Plan Without Test Cases
    [Documentation]    Create a test plan with name, summary, status and dates but without adding test cases
    [Arguments]    ${testPlanName}    ${tpSummary}
    Input Field    createTestPlan    testPlanNameInput    ${testPlanName}
    Input Field    createTestPlan    testPlanSummaryInput    ${tpSummary}
    Select Test Plan Status    createTestPlan    testPlanStateDropdown    testPlanStateDropdownActive
    ${testPlanDate}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d")    modules=datetime
    # Set Start Date
    ${testPlanStartDate}    GET IDENTIFIERS    createTestPlan    testPlanStartDate
    Wait Until Page Contains Element    ${testPlanStartDate}
    Click Element    ${testPlanStartDate}
    Input Text    locator=${testPlanStartDate}    text=${testPlanDate}
    ${isVisible}    Run Keyword And Return Status    Element Should Be Visible    xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If    ${isVisible}    Click Element    xpath=//button[@type='button' and normalize-space(text())='close']
    # Set End Date
    ${testPlanEndDate}    GET IDENTIFIERS    createTestPlan    testPlanEndDate
    Wait Until Page Contains Element    ${testPlanEndDate}
    Click Element    ${testPlanEndDate}
    Input Text    locator=${testPlanEndDate}    text=${testPlanDate}
    ${isVisible}    Run Keyword And Return Status    Element Should Be Visible    xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If    ${isVisible}    Click Element    xpath=//button[@type='button' and normalize-space(text())='close']

Open Add Test Case Dialog
    [Documentation]    Click Add Test Case button to open the dialog
    Click Element By Locator    createTestPlan    addTestCaseButton
    Wait Until Element Is Visible    id=openTestCaseFilterBtn    timeout=10s

Close Add Test Case Dialog
    [Documentation]    Close the Add Test Case dialog by clicking Cancel button
    Click Element    id=addTestCaseCancel

Click On Test Case TreeCheck
    [Documentation]    Click on Test Case TreeCheck in edit Test Case dialog
    Click Element By Locator    createTestPlan    testCaseTreechecked

Confirm Delete Used Test Case
    [Documentation]    Click on Confirm Delete Used Test Case Continue Button in edit Test Case dialog
    Click Element By Locator    createTestPlan    addTestCaseClose
    Wait Until Page Contains    
    ...    Unselected test cases that are currently in the Test Plan will be removed, along with all related execution results. Do you want to continue?
    Click Element By Locator    createTestPlan    RemoveTCbtn
    Click Next Button    createTestPlan    testPlanNextButton
    Wait Until Page Contains    Test plan updated successfully.    timeout=10s

Filter Test Case In Dialog By Multiple Conditions
    [Documentation]    Filter test cases in Add Test Case dialog by execution type and complexity
    [Arguments]    ${execution_type}=None    ${complexity}=None    ${Candidate}=None
    # Open filter panel
    Click Element    id=openTestCaseFilterBtn
    Wait Until Element Is Visible    id=executionCollapBtn    timeout=10s
    # Expand and select Execution Type
    IF    '${execution_type}' != 'None'
        Click Element    id=executionCollapBtn
        IF    '${execution_type}' == 'Manual'
            Click Element    id=executionType_Manual_0
        ELSE IF    '${execution_type}' == 'Automated'
            Click Element    id=executionType_Automated_1
        END
    END
    # Expand and select Complexity
    IF    '${complexity}' != 'None'
        Click Element    id=complexityCollapBtn
        IF    '${complexity}' == 'Low'
            Click Element    id=complexity_Low_0
        ELSE IF    '${complexity}' == 'Normal'
            Click Element    id=complexity_Normal_1
        ELSE IF    '${complexity}' == 'High'
            Click Element    id=complexity_High_2
        END
    END
    IF    '${Candidate}' != 'None'
        Click Element By Locator    createTestPlan    candidateCollapBtn    
        ${CandidateCheckBox}    Set Variable    //input[@id="candidate_${Candidate}_1"]
        Wait Until Element Is Visible    ${CandidateCheckBox}    timeout=10s
        Click Element   ${CandidateCheckBox}
    END
 
    # Apply filter
    Click Element    id=applyFilterTestCaseBtn
    Sleep    2s

Reset Test Case Filter In Dialog
    [Documentation]    Reset all filters in Add Test Case dialog
    Click Element    id=openTestCaseFilterBtn
    Wait Until Element Is Visible    id=resetFilterTestCaseBtn    timeout=10s
    Click Element    id=resetFilterTestCaseBtn
    Click Element    id=applyFilterTestCaseBtn
    Sleep    2s

Create Test Plan With Test Set And Attachment
    [Documentation]    Fill out the test plan form fields with provided values.
    [Arguments]        ${testPlanName}    ${tpSummary}    ${test_set_name}    ${file_name}    ${RDP_ID}=${None}
    Input Field                     createTestPlan          testPlanNameInput                 ${testPlanName}
    Input Field                     createTestPlan          testPlanSummaryInput              ${tpSummary}
    IF    $RDP_ID != $None
        Click Element By Locator    createTestPlan    serviceDeliverID
        Click Element By Locator    createTestPlan    serviceDeliverID
        Select Dropdown Option    createTestPlan    serviceDeliverID    ${tp_sdp_id}
        Wait Until Page Contains    ${tp_sdp_id}    timeout=20s
    END
    Select Test Plan Status         createTestPlan          testPlanStateDropdown             testPlanStateDropdownActive
    # Select Test Plan Status
    Select Test Plan Status    createTestPlan    testPlanStateDropdown    testPlanStateDropdownActive

    ${testPlanDate}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d")    modules=datetime

    # Set Start Date
    ${testPlanStartDate}     GET IDENTIFIERS     createTestPlan        testPlanStartDate
    Wait Until Page Contains Element  ${testPlanStartDate}
    Click Element    ${testPlanStartDate}
    Input Text    locator=${testPlanStartDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']

    # Set End Date
    ${testPlanEndDate}     GET IDENTIFIERS     createTestPlan    testPlanEndDate
    Wait Until Page Contains Element    ${testPlanEndDate}
    Click Element    ${testPlanEndDate}
    Input Text    locator=${testPlanEndDate}    text=${testPlanDate}
    ${isVisible}  Run Keyword And Return Status  Element Should Be Visible  xpath=//button[@type='button' and normalize-space(text())='close']
    Run Keyword If  ${isVisible}  Click Element  xpath=//button[@type='button' and normalize-space(text())='close']

    # Add Test Cases
    Add Test Cases

    ${path}    Set Variable    ${EXECDIR}${/}Resources
    ${import_file_path}    Set Variable    ${path}${/}${file_name}
    OperatingSystem.File Should Exist    ${import_file_path}
    # Get the full path of the XML file to upload
    Log    File path: ${import_file_path}
    # Upload the robot file
    ${uploadFile}    GET IDENTIFIERS    createTestCase    uploadFile
    Upload File    locator_type=xpath    locator_value=${uploadFile}    file_path=${import_file_path}
    Sleep    1s
    Wait Until Page Contains    ${file_name}    timeout=30s
    Create Test Set    ${test_set_name}

    Wait Until Page Contains    Test plan added successfully    timeout=20s
    Wait Until Page Does Not Contain    Test plan added successfully    timeout=30s
    # Log To Report    Test plan ${testPlanName} added successfully
    Log To Console    Test plan ${testPlanName} added successfully

Click Import Test Plan From Other Project Button
    [Documentation]    Clicks on the 'Import test plan from other project' button on the Test Plan page.
    Click Element By Locator    createTestPlan    addTestPlanButton
    Click Element By Locator    createTestPlan    importTPProjectBtn
    Log    Successfully clicked 'Import test plan from other project' button.

Search And Import Test Plan From Other Project
    [Arguments]    ${project_name}    ${test_plan_name}
    ${search_project_input}    GET IDENTIFIERS    ImportTPProject    searchProjectInput
    Input Text    ${search_project_input}    ${project_name}
    Press Keys    ${search_project_input}    ENTER
    Sleep    5s
    Wait Until Element Is Visible    //div[@class="import-test-plan-project-name" and text()="${project_name}"]
    Click Element    //div[@class="import-test-plan-project-name" and text()="${project_name}"]
    Click Element By Locator    ImportTPProject    nextBtn
    ${search_testplan_input}    GET IDENTIFIERS    ImportTPProject    searchTPInput
    Input Text    ${search_testplan_input}    ${test_plan_name}
    Press Keys    ${search_testplan_input}    ENTER
    Sleep    5s
    Wait Until Element Is Visible    //div[@class="import-test-plan-test-plan-name" and text()="${test_plan_name}"]
    Click Element    //div[@class="import-test-plan-test-plan-name" and text()="${test_plan_name}"]
    Click Element By Locator    ImportTPProject    nextBtn
    Click Element By Locator    ImportTPProject    importBtn
    Wait Until Page Contains    Test plan imported successfully.
    Sleep    3s

Verify Test Plan Imported Success
    [Arguments]    ${test_plan_name}    ${test_set_name}    ${file_name}
    Element Should Be Visible    //div[@id="testPlanList"]//h6[text()="${test_plan_name}"]
    Click Element    //div[@id="testPlanList"]//h6[text()="${test_plan_name}"]
    Sleep    3s
    Element Should Be Visible    //div[@id="testSetCollapBtn"]//span[text()="${test_set_name}"]
    Element Should Be Visible    //div[@class="file-name"]//span[text()="${file_name}"]