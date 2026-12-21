// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;
import {FreelancerProfile} from "./types/DeworkTypes.sol";
import {EmployerProfile} from "./types/DeworkTypes.sol";
import {CreateJobListingInput} from "./types/DeworkTypes.sol";

contract Dework{
    //state variables : permanentlly store in blockchain , cost a lot of money
    uint256 connectFee ;//0
    address public initialOwner;//0x000000..0 ; soidity will provide you default get function for public variables
    FreelancerProfile[] public freelancerProfiles;
    EmployerProfile[] public employerProfiles;

    mapping(uint256=>address) public freelancerIdToAddress;
    mapping(uint256=>address) public employerIdToAddress;
    //event cannot call into contract
    event FreelancerProfileRegistered(uint256 id , address caller);
    event EmployerProfileRegistered(uint256 id , address caller);
    //errors
    error Dework_IncorretJobCreationFee(uint256 expectedFree , uint256 actualFee);

    //constructor 
    constructor(address _initialOwner){
        initialOwner = _initialOwner;
    }

    //function in solidity
    //1 pure function  : state variable not accessed 
    //2 view  function : it can read state variables.
    //3 function       : it can write state variables.  
    //Referance data type: dynamic valued datatype like(String, struct etc) 
    //1. calldata: we will view only, no write operation at variable.
    //2. memory : write operation supported
    //3. storage : 

    function registerFreeLancerProfile(string calldata name , uint8 experienceYears , uint256 hourlyRateWei ) external  {
        //local variable 
        uint256 freelancerId = getNumberOfRegisteredFreelancers();

        FreelancerProfile memory freelancerProfile= FreelancerProfile({
            id:freelancerId,
            name:name,
            wallet:msg.sender, //Global variable
            experienceYears:experienceYears,
            isAvailableHire:true,
            hourlyRateWei:hourlyRateWei
        });

        freelancerProfiles.push(freelancerProfile);
        freelancerIdToAddress[freelancerId]=msg.sender;
        emit FreelancerProfileRegistered(freelancerId, msg.sender);
               
    }

    function getNumberOfRegisteredFreelancers() public view returns(uint256){
        return freelancerProfiles.length;
    }

     function getRegisteredFreelancers() public view returns(FreelancerProfile[] memory) {
        return freelancerProfiles;   
     } 
    
 function registerEmployerProfile(string calldata name   ) external   {
        //local variable 
        uint256 employerId = getNumberOfRegisteredEmployer();

        EmployerProfile memory employerProfile= EmployerProfile({
            id:employerId,
            name:name,
            isHiring:true,
            wallet:msg.sender //Global variable
            
        });

        employerProfiles.push(employerProfile);
         employerIdToAddress[employerId]=msg.sender;
         emit EmployerProfileRegistered(employerId, msg.sender);
    }

    function getNumberOfRegisteredEmployer() public view returns(uint256){
        return employerProfiles.length;
    }

     function getRegisteredEmployers() public view returns(EmployerProfile[] memory) {
        return employerProfiles;   
     } 


    function createJobListing(uint256 employerId, CreateJobListingInput calldata jobListingInput )external payable  {//can accept eather 
        if(msg.value >= jobListingInput.fixedPriceInWei){

        }else{
            revert Dework_IncorretJobCreationFee( jobListingInput.fixedPriceInWei  , msg.value);

        }
    } 
    
    // function getFreelancerProfile() public pure returns(uint256){
    
    //     return freelancerId;
    // }

    // function getHourlyRate() public view  returns(uint16){
    //     return hourlyRate;
    // }

}