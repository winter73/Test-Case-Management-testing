*** Settings ***
Library    SeleniumLibrary

# Suite Setup    Open Browser To Nokia
# Suite Teardown    Close Browser

*** Variables ***
${test_var_1}    Hello, Robot Framework!
${expected_var_1}    Hello, Robot Framework!
${expected_var_2}    Hello, Robot Framework!!
${URL}    https://nta-qa.int.net.nokia.com/
# ${remote_url}       http://10.56.28.6:4444
${remote_url}       http://10.106.134.186:4444

*** Test Cases ***
Compare 2 Similar Text (True)
    [Documentation]    Compare 2 similar text
    Should be equal  ${test_var_1}   ${expected_var_1}

Compare 2 Different Text (False)
    [Documentation]    Compare 2 different text
    Should be equal  ${test_var_1}   ${expected_var_1}

Compare 2 Different Text (True)
    [Documentation]    Compare 2 different text
    Should not be equal  ${test_var_1}   ${expected_var_2}
    Sleep  2s

LOGIN TO TCMS
    Open Browser    ${url}    chrome    options=add_argument("--ignore-certificate-errors")
    ...  remote_url=${remote_url}
    Maximize Browser Window
    ${title}=    Get Title
    Log    Nokia page title: ${title}
    Sleep  20s
    Capture Page Screenshot
    # Wait Until Page Contains Element    //username
    # Input Field    loginPage   userName    ${tcms_username}
    # Input Field    loginPage   password    ${tcms_password}
    # Click Element By Locator    loginPage   signInButton
    # ${accountMenu}    GET IDENTIFIERS    settingsPage    accountMenu
    # Wait Until Element Is Visible    ${accountMenu}     timeout=20s
    # Log To Console    Log to ${url} with ${tcms_username}
    # Click Element By Locator    homePage    sidebarToggle
    Close Browser