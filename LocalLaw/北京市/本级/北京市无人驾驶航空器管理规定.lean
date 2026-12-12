import Std

/- 《北京市无人驾驶航空器管理规定》
国家库镜像公布日 2026-09-11，施行日 2026-11-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市无人驾驶航空器管理规定»

/- 原文 · 第八条
第八条　违反本规定第三条第二款规定的，由公安机关责令停止飞行，没收实施违规飞行的无人驾驶航空器，并处一千元以上一万元以下罚款。
违反本规定第三条第三款、第四款或者第四条第一款、第五条规定的，由公安机关没收无人驾驶航空器及其核心部件，对个人可以处五百元以上五千元以下罚款，对单位可以处五千元以上五万元以下罚款。
违反本规定第四条第二款规定的，由市场监管部门责令改正，可以处一万元以上十万元以下罚款；对其中的电子商务平台经营者违反该规定的，可以处二万元以上十万元以下罚款。
-/

/-- 1 号「一千元以上一万元以下罚款」、2 号「五百元以上五千元以下罚款」、3 号「五千元以上五万元以下罚款」、4 号「一万元以上十万元以下罚款」、5 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount8 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 4 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 5 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset8 (fen : Nat) :
    (amount8 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount8 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount8 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount8 4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount8 5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  all_goals simp only [amount8, decide_eq_true_eq] <;> omega

example : (amount8 1 99999, amount8 1 100000, amount8 1 1000000, amount8 1 1000001) =
    (false, true, true, false) := by decide
example : (amount8 2 49999, amount8 2 50000, amount8 2 500000, amount8 2 500001) =
    (false, true, true, false) := by decide
example : (amount8 3 499999, amount8 3 500000, amount8 3 5000000, amount8 3 5000001) =
    (false, true, true, false) := by decide
example : (amount8 4 999999, amount8 4 1000000, amount8 4 10000000, amount8 4 10000001) =
    (false, true, true, false) := by decide
example : (amount8 5 1999999, amount8 5 2000000, amount8 5 10000000, amount8 5 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市无人驾驶航空器管理规定»
