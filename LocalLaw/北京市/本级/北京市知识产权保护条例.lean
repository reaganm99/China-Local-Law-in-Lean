import Std

/- 《北京市知识产权保护条例》
国家库镜像公布日 2022-03-31，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市知识产权保护条例»

/- 原文 · 第五十四条
第五十四条　网络服务提供者违反本条例第二十八条规定的，由文化和旅游、市场监督管理等部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」、2 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount54 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 999999, amount54 1 1000000, amount54 1 5000000, amount54 1 5000001) =
    (false, true, true, false) := by decide
example : (amount54 2 4999999, amount54 2 5000000, amount54 2 20000000, amount54 2 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十五条
第五十五条　展会主办方、承办方违反本条例第二十九条规定的，由知识产权部门责令改正，根据情节轻重，可以处警告、通报批评或者三万元以上十万元以下罚款。
-/

/-- 1 号「三万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 2999999, amount55 1 3000000, amount55 1 10000000, amount55 1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市知识产权保护条例»
