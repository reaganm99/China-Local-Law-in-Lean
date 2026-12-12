import Std

/- 《北京市水土保持条例》
国家库镜像公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市水土保持条例»

/- 原文 · 第三十六条
第三十六条　违反本条例第二十条规定，有禁止行为之一的，由水行政部门责令改正，对个人可处五百元以上五千元以下罚款；对单位可处一万元以上十万元以下罚款。
-/

/-- 1 号「五百元以上五千元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount36 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 49999, amount36 1 50000, amount36 1 500000, amount36 1 500001) =
    (false, true, true, false) := by decide
example : (amount36 2 999999, amount36 2 1000000, amount36 2 10000000, amount36 2 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十七条
第三十七条　违反本条例第二十五条第一款规定，未将水土保持设施纳入项目主体工程设计的，由水行政部门责令改正，处五万元以上五十万元以下罚款。
违反本条例第二十五条第三款规定，水土保持设施管护单位未保存水土保持设施清单和管护记录的，由水行政部门责令改正，可处五千元罚款。
-/

/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount37 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset37 (fen : Nat) :
    (amount37 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount37, decide_eq_true_eq] <;> omega

example : (amount37 1 4999999, amount37 1 5000000, amount37 1 50000000, amount37 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十八条
第三十八条　违反本条例第二十六条规定，生产建设单位造成水土流失的，由水行政部门责令改正，处五万元以上五十万元以下罚款。
-/

/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 4999999, amount38 1 5000000, amount38 1 50000000, amount38 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十九条
第三十九条　违反本条例第二十八条规定，未按时报送监测情况的，由水行政部门责令限期改正，处五千元以上二万元以下罚款。
-/

/-- 1 号「五千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 499999, amount39 1 500000, amount39 1 2000000, amount39 1 2000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十条
第四十条　违反本条例第三十条第二款规定，未建设集雨式绿地、透水铺装、雨水集蓄利用等设施的，由水行政部门责令改正，处五万元以上五十万元以下罚款。
-/

/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 4999999, amount40 1 5000000, amount40 1 50000000, amount40 1 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市水土保持条例»
