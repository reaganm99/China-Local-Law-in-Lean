import Std

/- 《黔南布依族苗族自治州樟江流域保护条例》
黔南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州樟江流域保护条例»

/- 原文
第十条　樟江流域内禁止发展下列产业：
（一）不符合国家产业政策的；
（二）不符合环境保护要求的；
（三）不符合樟江流域保护综合规划的。
-/

/- 樟江流域内产业发展。三项符合性中任一欠缺即触发禁止 -/
def industryProhibited (inBasin policy environment plan : Bool) : Bool :=
  inBasin && !(policy && environment && plan)

theorem industryProhibitedDespitePolicyCompliance (environment plan : Bool)
    (failure : environment = false ∨ plan = false) :
    industryProhibited true true environment plan = true := by
  cases failure with
  | inl h => simp [industryProhibited, h]
  | inr h => simp [industryProhibited, h]

example : industryProhibited true true false true = true := by decide
example : industryProhibited true true true true = false := by decide

/- 原文
第二十条　樟江流域保护综合规划划定的河道管理范围内不得新建、改建、扩建建筑物，但是符合樟江流域保护综合规划要求的公共基础设施、旅游配套设施以及原有民居在原址上依法依规拆建的除外。
-/

/- 综合规划划定的河道管理范围内建筑物建设。新建、改建、扩建受禁止，符合规划的公共基础设施和旅游配套设施、原有民居在原址依法依规拆建除外 -/
inductive RiverConstructionKind where
  | infrastructure | tourismFacility | existingDwelling | other

def riverConstructionException (kind : RiverConstructionKind)
    (planCompliant originalSite lawfulDemolitionAndRebuild : Bool) : Bool :=
  match kind with
  | .infrastructure | .tourismFacility => planCompliant
  | .existingDwelling => originalSite && lawfulDemolitionAndRebuild
  | .other => false

def riverConstructionProhibited (inManagedArea newAlteredOrExpanded : Bool)
    (kind : RiverConstructionKind) (planCompliant originalSite lawfulDemolitionAndRebuild : Bool) : Bool :=
  inManagedArea && newAlteredOrExpanded &&
    !(riverConstructionException kind planCompliant originalSite lawfulDemolitionAndRebuild)

theorem offsiteDwellingRebuildProhibited (planCompliant lawfulDemolitionAndRebuild : Bool) :
    riverConstructionProhibited true true .existingDwelling planCompliant false lawfulDemolitionAndRebuild = true := by
  rfl

example : riverConstructionProhibited true true .tourismFacility false false false = true := by decide
example : riverConstructionProhibited true true .infrastructure true false false = false := by decide

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州樟江流域保护条例»


/- 《黔南布依族苗族自治州樟江流域保护条例》
黔南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州樟江流域保护条例».Extra28

/- 原文
第二十八条　樟江流域内县级人民政府农业农村主管部门应当推广标准化水产养殖技术，预防、控制和减少水产养殖造成的水体污染。
-/

/- 行政责任。樟江流域县级农业农村部门负责推广标准化养殖，预防、控制、减少养殖水污染。 -/
def aquacultureWaterDuty28 (countyAgricultureDepartment zhangjiangBasin aquaculturePollution standardizedPromotion : Bool) : Bool := countyAgricultureDepartment && zhangjiangBasin && aquaculturePollution && standardizedPromotion
theorem aquacultureWaterDuty28Positive : aquacultureWaterDuty28 true true true true = true := rfl
example : aquacultureWaterDuty28 true true true true = true := rfl
example : aquacultureWaterDuty28 true false true true = false := rfl

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州樟江流域保护条例».Extra28
