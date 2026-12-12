import Std

/- 《北京市人口与计划生育条例》
国家库镜像公布日 2021-11-26，施行日 2021-11-26
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市人口与计划生育条例»

/- 原文 · 第三十九条
第三十九条　托育机构违反托育服务相关标准和规范的，由卫生健康部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。
-/

/-- 1 号「五千元以上五万元以下的罚款」、2 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount39 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 499999, amount39 1 500000, amount39 1 5000000, amount39 1 5000001) =
    (false, true, true, false) := by decide
example : (amount39 2 4999999, amount39 2 5000000, amount39 2 10000000, amount39 2 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市人口与计划生育条例»
