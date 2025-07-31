// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;
 contract calculator{
    int result ; // this is an integer ranging from -2**255 to 2**255-1
 
 // lets create a function 
            function add(int a , int b) public {
                result = a + b;
 
}
            function sub(int a , int b) public {
                result = a - b;
}
            function mul(int a , int b) public {
                result = a * b;
 
}
            function div(int a , int b) public {
                require(b!=0 , "hey try another number other than zero");
                result = a / b;
} 
            function getresult() public view returns (int){
                return result;
}
}