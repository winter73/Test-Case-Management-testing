*** Settings ***
Library     nta_base.NtaCommon
Library    Process

*** Variables ***
${test_var_1}    Hello, Robot Framework!
${expected_var_1}    Hello, Robot Framework!
${expected_var_2}    Hello, Robot Framework!!
# ${IMAGE}    ${CURDIR}/sats_logo.png
# ${image2}    ${CURDIR}/react.png
${LOGEXAMPLE}    
...    A:7210-SAS-K30# show service id 604860050 endpoint "remote" \n\
...    ============================================================================= \n\
...    ervice 604860050 endpoints \n\
...    ============================================================================== \n\
...    ndpoint name                : remote \n\
...    Description                  : (Not Specified)  \n\
...    Creation Origin              : manual  \n\
...    Revert time                  : 100 \n\
...    Act Hold Delay               : 0  \n\
...    Standby Signaling Master     : true  \n\
...    Standby Signaling Slave      : false \n\
...    Tx Active (SDP)              : 129:604860050 \n\
...    Tx Active Up Time            : 0d 01:00:20 \n\
...    Revert Time Count Down       : N/A \n\
...    Tx Active Change Count       : 75 \n\
...    Last Tx Active Change        : 10/22/2025 10:11:08 \n\
...    ------------------------------------------------------------------------------- \n\
...    Members \n\
...    ------------------------------------------------------------------------------- \n\
...    Spoke-sdp: 128:604860050 Prec:4                     Oper Status: Up \n\
...    Spoke-sdp: 129:604860050 Prec:0                     Oper Status: Up \n\
...    Spoke-sdp: 130:604860050 Prec:4                     Oper Status: Down \n\
...    ================================================================================ \n\
...    *A:7210-SAS-K30# \n\
${LOGEXAMPLE2}    Hello, Robot Framework! log step3
*** Test Cases ***
Compare 2 Similar Text (True)
    [Documentation]    Compare 2 similar text
    Should be equal  ${test_var_1}   ${expected_var_1}
    Log To Report   ${LOGEXAMPLE}     highlight=.*Tx Active.*     label=log2report_text
    # Log To Report   image=${image}

Compare 2 Different Text (False)
    [Documentation]    Compare 2 different text
    Should be equal  ${test_var_1}   ${expected_var_1}

Compare 2 Different Text (True)
    [Documentation]    Compare 2 different text
    Should not be equal  ${test_var_1}   ${expected_var_2}
    # Log To Report   ${LOGEXAMPLE2}     highlight=.*Robot* 
    # Log To Report   image=${image2}
    Sleep  1s


