import Std

/- 《北京市专利保护和促进条例》
国家库镜像公布日 2021-03-12，施行日 2021-03-12
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市专利保护和促进条例»

/- 原文 · 第四十七条
第四十七条　专利侵权纠纷的行政处理决定或者法院判决生效后，同一侵权人再次侵犯同一专利权的，可以由市专利管理部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款。
-/

/-- 1 号「二万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 1999999, amount47 1 2000000, amount47 1 20000000, amount47 1 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市专利保护和促进条例»
