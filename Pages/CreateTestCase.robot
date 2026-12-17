*** Settings ***
Library     SeleniumLibrary
Library     DateTime
Library     OperatingSystem
Library     ../Common/functions.py
Resource    ../Common/Common.robot
Resource    ../Common/CommonKeywords.robot
Resource    ProjectFunctions.robot
Library     ../Common/CustomSeleniumActions.py
Library     String
Library     nta_base.NtaCommon


*** Keywords ***
Click Create Test Case Button
    [Documentation]    Click "CREATE TEST CASE" button when navigate to test case tab.
    ${addProjectButton}    GET IDENTIFIERS    testCasesPage    addButton

    # Wait for the button to be visible and clickable
    ${button_present}    Run Keyword And Return Status
    ...    Wait Until Page Contains Element
    ...    ${addProjectButton}
    ...    timeout=20s
    IF    not ${button_present}
        Fail    'Create Test Case' button not found or not visible within the timeout.
    END

    # Attempt to click the button
    ${click_success}    Run Keyword And Return Status    Click Element    ${addProjectButton}
    IF    not ${click_success}
        Fail    Failed to click 'Create Test Case' button.
    END

    # Provide a delay to ensure subsequent actions are not rushed
    Sleep    4s
    Log    Successfully clicked 'Create Test Case' button.    INFO

Delete Test Case
    [Documentation]    Clicks on the specified menu item after right-clicking on a test case.
    [Arguments]    ${test_case_name}

    Right Click Test Case    ${test_case_name}
    Sleep    2s
    Click Element By Locator   createTestCase    deleteTestCaseMenu
    CONFIRM DELETE
    Sleep    3s
    Log    Successfully delete test case: ${test_case_name}

Fill Test Case Details
    [Documentation]    Fill out the test case form fields with provided values.
    [Arguments]
    ...    ${title}
    ...    ${case_Summary}
    ...    ${estimatedtime}
    ...    ${estimatedtimeAuto}
    ...    ${priority}
    ...    ${complexity}
    ...    ${case_template}
    ...    ${mode}
    ...    ${tc_status}
    Input Field    createTestCase    titleInput    ${title}
    Input Field    createTestCase    summaryInput    ${case_Summary}
    Input Field    createTestCase    estimatedTimeInput    ${estimatedtime}
    Input Field    createTestCase    estimatedTimeInputAuto    ${estimatedtimeAuto}
    Select Dropdown Option    createTestCase    templateDropdown    ${case_template}
    Select Dropdown Option    createTestCase    modeSelect    ${mode}
    Select Dropdown Option    createTestCase    statusDropdown    ${tc_status}
    Select Dropdown Option    createTestCase    priorityDropdown    ${priority}
    Select Dropdown Option    createTestCase    prioritComplexity    ${complexity}

Attach Robot File
    [Documentation]    Attach a Robot file to the file uploader.
    [Arguments]    ${tc_auto_file_name}    ${sub_directory}=Resources    ${update_mode}=False
    ${path}    Set Variable    ${EXECDIR}${/}${sub_directory}
    ${import_file_path}    Set Variable    ${path}${/}${tc_auto_file_name}
    OperatingSystem.File Should Exist    ${import_file_path}
    # Get the full path of the XML file to upload
    Log    File path: ${import_file_path}
    # Upload the robot file
    ${uploadFile}    GET IDENTIFIERS    createTestCase    uploadFile
    Upload File    locator_type=xpath    locator_value=${uploadFile}    file_path=${import_file_path}
    Sleep    1s
    # ${success_message_xpath}    Set Variable    //label[contains(text(), ${tc_auto_file_name})]
    # Wait Until Element Is Visible    xpath=${success_message_xpath}    30s
    IF     '${update_mode}'=='True'
        ${uploadBtn}    GET IDENTIFIERS    createTestCase    uploadFileBtn
        Click Element    ${uploadBtn}
        sleep    5s
    END
    Wait Until Page Contains    ${tc_auto_file_name}    timeout=30s
    Log    robot file added!

Attach Invalid File
    [Documentation]    Attach a Robot file to the file uploader.
    [Arguments]    ${tc_auto_file_name}    ${sub_directory}=Resources
    ${path}    Set Variable    ${EXECDIR}${/}${sub_directory}
    ${import_file_path}    Set Variable    ${path}${/}${tc_auto_file_name}
    OperatingSystem.File Should Exist    ${import_file_path}
    # Get the full path of the XML file to upload
    Log    File path: ${import_file_path}
    # Upload the robot file
    ${uploadFile}    GET IDENTIFIERS    createTestCase    uploadFile
    Upload File    locator_type=xpath    locator_value=${uploadFile}    file_path=${import_file_path}    wait_for_element=//label[contains(text(),'- Error:')]

Import Test Case From Another Project
    [Documentation]    Clicks on Import Test Case from Another Project after right-clicking on the existing test project.
    [Arguments]    ${srcProject}
    Click On Import Test Case from Another Project
    Sleep    8s
    Search For Test Case    ${srcProject}

    ${filterTestCaseTitle}    GET IDENTIFIERS    createTestCase    filterTestCaseTitle
    Wait Until Page Contains Element    ${filterTestCaseTitle}    timeout=15s
    Sleep    15s
    # Get cases number
    ${originTcNumber}    GET IDENTIFIERS    createTestCase    originTcNum
    ${originTcNum}    Get Text    ${originTcNumber}

    ${selectTestCase}    Set Variable    //*[@id="treechecked"]
    Wait Until Page Contains Element    ${selectTestCase}    timeout=15s
    Select Checkbox    ${selectTestCase}

    Click Element By Locator    createTestCase    importButton
    Wait Until Page Contains    Test Case Imported Successfully    timeout=300s
    Wait Until Page Does Not Contain   Test Case Imported Successfully    timeout=20s
    RETURN    ${originTcNum}

Import Test Suite From Another Project
    [Documentation]    Clicks on Import Test Suite from Another Project after right-clicking on the existing test project.
    [Arguments]    ${srcProject}
    Click On Import Test Suite from Another Project
    Search For Test Suite    ${srcProject}

    ${filterTestCaseTitle}    GET IDENTIFIERS    createTestCase    filterTestCaseTitle
    Wait Until Page Contains Element    ${filterTestCaseTitle}    timeout=15s

    # Get cases number
    ${originTcNumber}    GET IDENTIFIERS    createTestCase    originTcNum
    ${originTcNum}    Get Text    ${originTcNumber}

    ${selectTestCase}    Set Variable    //*[@id="treechecked"]
    Wait Until Page Contains Element    ${selectTestCase}    timeout=15s
    Select Checkbox    ${selectTestCase}

    Click Element By Locator    createTestCase    importButton
    Wait Until Page Contains    Test Suite Imported Successfully    timeout=60s
    Wait Until Page Does Not Contain   Test Suite Imported Successfully    timeout=20s
    Log To Console    Test suite imported successfully
    RETURN    ${originTcNum}

Update Test Cases File Name
    [Documentation]    Click target Test cases from Test Case Page.
    [Arguments]    ${CaseName}
    Click Element    xpath=//span[contains(text(), "${CaseName}")]
    Click Element By Locator    createTestCase    editTestCase
    Input Field    createTestCase    fieName    ${CaseName}.robot
    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Contains    ${CaseName}.robot    timeout=10s

Get TC numbers
    [Documentation]    Get test cases number from the statiscic following the test project name.
    [Arguments]    ${TcData}
    ${match}    Get Regexp Matches    ${TcData}    \\d+
    ${TcNum}    Set Variable    ${match}[-1]
    RETURN    ${TcNum}

Click And Import From TestLink
    [Documentation]    Clicks on Import From TestLink after right-clicking on the existing test project.

    ${importFromTestLink}    GET IDENTIFIERS    createTestCase    importFromTestLink
    Right Click Test Case Tree Title
    Sleep    2s
    Wait Until Element Is Visible    ${importFromTestLink}    timeout=25s
    Click Element    ${importFromTestLink}

    Wait Until Element Is Visible    xpath=//span[normalize-space(text())='Click']    timeout=15s

Click On Import Test Case from Another Project
    [Documentation]    Clicks on Import Test Case from Another Project button.
    # Right-click on the test case title
    Right Click Test Case Tree Title
    # Locate and click the "Import Test Case from Another Project" menu item
    Click Element By Locator    createTestCase    importTestCaseFromAnotherProject
    Log    Successfully clicked on "Import Test Case from Another Project"

Click On Import Test Suite from Another Project
    [Documentation]    Click On Import Test Suite from Another Project button.
    # Right-click on the test case title
    Right Click Test Case Tree Title
    # Locate and click the "Import Test Case from Another Project" menu item
    Click Element By Locator    createTestCase    importTestSuiteFromAnotherProject
    Log    Successfully clicked on "Import Test Suite from Another Project"

Search For Test Case
    [Documentation]    Enters a search term in the search box to locate test cases by the given project name.
    [Arguments]    ${project_name}
    # Locate and click the search input element
    Click Element By Locator    createTestCase    selectProject
    # Input the project name into the search field and press RETURN to trigger search
    Wait Until Element Is Visible
    ...    (//label[normalize-space(text())='Import Test Case From Another Project']/following::input)[1]
    ...    timeout=30s
    Input Text
    ...    xpath=(//label[normalize-space(text())='Import Test Case From Another Project']/following::input)[1]
    ...    ${project_name}
    Click Element    xpath=(//div[@role='option'])[1]
    Log    Searched for project: ${project_name}.

    # Wait for dynamic search results to load and be visible
    Sleep    2s    # Adjust this sleep time as needed based on the page's response time

Search For Test Suite
    [Documentation]    Enters a search term in the search box to locate test cases by the given project name.
    [Arguments]    ${project_name}
    # Locate and click the search input element
    Click Element By Locator    createTestCase    selectProject

    # Input the project name into the search field and press RETURN to trigger search
    Wait Until Element Is Visible
    ...    (//label[normalize-space(text())='Import Test Suite From Another Project']/following::input)[1]
    ...    timeout=30s
    Input Text
    ...    xpath=(//label[normalize-space(text())='Import Test Suite From Another Project']/following::input)[1]
    ...    ${project_name}
    Wait Until Element Is Visible    xpath=(//div[@role='option'])[1]
    Click Element    xpath=(//div[@role='option'])[1]
    Log    Searched for project: ${project_name}.

    # Wait for dynamic search results to load and be visible
    Sleep    2s    # Adjust this sleep time as needed based on the page's response time

Right Click Test Case Tree Title
    [Documentation]    Right-clicking on the existing test project and open the context menu.

    ${testCaseTreeTitle}    GET IDENTIFIERS    createTestCase    testCaseTreeTitle
    ${testCaseTree}    Set Variable    ${testCaseTreeTitle}
    # Wait until the test case tree title is present
    Wait Until Page Contains Element    ${testCaseTree}    timeout=25s

    # Perform a right-click action (context menu)
    Open Context Menu    ${testCaseTree}

Click Test Suite
    [Documentation]    Clicks and open the test suite by its name.
    [Arguments]    ${test_suite_name}
    ${testSuiteSpan}    Set Variable    xpath=//span[span/span[contains(text(), '${test_suite_name}')]]
    Wait Until Page Contains Element   ${testSuiteSpan}    timeout=10s
    Wait Until Element Is Visible    ${testSuiteSpan}    timeout=10s
    Wait Until Element Is Enabled    ${testSuiteSpan}    timeout=10s
    Click Element    ${testSuiteSpan}

Right Click Test Suite
    [Documentation]    Right-clicking on the existing test suite and open the context menu.
    [Arguments]    ${test_suite_name}
    ${testSuiteSpan}    Set Variable    xpath=//span[contains(text(), '${test_suite_name}')]
    Wait Until Page Contains Element    ${testSuiteSpan}    timeout=10s
    Wait Until Element Is Visible    ${testSuiteSpan}    timeout=10s
    Wait Until Element Is Enabled    ${testSuiteSpan}    timeout=10s
    Open Context Menu    ${testSuiteSpan}

Import Test Case From A File
    [Documentation]    Upload and import the XML file.
    [Arguments]    ${xmlFileName}    ${sub_directory}=Resources
    Click And Import From TestLink
    ${path}    Set Variable    ${EXECDIR}${/}${sub_directory}
    ${import_file_path}    Set Variable    ${path}${/}${xmlFileName}
    OperatingSystem.File Should Exist    ${import_file_path}
    # Get the full path of the XML file to upload
    Log    File path: ${import_file_path}

    # Upload the XML file
    Upload File
    ...    locator_type=xpath
    # ...    locator_value=//label[contains(.,'Import file *')]/following::input
    ...    locator_value=//input[@type='file']    
    ...    file_path=${import_file_path}

    Click Element By Locator    createTestCase    importButton
    Wait Until Page Contains    Test Case Imported Successfully.    timeout=90s
    Wait Until Page Does Not Contain    Test Case Imported Successfully.    timeout=20s
    Log To Console    Test case imported successfully

Add A Test Case and Attach A File
    [Documentation]    Create a new test case with a xml file attached.
    [Arguments]
    ...    ${title}
    ...    ${summary}
    ...    ${estimatedtime}
    ...    ${estimatedtimeAuto}
    ...    ${priority}
    ...    ${complexity}
    ...    ${template}
    ...    ${mode}
    ...    ${status}
    ...    ${robot_file}
    ...    ${robot_file2}=false
    Click Create Test Case Button
    Fill Test Case Details
    ...    ${title}
    ...    ${summary}
    ...    ${estimatedtime}
    ...    ${estimatedtimeAuto}
    ...    ${priority}
    ...    ${complexity}
    ...    ${template}
    ...    ${mode}
    ...    ${status}
    Attach Robot File    ${robot_file}
    IF    "${robot_file2}" != "false"
        Attach Robot File    ${robot_file2}
    END
    Click Create Button    createTestCase    createTestCaseButton
    # deal with firefox double click issue
    IF    '${browser}' == 'firefox'    Handle Browser Error Dialog

    Wait Until Page Contains    ${title}    timeout=30s
    Log To Console    Test Case ${title} Added Successfully
    # Log To Report    Test Case ${title} Added Successfully

Create Test Case From Sync
    [Documentation]    Create new test case with origin test case id sync.
    [Arguments]    ${origin_test_case}
    Click Create Test Case Button
    Input Field    createTestCase    originTCID    ${origin_test_case}
    Click Element By Locator    createTestCase    checkButton
    Select Dropdown Option    createTestCase    versionDropdown    1
    Click Element By Locator    createTestCase    syncButton
    Click Create Button    createTestCase    createTestCaseButton
    Wait Until Page Contains    Test case added successfully    timeout=10s
    Wait Until Page Does Not Contain    Test case added successfully    timeout=10s
    # Log To Report    Add Test Case from origin ${origin_test_case}
   

Handle Browser Error Dialog
    [Documentation]    deal with firefox double click issue
    ${error_label_xpath}    Set Variable
    ...    //label[@data-component-id="nokia-react-components-dialogcontent-label" and contains(text(), "Error")]
    ${ok_button_xpath}    Set Variable
    ...    //button[@data-component-id="nokia-react-components-modalalerterror-okay" and text()="Ok"]
    # Wait Until Page Contains Element    ${error_label_xpath}    timeout=10
    Sleep    5s
    ${error_present}    Run Keyword And Return Status    Page Should Contain Element    ${error_label_xpath}

    IF    ${error_present}
        Wait Until Element Is Visible    ${ok_button_xpath}    timeout=10
        Scroll Element Into View    ${ok_button_xpath}
        Mouse Over    ${ok_button_xpath}
        Mouse Down    ${ok_button_xpath}
        Sleep    0.2s
        Mouse Up    ${ok_button_xpath}
    END

Add A Test Case with File URL
    [Documentation]    Create a new test case with robot file URL filled.
    [Arguments]
    ...    ${title}
    ...    ${summary}
    ...    ${estimatedtime}
    ...    ${estimatedtimeAuto}
    ...    ${priority}
    ...    ${complexity}
    ...    ${template}
    ...    ${mode}
    ...    ${status}
    ...    ${robot_file_url}
    Click Create Test Case Button
    Fill Test Case Details
    ...    ${title}
    ...    ${summary}
    ...    ${estimatedtime}
    ...    ${estimatedtimeAuto}
    ...    ${priority}
    ...    ${complexity}
    ...    ${template}
    ...    ${mode}
    ...    ${status}
    Input Field    createTestCase    filesURL    ${robot_file_url}
    Click Create Button    createTestCase    createTestCaseButton
    Wait Until Page Contains    ${title}    timeout=30s
    Log To Console    Test Case ${title} Added Successfully
    # Log To Report    Test Case ${title} Added Successfully

Add A Test Case with CustomerTCID
    [Documentation]    Create a new test case with robot file URL filled.
    [Arguments]
    ...    ${title}
    ...    ${summary}
    ...    ${estimatedtime}
    ...    ${estimatedtimeAuto}
    ...    ${priority}
    ...    ${complexity}
    ...    ${template}
    ...    ${mode}
    ...    ${status}
    ...    ${customer_tcid}
    Click Create Test Case Button
    Fill Test Case Details
    ...    ${title}
    ...    ${summary}
    ...    ${estimatedtime}
    ...    ${estimatedtimeAuto}
    ...    ${priority}
    ...    ${complexity}
    ...    ${template}
    ...    ${mode}
    ...    ${status}
    Input Field    createTestCase    customerTCID    ${customer_tcid}
    Click Create Button    createTestCase    createTestCaseButton
    Wait Until Page Contains    Test case added successfully    timeout=10s
    Wait Until Page Does Not Contain    Test case added successfully    timeout=10s
    Log To Console    Test Case ${title} Added Successfully

Verify No Rights To Create TC
    [Documentation]    Verify the user doesn't have permission to create new test cases
    ${addProjectButton}    GET IDENTIFIERS    testCasesPage    addButton
    # Wait for the button to be visible and clickable
    ${button_present}    Run Keyword And Return Status
    ...    Wait Until Page Contains Element
    ...    ${addProjectButton}
    ...    timeout=20s
    IF    not ${button_present}
        Log    'Create Test Case' button not found, no rights to create test case.
    ELSE
        Fail    The user can create new test cases, it's not as expected.
    END
    # [Arguments]
    # ...    ${title}
    # ...    ${summary}
    # ...    ${estimatedtime}
    # ...    ${estimatedtimeAuto}
    # ...    ${priority}
    # ...    ${complexity}
    # ...    ${template}
    # ...    ${mode}
    # ...    ${status}
    # ...    ${robot_file}
    # Click Create Test Case Button
    # Fill Test Case Details
    # ...    ${title}
    # ...    ${summary}
    # ...    ${estimatedtime}
    # ...    ${estimatedtimeAuto}
    # ...    ${priority}
    # ...    ${complexity}
    # ...    ${template}
    # ...    ${mode}
    # ...    ${status}
    # Attach Robot File    ${robot_file}
    # Click Create Button    createTestCase    createTestCaseButton
    # ${testPlanNoRights}    GET IDENTIFIERS    createTestPlan    testPlanNoRights
    # ${isNoRightsToUpdate}    Run Keyword And Return Status
    # ...    Wait until element is visible
    # ...    ${testPlanNoRights}
    # ...    timeout=10
    # IF    not ${isNoRightsToUpdate}
    #     Fail    Error: Guest user should have no rights to update!!
    # END
    # Click Element By Locator    createTestPlan    testPlanNoRightsOKButton

Verify Test Case Number Is As Expected
    [Arguments]    ${expected test number}
    ${full_text}    Get Text    xpath=//div[@role='treeitem']
    ${extracted_text}    Fetch From Right    ${full_text}    (
    ${extracted_text}    Fetch From Left    ${extracted_text}    )
    ${extracted_number}    Convert To Integer    ${extracted_text}
    ${expected number}    Convert To Integer    ${expected test number}
    Should Be Equal    ${extracted_number}    ${expected number}    msg=Extracted number is not right

Compare Test Cases Numbers
    [Arguments]    ${expected test number}
    ${full_text}    Get Text    xpath=//div[@role='treeitem']
    ${extracted_text}    Fetch From Right    ${full_text}    (
    ${extracted_text}    Fetch From Left    ${extracted_text}    )
    ${extracted_number}    Convert To Integer    ${extracted_text}
    ${expected number}    Convert To Integer    ${expected test number}
    Should Be True
    ...    ${extracted_number} > ${expected number}
    ...    msg=Extracted number is not greater than expected number

Create New Test Suite
    [Arguments]    ${project_name}    ${test_suite_name}
    ${project_element_xpath}    Set Variable    xpath=//span[contains(text(),'${project_name}')]/parent::div
    ${add_test_suite_xpath}    Set Variable
    ...    xpath=//span[text()='Add Test Suite' and @class='context-menu-title']/parent::div
    ${modal_dialog_xpath}    Set Variable    xpath=//div[contains(@data-testid, "nokia-react-components-modaldialog")]
    ${input_field_xpath}    Set Variable    ${modal_dialog_xpath}/div/div/div[2]/form/div[1]/div/input
    ${submit_button_xpath}    Set Variable    ${modal_dialog_xpath}/div/div/div[2]/form/div[2]/div[1]/div[2]/button[2]

    # Wait for and interact with the project element
    Wait Until Page Contains Element    ${project_element_xpath}
    Wait Until Element Is Enabled    ${project_element_xpath}
    Open Context Menu    ${project_element_xpath}
    # Wait for and click the "Add Test Suite" option
    Wait Until Page Contains Element    ${add_test_suite_xpath}
    Wait Until Element Is Enabled    ${add_test_suite_xpath}
    Click Element    ${add_test_suite_xpath}
    # Input the test suite name
    Input Text    ${input_field_xpath}    ${test_suite_name}
    # Click the submit button
    Click Element By Locator    createTestCase    TestSuiteCreateButton
    Wait Until Page Contains    Test suite added successfully    timeout=20s
    Wait Until Page Does Not Contain    Test suite added successfully    timeout=20s
    # Log To Report    Test suite ${test_suite_name} added into project ${project_name} successfully

Test Case Move To Suite
    [Arguments]    ${path1}    ${path2}   
    ${TCRoot}    Set Variable    xpath=//span[contains(text(), '${path1}')]
    Wait Until Element Is Visible    ${TCRoot}    timeout=10s

    # ${TCSuite}    Set Variable    xpath=//span[contains(text(), '${path2}')]
    ${TCSuite}    Set Variable    xpath=//span[span/span[contains(text(), '${path2}')]]
    Wait Until Element Is Visible    ${TCSuite}    timeout=10s

    Drag And Drop    ${TCRoot}     ${TCSuite}
#    Wait Until Page Contains    Test case moved successfully.    timeout=10s
#    Wait Until Page Does Not Contain    Test case moved successfully.    timeout=10s

Test Case Move To Root Node
    [Arguments]    ${ProjectName}    ${path1}
    ${TCRoot}    Set Variable    xpath=//span[contains(text(), '${path1}')]
    Wait Until Element Is Visible    ${TCRoot}    timeout=10s

    ${TCTreeItem}    Set Variable    xpath=//div[@role='treeitem']//span[contains(text(), '${ProjectName}')]/ancestor::div[@role='treeitem']
    Wait Until Element Is Visible    ${TCTreeItem}    timeout=10s

    Drag And Drop    ${TCRoot}     ${TCTreeItem} 
#    Wait Until Page Contains    Test case moved successfully.    timeout=10s
#    Wait Until Page Does Not Contain    Test case moved successfully.    timeout=10s

Copy Test Case From Suite
    [Arguments]    ${src_suite_name}    ${dst_suite_name}    ${test_case}
    Right Click Test Suite    ${src_suite_name}
    Click Element By Locator    createTestCase    copyTestCaseWithinProject
    ${search_bar}    GET IDENTIFIERS    createTestCase    searchUnderCopyTestCase
    Wait Until Page Contains Element    ${search_bar}    timeout=5s
    Input Text    ${search_bar}    ${test_case}
    Press Keys    ${search_bar}    ENTER
    Click Element    xpath=//span[contains(normalize-space(.), "${test_case}")]/ancestor::div[@role="treeitem"][1]//span[contains(@class, "rc-tree-checkbox")]
    Click Element    xpath=//span[normalize-space(.)="${dst_suite_name}"]/ancestor::div[contains(@class,"TreeLabel__TreeLabelDiv")][1]//input[@type="checkbox"]    
    Click Element By Locator    createTestCase    copyTestCaseButton
    Wait Until Page Contains    Test cases copied successfully    timeout=20s
    Wait Until Page Does Not Contain    Test cases copied successfully    timeout=20s
    # Log To Report    Test case ${test_case} copied from suite ${src_suite_name} to suite ${dst_suite_name} successfully

Delete Test Case From Test Suite
    [Arguments]    ${suite_name}    ${test_case}
    Click Test Suite    ${suite_name}
    Right Click Test Case    ${test_case}
    Click Element By Locator    createTestCase    deleteTestCaseMenu
    CONFIRM DELETE
    Wait Until Page Contains    Test case deleted successfully    timeout=20s
    Wait Until Page Does Not Contain    Test case deleted successfully    timeout=20s
    # Log To Report    Test case ${test_case} deleted from suite ${suite_name} successfully

Delete Multiple Test Cases
    [Arguments]    @{test_cases}
    Click Element By Locator    createTestCase    arrowExpand
    ${arrowCollapse}    GET IDENTIFIERS    createTestCase    arrowCollapse
    Wait Until Page Contains Element    ${arrowCollapse}

    Right Click Test Case Tree Title
    Sleep    2s
    Click Element By Locator    createTestCase    delMultipleTestCases
    FOR    ${test_case}    IN    @{test_cases}
        ${checkbox}    Get WebElement
        ...    //span[contains(text(), "${test_case}")]/ancestor::div[@role="treeitem"]//span[@role="checkbox"]
        Wait Until Element Is Enabled    ${checkbox}
        Select Checkbox    ${checkbox}
    END
    Click Element By Locator    createTestCase    delMultipleIcon
    CONFIRM DELETE
    Wait Until Page Contains    Deleted successfully    timeout=20s
    Wait Until Page Does Not Contain    Deleted successfully    timeout=20s

Delete Test Suite
    [Arguments]    ${test_suite_name}
    Right Click Test Suite    ${test_suite_name}
    Click Element By Locator    createTestCase    delTestSuite
    CONFIRM DELETE
    Wait Until Page Contains    Test suite deleted successfully    timeout=20s
    Wait Until Page Does Not Contain    Test suite deleted successfully    timeout=20s
    # Log To Report    Test suite ${test_suite_name} deleted successfully

Click Test Case
    [Arguments]    ${test_case_name}
    ${testCaseLoc}    Set Variable    xpath=//span[contains(text(), '${test_case_name}')]
    Wait Until Page Contains Element    ${testCaseLoc}        timeout=15s
    Wait Until Element Is Visible       ${testCaseLoc}        timeout=10s
    Wait Until Element Is Enabled       ${testCaseLoc}       timeout=10s
    Click Element    ${testCaseLoc}


Right Click Test Case
    [Arguments]    ${test_case_name}
    ${testCaseMenu}    Set Variable    xpath=//span[contains(text(), '${test_case_name}')]
    Wait Until Page Contains Element    ${testCaseMenu}        timeout=15s
    Wait Until Element Is Enabled       ${testCaseMenu}       timeout=10s
    Wait Until Element Is Visible       ${testCaseMenu}        timeout=10s
    Open Context Menu    ${testCaseMenu}

Click Create Variable Map From Context Menu
    [Arguments]    ${project_profix}
    ${variableMenu}    Set Variable    xpath=//span[div/span[contains(text(), '${project_profix}')]]
    Wait Until Page Contains Element    ${variableMenu}        timeout=15s
    Wait Until Element Is Enabled       ${variableMenu}       timeout=10s
    Wait Until Element Is Visible       ${variableMenu}        timeout=10s
    Open Context Menu    ${variableMenu}

    ${createVarMapBtn}    Set Variable    xpath=//div[@class="context-menu-item"][.//span[contains(., "Create variable map")]]
    Wait Until Page Contains Element    ${createVarMapBtn}        timeout=15s
    Wait Until Element Is Enabled       ${createVarMapBtn}       timeout=10s
    Wait Until Element Is Visible       ${createVarMapBtn}        timeout=10s
    Click Element    ${createVarMapBtn}

Perform drag and drop action in test sutie
    [Arguments]    ${test_case_name}
    Wait Until Page Contains Element    xpath=(//span[@class='rc-tree-switcher rc-tree-switcher-noop'])[2]      timeout=30s
    Right Click Test Case       ${test_case_name}
    ${moveTestCase}=        GET IDENTIFIERS    createTestCase     moveTestCase
    ${moveButton}=       GET IDENTIFIERS    createTestCase        moveButton
    Click Element    ${moveTestCase}
    Click Element    xpath=//span[contains(text(), '${test_move_suite}')]/ancestor::div[contains(@class, 'TreeLabel__TreeLabelDiv')]//input[@type='checkbox']
    Click Element    ${moveButton}
#    Wait Until Page Contains    Test case moved successfully.    timeout=10s
#    Wait Until Page Does Not Contain    Test case moved successfully.    timeout=10s

Select Test Case Version and set active  
    [Arguments]    ${TestCase_item}     ${Version_item}    ${TestSuite_item}
    Click Test Case    ${TestCase_item}
    Click Element By Locator    createTestCase    TC_VersionButton
    ${Version_Select_xpath}    Set Variable     xpath=//div[@data-component-id='nokia-react-components-dropdown-item1']//div[contains(@class, 'MenuItem__DefaultLabel-sc-1u8yerr-1') and text()='${Version_item}']
    Wait Until Page Contains Element    ${Version_Select_xpath}    timeout=30s
    Wait Until Element Is Visible    ${Version_Select_xpath}    timeout=10s
    Wait Until Element Is Enabled    ${Version_Select_xpath}    timeout=10s
    Click Element  ${Version_Select_xpath}

    Click Element By Locator    createTestCase    TC_Version_MoreButton    
    Click Element By Locator    createTestCase    TC_Version_ActiveButton
    Wait Until Page Contains    Version 2 now active    timeout=10s
    Wait Until Page Does Not Contain    Version 2 now active    timeout=10s

Create Variable Map
    [Arguments]    ${var_map_name}    ${project_profix}    ${test_case}    ${test_case_version}    ${test_case_robot}    ${var_key}    ${var_value}
    Click Element By Locator    createTestCase    variablesTabBtn
    Click Create Variable Map From Context Menu    ${project_profix}

    Input Field    createTestCase    variableMapName    ${var_map_name}
    
    Fetch Test Case in Variable Map    ${test_case}    ${test_case_version}    ${test_case_robot}

    Click Element By Locator    createTestCase    editVarButton
    Edit Test Case in Variable Map    ${var_key}    ${var_value}

    Wait Until Page Contains    Variables Map created successfully    timeout=10s
    Wait Until Page Does Not Contain    Variables Map created successfully    timeout=10s
    Log To Report    Variable Map ${var_map_name} created successfully


Edit Variable Map
    [Arguments]    ${var_map_name}    ${test_case}    ${test_case_version}    ${test_case_robot}    ${var_key}    ${var_value}
    #Click Element By Locator    createTestCase    listOfVariableMapBtn
    # Filter the variable map
    Input Field    createTestCase    varNameFilter    ${var_map_name}
    Click Element By Locator    createTestCase    varMoreButton
    Click Element By Locator    createTestCase    editVarButton
 
    Fetch Test Case in Variable Map    ${test_case}    ${test_case_version}    ${test_case_robot}
    # Filter test case ID
    Input Field    createTestCase    varTestIDFilter    ${test_case}
    
    Click Element By Locator    createTestCase    editVarButton
    # skip the Enter Encryption Key part
    Click Element By Locator    createTestCase    skipKeyButton
    Edit Test Case in Variable Map    ${var_key}    ${var_value}

    Wait Until Page Contains    Variables Map updated successfully    timeout=10s
    Wait Until Page Does Not Contain    Variables Map updated successfully    timeout=10s
    Log To Report    Variable Map ${var_map_name} updated successully

Delete Variable Map
    [Arguments]    ${var_map_name}
    #Click Element By Locator    createTestCase    listOfVariableMapBtn
    # Filter the variable map
    Input Field    createTestCase    varNameFilter    ${var_map_name}
    Click Element By Locator    createTestCase    varMoreButton
    Click Element By Locator    createTestCase    deleteVarButton
    CONFIRM DELETE
    Wait Until Page Contains    Variables Map deleted successfully
    Wait Until Page Does Not Contain    Variables Map deleted successfully
    Log To Report    Variable Map ${var_map_name} deleted successfully

Fetch Test Case in Variable Map
    [Arguments]    ${test_case}    ${test_case_version}    ${test_case_robot}
    Input Field    createTestCase    varTestCase    ${test_case}
    Click Element    xpath=(//div[@role='option'])[1]

    Input Field    createTestCase    varTestCaseVersion    ${test_case_version}
    Click Element    xpath=(//div[@role='option'])[1]

    Input Field    createTestCase    varTestCaseRobot    ${test_case_robot}
    Click Element    xpath=(//div[@role='option'])[1]

    Click Element By Locator    createTestCase    varTestCaseFetch

Edit Test Case in Variable Map
    [Arguments]    ${var_key}    ${var_value}
    ${three_dot_button}    Set Variable   xpath=//div[text()='${var_key}']/ancestor::div[@role='row']//button
    Click Element Until Enabled    ${three_dot_button}
    Click Element By Locator    createTestCase    vendorEditButton
    ${TEXT_AREA}    GET IDENTIFIERS    createTestCase    textArea
    Wait Until Element Is Enabled    ${TEXT_AREA}    timeout=10s
    Press Keys      ${TEXT_AREA}    CTRL+A    BACKSPACE  # Clear existing text
    # Simulate typing text into the Monaco Editor
    Press Keys    ${TEXT_AREA}    ${var_value}
    Click Element By Locator    createTestCase    updateVarButton
    Wait Until Page Contains    Field updated successfully    timeout=10s
    Wait Until Page Does Not Contain    Field updated successfully    timeout=10s
    Click Element By Locator    createTestCase    editVarSaveButton
    Click Create Button    createTestCase    createVariableMapButton

Edit Test Case And Add Text
    [Arguments]    ${append_text}
    Click Element By Locator    createTestCase    editTestCase
    ${SUMMARY_EDITOR_XPATH}    GET IDENTIFIERS    createTestCase    TC_SUMMARY_EDITOR
    Wait Until Element Is Visible    css=.ql-editor    timeout=10s
    Execute JavaScript    document.querySelector('.ql-editor').innerHTML += ' ${append_text}';

    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s
    Sleep    3s

Edit Test Case And Update Tag
    [Arguments]    ${tag}
    Click Element By Locator    createTestCase    editTestCase
    Click Element By Locator    createTestCase    inputTag
    Click Element By Locator    createTestCase    inputTag
    Input Field    createTestCase    inputTagText    ${tag}
    ${tagElement}    Set Variable    xpath=//span[normalize-space(text())='${tag}']
    Wait Until Element Is Visible    ${tagElement}    timeout=10s
    Wait Until Element Is Enabled    ${tagElement}    timeout=10s
    Click Element    ${tagElement}

    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Update Execution Type
    [Arguments]    ${execution_type}
    Click Element By Locator    createTestCase    editTestCase

    Select Dropdown Option    createTestCase    modeSelect    ${execution_type}

    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Update Status
    [Arguments]    ${tc_status}
    Click Element By Locator    createTestCase    editTestCase

    Select Dropdown Option    createTestCase    statusDropdown    ${tc_status}

    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Update Priority
    [Arguments]    ${priority}
    Click Element By Locator    createTestCase    editTestCase

    Select Dropdown Option    createTestCase    priorityDropdown    ${priority}

    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Update Complexity
    [Arguments]    ${complexity}
    Click Element By Locator    createTestCase    editTestCase

    Select Dropdown Option    createTestCase    prioritComplexity    ${complexity}

    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Update Attchment
    [Arguments]    ${attachment_file}
    Click Element By Locator    createTestCase    editTestCase

    Attach Robot File     ${attachment_file}        update_mode=True

    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Update CustomerTCID
    [Arguments]    ${customerTCID}
    Click Element By Locator    createTestCase    editTestCase
    ${cust_tcid}    GET IDENTIFIERS    createTestCase    customerTCID
    Wait Until Element Is Visible    ${cust_tcid}    timeout=10s
    Wait Until Element Is Enabled    ${cust_tcid}    timeout=10s
    Sleep    1s
    Press Keys      ${cust_tcid}    CTRL+A    BACKSPACE
    Input Text    ${cust_tcid}    ${customerTCID}
    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Update Precondition
    [Arguments]    ${precondition_name}    ${precondition_description_update}
    Click Element By Locator    createTestCase    editTestCase

    ${precondition_edit}    Set Variable    xpath=//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//button[@data-component-id='nokia-react-components-iconbutton']
    Click Element Until Enabled    ${precondition_edit}

    ${precondition_desc}    Set Variable    xpath=(//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//div[contains(@class,'ql-editor')])[2]
    Wait Until Element Is Visible    ${precondition_desc}    timeout=10s
    Wait Until Element Is Enabled    ${precondition_desc}    timeout=10s
    Scroll Element Into View    ${precondition_desc}
    Double Click Element    ${precondition_desc}
    Press Keys    ${precondition_desc}    CTRL+A
    Press Keys    ${precondition_desc}    BACKSPACE
    Input Text    ${precondition_desc}    ${precondition_description_update}
    Click Element    ${precondition_desc}
    # sleep 2 seconds then click the save button, otherwise the updated precondition will lost
    Sleep    2s
    Click Element    ${precondition_edit}
    Sleep    2s
    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case Precondition Then Cancel
    [Arguments]    ${precondition_name}    ${precondition_description_update}
    Click Element By Locator    createTestCase    editTestCase

    ${precondition_edit}    Set Variable    xpath=//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//button[@data-component-id='nokia-react-components-iconbutton']
    Click Element Until Enabled    ${precondition_edit}

    ${precondition_desc}    Set Variable    xpath=(//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//div[contains(@class,'ql-editor')])[2]
    Wait Until Element Is Visible    ${precondition_desc}    timeout=10s
    Wait Until Element Is Enabled    ${precondition_desc}    timeout=10s
    Scroll Element Into View    ${precondition_desc}
    Double Click Element    ${precondition_desc}
    Press Keys    ${precondition_desc}    CTRL+A
    Press Keys    ${precondition_desc}    BACKSPACE
    Input Text    ${precondition_desc}    ${precondition_description_update}
    Click Element    ${precondition_desc}
    # sleep 2 seconds then click the save button, otherwise the updated precondition will lost
    Sleep    2s
    ${precondition_cancel}    Set Variable    xpath=(//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//button[@data-component-id='nokia-react-components-iconbutton'])[2]
    Click Element    ${precondition_cancel}
    Sleep    2s
    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case Precondition Check Popup
    [Arguments]    ${precondition_name}    ${precondition_description_update}
    Click Element By Locator    createTestCase    editTestCase

    ${precondition_edit}    Set Variable    xpath=//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//button[@data-component-id='nokia-react-components-iconbutton']
    Click Element Until Enabled    ${precondition_edit}

    ${precondition_desc}    Set Variable    xpath=(//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//div[contains(@class,'ql-editor')])[2]
    Wait Until Element Is Visible    ${precondition_desc}    timeout=10s
    Wait Until Element Is Enabled    ${precondition_desc}    timeout=10s
    Scroll Element Into View    ${precondition_desc}
    Double Click Element    ${precondition_desc}
    Press Keys    ${precondition_desc}    CTRL+A
    Press Keys    ${precondition_desc}    BACKSPACE
    Input Text    ${precondition_desc}    ${precondition_description_update}
    Click Element    ${precondition_desc}
    # sleep 2 seconds then click the save button, otherwise the updated precondition will lost
    Sleep    2s
    Click Element By Locator    createTestCase    cancelTCButton
    
    Click Element By Locator    ModalDialog    closeButton

    Click Element By Locator    createTestCase    UpdateTCButton
    Click Element By Locator    ModalDialog    okayButton
    ${precondition_edit}    Set Variable    xpath=//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//button[@data-component-id='nokia-react-components-iconbutton']
    Click Element    ${precondition_edit}
    Sleep    2s  
    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Add Precondition
    [Arguments]    ${precondition_name}    ${precondition_description}
    Click Element By Locator    createTestCase    editTestCase

    Click Element By Locator    createTestCase    addPreconditionBtn

    ${preconditionNameInput}    GET IDENTIFIERS    createTestCase    preconditionNameEditor
    ${preconditionDescInput}    GET IDENTIFIERS    createTestCase    preconditionDescEditor
    Wait Until Element Is Enabled    ${preconditionNameInput}    timeout=10s
    Double Click Element    ${preconditionNameInput}
    Press Keys    ${preconditionNameInput}    ${precondition_name}
    Click Element    ${preconditionNameInput}
    

    Double Click Element    ${preconditionDescInput}
    Press Keys    ${preconditionDescInput}    ${precondition_description}
    Click Element    ${preconditionDescInput}
    # sleep 2 seconds then click the save button, otherwise the updated precondition will lost
    Sleep    2s
    ${precondition_edit}    Set Variable    xpath=//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//button[@data-component-id='nokia-react-components-iconbutton']
    Click Element Until Enabled    ${precondition_edit}
    Sleep    2s
    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Add Precondition Without Saving
    [Arguments]    ${precondition_name}    ${precondition_description}
    Click Element By Locator    createTestCase    editTestCase

    Click Element By Locator    createTestCase    addPreconditionBtn

    ${preconditionNameInput}    GET IDENTIFIERS    createTestCase    preconditionNameEditor
    ${preconditionDescInput}    GET IDENTIFIERS    createTestCase    preconditionDescEditor
    Wait Until Element Is Enabled    ${preconditionNameInput}    timeout=10s
    Double Click Element    ${preconditionNameInput}
    Press Keys    ${preconditionNameInput}    ${precondition_name}
    Click Element    ${preconditionNameInput}
    

    Double Click Element    ${preconditionDescInput}
    Press Keys    ${preconditionDescInput}    ${precondition_description}
    Click Element    ${preconditionDescInput}
    # sleep 2 seconds then click the save button, otherwise the updated precondition will lost
    Sleep    2s
    # Add preconditon but Without Saving
    # ${precondition_edit}    Set Variable    xpath=//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//button[@data-component-id='nokia-react-components-iconbutton']
    # Click Element Until Enabled    ${precondition_edit}
    # Sleep    2s
    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    You are still in editing precondition mode. Please save your changes before proceeding with submit.    timeout=10s
    Click Element By Locator    ModalDialog    okayButton
    ${precondition_edit}    Set Variable    xpath=//p[contains(text(),'${precondition_name}')]/ancestor::div[@class='d-flex']//button[@data-component-id='nokia-react-components-iconbutton']
    Click Element    ${precondition_edit}
    Sleep    2s  
    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Select Preconditions
    [Arguments]    ${precondition_description}
    Click Element By Locator    createTestCase    editTestCase

    Wait Until Page Contains    ${precondition_description}    timeout=10s
    Click Element By Locator    createTestCase    selectPreconditionBtn

    ${precondition_1}    Set Variable    xpath=(//p[contains(text(),'${precondition_description}')])[2]
    Click Element Until Enabled    ${precondition_1}
    Sleep    2s

    Click Element By Locator    createTestCase    removePreBtn
    Click Element By Locator    createTestCase    finishPreBtn

    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Edit Test Case And Update Candidate for Standardization
    [Arguments]    ${candidate}
    Click Element By Locator    createTestCase    editTestCase

    Select Dropdown Option    createTestCase    candidateSelect    ${candidate}

    Click Element By Locator    createTestCase    UpdateTCButton
    Wait Until Page Contains    Test case updated successfully.    timeout=10s
    Wait Until Page Does Not Contain    Test case updated successfully.    timeout=10s

Verify Template Used In Test Case
    [Arguments]    @{custom_field}
    FOR    ${type}    IN    @{custom_field}
        Wait Until Page Contains    ${type}        
    END
    Log To Report    Template Used In Test Case successfully.

Verify Error When Duplicate Test Suite Name Exists
    [Documentation]    Validates error message for duplicate test suite    
    Wait Until Element Is Visible    xpath=//label[text()='Error']    timeout=10s    error=Test FAILED: Expected error dialog was not displayed  
    ${error_text}    Get Text    xpath=//label[text()='Error']   

    Execute JavaScript    document.evaluate('//button[@data-component-id="nokia-react-components-modalalerterror-okay"]', document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()
    Execute JavaScript    document.evaluate('//button[text()="Close"]', document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()

Create New Test Suite Without Result
    [Arguments]    ${project_name}    ${test_suite_name}
    ${project_element_xpath}    Set Variable    xpath=//span[contains(text(),'${project_name}')]/parent::div
    ${add_test_suite_xpath}    Set Variable
    ...    xpath=//span[text()='Add Test Suite' and @class='context-menu-title']/parent::div
    ${modal_dialog_xpath}    Set Variable    xpath=//div[contains(@data-testid, "nokia-react-components-modaldialog")]
    ${input_field_xpath}    Set Variable    ${modal_dialog_xpath}/div/div/div[2]/form/div[1]/div/input
    ${submit_button_xpath}    Set Variable    xpath=//button[@type='submit' and contains(@class, 'ActionComponent__ActionComponentDiv') and contains(@class, 'Button__StyledButton')]

    # Wait for and interact with the project element
    Wait Until Page Contains Element    ${project_element_xpath}
    Wait Until Element Is Enabled    ${project_element_xpath}
    Open Context Menu    ${project_element_xpath}
    # Wait for and click the "Add Test Suite" option
    Wait Until Page Contains Element    ${add_test_suite_xpath}
    Wait Until Element Is Enabled    ${add_test_suite_xpath}
    Click Element    ${add_test_suite_xpath}
    # Input the test suite name
    Input Text    ${input_field_xpath}    ${test_suite_name}
    # Click the submit button
    Click Element    ${submit_button_xpath}

Copy Test Suite
    [Arguments]    ${src_suite_name}    ${dst_suite_name}
    Right Click Test Suite    ${src_suite_name}
    Click Element By Locator    createTestCase    copyTestSuiteWithinProject
    Select Checkbox    xpath=//div[@id='${dst_suite_name}']/ancestor::div[contains(@class, 'TreeLabel__TreeLabelDiv')]/descendant::input[@type='checkbox']
    Click Element By Locator    createTestCase    copyTestCaseButton
    Wait Until Page Contains    Test suite copied successfully    timeout=15s
    Wait Until Page Does Not Contain    Test suite copied successfully    timeout=15s
    # Log To Report    Test case ${test_case} copied from suite ${src_suite_name} to suite ${dst_suite_name} successfully

Sort Test Case
    [Arguments]    ${sort_by}    ${order}=Ascending
    Click Element By Locator    createTestCase    sortTestCase
    Select Dropdown Option    createTestCase    selectSortBy    ${sort_by}
    IF    '${order}' == 'Descending'
        Click Element By Locator    createTestCase    sortTestCaseDescending
    END
    Click Element By Locator    createTestCase    saveOrderBtn
    Wait Until Page Contains    Test case sort successfully    timeout=10s
    Wait Until Page Does Not Contain    Test case sort successfully    timeout=10s

Filter Test Case By Tag
    [Arguments]    ${tag}
    Click Element By Locator    createTestCase    filterTestCase
    Click Element By Locator    createTestCase    filterByTag
    Input Field    createTestCase    searchFilterTag    ${tag}
    ${tagLocator}    Set Variable    xpath=//label[.//span[normalize-space(.)='${tag}']]//input[@type='checkbox']
    Wait Until Element Is Visible    ${tagLocator}    timeout=10s
    Wait Until Element Is Enabled    ${tagLocator}    timeout=10s
    Click Element    ${tagLocator}

    Click Element By Locator    createTestCase    applyFilterBtn

Filter Test Case By Execution Type
    [Arguments]    ${execution_type}
    Click Element By Locator    createTestCase    filterTestCase
    Click Element By Locator    createTestCase    filterByExecutionType
    IF    '${execution_type}' == 'Manual'
        Click Element By Locator    createTestCase    executionTypeManual
    ELSE IF    '${execution_type}' == 'Automated'
        Click Element By Locator    createTestCase    executionTypeAuto
    END
    Click Element By Locator    createTestCase    applyFilterBtn

Filter Test Case By Complexity
    [Arguments]    ${complexity}
    Click Element By Locator    createTestCase    filterTestCase
    Click Element By Locator    createTestCase    filterByComplexity
    IF    '${complexity}' == 'Low'
        Click Element By Locator    createTestCase    complexityLow
    ELSE IF    '${complexity}' == 'Normal'
        Click Element By Locator    createTestCase    complexityNormal
    ELSE IF    '${complexity}' == 'High'
        Click Element By Locator    createTestCase    complexityHigh
    END
    Click Element By Locator    createTestCase    applyFilterBtn

Filter Test Case By Multiple Conditions
    [Documentation]    Filter test cases by execution type and complexity
    [Arguments]    ${execution_type}    ${complexity}
    Click Element By Locator    createTestCase    filterTestCase
    # Select Execution Type
    Click Element By Locator    createTestCase    filterByExecutionType
    IF    '${execution_type}' == 'Manual'
        Click Element By Locator    createTestCase    executionTypeManual
    ELSE IF    '${execution_type}' == 'Automated'
        Click Element By Locator    createTestCase    executionTypeAuto
    END
    # Select Complexity
    Click Element By Locator    createTestCase    filterByComplexity
    IF    '${complexity}' == 'Low'
        Click Element By Locator    createTestCase    complexityLow
    ELSE IF    '${complexity}' == 'Normal'
        Click Element By Locator    createTestCase    complexityNormal
    ELSE IF    '${complexity}' == 'High'
        Click Element By Locator    createTestCase    complexityHigh
    END
    Click Element By Locator    createTestCase    applyFilterBtn
    Sleep    2s

Reset Test Case Filter
    [Documentation]    Reset all test case filters
    Click Element By Locator    createTestCase    filterTestCase
    Click Element By Locator    createTestCase    resetFilterBtn
    Click Element By Locator    createTestCase    applyFilterBtn
    Sleep    2s

Verify Test Case Visible
    [Documentation]    Verify that a test case is visible in the tree
    [Arguments]    ${test_case_name}
    Wait Until Page Contains    ${test_case_name}    timeout=10s

Verify Test Case Not Visible
    [Documentation]    Verify that a test case is not visible in the tree
    [Arguments]    ${test_case_name}
    ${testCaseLoc}    Set Variable    xpath=//span[contains(text(), '${test_case_name}')]
    ${is_visible}    Run Keyword And Return Status    Element Should Be Visible    ${testCaseLoc}
    Should Not Be True    ${is_visible}    msg=Test case '${test_case_name}' should not be visible in tree but it is

Click On Import Test Case from Global Search
    [Documentation]    Clicks on Import Test Case from Global Search button.
    # Right-click on the test case title
    Right Click Test Case Tree Title
    # Locate and click the "Import Test Case from Global Search" menu item
    Click Element By Locator    createTestCase    importTestCaseFromGlobalSearch
    Log    Successfully clicked on "Import Test Case from Global Search"

Search And Select Test Case To Import From Global Search
    [Arguments]    ${keyword}    ${tc_id}
    Input Field    ImportTCGlobalSearch    searchInput    ${keyword}
    Click Element By Locator    ImportTCGlobalSearch    searchBtn
    Wait And Click Element    //div[contains(@class,'result-key') and starts-with(normalize-space(),'${tc_id}')]/preceding-sibling::input[@type='checkbox']
    Click Element By Locator    ImportTCGlobalSearch    importBtn

Send Test Case Import Request
    [Arguments]    ${justification}    ${tc_id}
    Wait Until Page Contains    Request test case(s)
    Input Field    ImportTCGlobalSearch    justificationInput    ${justification}
    Click Element    //input[@id="${tc_id}"]
    Click Element By Locator    ImportTCGlobalSearch    submitBtn
    Wait Until Page Contains    Create request import successfully
#    Wait Until Page Does Not Contain    Create request import successfully
    Click Element By Locator    ImportTCGlobalSearch    closeBtn

Approve Test Case Import Request
    [Arguments]    ${requestor}    @{tc_id}
    Input Field        ImportTCGlobalSearch    requestorSearchInput    ${requestor}
    Select Dropdown Option    ImportTCGlobalSearch    statusDropdown    New
    Sleep    5s
    Click Element By Locator    ImportTCGlobalSearch    viewBtn
    FOR    ${tcid}    IN    @{tc_id}
        Update Field     ImportTCGlobalSearch    testcaseFilterInput    ${tcid}
        Sleep    2s
        Click Element By Locator    ImportTCGlobalSearch    selectTcCheckbox
    END
    Click Element By Locator    ImportTCGlobalSearch    submitBtn
    Click Element By Locator    ImportTCGlobalSearch    confirmBtn

    Wait Until Page Does Not Contain    Confirm request processing
    Wait Until Element Is Not Visible    //button[text()="Submit"]

Reject Test Case Import Request
    [Arguments]    ${requestor}
    Input Field        ImportTCGlobalSearch    requestorSearchInput    ${requestor}
    Select Dropdown Option    ImportTCGlobalSearch    statusDropdown    New
    Sleep    5s
    Click Element By Locator    ImportTCGlobalSearch    viewBtn
    Click Element By Locator    ImportTCGlobalSearch    submitBtn
    Click Element By Locator    ImportTCGlobalSearch    confirmBtn
    Wait Until Page Does Not Contain    Confirm request processing
    Wait Until Element Is Not Visible    //button[text()="Submit"]