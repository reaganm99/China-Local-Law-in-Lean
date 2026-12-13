import Std

/- 《南阳市白河水系水环境保护条例》
南阳市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市白河水系水环境保护条例»

/- 原文
第三条　本条例中的县（市）、区、乡（镇）人民政府和街道办事处是指白河水系水环境保护工作涉及的政府和相关机构。
-/

/- 机构定义范围。本条例所称政府及街道办事处限于白河水系水环境保护涉及的机构。 -/
def coveredLocalAuthority (listedGovernment streetOffice involvedInProtection : Bool) : Bool :=
  (listedGovernment || streetOffice) && involvedInProtection

theorem coveredLocalAuthorityCases : coveredLocalAuthority false true true = true ∧ coveredLocalAuthority false true false = false := by decide

example : coveredLocalAuthority false true true = true := by decide
example : coveredLocalAuthority false true false = false := by decide

/- 原文
第十条　白河水系干流按照水体功能划分为饮用水水源保护区、城市用水区、排污控制区、过渡区、保留区和缓冲区。
-/

/- 干流水功能区类型。干流水功能区包括饮用水水源保护区、城市用水区、排污控制区、过渡区、保留区和缓冲区。 -/
def coversMainStemWaterZones (drinkingWater urbanWater dischargeControl transition reserve buffer : Bool) : Bool :=
  drinkingWater && urbanWater && dischargeControl && transition && reserve && buffer

theorem coversMainStemWaterZonesCases : coversMainStemWaterZones true true true true true true = true ∧ coversMainStemWaterZones true true true true true false = false := by decide

example : coversMainStemWaterZones true true true true true true = true := by decide
example : coversMainStemWaterZones true true true true true false = false := by decide

/- 原文
第十七条　在干流、主要支流两岸和水库、湖泊兴利水位线外各二千米范围内，应当按照规定使用肥料、农药等农业投入品。
-/

/- 农业投入品规定适用的距离边界。在条文所列岸线或水库、湖泊兴利水位线外二千米范围内，应按规定使用农业投入品。 -/
def inAgriculturalInputRange (coveredReferenceLine : Bool) (metersOutside : Nat) : Bool :=
  coveredReferenceLine && decide (metersOutside ≤ 2000)

theorem agriculturalInputBoundary :
    inAgriculturalInputRange true 2000 = true ∧
    inAgriculturalInputRange true 2001 = false := by decide

example : inAgriculturalInputRange true 2000 = true := by decide
example : inAgriculturalInputRange true 2001 = false := by decide

/- 原文
第二十四条　县级以上人民政府农业农村主管部门负责水生生物资源的保护，管理水生生物的引进和放生活动；负责制订并实施水产养殖计划，确定水产养殖容量和种类，推行健康清洁的水产养殖。
-/

/- 水产养殖计划的主管机关职责。县级以上农业农村主管部门负责制订并实施水产养殖计划。 -/
def coversAquaculturePlanning (countyLevelOrAbove agricultureAuthority draftsPlan implementsPlan : Bool) : Bool :=
  countyLevelOrAbove && agricultureAuthority && draftsPlan && implementsPlan

theorem coversAquaculturePlanningCases : coversAquaculturePlanning true true true true = true ∧ coversAquaculturePlanning true true true false = false := by decide

example : coversAquaculturePlanning true true true true = true := by decide
example : coversAquaculturePlanning true true true false = false := by decide

/- 原文
第二十五条　县级以上人民政府林业、城市管理等主管部门负责饮用水水源保护区的水源涵养林、护岸林及植被保护和城市截污管网的监督管理，加强水源涵养林、护岸林、湿地建设，保障饮用水水源安全；负责白河水系干流其他水功能区、主要支流、水库、湖泊沿岸林木、植被种植的统一规划、组织实施和监督管理工作，保障沿线生态环境安全。
-/

/- 沿岸植被管理职责。县级以上所列主管部门负责对所列沿岸林木植被种植统一规划、组织实施和监督管理。 -/
def coversShorePlantingOversight (unifiedPlanning organizedImplementation supervision : Bool) : Bool :=
  unifiedPlanning && organizedImplementation && supervision

theorem coversShorePlantingOversightCases : coversShorePlantingOversight true true true = true ∧ coversShorePlantingOversight true true false = false := by decide

example : coversShorePlantingOversight true true true = true := by decide
example : coversShorePlantingOversight true true false = false := by decide

/- 原文
第二十六条　县级以上人民政府农业农村、生态环境等主管部门，应当按照各自职责加强农业面源污染防治，推广科学施肥和农药安全使用技术，实施畜禽养殖禁养区和限养区制度，规范和指导畜禽养殖场、养殖小区按照规定收集、存贮、利用和处置畜禽养殖废弃物，规范畜禽养殖抗生素的使用，保护和改善水生态环境。
-/

/- 养殖区域管理制度。县级以上有关主管部门按职责实施畜禽养殖禁养区、限养区制度。 -/
def implementsLivestockZoneRules (exclusionAreas restrictionAreas : Bool) : Bool :=
  exclusionAreas && restrictionAreas

theorem implementsLivestockZoneRulesCases : implementsLivestockZoneRules true true = true ∧ implementsLivestockZoneRules true false = false := by decide

example : implementsLivestockZoneRules true true = true := by decide
example : implementsLivestockZoneRules true false = false := by decide

/- 原文
第四十一条　违反本条例规定，造成水环境损害的，应当依法承担民事赔偿责任；构成违反治安管理行为的，应当依法给予治安管理处罚；构成犯罪的，应当依法追究刑事责任。
-/

/- 水环境损害的赔偿责任。违反条例并造成水环境损害时，应依法承担民事赔偿责任。 -/
def waterDamageCivilLiability (violatesRegulation causedWaterDamage : Bool) : Bool :=
  violatesRegulation && causedWaterDamage

theorem waterDamageCivilLiabilityCases : waterDamageCivilLiability true true = true ∧ waterDamageCivilLiability true false = false := by decide

example : waterDamageCivilLiability true true = true := by decide
example : waterDamageCivilLiability true false = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市白河水系水环境保护条例»
