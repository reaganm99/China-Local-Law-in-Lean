import Std

/- 《楚雄彝族自治州元谋土林保护管理条例》
楚雄彝族自治州人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
-/

namespace LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州元谋土林保护管理条例»

/- 原文
第二十一条　元谋土林经营单位应当收集整理元谋土林的影像资料和相关数据，并向土林管理机构书面报告。
元谋土林经营单位、元谋土林所在地的村民委员会、村民小组，应当自发现元谋土林遭受破坏、毁损的24小时内向土林管理机构报告。土林管理机构接到报告后，应当及时到达现场进行处置。
-/

/- 发现元谋土林遭受破坏、毁损后的报告。经营单位和所在地村民委员会、村民小组应于发现后24小时内向土林管理机构报告。 -/
inductive DamageReporter where
  | operator
  | localVillageCommittee
  | localVillagerGroup
  | other

def damageReportDuty (reporter : DamageReporter) (discoveredDamage : Bool) : Bool :=
  match reporter with
  | .operator | .localVillageCommittee | .localVillagerGroup => discoveredDamage
  | .other => false

def followsDamageReportRule (reporter : DamageReporter) (discoveredDamage reportedToAgency :
    Bool) (elapsedHours : Nat) : Bool :=
  !damageReportDuty reporter discoveredDamage ||
    (reportedToAgency && decide (elapsedHours ≤ 24))

theorem report_at_twenty_four_hours (reporter : DamageReporter) :
    followsDamageReportRule reporter true true 24 = true := by
  cases reporter <;> decide

example : followsDamageReportRule .localVillageCommittee true true 23 = true := by decide
example : followsDamageReportRule .operator true true 25 = false := by decide
example : followsDamageReportRule .localVillagerGroup true false 10 = false := by decide

/- 原文
第二十五条　在元谋土林保护范围内新建、改建、扩建建筑物、构筑物、设施，建设道路、通信、电网、水网等基础设施应当符合元谋土林保护总体规划和开发利用规划。
元谋土林保护范围内建筑物、构筑物及其他设施的形式、布局、高度、体量、造型和色彩等，应当与周围景观和环境相协调。
-/

/- 保护范围内建设的规划和景观要求。新建、改建、扩建及条文所列基础设施建设须符合两类规划；保护范围内设施还须与周围景观及环境协调。 -/
def followsTulinConstructionRule (inProtectedArea coveredConstruction facility
    followsProtectionPlan followsDevelopmentPlan fitsSurroundings : Bool) : Bool :=
  (!inProtectedArea || !coveredConstruction ||
    (followsProtectionPlan && followsDevelopmentPlan)) &&
  (!inProtectedArea || !facility || fitsSurroundings)

theorem covered_construction_requires_protection_plan (facility fitsSurroundings : Bool) :
    followsTulinConstructionRule true true facility false true fitsSurroundings = false := by
  rfl

example : followsTulinConstructionRule true true true true true true = true := by decide
example : followsTulinConstructionRule true true true true false true = false := by decide
example : followsTulinConstructionRule true false true true true false = false := by decide

end LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州元谋土林保护管理条例»
