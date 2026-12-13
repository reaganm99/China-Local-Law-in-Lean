import Std

/- 《阳泉市城市绿化条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2022-01-25，施行日 2022-01-25
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市城市绿化条例»

/- 原文
第二十条　在城市规划区范围内取得国有土地使用权并经市、县（区）行政审批服务管理部门批准暂缓建设的用地，应当自批准之日起六个月内实施临时绿化。
-/

/- 暂缓建设用地的临时绿化。在城市规划区内取得国有土地使用权且经规定机关批准暂缓建设时，以批准日起六个月为临时绿化期限 -/
def temporaryGreeningDue (inPlanningArea stateLandUseRight approvedDeferral : Bool) : Bool :=
  inPlanningArea && stateLandUseRight && approvedDeferral

def temporaryGreeningTimely (elapsedMonths : Nat) : Bool :=
  decide (elapsedMonths ≤ 6)

theorem temporaryGreeningDeadline :
    temporaryGreeningDue true true true = true ∧
    temporaryGreeningTimely 6 = true ∧ temporaryGreeningTimely 7 = false := by
  decide

example : temporaryGreeningDue true true true && temporaryGreeningTimely 5 = true := by
  decide

example : temporaryGreeningDue true false true = false := by decide
example : temporaryGreeningTimely 7 = false := by decide

/- 原文
第三十一条　申请砍伐或者移植树木应当经市、县（区）行政审批服务管理部门批准，办理砍伐或者移植树木审批手续。
-/

/- 砍伐或移植树木申请的审批。砍伐与移植申请均须经市、县（区）行政审批服务管理部门批准并办理相应审批手续 -/
inductive TreeWork where
  | fell
  | transplant

def treeApprovalSatisfied (work : TreeWork)
    (approvedByCompetentDepartment fellingProcedure transplantingProcedure : Bool) : Bool :=
  approvedByCompetentDepartment && (match work with
    | .fell => fellingProcedure
    | .transplant => transplantingProcedure)

theorem treeApprovalRequirements (work : TreeWork) (approved fell transplant : Bool) :
    treeApprovalSatisfied work approved fell transplant = true ↔
      approved = true ∧ (match work with
        | .fell => fell = true
        | .transplant => transplant = true) := by
  cases work <;> simp [treeApprovalSatisfied]

example : treeApprovalSatisfied .fell true true false = true := by decide
example : treeApprovalSatisfied .transplant true true false = false := by decide
example : treeApprovalSatisfied .transplant false false true = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市城市绿化条例»
