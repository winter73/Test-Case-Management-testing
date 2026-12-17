*** Settings ***  
Resource    ../Common/Common.robot
Resource    ../Common/CleanUp.robot
Resource    ../Pages/CreateProjectPage.robot
Resource    ../Pages/CreateTestPlan.robot
Resource    ../Pages/CreateTestSession.robot
Resource    ../Pages/TestExecutions.robot 


Suite Setup           Suite Setup For Search Page
Suite Teardown        Suite Teardown

Metadata            nta_tcid    tcms-54

Test Tags           siv    

Documentation    @Author: QD E2E team
...    Externalid: SIV-SEARCH-2
...    Test Objective: 
...    Search Test case, check result and counter
...    Test Steps:
...    Step 1. login to QA environment
...    Expected result: Login successfully
...    Step 2. Search for testcases with the phrase "SIV-SEARCH-TestCase"
...    Expected result: Search function is working
...    Step 3. Check that the TCMS will find many testcases with this phrase
...    Expected result: TCMS will find many testcases with this phrase
...    Step 4. Check that when a testcase belongs to a private project that user hasn't access, this test case will be shown in the search results but if you click on it there is a warning that informs you you havent access to this project and you should contact project owner
...    Expected result: The error message displays

*** Test Cases ***    
Search For Testcases With The Phrase 
    Enter Search Term and Verify Results In Search Page    ${tese_cases_search}  

Check Testcases With This Phrase
    Verify Test Case Exists In Results In Search Page    ${tese_cases_search}

Check Testcase In A Private Project
    Click Specific Test Case    ${tese_cases_search}1

Click The Specify Test Case Belongs To A Private Project
    Check For Access Rights Error
    Click Element By Locator    dashboard        cancelSearchButton

