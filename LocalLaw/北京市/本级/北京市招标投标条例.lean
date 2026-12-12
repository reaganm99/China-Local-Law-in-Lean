import Std

/- 《北京市招标投标条例》
国家库镜像公布日 2021-09-24，施行日 2021-09-24
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市招标投标条例»

/- 原文 · 第四十八条
第四十八条　招标人违反本条例第十一条规定，应当公开招标的项目未经批准擅自邀请招标的，由项目审批部门责令限期改正，可以处一万元以上五万元以下罚款；有关部门可以对单位直接负责的主管人员和其他责任人员依法给予处分；其中使用政府投资的项目，可以暂停项目执行或者暂停资金拨付。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 999999, amount48 1 1000000, amount48 1 5000000, amount48 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十九条
第四十九条　招标人违反本条例第十五条第一款规定，对依法必须进行招标的项目，应当发布招标公告而不发布的，由有关行政监督部门责令限期改正，可以处项目合同金额千分之五以上千分之十以下罚款；违反本条例第十五条第二款规定，对依法必须进行招标的项目不在指定媒介发布招标公告的，或者违反本条例第二十条规定，在招标公告中以不合理的条件限制或者排斥潜在投标人的，由有关行政监督部门责令限期改正，可以处一万元以上五万元以下罚款。
-/

/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 999999, amount49 1 1000000, amount49 1 5000000, amount49 1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市招标投标条例»
