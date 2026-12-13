import Std

/- 《本溪市电力设施保护条例》
本溪市人民代表大会常务委员会 · 索引公布日 2020-10-15，施行日 2020-10-15
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市电力设施保护条例»

/- 原文
第十条　电力设施产权人或者管理人应当履行下列职责，并接受相关部门和社会监督：
（一）建立健全安全管理制度和内部治安保卫制度；
（二）实施技术防范、设备防范、人员防范等保护措施；
（三）定期对电力设施进行维护、检修和更新；
（四）对危害电力设施安全的行为予以制止，并向有关部门报告。
-/

/- 电力设施产权人或者管理人的行政职责。抽取接受相关部门和社会监督、定期维护检修更新和向有关部门报告的职责。报告触发条件是出现危害设施安全的行为。 -/
def facilityAdministrativeDuties
    (acceptsDepartmentOversight acceptsPublicOversight periodicallyMaintains periodicallyInspects
      periodicallyUpdates harmfulConductOccurs reported : Bool) : Bool :=
  acceptsDepartmentOversight && acceptsPublicOversight && periodicallyMaintains &&
    periodicallyInspects && periodicallyUpdates && (!harmfulConductOccurs || reported)

theorem reportRequiredWhenHarmfulConductOccurs (department publicOversight maintenance inspection updates : Bool) :
    facilityAdministrativeDuties department publicOversight maintenance inspection updates true false = false := by
  simp [facilityAdministrativeDuties]

example : facilityAdministrativeDuties true true true true true false false = true := by decide
example : facilityAdministrativeDuties true false true true true true true = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市电力设施保护条例»
