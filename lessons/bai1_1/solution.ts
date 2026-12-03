import crypto from "crypto";

export type Block = {
  index: number;
  timestamp: string;
  transactions: any[];
  previous_hash: string;
  current_hash: string;
};

export function isValidBlock(block: Block): boolean {
  const { index, timestamp, transactions, previous_hash, current_hash } = block;
  const value = index + timestamp + JSON.stringify(transactions) + previous_hash;
  const hash = crypto.createHash("sha256").update(value).digest("hex");
  return hash === current_hash;
}
