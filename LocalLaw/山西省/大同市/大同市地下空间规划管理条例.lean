import Std

/- 《大同市地下空间规划管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-04-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
-/

namespace LocalLaw.«山西省».«大同市».«大同市地下空间规划管理条例»

/- 原文
第三条　本条例所称地下空间，是指地表以下的空间，包括结建式地下空间和单建式地下空间。
结建式地下空间是指结合地表建筑一并开发建设的地下空间。
单建式地下空间是指独立开发建设的地下空间。城市道路、交通场站、公共绿地与公共广场等公共用地下方的地下空间，视为单建式地下空间。
-/

/- 单建式地下空间认定。地表以下独立开发建设的地下空间属于单建式，公共用地下方的地下空间视为单建式 -/
def standaloneUnderground (belowSurface independentlyDeveloped beneathPublicLand : Bool) :
    Bool :=
  belowSurface && (independentlyDeveloped || beneathPublicLand)

theorem publicLandUndergroundDeemedStandalone (independentlyDeveloped : Bool) :
    standaloneUnderground true independentlyDeveloped true = true := by
  cases independentlyDeveloped <;> decide

example : standaloneUnderground true true false = true := by decide
example : standaloneUnderground true false false = false := by decide
example : standaloneUnderground false true true = false := by decide

/- 原文
第九条　市人民政府规划和自然资源主管部门会同住房和城乡建设、人民防空、交通运输、城市管理、文物等部门，编制城市地下空间专项规划，报本级人民政府批准后实施。
城市地下空间专项规划的修改按照制定程序执行。
-/

/- 专项规划制定与修改的行政程序。市规划和自然资源主管部门会同有关部门编制，专项规划报本级人民政府批准后实施，修改按照制定程序执行 -/
def adoptionProcedureSatisfied (jointPreparation sameLevelApproval : Bool) : Bool :=
  jointPreparation && sameLevelApproval

def amendmentProcedureSatisfied (jointPreparation sameLevelApproval : Bool) : Bool :=
  jointPreparation && sameLevelApproval

theorem amendmentFollowsAdoptionProcedure (jointPreparation sameLevelApproval : Bool) :
    amendmentProcedureSatisfied jointPreparation sameLevelApproval = true ↔
      jointPreparation = true ∧ sameLevelApproval = true := by
  cases jointPreparation <;> cases sameLevelApproval <;> decide

example : adoptionProcedureSatisfied true true = true := by decide
example : amendmentProcedureSatisfied true true = true := by decide
example : amendmentProcedureSatisfied false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市地下空间规划管理条例»


/- 《大同市地下空间规划管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-04-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
-/

namespace LocalLaw.«山西省».«大同市».«大同市地下空间规划管理条例».Extra20

/- 原文
第二十条　兼顾人民防空要求的单建式地下空间应当修建不低于地下总建筑面积百分之三十的人民防空工程。
-/

/- 单建式地下空间的配建比例。兼顾人民防空要求的单建式地下空间依法安排不低于地下总建筑面积百分之三十的配建面积 -/
def legalAllocationRatioMet (coveredStandAloneProject : Bool) (totalArea allocatedArea : Nat) : Bool :=
  coveredStandAloneProject && decide (0 < totalArea ∧ 30 * totalArea ≤ 100 * allocatedArea)

theorem legalAllocationRatioBoundary :
    legalAllocationRatioMet true 100 30 = true ∧ legalAllocationRatioMet true 100 29 = false := by decide

example : legalAllocationRatioMet true 100 31 = true := by decide
example : legalAllocationRatioMet false 100 30 = false := by decide

end LocalLaw.«山西省».«大同市».«大同市地下空间规划管理条例».Extra20
