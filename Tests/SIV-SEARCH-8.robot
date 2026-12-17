*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot
Resource    ../Pages/TestExecutions.robot 


Suite Setup           Suite Setup For Search Page
# Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-54

Test Tags           siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-SEARCH-8
...    Test Objective: 
...    Search Test case, check result and counter
...    Test Steps:
...    Step 1. login to QA environment
...    Expected result: Login successfully
...    Step 2. Search for testcases with the phrase "SIV-SEARCH-TestCase"
...    Expected result: Search function is working
...    Step 3. Check that the TCMS will find many testcases with this phrase
...    Expected result: TCMS will find many testcases with this phrase
...    Step 4. Filter the results with Test Case Author, with value "xxxxxx".
...    Expected result: the results displayed correctly

*** Test Cases ***    
Search For Testcases With The Phrase 
    Enter Search Term and Verify Results In Search Page    ${tese_cases_search}  
Filter The Results With Filter Text    
    Click Test Case Author Dropdown    runner    nta-runner   
    ${searchBtn}    GET IDENTIFIERS    navigationBar    searchBtn
    Wait Until Element Is Visible    ${searchBtn}
    Click Element By Locator    navigationBar    searchBtn
Check Testcases With This Phrase
    Verify Test Case Exists In Results In Search Page    ${tese_cases_search}