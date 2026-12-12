import Std

/- 《北京市养老服务条例》
国家库镜像公布日 2026-01-29，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市养老服务条例»

/- 原文 · 第六十九条
第六十九条　养老机构有下列行为之一的，由民政部门责令改正，给予警告；情节严重的，处一万元以上三万元以下的罚款：
（一）未建立入院评估制度或者未按照规定开展评估活动；
（二）未按照养老服务有关规范标准提供服务；
（三）利用养老机构场地、建筑物、设施，开展与养老服务无关的活动；
（四）配备人员的资格不符合规定；
（五）歧视、侮辱、虐待老年人以及其他侵害老年人人身和财产权益的行为；
（六）向负责监督检查的部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况的真实材料。
违反前款规定，构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「一万元以上三万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 999999, amount69 1 1000000, amount69 1 3000000, amount69 1 3000001) =
    (false, true, true, false) := by decide

/- 原文 · 第七十条
第七十条　养老服务中心、养老服务站未按照第十八条规定的服务功能开展活动、开展活动不符合要求，或者提供的居家社区养老服务不符合相关标准的，由民政部门责令改正；拒不改正的，处一万元以上三万元以下的罚款；造成严重后果的，终止运营服务。
-/

/-- 1 号「一万元以上三万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount70 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset70 (fen : Nat) :
    (amount70 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount70, decide_eq_true_eq] <;> omega

example : (amount70 1 999999, amount70 1 1000000, amount70 1 3000000, amount70 1 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市养老服务条例»
