const TscBank = artifacts.require("TscBank");

module.exports = function (deployer) {
  deployer.deploy(TscBank);
};