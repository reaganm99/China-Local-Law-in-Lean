import Std

/- 《江苏省历史文化名城名镇保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
-/

namespace LocalLaw.«江苏省».«本级».«江苏省历史文化名城名镇保护条例»

/- 原文
第十八条　编制历史文化名城、名镇和历史文化保护区保护规划，应当向社会公布，广泛征求专家、学者和社会公众以及有关部门的意见，进行科学论证。必要时，可以召开听证会。
-/

/- 保护规划的编制程序。编制保护规划应公开并广泛征求专家学者、公众和有关部门意见，并进行科学论证。必要时可以听证。 -/
def planningProcedureMet (published experts publicInput departments assessment : Bool) : Bool :=
  published && experts && publicInput && departments && assessment

theorem publicConsultationRequired (published experts departments assessment : Bool) :
    planningProcedureMet published experts false departments assessment = false := by
  cases published <;> cases experts <;> rfl

example : planningProcedureMet true true true true true = true := by decide
example : planningProcedureMet true true true false true = false := by decide

/- 原文
第二十条　经依法批准的历史文化名城、名镇和历史文化保护区保护规划不得擅自修改；确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。修改后的保护规划，应当按照原审批程序报送审批。
-/

/- 已依法批准的保护规划修改。组织编制机关仅在确需修改、向原审批机关作专题报告并获同意后，方可编制修改方案。修改后仍按原审批程序报送。 -/
def canDraftPlanRevision (necessary reported agreed : Bool) : Bool :=
  necessary && reported && agreed

def planRevisionProcedureMet (necessary reported agreed originalProcess : Bool) : Bool :=
  canDraftPlanRevision necessary reported agreed && originalProcess

theorem originalApprovalRequired :
    canDraftPlanRevision true true false = false := by decide

example : planRevisionProcedureMet true true true true = true := by decide
example : planRevisionProcedureMet true true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省历史文化名城名镇保护条例»
