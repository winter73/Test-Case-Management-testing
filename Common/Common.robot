*** Settings ***
Library    KeycloakClient.py   
Library    SeleniumLibrary
Library    functions.py
Library    OperatingSystem
Library    SSHLibrary
Library    Collections

Variables   ../Resources/variables.yml

*** Variables ***
${FILE_NAME}    ./Resources/elementIdentifier.yml 

*** Keywords ***
GET IDENTIFIERS
    [Arguments]    ${attribute1}    ${attribute2}
    ${identifier}    GET IDENTIFIER    ${FILE_NAME}    ${attribute1}    ${attribute2}
    RETURN        ${identifier}

GET PROJECT LIST
    [Arguments]      ${owner}
    ${projects}    GET PROJECTS     ${owner}
    RETURN        ${projects}

GET TAG LIST
    [Arguments]      ${owner}
    @{tags}    GET TAGS     ${owner}
    RETURN        @{tags}
Extract Prefixes From Projects
    [Arguments]    ${projects}
    # Get the length of the projects list  
    ${projects_length}=    Get Length    ${projects}  
    log To Console    Total projects: ${projects_length}  
    ${prefix_list}=    Create List
    FOR    ${project}    IN    @{projects}
        ${prefix}=    Set Variable    ${project['prefix']}
        Append To List    ${prefix_list}    ${prefix}
    END
    RETURN    ${prefix_list}

Filter Projects By Prefix
    [Arguments]    ${projects}    ${prefix_filter}
    ${filtered_list}=    Create List
    FOR    ${project}    IN    @{projects}
        ${prefix}=    Set Variable    ${project['prefix']}
        ${startswith}=    Run Keyword And Return Status    Should Start With    ${prefix}    ${prefix_filter}
        IF    ${startswith}
            Append To List    ${filtered_list}    ${prefix}
        END
    END
    ${projects_length}=    Get Length    ${filtered_list}  
    log To Console    Number of Filtered Projects: ${projects_length}  
    RETURN    ${filtered_list}

Search And Open Project by Name
    [Arguments]    ${projectName}

    ${myProjectList}    GET IDENTIFIERS    myProjectsPage    projectList
    ${searchBar}    GET IDENTIFIERS    myProjectsPage    searchBar
    Wait Until Page Contains Element    ${myProjectList}    timeout=40s
    Wait Until Page Contains Element    ${searchBar}

    Clear Element Text    ${searchBar}
    Input Text    ${searchBar}    ${projectName}
    Sleep    2
    Wait Until Page Contains Element    ${projectName}_card
    Click Element  ${projectName}_card

    Sleep   4

Input Credentials
    [Arguments]    ${tcms_username}    ${tcms_password}
    Click Element By Locator    loginPage   loginWithUserPasswdButton
    Input Field    loginPage   userName    ${tcms_username}
    Input Field    loginPage   password    ${tcms_password}
    Click Element By Locator    loginPage   signInButton

LOGIN
    [Arguments]    ${tcms_username}    ${tcms_password}    ${BROWSER}=${browser}    ${sidebar}=False    ${custom_url}=None

    ${grid}=    Get Variable Value    ${Selenium_Grid}    no
    ${prod}=    Get Variable Value    ${Production}       no

    # Determine final URL
    IF    '${custom_url}' != 'None'
        ${target_url}=    Set Variable    ${custom_url}
    ELSE
        IF    '${prod}' == 'PROD'
            ${target_url}=    Set Variable    ${url_prod}
        ELSE IF    '${prod}' == 'DEV'
            ${target_url}=    Set Variable    ${url_dev}
        ELSE   
            ${target_url}=    Set Variable    ${url_qa}
        END
    END

    # Browser open logic
    IF    '${grid}' == 'yes'
        Open Browser    ${target_url}    ${BROWSER}
        ...    options=add_argument("--ignore-certificate-errors")
        ...    remote_url=${remote_url}
    ELSE
        Open Browser    ${target_url}    ${BROWSER}
        ...    options=add_argument("--ignore-certificate-errors")
    END

    Maximize Browser Window
    # Click Element By Locator    loginPage   loginWithUserPasswdButton
    # Input Field    loginPage   userName    ${tcms_username}
    # Input Field    loginPage   password    ${tcms_password}
    # Click Element By Locator    loginPage   signInButton
    Input Credentials    ${tcms_username}    ${tcms_password}

    ${accountMenu}    GET IDENTIFIERS    settingsPage    accountMenu
    Wait Until Element Is Visible    ${accountMenu}     timeout=20s

    Log To Console    Logged in to ${target_url} as ${tcms_username}

    # Optional sidebar collapse
    IF    '${sidebar}' == 'True'
        ${sidebarToggle}    GET IDENTIFIERS    homePage    sidebarToggle
        ${status}    ${message}    Run Keyword And Ignore Error    Wait Until Element Is Enabled    ${sidebarToggle}
        IF    '${status}' == 'PASS'
            Click Element By Locator    homePage    sidebarToggle
        END
    END



Login-and-Open-Project
    [Arguments]    ${tempProject}
    Set Global Variable    ${pj_name}    ${tempProject}
    LOG    The project name is: ${tempProject}    WARN
    LOGIN    ${username_runner}    ${password_runner}
    Sleep    2s
    Search And Open Project by Name    ${tempProject}  
    
FILL OUT TEXT-INPUT
    [Arguments]    ${identifier_type}    ${identifier_value}    ${input_value}
    [Documentation]  This keyword inputs the text based on the provided identifier type and value.

    Input Text    ${identifier_type}:${identifier_value}    ${input_value}

Scroll To Element
    [Arguments]  ${locator}
    ${x}        Get Horizontal Position  ${locator}
    ${y}        Get Vertical Position    ${locator}
    Execute Javascript  window.scrollTo(${x}, ${y})

Wait and Click Element
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    timeout=15s
    Wait Until Element Is Enabled    ${locator}    timeout=15s
    Scroll Element Into View    ${locator}

    # Try to click the element
    Run Keyword    Try Click Element    ${locator}
    Sleep    3s

Try Click Element
    [Arguments]    ${locator}
    TRY
        Click Element    ${locator}
    EXCEPT
        Move Mouse And Click    ${locator}
    END

# <button aria-label="Dismiss" style="color: rgb(255, 255, 255); line-height: 1rem; font-size: 1.5rem; padding: 1rem; cursor: pointer; position: absolute; right: 0px; top: 0px; background-color: transparent; border: none;">×</button>

Move Mouse And Click
    [Arguments]    ${locator}
    LOG    Moving mouse and clicking ${locator}    WARN

    # Extract the ID from the locator string
    ${element_id} =    Evaluate    '${locator}'.split('=')[1]  # Get the ID after "id="
    
    # Use JavaScript to click the element using its ID
    Execute JavaScript    var element = document.getElementById('${element_id}'); if (element) { var evt = new MouseEvent('click', { bubbles: true, cancelable: true }); element.dispatchEvent(evt); } else { throw new Error('Element not found: ${element_id}'); }

CONFIRM DELETE
    ${confirmButton}    Get WebElement    xpath=//button[@data-component-id='nokia-react-components-modalalertconfirm-okay']
    Wait Until Element Is Visible    ${confirmButton}
    Wait Until Element Is Enabled    ${confirmButton}
    Click Element    ${confirmButton}

Common-Click-Dropdown
    [Arguments]    ${locator}
    Wait Until Page Contains Element    ${locator}    timeout=5s
    Scroll To Element    ${locator}
    Click Element    ${locator}
    Sleep    2s

Common-Select-Dropdown-Option-By-Index
    [Arguments]    ${index}
    ${is_default_present}=    Run Keyword And Return Status    Page Should Contain Element    xpath=//*[@data-component-id="nokia-react-components-dropdown-item${index}"]
    
    IF    ${is_default_present} == True
        Wait Until Element Is Visible    xpath=//*[@data-component-id="nokia-react-components-dropdown-item${index}"]
        Click Element    xpath=//*[@data-component-id="nokia-react-components-dropdown-item${index}"]
        Sleep    2s
    ELSE
        Fail    The dropdown option at index "${index}" is not present
    END

Common-Select-Dropdown-Option-By-Value
    [Arguments]    ${value}
    ${is_present}=    Run Keyword And Return Status    Page Should Contain Element    xpath=//div[@data-component-id="nokia-react-components-dropdown-menu"]//div[contains(@class, "MenuItem__DefaultLabel-sc-1u8yerr-1") and text()="${value}"]
    IF    '${is_present}' == 'True'
        Click Element    xpath=//div[@data-component-id="nokia-react-components-dropdown-menu"]//div[contains(@class, "MenuItem__DefaultLabel-sc-1u8yerr-1") and text()="${value}"]
        Sleep    2s
    ELSE

        Fail    The dropdown option "${value}" is not present
    END

Select-Dropdown-Option-By-Value
    [Arguments]    ${value1}    ${value2}
    ${dropdown}    Set Variable   xpath=//div[@data-component-id="nokia-react-components-dropdown"][.//div[normalize-space(.)='${value1}']]
    ${dropdown_value}    Set Variable   xpath=//div[@data-component-id="nokia-react-components-dropdown-menu"]//div[contains(@data-component-id,"dropdown-item")][.//div[normalize-space(.)='${value2}']]
    Click Element Until Enabled    ${dropdown}
    Click Element Until Enabled    ${dropdown_value}

Common-Click-And-Select-Dropdown-By-Index
    [Arguments]    ${locator}    ${index}
    Common-Click-Dropdown    locator=${locator}
    Common-Select-Dropdown-Option-By-Index    index=${index}

Common-Click-And-Select-Dropdown-By-Value
    [Arguments]    ${locator}    ${value}
    Common-Click-Dropdown    locator=${locator}
    Common-Select-Dropdown-Option-By-Value    value=${value}

Common-Wait-And-Click-element
    [Arguments]    ${locator}
    # handle the occational error popup and AG grid error
    Wait Until Page Contains Element    ${locator}    timeout=5s
    Scroll To Element    ${locator}
    Click Element    ${locator}
    Sleep    2s
    
Common-Input-Text
    [Arguments]    ${locator}    ${text}
    Wait Until Page Contains Element    ${locator}    timeout=5s
    Scroll To Element    ${locator}
    Input Text    ${locator}    ${text}
    Sleep    2s

Initialize Global Variables
    ${date}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d_%H-%M-%S-%f")    modules=datetime
    ${global_date}    Evaluate    datetime.datetime.now().strftime("%Y-%m-%d")    modules=datetime
    ${pj_prefix}    Set Variable  ${pj_prefix_initial}_${date}
    ${pj_name}    Set Variable    ${pj_name_initial}_${date}
    Set Global Variable    ${pj_prefix}
    Set Global Variable    ${pj_name}
    Load Environment Value
    LOG    The pj_name is: ${pj_name}     WARN

Load Environment Value
    ${env}=    Load Environment Variables
    Set Global Variable    ${USERNAME_ADMIN}    ${env}[USERNAME_ADMIN]
    Set Global Variable    ${PASSWORD_ADMIN}    ${env}[PASSWORD_ADMIN]
    Set Global Variable    ${USERNAME_RUNNER}    ${env}[USERNAME_RUNNER]
    Set Global Variable    ${PASSWORD_RUNNER}    ${env}[PASSWORD_RUNNER]
    Set Global Variable    ${USERNAME_RUNNER2}    ${env}[USERNAME_RUNNER2]
    Set Global Variable    ${PASSWORD_RUNNER2}    ${env}[PASSWORD_RUNNER2]
    Set Global Variable    ${USERNAME_RUNNER3}    ${env}[USERNAME_RUNNER3]
    Set Global Variable    ${PASSWORD_RUNNER3}    ${env}[PASSWORD_RUNNER3]
    Set Global Variable    ${USERNAME_NTATEST}    ${env}[USERNAME_NTATEST]
    Set Global Variable    ${PASSWORD_NTATEST}    ${env}[PASSWORD_NTATEST]
    Set Global Variable    ${helm_username}    ${env}[helm_username]
    Set Global Variable    ${helm_token}    ${env}[helm_token]
    Set Global Variable    ${ubuntu_hostip}     ${env}[ubuntu_hostip]
    Set Global Variable    ${ubuntu_username}     ${env}[ubuntu_username]
    Set Global Variable    ${ubuntu_password}     ${env}[ubuntu_password]
    Set Global Variable    ${repo_token}     ${env}[repo_token]
    Set Global Variable    ${Selenium_Grid}     ${env}[Selenium_Grid]
    Set Global Variable    ${remote_url}     ${env}[remote_url]
    Set Global Variable    ${Production}     ${env}[Production]

Click Element By Locator
    [Arguments]         ${page_identifier}      ${element_locater_button}
    ${element_locater_button}    GET IDENTIFIERS    ${page_identifier}    ${element_locater_button}
    Log    Retrieved locator for button: ${element_locater_button}
    Wait Until Page Contains Element  ${element_locater_button}    timeout=15s
    Wait Until Element Is Visible    ${element_locater_button}    timeout=10s
    Wait Until Element Is Enabled    ${element_locater_button}    timeout=10s
    Scroll Element Into View    ${element_locater_button}
    
    Click Element    ${element_locater_button}
    Log    Successfully clicked on the button: ${element_locater_button}.

Click Element Until Enabled
    [Arguments]         ${locator}
    Wait Until Page Contains Element  ${locator}    timeout=15s
    Wait Until Element Is Visible    ${locator}    timeout=10s
    Wait Until Element Is Enabled    ${locator}    timeout=10s
    Scroll Element Into View    ${locator}
    Click Element    ${locator}

Input Field
    [Documentation]    Inputs a value into a specified field on the page.
    [Arguments]    ${page_identifier}    ${field_identifier}    ${value}
    ${field_identifier}    GET IDENTIFIERS    ${page_identifier}    ${field_identifier}
    Log    Retrieved locator for field '${field_identifier}': ${field_identifier}
    Wait Until Element Is Visible    ${field_identifier}    timeout=15s
    Wait Until Element Is Enabled    ${field_identifier}    timeout=15s
    Input Text    ${field_identifier}    ${value}
    Log    Filled field ${field_identifier} with value: ${value}


Suite Setup
    Initialize Global Variables
    LOGIN    ${username_runner}    ${password_runner}
    Login To VM

Suite Setup For Search Page
    Initialize Global Variables
    LOGIN    ${username_runner}    ${password_runner}    custom_url=${url_qa_search_page}
    Login To VM

Suite Setup for Admin
    Initialize Global Variables
    LOGIN    ${username_admin}    ${password_admin}
    Login To VM

Login To VM
    Open Connection    ${ubuntu_hostip}
    SSHLibrary.Login   ${ubuntu_username}    ${ubuntu_password}

Suite Teardown
    Close Browser
    Close Connection

NTA download TP_pkg on wsl
    [Arguments]    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}
    Log To Console    Execute 'pull nta pkg' command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto
    ${nta_pull_cmd}    Set Variable    /home/ubuntu/.local/bin/nta pkg pull          
    ${output1}    Run    command=wsl -e bash -c "[ -d ${ntarunner_path} ] && rm -rf ${ntarunner_path}"
    ${output2}    Run    command=wsl -e bash -c "cd ~ && mkdir ${ntarunner_path}"
    ${output3}    Run    command=wsl -e bash -c "cd ${ntarunner_path} && ${nta_pull_cmd} ${plan_id}"
    sleep    20
    ${rc1}    ${output4}    Run And Return Rc And Output    command=wsl -e bash -c "[ -d ${ntarunner_path}/robots ] && echo 'Directory exists'|| echo 'Directory does not exist'"  
    Should Contain    ${output4}    Directory exists  
    Log To Console    Execute 'Modify execution_type in ntapkg.yml' command
    ${output5}    Run    command=wsl -e bash -c "cd ${ntarunner_path} && sed -i 's/execution_type: missing/execution_type: Customer PostSales/' ntapkg.yml"
    Log To Console    Execute 'Modify testsession in ntapkg.yml' command
    ${output6}    Run    command=wsl -e bash -c "cd ${ntarunner_path} && sed -i 's/testsession: missing/testsession: ${ts_session_name}/' ntapkg.yml"
    Log To Console    Execute 'Modify execution_reason in ntapkg.yml' command
    ${output7}    Run    command=wsl -e bash -c "cd ${ntarunner_path} && sed -i 's/execution_reason: missing/execution_reason: PreCP/' ntapkg.yml"
    Log To Console    Execute 'Modify execution_purpose in ntapkg.yml' command
    ${output8}    Run    command=wsl -e bash -c "cd ${ntarunner_path} && sed -i 's/execution_purpose: missing/execution_purpose: Regression Testing/' ntapkg.yml"
    Log To Console    Execute 'Modify files_dir in ntapkg.yml' command
    ${output9}    Run    command=wsl -e bash -c "cd ${ntarunner_path} && sed -i 's/files_dir: robots/files_dir: ./' ntapkg.yml"
    # Execute 'Modify rdp_id in ntapkg.yml' command
    ${output10}    Run    command=wsl -e bash -c "cd ${ntarunner_path} && sed -i 's/rdp_id: 0/rdp_id: ${ts_rdp_id}/' ntapkg.yml"

NTA run TC on wsl
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto
    ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -v run -m ../ntapkg.yml --upload
    ${output}    Run    command=wsl -e bash -c "cd ${ntarunner_path}/robots/ && ${nta_run_cmd}"
    Log    ${output}

NTA Download TP_pkg on VM
    [Arguments]    ${plan_id}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}
    Log To Console    Execute 'pull nta pkg' command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    IF    '${Production}' == 'DEV'
        ${nta_pull_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -c /home/ubuntu/tcms_dev/config.yml pkg pull
    ELSE IF    '${Production}' == 'PROD'
        ${nta_pull_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -c /home/ubuntu/tcms_prod/config.yml pkg pull
    ELSE
        ${nta_pull_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env pkg pull
    END
    # ${output1}    Execute Command    [ -d ${ntarunner_path} ] && rm -rf ${ntarunner_path}
    ${output2}    Execute Command    cd ~ && mkdir ${ntarunner_path} 
    Log    ${output2}
    ${output3}    Execute Command    cd ${ntarunner_path} && ${nta_pull_cmd} ${plan_id}    timeout=300    output_during_execution=${True}
    Sleep    10s
    Should Contain    ${output3}    Generated 'ntapkg.yml' manifest
 
    # sleep    20
    ${output4}    Execute Command    [ -d ${ntarunner_path}/robots ] && echo 'Directory exists'|| echo 'Directory does not exist' 
    Should Contain    ${output4}    Directory exists
    # Execute 'Modify execution_type in ntapkg.yml' command
    ${output3}=        Execute Command    cd ${ntarunner_path} && sed -i 's/execution_type: missing/execution_type: "Customer PostSales"/' ntapkg.yml
    # Execute 'Modify testsession in ntapkg.yml' command
    ${output4}=        Execute Command    cd ${ntarunner_path} && sed -i 's/testsession: missing/testsession: ${ts_session_name}/' ntapkg.yml
    # Execute 'Modify execution_reason in ntapkg.yml' command
    ${output5}=        Execute Command    cd ${ntarunner_path} && sed -i 's/execution_reason: missing/execution_reason: "PreCP"/' ntapkg.yml
    # Execute 'Modify execution_purpose in ntapkg.yml' command
    ${output6}=        Execute Command    cd ${ntarunner_path} && sed -i 's/execution_purpose: missing/execution_purpose: "Regression Testing"/' ntapkg.yml
    # Execute 'Modify files_dir in ntapkg.yml' command
    ${output7}=        Execute Command    cd ${ntarunner_path} && sed -i 's/files_dir: robots/files_dir: ./' ntapkg.yml
    # Execute 'Modify rdp_id in ntapkg.yml' command
    ${output8}=        Execute Command    cd ${ntarunner_path} && sed -i 's/rdp_id: 0/rdp_id: ${ts_rdp_id}/' ntapkg.yml

NTA run TC on VM
    [Arguments]    ${pj_name}    ${queue_mode}=manifest    ${exec_mode}=sequential    ${report}=False
    # Execute test case command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    IF    '${Production}' == 'DEV'
        ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -c /home/ubuntu/tcms_dev/config.yml -v run -m ../ntapkg.yml -q ${queue_mode} --upload
    ELSE IF    '${Production}' == 'PROD'
        ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -c /home/ubuntu/tcms_prod/config.yml -v run -m ../ntapkg.yml -q ${queue_mode} --upload
    ELSE
        ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env -v run -m ../ntapkg.yml -q ${queue_mode} --upload
    END
    ${output}    Execute Command    cd ${ntarunner_path}/robots/ && ${nta_run_cmd}    timeout=300s    output_if_timeout=${True}
    Should Contain    ${output}    Customer PostSales 100%
    Log    ${output}
    IF    '${report}' == 'False'
        ${rm_path}    Execute Command    cd ~ && rm -rf ${ntarunner_path}
        ${check_path}    Execute Command    [ -d ${ntarunner_path} ] && echo 'Directory exists'|| echo 'Directory does not exist' 
        Should Contain    ${check_path}    Directory does not exist    
    END

NTA run TC on VM for BATS
    [Arguments]    ${pj_name}    ${queue_mode}=grouped     ${exec_mode}=sequential    ${report}=False
    # Execute test case command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    ${bats_yml_path}    Set Variable    ~/BATS_yml
    ${output11}    Execute Command    cd ${bats_yml_path} && ls
    ${output11}    Execute Command    cd ${bats_yml_path} && ls
    Sleep    20s
    ${output12}    Execute Command    [ -f ${ntarunner_path}/robots/parameters.yaml ] && echo 'File exists'|| echo 'File does not exist' 
    Should Contain    ${output12}    File exists
    ${parametersyml}    Execute Command    cd ${bats_yml_path} && cp parameters.yaml ${ntarunner_path}/robots
    Log    ${parametersyml}    
    Sleep    5s
    ${output13}    Execute Command    cd ${ntarunner_path}/robots && ls -l
    Log    ${output13}    
    ${topologyyml}    Execute Command    cd ${bats_yml_path} && cp topology_sfu.yml ${ntarunner_path}/robots/Setup
    Log    ${topologyyml}    
    Sleep    5s
    ${output14}    Execute Command    cd ${ntarunner_path}/robots/Setup && ls -l
    Log    ${output14}    
    ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env -v run -m ../../ntapkg.yml --queue ${queue_mode} --exec-mode ${exec_mode} --upload
    ${output}    Execute Command    cd ${ntarunner_path}/robots/SFU && ${nta_run_cmd}    timeout=600s    output_if_timeout=${True}
    Should Contain    ${output}    Customer PostSales 100%
    Log    ${output}
    IF    '${report}' == 'False'
        ${rm_path}    Execute Command    cd ~ && rm -rf ${ntarunner_path}
        ${check_path}    Execute Command    [ -d ${ntarunner_path} ] && echo 'Directory exists'|| echo 'Directory does not exist' 
        Should Contain    ${check_path}    Directory does not exist    
    END

NTA Run TC On VM With EXEC Mode
    [Arguments]    ${pj_name}    ${queue_mode}=manifest    ${exec_mode}=sequential    ${report}=False
    # Execute test case command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env -v run -m ../ntapkg.yml --exec-mode ${exec_mode} --upload
    ${output}    Execute Command    cd ${ntarunner_path}/robots/ && ${nta_run_cmd}    timeout=300s    output_if_timeout=${True}
    Should Contain    ${output}    Customer PostSales 100%
    Log    ${output}
    IF    '${report}' == 'False'
        ${rm_path}    Execute Command    cd ~ && rm -rf ${ntarunner_path}
        ${check_path}    Execute Command    [ -d ${ntarunner_path} ] && echo 'Directory exists'|| echo 'Directory does not exist' 
        Should Contain    ${check_path}    Directory does not exist    
    END
    
NTA run TCid on VM
    [Arguments]    ${pj_name}    ${tcid}    ${queue_mode}=grouped    ${exec_mode}=sequential    ${report}=False
    # Execute test case command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env -v run -m ../ntapkg.yml --tcid ${tcid} --queue ${queue_mode} --upload

    ${output}    Execute Command    cd ${ntarunner_path}/robots/ && ${nta_run_cmd}    timeout=300s    output_if_timeout=${True}
    Log    ${output}
    Should Contain    ${output}    Customer PostSales 100%

    IF    '${report}' == 'False'
        ${rm_path}    Execute Command    cd ~ && rm -rf ${ntarunner_path}
        ${check_path}    Execute Command    [ -d ${ntarunner_path} ] && echo 'Directory exists'|| echo 'Directory does not exist' 
        Should Contain    ${check_path}    Directory does not exist    
    END

NTA create report on VM
    [Arguments]    ${pj_name}    ${report_format}=html
    # Execute test case command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env report new --format ${report_format} -m ../ntapkg.yml

    ${output1}    Execute Command    [ -d ${ntarunner_path}/robots ] && echo 'Directory exists'|| echo 'Directory does not exist' 
    Should Contain    ${output1}    Directory exists
    ${output2}    Execute Command    cd ${ntarunner_path}/robots/ && ${nta_run_cmd}
    Log    ${output2}
    Sleep    5s
    ${output3}    Execute Command    [ -d ${ntarunner_path}/robots/reports ] && echo 'Directory exists'|| echo 'Directory does not exist' 
    Should Contain    ${output3}    Directory exists
    
    ${rm_path}    Execute Command    cd ~ && rm -rf ${ntarunner_path}
    ${check_path}    Execute Command    [ -d ${ntarunner_path} ] && echo 'Directory exists'|| echo 'Directory does not exist' 
    Should Contain    ${check_path}    Directory does not exist

Switch To User
    [Arguments]    ${tcms_username}    ${tcms_password}
    Logout
    Click Element    xpath=//div[@class="logout-actions"]
    Sleep    5s
    Input Credentials    ${tcms_username}    ${tcms_password}
    ${accountMenu}    GET IDENTIFIERS    settingsPage    accountMenu
    Wait Until Element Is Visible    ${accountMenu}     timeout=20s
    Log To Console    Switched to user ${tcms_username}
#    ${sidebarToggle}    GET IDENTIFIERS    homePage    sidebarToggle
#    ${status}    ${message}    Run Keyword And Ignore Error    Wait Until Element Is Enabled    ${sidebarToggle}
#    IF    '${status}' == 'PASS'
#        Click Element By Locator    homePage    sidebarToggle
#    END
    
Switch To User No Role
    [Arguments]    ${tcms_username}    ${tcms_password}
    Logout
    Click Element    xpath=//div[@class="logout-actions"]
    Sleep    5s
    Input Credentials    ${tcms_username}    ${tcms_password}
    ${accountMenu}    GET IDENTIFIERS    settingsPage    accountMenu
    Wait Until Element Is Visible    ${accountMenu}     timeout=20s
    Log To Console    Switched to user ${tcms_username}
    # Click Element By Locator    homePage    sidebarToggle


Logout
    Click Element By Locator    settingsPage    accountMenu
    # ${accountMenu}    GET IDENTIFIERS    settingsPage    accountMenu
    # Wait Until Page Contains Element    ${accountMenu}    timeout=15s
    # Click Element    ${accountMenu}
    ${status}    ${message}    Run Keyword And Ignore Error    Wait Until Page Contains    Sign out    timeout=5s

    # If it failed, click the project card options again
    IF    '${status}' != 'PASS'
        Click Element By Locator    settingsPage    accountMenu
    END
    Click Element By Locator    settingsPage    logoutButton
    Click Element By Locator    settingsPage    logoutConfirm
    Sleep    3s
    Log    User logout

Copy Test Case URL
    [Arguments]    ${testcase_url}    ${prefix_name}
    # LOGIN without sidebar    ${testcase_url}${prefix_name}   ${username_runner2}    ${password_runner2}
    LOGIN    ${username_runner2}    ${password_runner2}    chrome    sidebar=False    custom_url=${testcase_url}${prefix_name}

Replace Test Case URL
    [Arguments]    ${testcase_url}    ${prefix_name}
    # LOGIN without sidebar    ${testcase_url}${prefix_name}   ${username_runner}    ${password_runner}
    LOGIN    ${username_runner2}    ${password_runner2}    chrome    sidebar=False    custom_url=${testcase_url}${prefix_name}
    sleep    3s
    
NTA Download TP_pkg on VM with prefix 
    [Arguments]    ${tp_name}    ${ts_session_name}    ${ts_rdp_id}    ${pj_name}    ${pj_prefix}
    Log To Console    Execute 'pull nta pkg' command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    ${nta_pull_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env pkg pull --prefix ${pj_prefix}
    # ${output1}    Execute Command    [ -d ${ntarunner_path} ] && rm -rf ${ntarunner_path}
    ${output2}    Execute Command    cd ~ && mkdir ${ntarunner_path} 
    Log    ${output2}
    ${output3}    Execute Command    cd ${ntarunner_path} && ${nta_pull_cmd} "${tp_name}"    timeout=300    output_during_execution=${True}
    Sleep    10s
    Should Contain    ${output3}    Generated 'ntapkg.yml' manifest
 
    # sleep    20
    ${output4}    Execute Command    [ -d ${ntarunner_path}/robots ] && echo 'Directory exists'|| echo 'Directory does not exist' 
    Should Contain    ${output4}    Directory exists
    # Execute 'Modify execution_type in ntapkg.yml' command
    ${output3}=        Execute Command    cd ${ntarunner_path} && sed -i 's/execution_type: missing/execution_type: "Customer PostSales"/' ntapkg.yml
    # Execute 'Modify testsession in ntapkg.yml' command
    ${output4}=        Execute Command    cd ${ntarunner_path} && sed -i 's/testsession: MISSING/testsession: ${ts_session_name}/' ntapkg.yml
    # Execute 'Modify execution_reason in ntapkg.yml' command
    ${output5}=        Execute Command    cd ${ntarunner_path} && sed -i 's/execution_reason: missing/execution_reason: "PreCP"/' ntapkg.yml
    # Execute 'Modify execution_purpose in ntapkg.yml' command
    ${output6}=        Execute Command    cd ${ntarunner_path} && sed -i 's/execution_purpose: missing/execution_purpose: "Regression Testing"/' ntapkg.yml
    # Execute 'Modify files_dir in ntapkg.yml' command
    ${output7}=        Execute Command    cd ${ntarunner_path} && sed -i 's/files_dir: robots/files_dir: ./' ntapkg.yml
    # Execute 'Modify rdp_id in ntapkg.yml' command
    ${output8}=        Execute Command    cd ${ntarunner_path} && sed -i 's/rdp_id: 0/rdp_id: ${ts_rdp_id}/' ntapkg.yml

NTA Download TP_pkg on VM With Specify Test Session ID
    [Arguments]    ${plan_id}    ${test_session_name}    ${pj_name}
    Wait Until Element Is Visible    xpath=//div[contains(text(), '${test_session_name}')]/ancestor::div[@role='row']//div[@col-id='_id']//div[contains(@class, 'CellSpan')]
    ${ts_session_id}=    Get Text    xpath=//div[contains(text(), '${test_session_name}')]/ancestor::div[@role='row']//div[@col-id='_id']//div[contains(@class, 'CellSpan')]
    Log To Console    Execute 'pull nta pkg' command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    ${nta_pull_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env pkg pull
    # ${output1}    Execute Command    [ -d ${ntarunner_path} ] && rm -rf ${ntarunner_path}
    ${output2}    Execute Command    cd ~ && mkdir ${ntarunner_path} 
    Log    ${output2}
    ${output3}    Execute Command    cd ${ntarunner_path} && ${nta_pull_cmd} ${plan_id} --testsession ${ts_session_id}    timeout=300    output_during_execution=${True}
    Sleep    10s
    Should Contain    ${output3}    Generated 'ntapkg.yml' manifest
 
    # sleep    20
    ${output4}    Execute Command    [ -d ${ntarunner_path}/robots ] && echo 'Directory exists'|| echo 'Directory does not exist' 
    Should Contain    ${output4}    Directory exists
    # Execute 'Modify files_dir in ntapkg.yml' command
    ${output7}=        Execute Command    cd ${ntarunner_path} && sed -i 's/files_dir: robots/files_dir: ./' ntapkg.yml

NTA run TC on VM with testset
    [Arguments]    ${pj_name}    ${test_set}    ${report}=False    
    # Execute test case command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env -v run -m ../ntapkg.yml --testset "${test_set}" --upload
    ${output}    Execute Command    cd ${ntarunner_path}/robots/ && ${nta_run_cmd}    timeout=300s    output_if_timeout=${True}
    Should Contain    ${output}    Customer PostSales 100%
    Log    ${output}
    IF    '${report}' == 'False'
        ${rm_path}    Execute Command    cd ~ && rm -rf ${ntarunner_path}
        ${check_path}    Execute Command    [ -d ${ntarunner_path} ] && echo 'Directory exists'|| echo 'Directory does not exist' 
        Should Contain    ${check_path}    Directory does not exist    
    END

NTA run TC on VM with tags
    [Arguments]    ${pj_name}    ${include_tests}    ${exclude_tests}    ${report}=False    
    # Execute test case command
    ${ntarunner_path}    Set Variable    ~/ntarunner_auto_${pj_name}
    ${nta_run_cmd}    Set Variable    /home/ubuntu/.local/bin/nta -e ~/nta.env -v run -m ../ntapkg.yml --tags "${include_tests}" --ex-tcid "${exclude_tests}" --upload
    ${output}    Execute Command    cd ${ntarunner_path}/robots/ && ${nta_run_cmd}    timeout=300s    output_if_timeout=${True}
    Should Contain    ${output}    Customer PostSales 100%
    Log    ${output}
    IF    '${report}' == 'False'
        ${rm_path}    Execute Command    cd ~ && rm -rf ${ntarunner_path}
        ${check_path}    Execute Command    [ -d ${ntarunner_path} ] && echo 'Directory exists'|| echo 'Directory does not exist' 
        Should Contain    ${check_path}    Directory does not exist    
    END