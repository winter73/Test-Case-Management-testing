*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    ../Common/functions.py
Resource    ../Common/Common.robot

*** Keywords ***
TestCaseFunctions-Go-To-TestCase-Tab
    ${myTestCasesButton}     GET IDENTIFIERS     dashboard        myTestCasesButton
    Wait and Click Element    ${myTestCasesButton}
    Sleep    3s
TestCaseFunctions-Create-New-TestCase
    ${addButton}     GET IDENTIFIERS     testCasesPage        addButton
    Wait and Click Element    ${addButton}
    Sleep    3s
TestCaseFunctions-Create-TestCase-Button
    ${addTestCase}     GET IDENTIFIERS     testCasesPage        addTestCase
    Wait and Click Element    ${addTestCase}
    Sleep    3s

# Template
TestCaseFunctions-Select-Template-By-Index
    [Arguments]    ${index}
    Common-Click-And-Select-Dropdown-By-Index    xpath=//div[@id='testCaseTemplateDropDown']/div[1]    ${index}

# Title
TestCaseFunctions-Enter-TestCase-Title
    [Arguments]    ${title}
    ${titleInput}     GET IDENTIFIERS     createTestCase        titleInput
    Wait Until Page Contains Element  ${titleInput}
    Input Text    ${titleInput}    ${title}

# Summary
TestCaseFunctions-Enter-TestCase-Summary
    [Arguments]    ${summary}
    ${summaryInput}     GET IDENTIFIERS     createTestCase        summaryInput
    Wait Until Page Contains Element  ${summaryInput}
    Input Text    ${summaryInput}    ${summary}

# Estimated Time
TestCaseFunctions-Enter-TestCase-EstimatedTime
    [Arguments]    ${estimatedTime}
    ${estimatedTimeInput}     GET IDENTIFIERS     createTestCase        estimatedTimeInput
    Wait Until Page Contains Element  ${estimatedTimeInput}
    Input Text    ${estimatedTimeInput}    ${estimatedTime}
# Mode
TestCaseFunctions-Enter-TestCase-mode-By-Index
    [Arguments]    ${index}
    ${modeSelect}     GET IDENTIFIERS     createTestCase        modeSelect
    Common-Click-And-Select-Dropdown-By-Index    ${modeSelect}    ${index}

# Status
TestCaseFunctions-Enter-TestCase-Status-By-Index
    [Arguments]    ${index}
    ${stateSelect}     GET IDENTIFIERS     createTestCase        stateSelect
    Common-Click-And-Select-Dropdown-By-Index    ${stateSelect}    ${index}

# Priority
TestCaseFunctions-Enter-TestCase-Priority-By-Index
    [Arguments]    ${index}
    ${prioritySelect}     GET IDENTIFIERS     createTestCase        prioritySelect
    Common-Click-And-Select-Dropdown-By-Index    ${prioritySelect}    ${index}

# Complexity
TestCaseFunctions-Enter-TestCase-Complexity-By-Index
    [Arguments]    ${index}
    ${complexitySelect}     GET IDENTIFIERS     createTestCase        complexitySelect
    Common-Click-And-Select-Dropdown-By-Index    ${complexitySelect}   ${index}

# Selected Specific Test Case
TestCaseFunctions-Select-TestCase-By-Name
    [Arguments]    ${test_case_name}
    ${testCaseSpan}=    Set Variable    xpath=//span[contains(text(), ': ${test_case_name}')]
    Wait and Click Element    ${testCaseSpan}

# Right Click a Suite
TestCaseFunctions-Right-Click-TestCase-By-Name
    [Arguments]    ${test_case_name}
    ${testCaseSpan}=    Set Variable    xpath=//span[contains(text(), ': ${test_case_name}')]
    Open Context Menu    ${testCaseSpan}

TestCaseFunctions-Edit-TestCase-By-Name
    [Arguments]    ${test_case_name}
    TestCaseFunctions-Right-Click-TestCase-By-Name    ${test_case_name}
    Wait and Click Element    xpath=//div[@class='context-menu-item']//span[contains(text(), 'Edit')]
    
# Create New Test Suite
TestCaseFunctions-Create-New-TestSuite
    [Arguments]    ${project_name}    ${test_suite_name}
    # Define XPath variables for better readability
    ${project_element_xpath}=    Set Variable    xpath=//span[contains(text(),'${project_name}')]/parent::div
    ${add_test_suite_xpath}=    Set Variable    xpath=//span[text()='Add Test Suite' and @class='context-menu-title']/parent::div
    ${modal_dialog_xpath}=    Set Variable    xpath=//div[contains(@data-testid, "nokia-react-components-modaldialog")]
    ${input_field_xpath}=    Set Variable    ${modal_dialog_xpath}/div/div/div[2]/form/div[1]/div/input
    ${submit_button_xpath}=    Set Variable    ${modal_dialog_xpath}/div/div/div[2]/form/div[2]/div[1]/div[2]/button[2]

    # Wait for and interact with the project element
    Wait Until Page Contains Element    ${project_element_xpath}
    Open Context Menu    ${project_element_xpath}
    # Wait for and click the "Add Test Suite" option
    Wait Until Page Contains Element    ${add_test_suite_xpath}
    Wait and Click Element    ${add_test_suite_xpath}
    Sleep    3s
    # Input the test suite name
    Input Text    ${input_field_xpath}    ${test_suite_name}
    Sleep    3s
    # Click the submit button
    Wait and Click Element    ${submit_button_xpath}
    Sleep    2s

# Click Test Suite
TestCaseFunctions-Click-Test-Suite
    [Arguments]    ${test_suite_name}
    ${testSuiteSpan}=    Set Variable    xpath=//span[contains(text(), '${test_suite_name}')]
    Wait and Click Element    ${testSuiteSpan}

# Right Click Test Suite
TestCaseFunctions-Right-Click-Test-Suite
    [Arguments]    ${test_suite_name}
    ${testSuiteSpan}=    Set Variable    xpath=//span[contains(text(), '${test_suite_name}')]
    Open Context Menu    ${testSuiteSpan}
# Right Click options - [Add Version, Edit, Delete, Move]