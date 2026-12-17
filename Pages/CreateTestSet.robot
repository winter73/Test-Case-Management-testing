*** Settings ***
Library    SeleniumLibrary
Library    DateTime
Library    OperatingSystem
Library    ../Common/functions.py
Resource    ../Common/Common.robot
Resource    ProjectFunctions.robot
Resource    CreateTestCase.robot


*** Keywords ***
# Click Next Button
#     [Arguments]    ${page}    ${button}
#     ${nextButton}=    GET IDENTIFIERS    ${page}    ${button}
#     Wait Until Page Contains Element    ${nextButton}        timeout=40s
#     Click Element    ${nextButton}


Create Test Set
    [Arguments]    ${testSet}
    Click Add Test Set Button
    Input field       createTestPlan          testSetNameInput              ${testSet}
    Select Test Cases
    Click Add Button
    Verify Test Set Addition        ${testSet}
    Click Next Button    createTestPlan    testPlanNextButton

Sort Test Case in Test Set
    [Arguments]    ${testSet}    ${source_case}    ${dest_case}
    # Click Element By Locator    createTestPlan    editTestSetBtn
    ${editTestSetBtn}=    Set Variable    xpath=//span[normalize-space(.)='${test_set_name}']
    Wait Until Page Contains Element    ${editTestSetBtn}    timeout=10s
    Click Element   ${editTestSetBtn}
    Click Element By Locator    createTestPlan    testSetSortBtn
    # Perform drag and drop action to sort test cases
    ${dest_xpath}=    Set Variable
    ...    xpath=//span[@class="test-case-title" and contains(., '${dest_case}')]
    Wait Until Element Is Visible    ${dest_xpath}    10s 
    ${source_xpath}=    Set Variable    xpath=//span[@class="test-case-title" and contains(normalize-space(.), '${source_case}')]
    Wait Until Element Is Visible    ${source_xpath}    timeout=10s

    Drag And Drop    ${source_xpath}     ${dest_xpath} 

    Click Element By Locator    createTestPlan    saveTestSetSortBtn
    Sleep   2s
    Click Next Button    createTestPlan    testPlanNextButton

Click Add Test Set Button
    ${addTestSetButton}=    GET IDENTIFIERS    createTestPlan    addTestSetButton
    Wait Until Page Contains Element    ${addTestSetButton}     timeout=40s
    Click Element     ${addTestSetButton}

Select Test Cases
    ${testSetTestCasesSelect}=    GET IDENTIFIERS    createTestPlan    testSetTestCasesSelect
    Wait Until Page Contains Element    ${testSetTestCasesSelect}     timeout=40s
    Click Element    ${testSetTestCasesSelect}

Click Add Button
    ${testSetAddButton}=    GET IDENTIFIERS    createTestPlan    testSetAddButton
    Wait Until Page Contains Element    ${testSetAddButton}     timeout=40s
    Click Element    ${testSetAddButton}

Verify Test Set Addition
    [Arguments]    ${testSetName}
    Sleep   7s
    ${isTestSetAdded}=    Run Keyword And Return Status    Page Should Contain    ${testSetName}
    Sleep   5s
    Run Keyword If    not ${isTestSetAdded}    Fail    Failed to add test set: ${testSetName}
    Log    Test Set '${testSetName}' successfully added to the Test Plan.

Click Edit Test Set
    [Documentation]    Clicks on the Edit button for the Test Set.
    ${testSetFolder}    GET IDENTIFIERS    createTestPlan    testSetFolder
    Sleep   5s
    # Wait Until Page Contains Element    ${testSetFolder}     timeout=40s
    Wait Until Element Is Visible       ${testSetFolder}    timeout=40s
    Click Element    ${testSetFolder}
    Log    Successfully clicked on the Edit button for the Test Set.    INFO

Update Test Set
    [Arguments]    ${testSetEdited}
    ${testPlanNextButton}    GET IDENTIFIERS    createTestPlan    testPlanNextButton
    Click Edit Test Set
    # remove this step as it failed with 403. check with BE. 
    Input field       createTestPlan          testSetNameInput              ${testSetEdited}
    Select Test Cases
    Sleep   3s
    Click Add Button
    Sleep   2s
    Wait Until Page Contains Element    ${testPlanNextButton}     timeout=40s
    Click Element       ${testPlanNextButton}
    Log    Successfully updated the Test Set with the name: ${testSetEdited}    INFO