import Std

/- 《北京市自动驾驶汽车条例》
国家库镜像公布日 2024-12-31，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市自动驾驶汽车条例»

/- 原文 · 第四十四条
第四十四条　违反本条例第二十七条规定，未经同意擅自利用自动驾驶汽车开展道路应用试点活动的，由交通部门责令停止违法活动，没收违法所得，可以并处三万元以上十万元以下罚款。
-/

/-- 1 号「三万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 2999999, amount44 1 3000000, amount44 1 10000000, amount44 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十五条
第四十五条　违反本条例第三十六条规定，道路应用试点主体未履行运营车辆日常维护和检测职责的，由交通部门责令改正；拒不改正的，处一万元以上三万元以下罚款；造成严重后果的，终止道路应用试点。
-/

/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 999999, amount45 1 1000000, amount45 1 3000000, amount45 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十六条
第四十六条　违反本条例第三十七条规定，道路应用试点主体未按照规定配备符合条件的安全员、平台安全监控人员或者未履行相关人员日常管理职责的，由交通部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
-/

/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 999999, amount46 1 1000000, amount46 1 3000000, amount46 1 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市自动驾驶汽车条例»
