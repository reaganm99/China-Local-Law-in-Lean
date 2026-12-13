import Std

/- 《贵阳市市政设施管理办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市市政设施管理办法»

/- 原文
第四条　本市市政设施实行管养并重，协调发展，有偿使用，统一管理与分级负责相结合的原则。
-/

/- 市政设施管理的责任配置原则。市政设施管理结合统一管理与分级负责 -/
def satisfiesResponsibilityPrinciple (unifiedManagement tieredResponsibility : Bool) : Bool :=
  unifiedManagement && tieredResponsibility

theorem governance_requires_tiered_responsibility (unified : Bool) :
    satisfiesResponsibilityPrinciple unified false = false := by
  simp [satisfiesResponsibilityPrinciple]

example : satisfiesResponsibilityPrinciple true true = true := rfl
example : satisfiesResponsibilityPrinciple false true = false := rfl

/- 原文
第二十一条　纳入城市新建和维修计划的市政工程的占、掘道，按照本办法规定办理手续，在批准占、掘期内免交占、掘费，超过期限按照规定缴费。市政设施管理部门维修道路，需要占、掘道路，除日常维修养护道路作业外，应当与公安交通管理部门协商，共同采取维护交通的措施后，再行施工。
-/

/- 计划内市政工程占掘道的缴费。纳入新建或者维修计划的市政工程，在获准占掘期限内免交占掘费，逾期依规定缴费 -/
inductive RoadOccupationFee where
  | exempt
  | payableUnderRules
  deriving DecidableEq

def plannedWorkFeeRule (inMunicipalPlan approvedPeriodExpired : Bool) : Option RoadOccupationFee :=
  if inMunicipalPlan then
    some (if approvedPeriodExpired then .payableUnderRules else .exempt)
  else
    none

theorem planned_work_overrun_requires_payment :
    plannedWorkFeeRule true true = some .payableUnderRules := rfl

example : plannedWorkFeeRule true false = some .exempt := rfl
example : plannedWorkFeeRule false true = none := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市市政设施管理办法»


/- 《贵阳市市政设施管理办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市市政设施管理办法».Extra30

/- 原文
第三十条　有毒、有害、含有易燃易爆物质的污水，应当经过净化处理，达到排放标准，方可排入城市下水道。
-/

/- 行政排放条件。相关污水净化达排放标准后才可入城市下水道。 -/
def sewageDischargeGate30 (toxic harmful containsFlammableExplosive treated meetsDischargeStandard : Bool) : Bool := (toxic || harmful || containsFlammableExplosive) && treated && meetsDischargeStandard
theorem sewageDischargeGate30Positive : sewageDischargeGate30 false false true true true = true := rfl
example : sewageDischargeGate30 false false true true true = true := rfl
example : sewageDischargeGate30 false false true true false = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市市政设施管理办法».Extra30
