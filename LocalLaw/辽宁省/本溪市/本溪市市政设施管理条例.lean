import Std

/- 《本溪市市政设施管理条例》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280319db44c0
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市市政设施管理条例»

/- 原文
第二十三条　新建、扩建、改建的城市道路交付使用后五年内、大修的城市道路三年内不得挖掘，因特殊情况确需开挖的，经市人民政府批准后，到市政设施行政主管部门办理挖掘手续。
-/

/- 城市道路的限期禁挖及特殊开挖手续。新建、扩建或改建道路交付使用后五年内，大修道路三年内受禁挖限制。特殊情况确需开挖时，应先经市人民政府批准，再向市政设施行政主管部门办理手续。 -/
inductive RoadWork where
  | newExpandedOrRebuilt
  | overhaul

def withinExcavationRestriction (work : RoadWork) (elapsedMonths : Nat) : Bool :=
  match work with
  | .newExpandedOrRebuilt => decide (elapsedMonths < 60)
  | .overhaul => decide (elapsedMonths < 36)

def satisfiesArticle23 (work : RoadWork) (elapsedMonths : Nat)
    (specialAndNecessary approvedByMunicipality proceduresAfterApproval : Bool) : Bool :=
  !withinExcavationRestriction work elapsedMonths ||
    (specialAndNecessary && approvedByMunicipality && proceduresAfterApproval)

theorem restrictedExcavationNeedsMunicipalApproval (work : RoadWork) (elapsedMonths : Nat)
    (h : withinExcavationRestriction work elapsedMonths = true)
    (specialAndNecessary proceduresAfterApproval : Bool) :
    satisfiesArticle23 work elapsedMonths specialAndNecessary false proceduresAfterApproval = false := by
  simp [satisfiesArticle23, h]

example : satisfiesArticle23 .overhaul 35 true true true = true := by decide
example : satisfiesArticle23 .overhaul 35 true true false = false := by decide
example : satisfiesArticle23 .newExpandedOrRebuilt 60 false false false = true := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市市政设施管理条例»
