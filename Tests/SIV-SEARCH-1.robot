*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot
Resource    ../Pages/TestExecutions.robot 


Suite Setup           Suite Setup
Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-54

Test Tags           siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-SEARCH-1
...    Test Objective: 
...    Search Test case, check result and counter
...    Test Steps:
...    Step 1. login to QA environment
...    Expected result: Login successfully
...    Step 2. Search for testcases with the phrase "SIV-SEARCH-TestCase"
...    Expected result: Search function is working
...    Step 3. Check that the TCMS will find many testcases with this phrase
...    Expected result: TCMS will find many testcases with this phrase
...    Step 4. Check that will find tests on different versions
...    Expected result: Find tests on different versions

*** Test Cases ***
Search For Testcases With The Phrase 
    Enter Search Term and Verify Results    ${tese_cases_search}  

Check Testcases With This Phrase
    Verify Test Case Exists In Results    ${tese_cases_search}

Check Tests On Different Versions With This Phrase
    Get Test Case Versions    ${tese_cases_search}
