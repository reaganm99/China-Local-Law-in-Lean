import Std

/- 《唐山市农村公路条例》
唐山市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市农村公路条例»

/- 原文
第八条　县道发展规划由县级人民政府交通运输主管部门会同有关部门编制，经本级人民政府批准后，向市人民政府交通运输主管部门备案。
乡道、村道发展规划由县级人民政府交通运输主管部门会同有关部门及乡镇人民政府编制，报县级人民政府批准，并向市人民政府交通运输主管部门备案。
-/

/- 发展规划。按道路等级区分参与编制的主体，三类规划均须县级政府批准后向市级交通运输主管部门备案 -/
inductive RoadLevel where
  | county | township | village

def developmentPlanProcedure (level : RoadLevel) (countyTransportDraft
    consultedDepartments townshipCoDraft countyApproved filedAfterApproval : Bool) : Bool :=
  countyTransportDraft && consultedDepartments && countyApproved && filedAfterApproval &&
    (match level with
    | .county => true
    | .township | .village => townshipCoDraft)

theorem localPlansRequireTownshipParticipation (level : RoadLevel)
    (localRoad : level = .township ∨ level = .village) :
    developmentPlanProcedure level true true false true true = false := by
  rcases localRoad with h | h <;> subst level <;> rfl

example : developmentPlanProcedure .county true true false true true = true := rfl
example : developmentPlanProcedure .village true true true true false = false := rfl

/- 原文
第九条　经批准的县道、乡道、村道发展规划需要修改的，修改方案由原编制机关征求有关部门意见后，报原审批机关批准。
-/

/- 规划修改。已获批规划需修改时，由原编制机关征求有关部门意见，再报原审批机关批准 -/
def meetsRevisionProcedure (approvedPlan needsRevision originalDrafter
    consultationBeforeSubmission originalApproverApproved : Bool) : Bool :=
  !(approvedPlan && needsRevision) ||
    (originalDrafter && consultationBeforeSubmission && originalApproverApproved)

theorem revisionRequiresOriginalDrafter (consulted approved : Bool) :
    meetsRevisionProcedure true true false consulted approved = false := rfl

example : meetsRevisionProcedure true true true true true = true := rfl
example : meetsRevisionProcedure true true true false true = false := rfl
example : meetsRevisionProcedure false true false false false = true := rfl

end LocalLaw.«河北省».«唐山市».«唐山市农村公路条例»
