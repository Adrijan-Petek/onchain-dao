// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
interface IERC20 { function balanceOf(address) external view returns(uint256); }
contract GovToken is ERC20, Ownable { constructor() ERC20('GovToken','GOV'){ _mint(msg.sender, 1000e18); } }
contract SimpleDAO {
  IERC20 public gov; struct Proposal { address target; bytes data; uint256 yes; uint256 no; uint256 end; bool executed; }
  Proposal[] public proposals;
  constructor(address _gov){ gov = IERC20(_gov); }
  function create(address target, bytes calldata data, uint256 duration) external { proposals.push(Proposal(target,data,0,0,block.timestamp+duration,false)); }
  function vote(uint256 id, bool support) external { Proposal storage p = proposals[id]; require(block.timestamp <= p.end, 'ended'); uint256 balance = gov.balanceOf(msg.sender); require(balance>0,'no voting power'); if(support) p.yes += balance; else p.no += balance; }
  function execute(uint256 id) external { Proposal storage p = proposals[id]; require(block.timestamp > p.end && !p.executed, 'not ready'); require(p.yes > p.no, 'rejected'); (bool ok, ) = p.target.call(p.data); require(ok); p.executed = true; }
}
