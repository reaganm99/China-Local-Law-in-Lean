import Std

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
泉州市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
-/

namespace LocalLaw.«福建省».«泉州市».«“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例»

/- 原文
第三十五条　违反本条例规定，破坏泉州世界遗产的，市、遗产点所在县（市、区）文物等有关主管部门给予行政处罚后，应当依法向社会公开行政处罚信息。
-/

/- 破坏泉州世界遗产后的行政处罚信息公开。违反条例破坏遗产，且市或遗产点所在地县级有关主管部门已经给予行政处罚的，依法向社会公开处罚信息。 -/
def mustDisclosePenalty (violation heritageDamage competentAuthorityImposedPenalty : Bool) : Bool :=
  violation && heritageDamage && competentAuthorityImposedPenalty

theorem disclosureRequiresPriorAdministrativePenalty (violation heritageDamage : Bool) :
    mustDisclosePenalty violation heritageDamage false = false := by
  simp [mustDisclosePenalty]

example : mustDisclosePenalty true true true = true := by decide
example : mustDisclosePenalty true false true = false := by decide

/- 原文
第三十七条　对违反本条例规定，破坏泉州世界遗产的行为，法律规定的机关和有关组织可以依法提起公益诉讼。
-/

/- 破坏泉州世界遗产的公益诉讼。对于违反条例并破坏泉州世界遗产的行为，法律规定的机关或有关组织可以依法提起公益诉讼。 -/
def mayBringAction (violation heritageDamage authorizedAgency authorizedOrganization : Bool) : Bool :=
  violation && heritageDamage && (authorizedAgency || authorizedOrganization)

theorem authorizedOrganizationMayBringPublicInterestAction (authorizedAgency : Bool) :
    mayBringAction true true authorizedAgency true = true := by
  simp [mayBringAction]

example : mayBringAction true true true false = true := by decide
example : mayBringAction true true false false = false := by decide

end LocalLaw.«福建省».«泉州市».«“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例»
