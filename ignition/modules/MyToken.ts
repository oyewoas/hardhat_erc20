// This setup uses Hardhat Ignition to manage smart contract deployments.
// Learn more about it at https://hardhat.org/ignition

import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

const MyTokenModule = buildModule("MyTokenModule", (m) => {
  const name = m.getParameter("name", "My Token");
  const symbol = m.getParameter("symbol", "MTK");
  const decimals = m.getParameter("decimals", 18);

  const token = m.contract("MyToken", [name, symbol, decimals]);

  return { token };
});

export default MyTokenModule;

