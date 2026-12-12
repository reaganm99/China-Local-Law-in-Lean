import Std

/- 《新疆维吾尔自治区志愿服务条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d71edddb02e2d，2009年3月27日通过的归档文本，机关简称按题头和会议说明核对
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区志愿服务条例»

/- 原文
第十条　志愿者组织安排志愿者从事志愿服务，有下列情形之一的，志愿者组织与志愿者、志愿者组织与志愿服务对象之间应当签订书面协议：
（一）对人身安全、身心健康有较高风险的；
（二）连续三个月以上专职服务的；
（三）为大型社会活动提供志愿服务的；
（四）组织志愿者在本行政区域以外开展志愿服务活动的；
（五）涉及外籍人员的；
（六）任何一方要求签订书面协议的。
-/

/- 书面协议触发条件。对组织安排的服务逐项判断六个触发条件，专职服务按连续月数计算。 -/
def writtenAgreementsRequired (organized highRisk fullTime majorEvent outsideRegion
    foreignPersonnel anyPartyRequests : Bool) (continuousMonths : Nat) : Bool :=
  organized && (highRisk || (fullTime && decide (3 ≤ continuousMonths)) ||
    majorEvent || outsideRegion || foreignPersonnel || anyPartyRequests)

theorem threeMonthsFullTimeTriggersAgreement (risk event outside foreign requests : Bool)
    (months : Nat) (duration : 3 ≤ months) :
    writtenAgreementsRequired true risk true event outside foreign requests months = true := by
  simp [writtenAgreementsRequired, duration]

example : writtenAgreementsRequired true false false false false false true 0 = true := by decide
example : writtenAgreementsRequired true false true false false false false 2 = false := by decide

/- 原文
第十三条　未满18周岁的志愿者应当征得监护人的同意后，参加与其年龄、身心状况相适应的志愿服务。
-/

/- 未成年志愿者的参与条件。未满十八周岁时同时核验监护人同意和年龄、身心状况的适配性。 -/
def meetsMinorParticipationConditions (age : Nat) (guardianConsent ageSuitable
    physicalMentalSuitable : Bool) : Bool :=
  decide (18 ≤ age) || (guardianConsent && ageSuitable && physicalMentalSuitable)

theorem minorParticipationRequiresAllConditions (age : Nat) (minor : age < 18)
    (consent ageSuitable healthSuitable : Bool)
    (meets : meetsMinorParticipationConditions age consent ageSuitable healthSuitable = true) :
    consent = true ∧ ageSuitable = true ∧ healthSuitable = true := by
  have underAge : ¬ 18 ≤ age := Nat.not_le_of_gt minor
  simp [meetsMinorParticipationConditions, underAge] at meets
  exact ⟨meets.1.1, meets.1.2, meets.2⟩

example : meetsMinorParticipationConditions 17 true true true = true := by decide
example : meetsMinorParticipationConditions 17 true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区志愿服务条例»
