#############################################################################################################
#   © 2020-2023 Nokia. Nokia confidential and proprietary.                                                  #
#   Licensed materials restricted solely to Nokia authorized users for legitimate business purposes only.   #
#   The actual or attempted unauthorized use or modification of this code is strictly prohibited by Nokia.  #
#   Use pursuant to Company instructions.                                                                   #
#############################################################################################################

*** Settings ***

Resource             sats.robot
Suite Setup          Initialization
Suite Teardown       Finalization

*** Variables ***

${R1_hostname}                                  10.56.28.12      #DUT IP Address
${R1_username}                                  admin            #DUT Username
${R1_password}                                  Ans+1501qde2e       #DUT Password

${R1_expected_uptime_in_minutes}                1440            # R1 Expected Uptime as Minutes

*** Test Cases ***
Check That Router Uptime is Higher or Equal with Given Value

    ${output}                                   Send SROS Command And Log            
    ...                                         show uptime
    ...                                         highlight=.*

    ${matches}                                  Get Regexp Matches
    ...                                         ${output}
    ...                                         (\\d+) days, (\\S+)   1  2

    Should Not Be Empty                         ${matches}
    ...                                         There is not any uptime information

    ${days}                                     Set Variable    ${matches[0][0]}

    ${minutes}                                  Set Variable    ${matches[0][1]}

    ${minutes_to_seconds}                       Convert Time   ${minutes}

    ${days_to_seconds}                          Convert Time   ${days} days

    ${total_uptime_seconds}                     Set Variable    ${minutes_to_seconds+${days_to_seconds}}

    ${expected_uptime_in_seconds}               Convert Time    ${R1_expected_uptime_in_minutes} minutes

    Should Be True                              ${total_uptime_seconds} >= ${expected_uptime_in_seconds}
    ...                                         Total Uptime is not higher than expected uptime

*** Keywords ***
Initialization
    SROS Connect    sros_address=${R1_hostname}    username=${R1_username}    password=${R1_password}

Finalization
    SROS Disconnect All
