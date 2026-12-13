import Std

/- 《福州市烟花爆竹销售和燃放管理办法》
福州市人民代表大会常务委员会 · 索引公布日 2019-10-12，施行日 2019-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
-/

namespace LocalLaw.«福建省».«福州市».«福州市烟花爆竹销售和燃放管理办法»

/- 原文
第三条　本市烟花爆竹的销售和燃放实行严格管理、综合治理的原则，遵守安全环保、文明节俭的要求。
-/

/- 行政管理原则。管理采取严格管理与综合治理，并遵循安全环保、文明节俭要求。 -/
def principlesSatisfied (strict coordinated safeEnvironmental civilFrugal : Bool) : Bool :=
  strict && coordinated && safeEnvironmental && civilFrugal

theorem strict_management_also_requires_coordinated_governance
    (safeEnvironmental civilFrugal : Bool) :
    principlesSatisfied true false safeEnvironmental civilFrugal = false := by
  cases safeEnvironmental <;> cases civilFrugal <;> decide

example : principlesSatisfied true true true true = true := by decide
example : principlesSatisfied true true false true = false := by decide

/- 原文
第七条　本市限制燃放烟花爆竹的区域为鼓楼区、台江区、仓山区、晋安区（不含宦溪镇、寿山乡、日溪乡）、马尾区（不含亭江镇、琅岐镇）。
除上述区域外的其他县（市、区）人民政府可以另行规定本辖区范围内限制燃放烟花爆竹的地点、时间等有关事项。
-/

/- 其他县级政府另行规定的属地范围。法定列举区域以外的其他县、市、区人民政府，可在本辖区内另行规定相关事项。 -/
def maySetSupplementalRule
    (otherCountyGovernment outsideStatutoryArea inOwnJurisdiction : Bool) : Bool :=
  otherCountyGovernment && outsideStatutoryArea && inOwnJurisdiction

theorem supplemental_rule_requires_local_jurisdiction :
    maySetSupplementalRule true true false = false := by decide

example : maySetSupplementalRule true true true = true := by decide
example : maySetSupplementalRule true false true = false := by decide

/- 原文
第九条　禁止在下列地点燃放烟花爆竹：
（一）文物保护单位；
（二）三坊七巷、朱紫坊、上下杭、烟台山、鼓岭等历史文化街区、历史文化风貌区和历史建筑群保护范围内；
（三）建（构）筑物内，车站、码头、机场等交通枢纽，轨道交通设施以及铁路线路安全保护区内；
（四）加油站、加气站等易燃易爆危险物品生产、经营、储存场所及其周边一百米范围内；
（五）城市主次干道及高架桥、立交桥、人行天桥、隧道及地下通道；
（六）医疗机构、幼儿园、学校、敬（养）老院、图书馆、档案馆、博物馆；
（七）输变电设施安全保护区内；
（八）风景名胜区和林地、公共绿地、苗圃等重点防火区；
（九）市、县（市、区）人民政府确定并公布的其他禁止燃放烟花爆竹的地点。
前款规定的禁止燃放地点，其所有权人或者管理人应当在出入口或者显著位置设置禁止燃放标志，明确具体范围并负责管护。
-/

/- 所有权人或者管理人的标识和管护义务。所有权人或者管理人应在出入口或显著位置设标志，明确范围并负责管护。 -/
def siteManagementCompliant (atEntrance prominent scopeDefined maintained : Bool) : Bool :=
  (atEntrance || prominent) && scopeDefined && maintained

theorem prominent_sign_also_requires_defined_scope :
    siteManagementCompliant false true false true = false := by decide

example : siteManagementCompliant false true true true = true := by decide
example : siteManagementCompliant true false true false = false := by decide

/- 原文
第十条　从事烟花爆竹经营的单位和个人，应当取得应急管理部门核发的烟花爆竹经营许可证件，依照经营许可证件核定的有效期、品种和规格经营。
市人民政府应当按照安全、环保的原则，确定本市限制燃放区域内允许销售、燃放的烟花爆竹品种、规格，并于每年春节三十日前向社会公布。
-/

/- 经营许可和市政府年度公告。经营者应取得应急管理部门核发的许可证，在核定期限和范围内经营。市政府应在春节前三十日达到公告期限要求。 -/
def operatorCompliant (emergencyDepartmentPermit withinTerm withinScope : Bool) : Bool :=
  emergencyDepartmentPermit && withinTerm && withinScope

def noticeTimely (daysBeforeFestival : Nat) : Bool :=
  decide (30 ≤ daysBeforeFestival)

theorem permit_and_notice_deadline_are_required :
    operatorCompliant false true true = false ∧ noticeTimely 29 = false := by decide

example : operatorCompliant true true true = true := by decide
example : operatorCompliant true false true = false := by decide
example : noticeTimely 30 = true := by decide
example : noticeTimely 29 = false := by decide

/- 原文
第十一条　烟花爆竹批发场所、零售经营点的设置应当遵循严格控制、合理布局的原则。
禁止在城市市区布设烟花爆竹批发场所。
限制燃放区域每个街道（镇）辖区范围内烟花爆竹零售经营点的布设数量不得超过一个。
-/

/- 批发场所和零售经营点的布设限制。城市市区不得设置批发场所，限制区域内每个街道或镇最多布设一个零售经营点。 -/
def layoutCompliant
    (hasUrbanWholesaleSite inRestrictedArea : Bool) (localRetailSites : Nat) : Bool :=
  !hasUrbanWholesaleSite && (!inRestrictedArea || decide (localRetailSites ≤ 1))

theorem two_retail_sites_exceed_local_limit :
    layoutCompliant false true 2 = false := by decide

example : layoutCompliant false true 1 = true := by decide
example : layoutCompliant true false 0 = false := by decide

end LocalLaw.«福建省».«福州市».«福州市烟花爆竹销售和燃放管理办法»
