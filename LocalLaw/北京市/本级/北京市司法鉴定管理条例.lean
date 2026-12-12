import Std

/- 《北京市司法鉴定管理条例》
国家库镜像公布日 2020-09-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市司法鉴定管理条例»

/- 原文 · 第三十五条
第三十五条　违反本条例第九条规定，个人、法人或者其他组织未经登记从事司法鉴定业务的，由市司法行政部门责令停止违法活动；有违法所得的，没收违法所得，并处三万元以上五万元以下罚款；没有违法所得的，处一万元以上三万元以下罚款。
-/

/-- 1 号「三万元以上五万元以下罚款」、2 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount35 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset35 (fen : Nat) :
    (amount35 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000) ∧
    (amount35 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount35, decide_eq_true_eq] <;> omega

example : (amount35 1 2999999, amount35 1 3000000, amount35 1 5000000, amount35 1 5000001) =
    (false, true, true, false) := by decide
example : (amount35 2 999999, amount35 2 1000000, amount35 2 3000000, amount35 2 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市司法鉴定管理条例»
