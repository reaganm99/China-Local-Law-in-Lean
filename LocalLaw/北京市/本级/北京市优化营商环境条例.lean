import Std

/- 《北京市优化营商环境条例》
国家库镜像公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市优化营商环境条例»

/- 原文 · 第四十七条
第四十七条　供电企业应当保障供电设施的正常、稳定运行，确保供电质量符合国家规定。市城市管理部门应当加强对供电企业年供电可靠率的监督，对年供电可靠率低于国家规定的，责令改正；拒不改正的，处五万元以上五十万元以下罚款。
-/

/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 4999999, amount47 1 5000000, amount47 1 50000000, amount47 1 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市优化营商环境条例»
