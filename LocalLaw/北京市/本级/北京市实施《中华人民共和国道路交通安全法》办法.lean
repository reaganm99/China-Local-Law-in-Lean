import Std

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
国家库镜像公布日 2018-09-28，施行日 2018-09-28
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国道路交通安全法》办法»

/- 原文 · 第一百零八条
第一百零八条　违反本办法第七十六条规定，未履行道路交通安全防范责任制度的，公安机关交通管理部门可以约谈负责人，责令限期改正；逾期不改正的，禁止其机动车上道路行驶，可并处1万元以上5万元以下罚款。
-/

/-- 1 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount108 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset108 (fen : Nat) :
    (amount108 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount108, decide_eq_true_eq] <;> omega

example : (amount108 1 999999, amount108 1 1000000, amount108 1 5000000, amount108 1 5000001) =
    (false, true, true, false) := by decide

/- 原文 · 第十一条
第十一条　公安机关交通管理部门应当自受理机动车登记申请之日起5个工作日内完成审查工作，对符合规定条件的，应当发放机动车登记证书、号牌和行驶证；对不符合规定条件的，应当向申请人说明不予登记的理由。
摩托车和道路专项作业车辆登记，应当符合本市的交通发展规划，在限定的区域内实行总量控制。
-/

/-- 1 号「自受理机动车登记申请之日起5个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft11 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue11 (elapsed : Nat) :
    ((∃ r : Int, daysLeft11 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  all_goals simp [daysLeft11] <;> omega

example : (daysLeft11 1 true 4, daysLeft11 1 true 5, daysLeft11 1 true 6, daysLeft11 1 false 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国道路交通安全法》办法»


/- 《北京市实施《中华人民共和国道路交通安全法》办法》
北京市人民代表大会常务委员会 · 索引公布日 2018-09-28，施行日 2018-09-28
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国道路交通安全法》办法».Extra21

/- 原文
第二十一条　残疾人机动轮椅车只可过户给符合规定条件的残疾人。
-/

/- 残疾人机动轮椅车过户限制。过户对象须是符合规定条件的残疾人 -/
def motorizedWheelchairTransferEligibility (motorizedDisabilityWheelchair transfereeHasDisability transfereeMeetsLegalConditions : Bool) : Bool :=
  motorizedDisabilityWheelchair && transfereeHasDisability && transfereeMeetsLegalConditions

theorem motorizedWheelchairTransferEligibilityBoundary :
    motorizedWheelchairTransferEligibility true true true = true ∧ motorizedWheelchairTransferEligibility true true false = false := by decide

example : motorizedWheelchairTransferEligibility true true true = true := by decide
example : motorizedWheelchairTransferEligibility true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国道路交通安全法》办法».Extra21
