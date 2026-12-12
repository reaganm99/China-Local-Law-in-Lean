import Std

/- 《宁夏回族自治区城市绿化管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区城市绿化管理条例»

/- 原文
第六条　城市人民政府应当把城市绿化建设纳入国民经济和社会发展计划，组织自然资源主管部门和城市绿化行政主管部门共同编制城市绿化规划，并将城市绿化规划纳入国土空间规划，制定出分期实施计划，由城市绿化行政主管部门组织实施。
-/

/- 城市绿化规划的编制、纳入及实施。城市绿化建设应纳入国民经济和社会发展计划。城市政府组织自然资源和城市绿化主管部门共同编制规划，将其纳入国土空间规划，制定分期实施计划，并由城市绿化主管部门组织实施。 -/
def greenPlanningDutiesMet
    (inDevelopmentPlan jointlyPrepared inSpatialPlan phasedPlan implementedByGreenAuthority : Bool) : Bool :=
  inDevelopmentPlan && jointlyPrepared && inSpatialPlan && phasedPlan && implementedByGreenAuthority

theorem greenPlanningRequiresSpatialInclusion (d j p i : Bool) :
    greenPlanningDutiesMet d j false p i = false := by
  cases d <;> cases j <;> rfl

example : greenPlanningDutiesMet true true true true true = true := rfl
example : greenPlanningDutiesMet true true false true true = false := rfl

/- 原文
第十二条　城市新建、扩建、改建工程项目和开发住宅小区，需要绿化的，其基本建设投资中应当包括配套的绿化建设投资。
机关、团体、企事业单位，应当根据本单位的绿化需要和有关规定，安排绿化经费。
-/

/- 城市工程项目和住宅小区开发的配套绿化投资。城市新建、扩建、改建工程项目和住宅小区开发需要绿化的，应将配套绿化投资纳入基本建设投资。 -/
inductive ProjectKind where
  | newConstruction | expansion | reconstruction | housingDevelopment | other

def greenInvestmentRequirementMet (kind : ProjectKind)
    (needsGreening includedInCapitalInvestment : Bool) : Bool :=
  match kind with
  | .other => true
  | _ => !needsGreening || includedInCapitalInvestment

theorem coveredProjectNeedsGreenInvestment (kind : ProjectKind) (covered : kind ≠ .other) :
    greenInvestmentRequirementMet kind true false = false := by
  cases kind <;> first | rfl | exact (covered rfl).elim

example : greenInvestmentRequirementMet .housingDevelopment true true = true := rfl
example : greenInvestmentRequirementMet .expansion true false = false := rfl
example : greenInvestmentRequirementMet .reconstruction false false = true := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区城市绿化管理条例»
