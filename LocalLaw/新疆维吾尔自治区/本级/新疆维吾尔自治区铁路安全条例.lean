import Std

/- 《新疆维吾尔自治区铁路安全条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区铁路安全条例»

/- 原文
第十三条　各级铁路护路联防工作主管部门应当明确铁路护路联防经费使用范围，强化经费监督管理，提升铁路护路联防工作保障水平。
-/

/- 经费管理。主管部门应明确经费使用范围并强化经费监督管理。 -/
def fundingAdministration (scopeDefined oversightStrengthened : Bool) : Bool :=
  scopeDefined && oversightStrengthened

theorem oversightWithoutScopeInsufficient :
    fundingAdministration false true = false := rfl

example : fundingAdministration true true = true := rfl
example : fundingAdministration true false = false := rfl

/- 原文
第二十四条　铁路车站规划建设应当强化与公路、机场以及城市交通的联运协同，依法落实母婴保健、无障碍环境建设、适老化改造等规定，为老幼病残孕旅客以及其他旅客安全便捷出行创造条件。
-/

/- 铁路车站规划建设的联运与无障碍要求。仅提取与公路、机场及城市交通联运协同、无障碍环境建设与适老化改造要求。 -/
def stationPlanningRequirements
    (road airport urbanTransit accessibility ageFriendly : Bool) : Bool :=
  road && airport && urbanTransit && accessibility && ageFriendly

theorem missingAirportIntegration (road urbanTransit accessibility ageFriendly : Bool) :
    stationPlanningRequirements road false urbanTransit accessibility ageFriendly = false := by
  simp [stationPlanningRequirements]

example : stationPlanningRequirements true true true true true = true := rfl
example : stationPlanningRequirements true true true false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区铁路安全条例»
