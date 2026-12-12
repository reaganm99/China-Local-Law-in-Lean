import Std

/- 《北京市农业机械化促进条例》
国家库镜像公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市农业机械化促进条例»

/- 原文 · 第四十五条
第四十五条　违反本条例第四十条第二款规定，拖拉机、联合收割机操作人员及其他应当依法取得相应操作证件的农业机械操作人员，在作业过程中未随身携带本人合法、有效操作证件的，由农业机械化主管部门给予警告，责令改正，可以并处五十元以上一百元以下罚款。
-/

/-- 1 号「五十元以上一百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50 * 100 ≤ fen ∧ fen ≤ 100 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 4999, amount45 1 5000, amount45 1 10000, amount45 1 10001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十六条
第四十六条　违反本条例第四十一条第二款规定，改装、拆除农业机械安全设施的，由农业机械化主管部门给予警告，责令限期改正；逾期不改正的，责令停止使用，并处二百元以上五百元以下罚款。
-/

/-- 1 号「二百元以上五百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 19999, amount46 1 20000, amount46 1 50000, amount46 1 50001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市农业机械化促进条例»
