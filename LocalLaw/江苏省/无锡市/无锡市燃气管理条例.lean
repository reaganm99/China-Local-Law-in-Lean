import Std

/- 《无锡市燃气管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-08-09，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市燃气管理条例»

/- 原文
第十一条　对燃气专项规划范围内的燃气设施建设工程，自然资源规划、行政审批等部门在依法核发建设项目用地预审与选址意见书时，应当就燃气设施建设是否符合燃气专项规划征求燃气主管部门意见；不需要核发建设项目用地预审与选址意见书的，自然资源规划、行政审批等部门在依法核发建设用地规划许可证或者乡村建设规划许可证时，应当就燃气设施建设是否符合燃气专项规划征求燃气主管部门意见。
-/

/- 燃气专项规划范围内的建设工程征求意见。区分需核发用地预审与选址意见书和无需核发两种情形，识别自然资源规划、行政审批等部门征求燃气主管部门意见的节点。 -/
inductive GasPlanningDocument where
  | landPreselection | landPlanningPermit | ruralPlanningPermit

def gasPlanningConsultationDue (withinSpecialPlan needsPreselection : Bool)
    (document : GasPlanningDocument) : Bool :=
  withinSpecialPlan && (match document with
    | .landPreselection => needsPreselection
    | .landPlanningPermit | .ruralPlanningPermit => !needsPreselection)

theorem ruralPermitTriggersConsultationWithoutPreselection :
    gasPlanningConsultationDue true false .ruralPlanningPermit = true := rfl

example : gasPlanningConsultationDue true true .landPreselection = true := rfl
example : gasPlanningConsultationDue true true .landPlanningPermit = false := rfl
example : gasPlanningConsultationDue false false .ruralPlanningPermit = false := rfl

/- 原文
第十五条　燃气场站工程、市政中高压燃气管道工程的初步设计文件应当按照项目核准层级报本级燃气主管部门审查批准。
-/

/- 初步设计文件的行政审查层级。燃气场站、市政中高压燃气管道两个工程类别的初步设计文件，按项目核准层级报本级燃气主管部门审查批准。 -/
inductive GasDesignProject where
  | station | municipalMediumHighPressurePipeline | other

def gasDesignReviewLevel {Level : Type} (project : GasDesignProject)
    (projectApprovalLevel : Level) : Option Level :=
  match project with
  | .station | .municipalMediumHighPressurePipeline => some projectApprovalLevel
  | .other => none

theorem pipelineReviewUsesProjectApprovalLevel {Level : Type} (level : Level) :
    gasDesignReviewLevel .municipalMediumHighPressurePipeline level = some level := rfl

example : gasDesignReviewLevel .station 2 = some 2 := rfl
example : gasDesignReviewLevel .other 2 = none := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市燃气管理条例»
