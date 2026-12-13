import Std

/- 《江西仰天岗国家森林公园保护条例》
新余市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2021-12-06
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
-/

namespace LocalLaw.«江西省».«新余市».«江西仰天岗国家森林公园保护条例»

/- 原文
第二条　森林公园的范围为：东至新欧公路，南至仰天岗大道、浙赣铁路到河下火车站一线，西至河下火车站、王主龙山、布下村一线，北至布下村、孔目江一线。具体范围以国家批准的《江西仰天岗国家森林公园总体规划》为准。
-/

/- 具体范围的认定依据。具体范围以国家批准的总体规划为准。 -/
inductive BoundaryDocument where
  | nationallyApprovedMasterPlan | unapprovedMasterPlan | descriptiveBoundary
def governsExactBoundary : BoundaryDocument → Bool
  | .nationallyApprovedMasterPlan => true
  | _ => false
theorem approvedMasterPlanGoverns : governsExactBoundary .nationallyApprovedMasterPlan = true := rfl
example : governsExactBoundary .unapprovedMasterPlan = false := rfl
example : governsExactBoundary .descriptiveBoundary = false := rfl

end LocalLaw.«江西省».«新余市».«江西仰天岗国家森林公园保护条例»
