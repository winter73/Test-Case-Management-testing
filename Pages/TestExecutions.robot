*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    ../Common/functions.py
Resource    ../Common/Common.robot
Resource    ../Common/CommonKeywords.robot
Resource    CreateTestSession.robot

*** Keywords ***
Generate A Report
    [Arguments]    ${testplan_name}    ${testsession_name}    ${document_id}    ${reference_id}    ${report_title}    ${report_format}    ${report_template}    @{test_exec_results}
    Click Element By Locator         GenerateTestPlanReport      generateReport
    Sleep    4s
    Select Dropdown Option          GenerateTestPlanReport             testPlanDropdown                 ${testplan_name}
    Select Dropdown Option          GenerateTestPlanReport             testSessionDropDown                 ${testsession_name}
    Select Multiple Checkboxes      GenerateTestPlanReport             @{test_exec_results}
    Sleep    4s
    Select Dropdown Option          GenerateTestPlanReport             testPlanReportFormat             ${report_format}
    Select Dropdown Option          GenerateTestPlanReport             templateDropdown                 ${report_template} - Global
    Input Field                     GenerateTestPlanReport             documentIdInput                  ${document_id}
    Input Field                     GenerateTestPlanReport             referenceIdInput                 ${reference_id}
    Input Field                     GenerateTestPlanReport             titleInput                       ${report_title}
    Click Element By Locator    GenerateTestPlanReport    includeFile
    Click Element By Locator    GenerateTestPlanReport    includeImage
    Click Element By Locator    GenerateTestPlanReport    includeMessage
    Click Element By Locator    GenerateTestPlanReport    generateButton

Generate A HTML Report
    [Arguments]    ${testplan_name}    ${testsession_name}    ${document_id}    ${reference_id}    ${report_title}    @{test_exec_results}
    Generate A Report    ${testplan_name}    ${testsession_name}    ${document_id}    ${reference_id}    ${report_title}    HTML    html_report_template_2512    @{test_exec_results}
    Wait Until Page Does Not Contain    Download Report HTML    timeout=30s
    Sleep    5s
    # Switch Window    locator=NEW
    # Sleep    3s
    # Page Should Contain   ${testplan_name} 
    # Capture Page Screenshot
    # Print Page As Pdf    filename=${report_title} .pdf    background=True    shrink_to_fit=True
    # Close Window
    Switch Window    locator=MAIN

Generate A DOCX Report
    [Arguments]    ${testplan_name}    ${testsession_name}    ${document_id}    ${reference_id}    ${report_title}    @{test_exec_results}
    Generate A Report    ${testplan_name}    ${testsession_name}    ${document_id}    ${reference_id}    ${report_title}    DOCX    docx_report_template     @{test_exec_results}
    # Page Should Not Contain    Warning
    Wait Until Page Contains    Current Process    timeout=20s
    Wait Until Page Does Not Contain    Current Process    timeout=120s
    Log    Test Report Downloaded

Verify Test Session Result As Expected
    [Documentation]    To verify the test session result is as expected, the default excepted result is PASS
    [Arguments]    ${test_session_name}    ${testCaseName}    ${expected_result}=PASS
    View Test Session    ${test_session_name}
    Sleep    3s

    ${testCaseNameFilter}     GET IDENTIFIERS     createTestResult     testCaseNameFilter
    ${status}    ${message} =    Run Keyword And Ignore Error    Wait Until Page Contains Element    ${testCaseNameFilter}    timeout=35s

    ${filter_field}     Get WebElement     ${testCaseNameFilter}
    Input Text    ${filter_field}    ${testCaseName}
    Sleep    2s
    
    ${test_result}    GET IDENTIFIERS    createTestResult    viewResultButton
    ${span_content}=    Get Text    ${test_result}
    Run keyword and Continue On Failure    Should Be Equal As Strings    ${span_content}    ${expected_result}

Verify Test Session ExecutionTime As Expected
    [Documentation]    To verify the test session result is as expected, the default excepted result is PASS
    [Arguments]    ${test_session_name}    ${testCaseName}    ${expected_result}=PASS
    View Test Session    ${test_session_name}
    Sleep    3s

    ${testCaseNameFilter}     GET IDENTIFIERS     createTestResult     testCaseNameFilter
    ${status}    ${message} =    Run Keyword And Ignore Error    Wait Until Page Contains Element    ${testCaseNameFilter}    timeout=35s

    ${filter_field}     Get WebElement     ${testCaseNameFilter}
    Input Text    ${filter_field}    ${testCaseName}
    Sleep    2s

    Execute Javascript
    ...    const viewport = document.querySelector('.ag-body-horizontal-scroll-viewport');
    ...    if (viewport) {
    ...        viewport.scrollLeft = viewport.scrollWidth;
    ...    }

    ${execution_xpath}=    Set Variable
    ...    xpath=//div[@col-id='execution']//div[contains(@class,'default-table-cell')]
    Wait Until Page Contains Element    ${execution_xpath}    timeout=10s
    ${execution_time}=    Get Text    ${execution_xpath}
    Run keyword and Continue On Failure    Should Contain    ${execution_time}    ${expected_result}
    Return From Keyword    ${execution_time}

Verify Test Step Log in Test Result 
    [Documentation]    To verify the test session result is as expected, the default excepted result is PASS
    [Arguments]    ${test_session_name}    ${testCaseName}    ${log2print_check_text}    ${highlight}=False
    View Test Session    ${test_session_name}
    Sleep    3s

    ${testCaseNameFilter}     GET IDENTIFIERS     createTestResult     testCaseNameFilter
    ${status}    ${message} =    Run Keyword And Ignore Error    Wait Until Page Contains Element    ${testCaseNameFilter}    timeout=35s

    ${filter_field}     Get WebElement     ${testCaseNameFilter}
    Clear And Input Text   ${filter_field}  
    Input Text    ${filter_field}    ${testCaseName}
    Sleep    2s
    
    Click Element By Locator    createTestResult    viewResultButton
    # ${viewTestStepLogButton}    GET IDENTIFIERS    createTestResult    viewTestStepLogButton
    # Wait Until Page Contains Element    ${viewTestStepLogButton}    timeout=10s
    Click Element By Locator    createTestResult    viewTestStepLogButton
    Sleep    2s
    Verify Text With Optional Highlight    ${log2print_check_text}    ${highlight}

Verify Text With Optional Highlight
    [Arguments]    ${text}    ${highlight}=true    ${timeout}=10s

    ${locator}=    Set Variable
    ...    xpath=//span[contains(normalize-space(.),'${text}')]

    Wait Until Page Contains Element    ${locator}    timeout=${timeout}

    IF    '${highlight}' == 'true'
        Verify Element Is Highlighted In Yellow    ${locator}
    END

Verify Element Is Highlighted In Yellow
    [Arguments]    ${locator}

    ${style}=    Get Element Attribute    ${locator}    style

    Should Match Regexp
    ...    ${style}
    ...    background-color:\s*rgb\(255,\s*255,\s*0

Verify Test Step Image in Test Result 
    [Documentation]    To verify the test session result is as expected, the default excepted result is PASS
    [Arguments]    ${test_session_name}    ${testCaseName}    ${image_file_name}    
    View Test Session    ${test_session_name}
    Sleep    3s

    ${testCaseNameFilter}     GET IDENTIFIERS     createTestResult     testCaseNameFilter
    ${status}    ${message} =    Run Keyword And Ignore Error    Wait Until Page Contains Element    ${testCaseNameFilter}    timeout=35s

    ${filter_field}     Get WebElement     ${testCaseNameFilter}
    Input Text    ${filter_field}    ${testCaseName}
    Sleep    2s
    
    Click Element By Locator    createTestResult    viewResultButton
    ${viewTestStepLogButton}    GET IDENTIFIERS    createTestResult    viewTestStepImageButton
    Wait Until Page Contains Element    ${viewTestStepLogButton}    timeout=10s
    Click Element By Locator    createTestResult    viewTestStepImageButton
    Verify Image Log Is Present    ${image_file_name}

Verify Image Log Is Present
    [Arguments]    ${image_file_name}    ${timeout}=10s

    ${locator}=    Set Variable    xpath=//div[contains(@class,'TestResultFormRight_div_image_log') and .//div[normalize-space(.)='${image_file_name}']]

    # ...    xpath=//[//div[normalize-space(.)='${image_file_name}']]

    Wait Until Page Contains Element    ${locator}    timeout=${timeout}

View Test Case Run Order
    [Arguments]    ${test_session_name}
    Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    # Click Element By Locator    createTestSession    viewTestSessionBtn

    ${testCaseNameFilter}     GET IDENTIFIERS     createTestResult     testCaseNameFilter
    ${status}    ${message} =    Run Keyword And Ignore Error    Wait Until Page Contains Element    ${testCaseNameFilter}    timeout=35s

    Sleep    2s
    Log To Console    Screenshoot the test case run order
    Capture Page Screenshot
    Log To Console    Go back to all test session
    Click Element By Locator    createTestSession    testSessionBackButton
    ${listRemoteExecution}    GET IDENTIFIERS    remoteExecution    listRemoteExecution
    Wait Until Page Does Not Contain Element    ${listRemoteExecution}    timeout=30s

View Test Case Run Order For Queue Grouped
    [Arguments]    ${test_session_name}
    # Click Element    xpath=//span[@class="text-truncate" and text()="${test_session_name}"]
    # Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    # Click Element By Locator    createTestSession    viewTestSessionBtn
    View Test Session    ${test_session_name}
    Sleep    3s

    ${testCaseNameFilter}     GET IDENTIFIERS     createTestResult     testCaseNameFilter
    ${status}    ${message} =    Run Keyword And Ignore Error    Wait Until Page Contains Element    ${testCaseNameFilter}    timeout=35s

    # If it failed, click the session name again
    # IF    '${status}' != 'PASS'
    #     Click Element    xpath=//span[@class="text-truncate" and text()="${test_session_name}"]
    # END
    Sleep    2s
    Log    Verify both of setup and teardown are executed for test.
    Wait Until Page Contains    setup    timeout=10s
    Wait Until Page Contains    teardown    timeout=10s
    Log To Console    Screenshoot the test case run order
    Capture Page Screenshot

Run Remote Session
    [Arguments]    ${remote_session_name}
    # Wait until the row with "remoteTestSession1" is present
    
    # ${testSessionViewButton}     GET IDENTIFIERS     createTestResult        testSessionViewButton
    
    Filter Remote Session By Name    ${remote_session_name}
    # Wait Until Element Is Visible    xpath=//div[@role="row"][.//div[@col-id="name"]//span[text()="${remote_session_name}"]]    timeout=10s
    Wait Until Element Is Visible    xpath=//span[normalize-space(text())='${remote_session_name}']

 
    # Click the Run button 
    Click Element By Locator    remoteExecution    remoteSessionRunButton
    Wait Until Page Contains    FINISHED    timeout=300s

    # Click close for monitor
    # Click Element By Locator    remoteExecution    remoteSessionMonitorClose
    # Sleep    2s

Click Error Modal
    ${ERROR_MODAL_OK_BUTTON}    GET IDENTIFIERS    createTestCase    Error_Modal_OK_Button
    ${modal_exists}=    Run Keyword And Return Status    Element Should Be Visible    ${ERROR_MODAL_OK_BUTTON}    5s
    Run Keyword If    ${modal_exists}    Click Element    ${ERROR_MODAL_OK_BUTTON}

Generate A DOCX Report with Global Template 
    [Arguments]    ${testplan_name}    ${document_id}    ${reference_id}    ${report_title}    ${template_Global}    @{test_exec_results}    
    Generate A Report with Global Template    ${testplan_name}    ${document_id}    ${reference_id}    ${report_title}    DOCX    ${template_Global}    @{test_exec_results}    
    Page Should Not Contain    Warning
    Wait Until Page Contains    Current Process    timeout=20s
    Wait Until Page Does Not Contain    Current Process    timeout=300s
    Log    Test Report Downloaded

Generate A Report with Global Template 
    [Arguments]    ${testplan_name}    ${document_id}    ${reference_id}    ${report_title}    ${report_format}    ${template_Global}     @{test_exec_results}       
    Click Element By Locator         GenerateTestPlanReport            generateReport
    Sleep    4s
    Select Dropdown Option          GenerateTestPlanReport             testPlanDropdown                 ${testplan_name}
    Select Multiple Checkboxes      GenerateTestPlanReport             @{test_exec_results}
    Sleep    4s
    Select Dropdown Option          GenerateTestPlanReport             testPlanReportFormat             ${report_format}
    Select Dropdown Option          GenerateTestPlanReport             templateDropdown                 ${template_Global}
    Input Field                     GenerateTestPlanReport             documentIdInput                  ${document_id}
    Input Field                     GenerateTestPlanReport             referenceIdInput                 ${reference_id}
    Input Field                     GenerateTestPlanReport             titleInput                       ${report_title}

    Click Element By Locator    GenerateTestPlanReport   generateButton

View Test Session
    [Arguments]    ${test_session_name}
    Select Dropdown Option    createTestSession    testSessionDropDown    ${test_session_name}
    Sleep    1s
    ${listRemoteExecution}    GET IDENTIFIERS    remoteExecution    listRemoteExecution
    Wait Until Page Contains Element    ${listRemoteExecution}    timeout=30s

    
