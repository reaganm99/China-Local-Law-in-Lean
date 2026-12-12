import Std

/- 《江苏省残疾人保障条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
-/

namespace LocalLaw.«江苏省».«本级».«江苏省残疾人保障条例»

/- 原文
第二十六条　财政、教育等部门和残疾人联合会应当加大特殊教育学校经费投入，确保特殊教育学校正常运转。义务教育阶段特殊教育学生人均公用经费应当按照当地普通学校学生人均公用经费的八倍以上安排，且不低于国家和省规定的定额标准。学前教育和高中教育阶段参照执行。
-/

/- 义务教育阶段特殊教育学生人均公用经费。经费达到本地普通学校基准的八倍，同时达到国家与省的定额标准。 -/
def specialEducationFunding (ordinary national provincial allocated : Nat) : Prop :=
  8 * ordinary ≤ allocated ∧ national ≤ allocated ∧ provincial ≤ allocated

theorem specialEducationFunding_of_standards_le_multiplier
    (ordinary national provincial allocated : Nat)
    (hn : national ≤ 8 * ordinary) (hp : provincial ≤ 8 * ordinary)
    (ha : 8 * ordinary ≤ allocated) :
    specialEducationFunding ordinary national provincial allocated :=
  ⟨ha, Nat.le_trans hn ha, Nat.le_trans hp ha⟩

example : specialEducationFunding 100 750 800 800 := by
  unfold specialEducationFunding
  decide

example : ¬ specialEducationFunding 100 750 810 800 := by
  unfold specialEducationFunding
  decide

/- 原文
第四十一条　残疾人凭残疾人证免费进入政府投资主办的公园、动物园、植物园、博物馆、纪念馆、图书馆、美术馆、展览馆、文化活动中心和体育活动中心等旅游景区、公共活动场所。盲人、重度残疾人等需要陪护的，陪护人员可以免费进入上述场所。
鼓励非政府投资主办的上述场所为残疾人进入减免费用。
-/

/- 政府投资主办的所列场所免费入场。在所列政府投资主办场所，持残疾人证的残疾人免费入场；其需要陪护时，陪护人员可以免费入场。本模型限于持证入场情形。 -/
def freeHolderAdmission (coveredPublicVenue holdsDisabilityCard : Bool) : Bool :=
  coveredPublicVenue && holdsDisabilityCard

def freeCompanionAdmission (coveredPublicVenue holdsDisabilityCard needsCompanion : Bool) : Bool :=
  freeHolderAdmission coveredPublicVenue holdsDisabilityCard && needsCompanion

theorem freeCompanionAdmission_implies_holderAdmission
    (venue card needsCompanion : Bool)
    (h : freeCompanionAdmission venue card needsCompanion = true) :
    freeHolderAdmission venue card = true :=
  (Bool.and_eq_true_iff.mp h).1

example : freeCompanionAdmission true true true = true := by decide
example : freeCompanionAdmission true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省残疾人保障条例»
