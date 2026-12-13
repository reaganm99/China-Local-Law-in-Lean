import Std

/- 《梅州市海绵城市建设管理条例》
梅州市人民代表大会常务委员会 · 索引公布日 2023-10-17，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市海绵城市建设管理条例»

/- 原文
第十一条　自然资源主管部门供应城市建设用地时，将纳入国土空间详细规划的海绵城市建设主要指标纳入规划条件。
-/

/- 城市建设用地供应的规划条件。自然资源主管部门供应城市建设用地时，已经纳入国土空间详细规划的海绵城市建设主要指标必须进入规划条件。 -/
def spongeIndicatorCondition (supplyingUrbanLand inDetailedPlan inPlanningConditions : Bool) : Bool :=
  !(supplyingUrbanLand && inDetailedPlan) || inPlanningConditions

theorem plannedIndicatorCannotBeOmitted :
    spongeIndicatorCondition true true false = false := by decide

example : spongeIndicatorCondition true true true = true := by decide
example : spongeIndicatorCondition true false false = true := by decide

/- 原文
第二十条　海绵城市设施运营维护主体建立管理制度和操作规程，可以利用数字化信息技术、监测手段，对设施进行管理维护。
-/

/- 运营维护主体的制度和规程。运营维护主体应建立管理制度和操作规程。数字化管理手段属于可选项。 -/
def spongeMaintenanceArrangements
    (managementSystem operatingProcedures : Bool) : Bool :=
  managementSystem && operatingProcedures

theorem digitalToolsDoNotSupplyMissingProcedures (managementSystem : Bool) :
    spongeMaintenanceArrangements managementSystem false = false := by
  simp [spongeMaintenanceArrangements]

example : spongeMaintenanceArrangements true true = true := by decide
example : spongeMaintenanceArrangements false true = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市海绵城市建设管理条例»
