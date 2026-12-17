#############################################################################################################
#   © 2020-2023 Nokia. Nokia confidential and proprietary.                                                  #
#   Licensed materials restricted solely to Nokia authorized users for legitimate business purposes only.   #
#   The actual or attempted unauthorized use or modification of this code is strictly prohibited by Nokia.  #
#   Use pursuant to Company instructions.                                                                   #
#############################################################################################################

*** Settings ***

Documentation          This test intends to see if current system CPU utilization is below 90%.

Resource               sats.robot
Suite Setup            Initialization
Suite Teardown         Finalization

*** Variables ***

${R1_hostname}                                  10.56.28.12      #DUT IP Address
${R1_username}                                  admin            #DUT Username
${R1_password}                                  Ans+1501qde2e       #DUT Password


*** Test Cases ***
Verify CPU Utilization is Below 90%
  Send SROS Command And Log 
  ...                                           show system cpu

  ${output}=                                    Send SROS Command
  ...                                           show system cpu | match expression "^([ ]{3})Usage([ ]+)([0-9,]+)([ ]+)([0-9,.]+)%"
  ${result}=                                    Get Regexp Matches    ${output}    ([0-9,.]+)%     1
  ${usage}=                                     Convert To Number     ${result[0]}

  Should Be True                                ${usage} < 90

  Log To Report                                 CPU Utilization is below 90%

*** Keywords ***
Initialization
    SROS Connect    sros_address=${R1_hostname}    username=${R1_username}    password=${R1_password}    
Finalization
    SROS Disconnect All


