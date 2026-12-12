import Std

/- 《北京市建筑绿色发展条例》
国家库镜像公布日 2023-11-24，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市建筑绿色发展条例»

/- 原文 · 第五十三条
第五十三条　违反本条例第十五条第三款规定，建设、设计或者施工单位使用禁止使用目录中的建筑技术、工艺、材料和设备的，由住房城乡建设、规划和自然资源部门依照职责责令改正，对建设单位处二十万元以上五十万元以下罚款，对设计单位处十万元以上三十万元以下罚款，对施工单位处十万元以上二十万元以下罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书。
-/

/-- 1 号「二十万元以上五十万元以下罚款」、2 号「十万元以上三十万元以下罚款」、3 号「十万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | 3 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000) ∧
    (amount53 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000) ∧
    (amount53 3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 19999999, amount53 1 20000000, amount53 1 50000000, amount53 1 50000001) =
    (false, true, true, false) := by decide
example : (amount53 2 9999999, amount53 2 10000000, amount53 2 30000000, amount53 2 30000001) =
    (false, true, true, false) := by decide
example : (amount53 3 9999999, amount53 3 10000000, amount53 3 20000000, amount53 3 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十四条
第五十四条　违反本条例第十六条第一款规定，建设、设计、施工或者监理单位未按照规定编制绿色专篇的，由住房城乡建设、规划和自然资源部门依照职责责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
-/

/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 4999999, amount54 1 5000000, amount54 1 10000000, amount54 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十六条
第五十六条　违反本条例第二十条规定，建设单位未在房屋建筑质量保证书和使用说明书，或者房地产开发企业未在销售现场、房屋销售合同和验房指南中明示相关内容的，由住房城乡建设部门责令限期改正；逾期不改正的，处三万元以上五万元以下罚款。
-/

/-- 1 号「三万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 2999999, amount56 1 3000000, amount56 1 5000000, amount56 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十七条
第五十七条　违反本条例第二十四条第一款规定，建筑所有权人或者受托管理人擅自拆改或者损坏与建筑绿色性能相关设备设施的，由住房城乡建设部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
-/

/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 99999, amount57 1 100000, amount57 1 1000000, amount57 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十九条
第五十九条　违反本条例第二十七条第一款规定，连续两年用能超过标准约束值百分之八十的大型公共建筑，未按照规定实施节能绿色化改造的，由住房城乡建设部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。
-/

/-- 1 号「三万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 2999999, amount59 1 3000000, amount59 1 10000000, amount59 1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市建筑绿色发展条例»
