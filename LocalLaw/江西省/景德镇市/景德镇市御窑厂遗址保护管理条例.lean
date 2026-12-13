import Std

/- 《景德镇市御窑厂遗址保护管理条例》
景德镇市人民代表大会常务委员会 · 索引公布日 2018-04-10，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇市御窑厂遗址保护管理条例»

/- 原文
第七条　御窑厂遗址按照依法公布的景德镇市御窑厂遗址保护规划划定的保护范围和建设控制地带，实行分层次保护。
保护范围四至边界为：东至中华北路道路东侧线及迎祥弄、湖口弄一线，南至珠山中路道路南侧线，西至中山北路道路西侧线，北至斗富弄道路北侧线。
建设控制地带四至边界为：东至胜利路北段、抚州弄一线，南至珠山中路道路南侧线以南35米麻石弄一线，西至昌江西侧沿江西路东侧一线，北至浮桥、中渡口、莲社北路一线。
-/

/- 保护范围和建设控制地带的分层保护。分层保护按照依法公布的保护规划划定保护范围和建设控制地带。 -/
def publishedPlanLayers (protectionAreaFromPublishedPlan constructionControlAreaFromPublishedPlan : Bool) : Bool :=
  protectionAreaFromPublishedPlan && constructionControlAreaFromPublishedPlan

theorem publishedPlanLayersRequiresBoth (protectionAreaFromPublishedPlan constructionControlAreaFromPublishedPlan : Bool)
    (h : publishedPlanLayers protectionAreaFromPublishedPlan constructionControlAreaFromPublishedPlan = true) : protectionAreaFromPublishedPlan = true ∧ constructionControlAreaFromPublishedPlan = true := by
  exact Bool.and_eq_true_iff.mp h

example : publishedPlanLayers true true = true := by decide
example : publishedPlanLayers true false = false := by decide

/- 原文
第十三条　任何单位和个人不得擅自修改、变更已经批准的御窑厂遗址保护规划以及御窑厂遗址保护方案，确需调整或者变更，应当按照原批准程序报批。
-/

/- 已批准规划与方案的变更程序。确需变更已批准的规划或方案时，按原批准程序报批。 -/
inductive PlanChangeProcedure where
  | applies
  | outsideClause
  deriving DecidableEq

def originalApprovalProcedure (changeToApprovedPlanOrSchemeNeeded : Bool) : PlanChangeProcedure :=
  if changeToApprovedPlanOrSchemeNeeded then .applies else .outsideClause

theorem originalApprovalProcedureWhenTriggered : originalApprovalProcedure true = .applies := rfl

example : originalApprovalProcedure true = .applies := by decide
example : originalApprovalProcedure false = .outsideClause := by decide

/- 原文
第二十五条　在御窑厂遗址保护范围内不得进行与遗址保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行下列建设工程或者作业的，按照法定程序报批，有关部门在审批时应当事先征求御窑厂遗址保护管理机构的意见：
（一）新建、改建、扩建保护文物的建设工程；
（二）新设、改造通信、供水、供电、供气、排污等管线；
（三）其他符合相关法律法规要求的建设工程或者作业。
-/

/- 特殊情况下项目报批部分。条文所列特殊情况项目须依法报批，审批部门应事先征求遗址保护管理机构意见。 -/
def exceptionalProjectApproval (statutoryApprovalSubmission heritageAuthorityConsultedBeforeApproval : Bool) : Bool :=
  statutoryApprovalSubmission && heritageAuthorityConsultedBeforeApproval

theorem exceptionalProjectApprovalRequiresBoth (statutoryApprovalSubmission heritageAuthorityConsultedBeforeApproval : Bool)
    (h : exceptionalProjectApproval statutoryApprovalSubmission heritageAuthorityConsultedBeforeApproval = true) : statutoryApprovalSubmission = true ∧ heritageAuthorityConsultedBeforeApproval = true := by
  exact Bool.and_eq_true_iff.mp h

example : exceptionalProjectApproval true true = true := by decide
example : exceptionalProjectApproval true false = false := by decide

/- 原文
第三十七条　御窑厂遗址保护范围以及建设控制地带的四至边界因考古发现等原因依法调整时，以调整后的御窑厂遗址保护规划为准。
-/

/- 四至边界依法调整后的规划适用。保护范围或建设控制地带四至依法调整时，以调整后保护规划为准。 -/
inductive AdjustedPlanRule where
  | applies
  | outsideClause
  deriving DecidableEq

def adjustedPlanControls (boundariesLawfullyAdjusted : Bool) : AdjustedPlanRule :=
  if boundariesLawfullyAdjusted then .applies else .outsideClause

theorem adjustedPlanControlsWhenTriggered : adjustedPlanControls true = .applies := rfl

example : adjustedPlanControls true = .applies := by decide
example : adjustedPlanControls false = .outsideClause := by decide

end LocalLaw.«江西省».«景德镇市».«景德镇市御窑厂遗址保护管理条例»
