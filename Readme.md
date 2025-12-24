SimpleETHVault


A minimal Solidity smart contract demonstrating Ether handling at the protocol level. Perfect for learning payable functions, balance management, and low-level value transfers.
📋 Table of Contents
Overview
Problem Statement
Technical Architecture
Core Concepts
Key Features
Execution Flow
Contract Code
How to Deploy
How to Use
Gas & Efficiency
Security Considerations
Use Cases
Possible Improvements
License
🎯 OverviewSimpleETHVault is a pure Solidity smart contract that acts as a basic Ether vault on Ethereum. The contract:
✅ Accepts Ether deposits through payable functions
✅ Stores Ether at the contract address
✅ Allows full balance withdrawals to any address
✅ Demonstrates EVM-level Ether flow mechanics
The design intentionally avoids complex patterns to keep Ether transfer logic explicit and easy to understand.❓ Problem StatementNew Solidity developers often struggle with fundamental questions:
🤔 How does Ether flow into a smart contract?
🤔 What's the difference between msg.value and address(this).balance?
🤔 How do I safely transfer Ether from a contract?
🤔 When should I use call vs transfer vs send?
SimpleETHVault isolates these mechanics into a minimal contract, making it perfect for learning.🏗️ Technical Architecture
































[data-radix-scroll-area-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-scroll-area-viewport]::-webkit-scrollbar{display:none}ComponentSpecificationLanguageSolidityCompiler Version^0.8.20LicenseMITExecution EnvironmentEthereum Virtual Machine (EVM)Account TypeContract AccountTransfer MechanismLow-level call🔧 Core ConceptsThis contract demonstrates essential Solidity/EVM concepts:1. Payable Functionssolidityfunction deposit() public payableAllows the contract to receive Ether.2. msg.valueCaptures the amount of Ether (in wei) sent with the transaction.3. msg.senderThe address that initiated the current function call.4. address(this).balanceReturns the actual Ether balance held by the contract (source of truth).5. Low-level Callsolidity(bool success, ) = payable(recipient).call{value: amount}("");require(success, "Transfer failed");The recommended way to transfer Ether in modern Solidity.6. State vs Balance
State variable: Tracks cumulative deposits (optional, for demonstration)
Contract balance: The real Ether amount stored on-chain
✨ Key Features
































[data-radix-scroll-area-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-scroll-area-viewport]::-webkit-scrollbar{display:none}FeatureDescription💰 Payable DepositsAccept Ether directly into the contract🔍 Balance QueryCheck contract's Ether balance anytime🚀 Full WithdrawalsTransfer entire balance to caller📍 Targeted WithdrawalsSend balance to a specific address🎯 EVM-NativeUses address(this).balance for accuracy🔓 Zero DependenciesPure Solidity, no imports needed🔄 Execution FlowDeposit ProcessUser Wallet → deposit() + ETH → Contract Address → EVM updates balanceWithdrawal ProcessUser calls withdraw() → Contract reads balance → Low-level call transfers ETH → User receives fundsVisual Flow#mermaid-1735648205-1766596647866-1yzrvl9{font-family:monospace;font-size:16px;fill:#333;}@keyframes edge-animation-frame{from{stroke-dashoffset:0;}}@keyframes dash{to{stroke-dashoffset:0;}}#mermaid-1735648205-1766596647866-1yzrvl9 .edge-animation-slow{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 50s linear infinite;stroke-linecap:round;}#mermaid-1735648205-1766596647866-1yzrvl9 .edge-animation-fast{stroke-dasharray:9,5!important;stroke-dashoffset:900;animation:dash 20s linear infinite;stroke-linecap:round;}#mermaid-1735648205-1766596647866-1yzrvl9 .error-icon{fill:#552222;}#mermaid-1735648205-1766596647866-1yzrvl9 .error-text{fill:#552222;stroke:#552222;}#mermaid-1735648205-1766596647866-1yzrvl9 .edge-thickness-normal{stroke-width:1px;}#mermaid-1735648205-1766596647866-1yzrvl9 .edge-thickness-thick{stroke-width:3.5px;}#mermaid-1735648205-1766596647866-1yzrvl9 .edge-pattern-solid{stroke-dasharray:0;}#mermaid-1735648205-1766596647866-1yzrvl9 .edge-thickness-invisible{stroke-width:0;fill:none;}#mermaid-1735648205-1766596647866-1yzrvl9 .edge-pattern-dashed{stroke-dasharray:3;}#mermaid-1735648205-1766596647866-1yzrvl9 .edge-pattern-dotted{stroke-dasharray:2;}#mermaid-1735648205-1766596647866-1yzrvl9 .marker{fill:#333333;stroke:#333333;}#mermaid-1735648205-1766596647866-1yzrvl9 .marker.cross{stroke:#333333;}#mermaid-1735648205-1766596647866-1yzrvl9 svg{font-family:monospace;font-size:16px;}#mermaid-1735648205-1766596647866-1yzrvl9 p{margin:0;}#mermaid-1735648205-1766596647866-1yzrvl9 .label{font-family:monospace;color:#333;}#mermaid-1735648205-1766596647866-1yzrvl9 .cluster-label text{fill:#333;}#mermaid-1735648205-1766596647866-1yzrvl9 .cluster-label span{color:#333;}#mermaid-1735648205-1766596647866-1yzrvl9 .cluster-label span p{background-color:transparent;}#mermaid-1735648205-1766596647866-1yzrvl9 .label text,#mermaid-1735648205-1766596647866-1yzrvl9 span{fill:#333;color:#333;}#mermaid-1735648205-1766596647866-1yzrvl9 .node rect,#mermaid-1735648205-1766596647866-1yzrvl9 .node circle,#mermaid-1735648205-1766596647866-1yzrvl9 .node ellipse,#mermaid-1735648205-1766596647866-1yzrvl9 .node polygon,#mermaid-1735648205-1766596647866-1yzrvl9 .node path{fill:#ECECFF;stroke:#9370DB;stroke-width:1px;}#mermaid-1735648205-1766596647866-1yzrvl9 .rough-node .label text,#mermaid-1735648205-1766596647866-1yzrvl9 .node .label text,#mermaid-1735648205-1766596647866-1yzrvl9 .image-shape .label,#mermaid-1735648205-1766596647866-1yzrvl9 .icon-shape .label{text-anchor:middle;}#mermaid-1735648205-1766596647866-1yzrvl9 .node .katex path{fill:#000;stroke:#000;stroke-width:1px;}#mermaid-1735648205-1766596647866-1yzrvl9 .rough-node .label,#mermaid-1735648205-1766596647866-1yzrvl9 .node .label,#mermaid-1735648205-1766596647866-1yzrvl9 .image-shape .label,#mermaid-1735648205-1766596647866-1yzrvl9 .icon-shape .label{text-align:center;}#mermaid-1735648205-1766596647866-1yzrvl9 .node.clickable{cursor:pointer;}#mermaid-1735648205-1766596647866-1yzrvl9 .root .anchor path{fill:#333333!important;stroke-width:0;stroke:#333333;}#mermaid-1735648205-1766596647866-1yzrvl9 .arrowheadPath{fill:#333333;}#mermaid-1735648205-1766596647866-1yzrvl9 .edgePath .path{stroke:#333333;stroke-width:2.0px;}#mermaid-1735648205-1766596647866-1yzrvl9 .flowchart-link{stroke:#333333;fill:none;}#mermaid-1735648205-1766596647866-1yzrvl9 .edgeLabel{background-color:rgba(232,232,232, 0.8);text-align:center;}#mermaid-1735648205-1766596647866-1yzrvl9 .edgeLabel p{background-color:rgba(232,232,232, 0.8);}#mermaid-1735648205-1766596647866-1yzrvl9 .edgeLabel rect{opacity:0.5;background-color:rgba(232,232,232, 0.8);fill:rgba(232,232,232, 0.8);}#mermaid-1735648205-1766596647866-1yzrvl9 .labelBkg{background-color:rgba(232, 232, 232, 0.5);}#mermaid-1735648205-1766596647866-1yzrvl9 .cluster rect{fill:#ffffde;stroke:#aaaa33;stroke-width:1px;}#mermaid-1735648205-1766596647866-1yzrvl9 .cluster text{fill:#333;}#mermaid-1735648205-1766596647866-1yzrvl9 .cluster span{color:#333;}#mermaid-1735648205-1766596647866-1yzrvl9 div.mermaidTooltip{position:absolute;text-align:center;max-width:200px;padding:2px;font-family:monospace;font-size:12px;background:hsl(80, 100%, 96.2745098039%);border:1px solid #aaaa33;border-radius:2px;pointer-events:none;z-index:100;}#mermaid-1735648205-1766596647866-1yzrvl9 .flowchartTitleText{text-anchor:middle;font-size:18px;fill:#333;}#mermaid-1735648205-1766596647866-1yzrvl9 rect.text{fill:none;stroke-width:0;}#mermaid-1735648205-1766596647866-1yzrvl9 .icon-shape,#mermaid-1735648205-1766596647866-1yzrvl9 .image-shape{background-color:rgba(232,232,232, 0.8);text-align:center;}#mermaid-1735648205-1766596647866-1yzrvl9 .icon-shape p,#mermaid-1735648205-1766596647866-1yzrvl9 .image-shape p{background-color:rgba(232,232,232, 0.8);padding:2px;}#mermaid-1735648205-1766596647866-1yzrvl9 .icon-shape rect,#mermaid-1735648205-1766596647866-1yzrvl9 .image-shape rect{opacity:0.5;background-color:rgba(232,232,232, 0.8);fill:rgba(232,232,232, 0.8);}#mermaid-1735648205-1766596647866-1yzrvl9 .label-icon{display:inline-block;height:1em;overflow:visible;vertical-align:-0.125em;}#mermaid-1735648205-1766596647866-1yzrvl9 .node .label-icon path{fill:currentColor;stroke:revert;stroke-width:revert;}#mermaid-1735648205-1766596647866-1yzrvl9 :root{--mermaid-font-family:monospace;}Send ETHStoreQueryFull BalanceTransfer ETHUser Walletdeposit functionContract Addressaddress this.balancewithdraw functionRecipient Address📜 Contract CodeComplete Implementationsolidity// SPDX-License-Identifier: MITpragma solidity ^0.8.20;/** * @title SimpleETHVault * @dev A minimal contract demonstrating Ether deposits, storage, and withdrawals * @notice FOR EDUCATIONAL PURPOSES ONLY - NOT FOR PRODUCTION USE */contract SimpleETHVault {        // State variable to track total ETH received (optional, for demonstration)    uint256 public totalReceived;        /**     * @dev Accepts Ether deposits     * Anyone can deposit any amount of ETH     */    function deposit() public payable {        totalReceived += msg.value;    }        /**     * @dev Returns the current Ether balance of the contract     * @return The balance in wei     */    function getBalance() public view returns (uint256) {        return address(this).balance;    }        /**     * @dev Withdraws the entire contract balance to the caller     * WARNING: No access control - anyone can call this!     */    function withdraw() public {        uint256 balance = address(this).balance;        require(balance > 0, "No funds to withdraw");                (bool success, ) = payable(msg.sender).call{value: balance}("");        require(success, "Transfer failed");    }        /**     * @dev Withdraws the entire contract balance to a specified address     * @param _to The recipient address     * WARNING: No access control - anyone can call this!     */    function withdrawTo(address payable _to) public {        require(_to != address(0), "Invalid address");                uint256 balance = address(this).balance;        require(balance > 0, "No funds to withdraw");                (bool success, ) = _to.call{value: balance}("");        require(success, "Transfer failed");    }        /**     * @dev Fallback function to receive Ether     */    receive() external payable {        totalReceived += msg.value;    }}🚀 How to DeployUsing Remix IDE (Recommended)

Open Remix

Go to remix.ethereum.org



Create New File

Click the "+" icon in the File Explorer
Name it SimpleETHVault.sol



Paste Contract Code

Copy the complete contract code above
Paste it into the editor



Compile

Go to the "Solidity Compiler" tab (left sidebar)
Select compiler version 0.8.20 or higher
Click "Compile SimpleETHVault.sol"



Deploy

Go to "Deploy & Run Transactions" tab
Select "Remix VM (Shanghai)" for testing, or
Select "Injected Provider - MetaMask" for testnet/mainnet
Click "Deploy"



Deployed!

Your contract address will appear under "Deployed Contracts"


Network Options





























[data-radix-scroll-area-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-scroll-area-viewport]::-webkit-scrollbar{display:none}NetworkUse CaseGas CostsRemix VMTestingFree (simulated)SepoliaTestnet deploymentFree testnet ETHGoerliTestnet deploymentFree testnet ETHEthereum MainnetProduction ⚠️Real ETH required💻 How to UseIn Remix IDEOnce deployed, you'll see these functions in the Remix interface: 1. Deposit Ether1. In the "VALUE" field, enter amount (e.g., 1 ether)2. Select "ether" from the dropdown3. Click the red "deposit" button 2. Check BalanceClick the blue "getBalance" buttonReturns: Contract balance in wei 3. Check Total ReceivedClick the blue "totalReceived" buttonReturns: Cumulative deposits in wei 4. Withdraw to YourselfClick the orange "withdraw" buttonAll ETH transfers to your wallet 5. Withdraw to Another Address1. Enter recipient address in "withdrawTo" field2. Click the orange "withdrawTo" buttonAll ETH transfers to specified addressConverting Wei to Ether
1 Ether = 1,000,000,000,000,000,000 wei (10^18)
Use Remix's built-in converter or online tools
⚡ Gas & EfficiencyGas Cost Estimates





























[data-radix-scroll-area-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-scroll-area-viewport]::-webkit-scrollbar{display:none}FunctionEstimated GasCost (at 20 gwei)deposit()~23,000 - 45,000~0.0005 - 0.0009 ETHgetBalance()~2,300 (view)Free (no transaction)withdraw()~30,000 - 50,000~0.0006 - 0.001 ETHwithdrawTo()~32,000 - 52,000~0.00064 - 0.00104 ETHOptimization Characteristics✅ No loops - Single operation per call
✅ Minimal storage - Only one state variable
✅ Single balance read - One address(this).balance per withdrawal
✅ No dynamic arrays - No unbounded gas costsTrade-offThis contract prioritizes clarity and educational value over maximum gas optimization.⚠️ Security Considerations🚨 CRITICAL WARNING
THIS CONTRACT IS FOR EDUCATIONAL PURPOSES ONLY
DO NOT DEPLOY TO MAINNET WITH REAL FUNDS
Known Vulnerabilities





























[data-radix-scroll-area-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-scroll-area-viewport]::-webkit-scrollbar{display:none}VulnerabilityStatusImpactNo Access Control⚠️ CriticalAnyone can withdraw all fundsNo Reentrancy Guard⚠️ HighVulnerable to reentrancy attacksNo Event Logging⚠️ MediumNo audit trailFull Withdrawal Only⚠️ LowCannot do partial withdrawalsWhy These ExistThese vulnerabilities are intentionally present to:
✅ Focus on core Ether transfer mechanics
✅ Keep the code minimal and readable
✅ Serve as a teaching example of what NOT to do in production
Production ChecklistFor real-world use, add:
 Ownable pattern (only owner can withdraw)
 ReentrancyGuard modifier
 Event emissions (Deposited, Withdrawn)
 Partial withdrawal support
 Pause/unpause mechanism
 Time locks
 Multi-signature control
📚 Use CasesPerfect For:✅ Learning Solidity Basics
Understand payable functions
Learn about msg.value and msg.sender
Practice with Remix IDE
✅ Understanding EVM
See how contract accounts differ from EOAs
Learn about address(this).balance
Understand low-level calls
✅ Smart Contract Security
Study common vulnerabilities
Learn what NOT to do
Practice security auditing
✅ Building Foundations
Foundation for wallet contracts
Basis for escrow systems
Starting point for payment splitters
Not Suitable For:❌ Production deployments
❌ Holding real funds
❌ Multi-user systems
❌ Financial applications🔮 Possible ImprovementsSecurity Enhancementssolidity// Add ownershipimport "@openzeppelin/contracts/access/Ownable.sol";contract SimpleETHVault is Ownable { ... }// Add reentrancy protectionimport "@openzeppelin/contracts/security/ReentrancyGuard.sol";function withdraw() public nonReentrant { ... }// Add eventsevent Deposited(address indexed from, uint256 amount, uint256 timestamp);event Withdrawn(address indexed to, uint256 amount, uint256 timestamp);Feature Additionssolidity// Partial withdrawalsfunction withdrawAmount(uint256 amount) public onlyOwner {    require(amount <= address(this).balance, "Insufficient balance");    (bool success, ) = payable(msg.sender).call{value: amount}("");    require(success, "Transfer failed");}// Per-user balancesmapping(address => uint256) public userBalances;function deposit() public payable {    userBalances[msg.sender] += msg.value;    totalReceived += msg.value;}// Time locksuint256 public lockPeriod = 7 days;mapping(address => uint256) public depositTime;function withdraw() public {    require(block.timestamp >= depositTime[msg.sender] + lockPeriod, "Funds locked");    // ... withdrawal logic}🤝 ContributingThis is an educational project. Contributions that improve learning value are welcome!Guidelines
Keep code simple and well-commented
Prioritize clarity over optimization
Update documentation for any changes
Add explanations for complex concepts
📄 LicenseMIT LicenseCopyright (c) 2024 SimpleETHVaultPermission is hereby granted, free of charge, to any person obtaining a copyof this software and associated documentation files (the "Software"), to dealin the Software without restriction, including without limitation the rightsto use, copy, modify, merge, publish, distribute, sublicense, and/or sellcopies of the Software, and to permit persons to whom the Software isfurnished to do so, subject to the following conditions:The above copyright notice and this permission notice shall be included in allcopies or substantial portions of the Software.THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS ORIMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.📚 Learning ResourcesRecommended Reading
Solidity Documentation - Official docs
Ethereum.org - Developer guides
Solidity by Example - Code examples
Smart Contract Programmer - Tutorials
Related Topics
Payable functions and value transfers
Contract vs EOA accounts
Gas optimization techniques
Common security vulnerabilities
👨‍💻 AuthorCreated for the Ethereum developer community as an educational resource.Questions or feedback?
Open an issue on GitHub
Submit improvements via pull request

⭐ Star this repository if you found it helpful!
Built with ❤️ for learning Solidity

Remember: This is a learning tool. Never use in production!