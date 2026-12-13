import Std

/- 《永州市候鸟保护若干规定》
永州市人民代表大会常务委员会 · 索引公布日 2024-12-21，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3
-/

namespace LocalLaw.«湖南省».«永州市».«永州市候鸟保护若干规定»

/- 原文
第五条　市、县（市、区）人民政府林业行政主管部门应当做好候鸟疫源疫病监测防控工作，发现候鸟染疫或者疑似染疫的，应当及时处置并按程序报告。
市、县（市、区）人民政府林业行政主管部门应当建立收容救护制度，明确收容救护责任，依法组织开展候鸟收容救护工作。
-/

/- 建立收容救护制度及明确责任。市、县级政府林业行政主管部门应设立收容救护制度，并明确职责。 -/
def rescueGovernanceRequirements (systemEstablished responsibilitiesAssigned : Bool) :
    Bool :=
  systemEstablished && responsibilitiesAssigned

theorem rescueSystemRequiresAssignedResponsibilities :
    rescueGovernanceRequirements true false = false := rfl

example : rescueGovernanceRequirements true true = true := rfl
example : rescueGovernanceRequirements false true = false := rfl

end LocalLaw.«湖南省».«永州市».«永州市候鸟保护若干规定»
