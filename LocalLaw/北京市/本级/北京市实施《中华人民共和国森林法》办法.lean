import Std

/- 《北京市实施《中华人民共和国森林法》办法》
国家库镜像公布日 2025-09-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国森林法》办法»

/- 原文 · 第三十六条
第三十六条　违反本办法第十八条第二款第二项规定，采集本市重点保护野生植物未按照规定报告的，由区园林绿化部门或者农业农村部门责令停止违法行为，给予警告；情节严重的，并处一千元以上一万元以下罚款。
-/

/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 99999, amount36 1 100000, amount36 1 1000000, amount36 1 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国森林法》办法»
