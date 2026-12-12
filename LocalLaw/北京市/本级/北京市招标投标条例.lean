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

/- 原文 · 第三十五条
第三十五条　依法必须进行招标的项目，招标人应当自确定中标人之日起十五日内，向有关行政监督部门提交招标投标情况的书面报告。
提交书面报告时，应当同时附送下列文件或者文件的复制件：
（一）招标文件；
（二）招标公告及发布媒介或者投标邀请书；
（三）实行资格预审的，资格预审文件和资格预审结果；
（四）评标委员会成员和评标报告；
（五）中标结果及中标人的投标文件。
-/

/-- 1 号「自确定中标人之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft35 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue35 (elapsed : Nat) :
    ((∃ r : Int, daysLeft35 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft35] <;> omega

example : (daysLeft35 1 false 14, daysLeft35 1 false 15, daysLeft35 1 false 16, daysLeft35 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第四十四条
第四十四条　任何单位和个人认为招标投标活动违反《招标投标法》和本条例规定的，可以向有关行政监督部门举报。有关行政监督部门应当及时调查处理，将处理情况告知举报人，并为举报人保密。
投标人和其他利害关系人认为招标投标活动违反《招标投标法》和本条例规定的，有权向有关行政监督部门投诉。行政监督部门应当自收到投诉之日起三个工作日内决定是否受理投诉，并自受理投诉之日起三十个工作日内作出书面处理决定；需要检验、检测、鉴定、专家评审的，所需时间不计算在内。投诉人对有关行政监督部门逾期未作出受理决定或者对投诉处理决定不服的，可以依法申请行政复议或者提起行政诉讼。
-/

/-- 1 号「自收到投诉之日起三个工作日内」、2 号「自受理投诉之日起三十个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft44 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (3 - (elapsed : Int))
  | 2, true => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue44 (elapsed : Nat) :
    ((∃ r : Int, daysLeft44 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) ∧
    ((∃ r : Int, daysLeft44 2 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft44] <;> omega

example : (daysLeft44 1 true 2, daysLeft44 1 true 3, daysLeft44 1 true 4, daysLeft44 1 false 3) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft44 2 true 29, daysLeft44 2 true 30, daysLeft44 2 true 31, daysLeft44 2 false 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市招标投标条例»
