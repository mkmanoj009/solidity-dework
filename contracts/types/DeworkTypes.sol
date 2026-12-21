// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

struct FreelancerProfile{
    uint256 id;
    string name;
    address wallet;
    uint experienceYears;
    bool isAvailableHire;
    uint256 hourlyRateWei; //1 eth = 10^18 
}

struct EmployerProfile{
    uint256 id;
    string name;
    bool isHiring;
    address wallet;    
}
struct CreateJobListingInput{
      string  jobTitle; 
    string  jobDescription;
    uint256 deadline;
    uint256 fixedPriceInWei;
}