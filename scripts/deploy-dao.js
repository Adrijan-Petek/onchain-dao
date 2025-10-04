const hre = require('hardhat');
require('dotenv').config();
async function main(){ const [deployer]=await hre.ethers.getSigners(); console.log('Deploying with', deployer.address); const Token = await hre.ethers.getContractFactory('GovToken'); const token = await Token.deploy(); await token.waitForDeployment(); console.log('GovToken:', await token.getAddress()); const DAO = await hre.ethers.getContractFactory('SimpleDAO'); const dao = await DAO.deploy(await token.getAddress()); await dao.waitForDeployment(); console.log('DAO:', await dao.getAddress()); }
main().catch(e=>{console.error(e); process.exitCode=1;});
