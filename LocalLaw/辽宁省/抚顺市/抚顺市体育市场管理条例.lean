import Std

/- 《抚顺市体育市场管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-09-28
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市体育市场管理条例»

/- 原文
第八条　经营者从事体育经营活动，应当依法领取营业执照并具备与体育经营项目相适应的下列条件：
（一） 有与经营项目相适应的体育活动场所；
（二） 有符合标准的体育器械、设备；
（三） 有符合要求的治安、消防、卫生、环保等安全保障条件和措施；
（四） 有按照规定必须配备的体育专业技术人员；
（五） 法律、法规规定的其他条件。
-/

/- 体育经营活动的营业执照和项目条件。营业执照与各类适用条件均须满足 -/
def SportsOperationConditions (licensed suitableVenue compliantEquipment safeguards
    requiredStaff otherApplicableConditions : Bool) : Prop :=
  licensed = true ∧ suitableVenue = true ∧ compliantEquipment = true ∧ safeguards = true ∧
    requiredStaff = true ∧ otherApplicableConditions = true

theorem sports_operation_requires_license {venue equipment safety staff other : Bool} :
    ¬ SportsOperationConditions false venue equipment safety staff other := by
  simp [SportsOperationConditions]

example : SportsOperationConditions true true true true true true := by
  simp [SportsOperationConditions]

example : ¬ SportsOperationConditions true true true true false true := by
  simp [SportsOperationConditions]

end LocalLaw.«辽宁省».«抚顺市».«抚顺市体育市场管理条例»
