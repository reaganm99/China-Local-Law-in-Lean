import Std

/- 《宁波市信息化条例》
宁波市人民代表大会常务委员会 · 索引公布日 2007-04-17
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市信息化条例»

/- 原文
第十二条　政府投资的信息化工程建设应当依法通过招标投标或政府采购进行。
信息化行政部门对信息化工程的招标投标活动实施指导和监督。
-/

/- 政府投资的信息化工程建设。政府投资的信息化工程建设须依法采用招标投标或政府采购。 -/
def projectRouteCompliant (governmentFunded lawfulTender lawfulProcurement : Bool) : Bool :=
  !governmentFunded || lawfulTender || lawfulProcurement

theorem governmentProjectRoute (tender procurement : Bool) :
    projectRouteCompliant true tender procurement = (tender || procurement) := by
  cases tender <;> cases procurement <;> decide

example : projectRouteCompliant true false true = true := by decide
example : projectRouteCompliant true false false = false := by decide

/- 原文
第十三条　政府投资的信息化工程，按照有关规定实行项目储备制度。政府年度投资计划内的信息化工程项目一般应当从政府投资项目储备库中选取。
有关部门在批复项目建议书、可行性研究报告前应当征询同级信息化行政部门的意见。
-/

/- 政府投资信息化工程的项目审批。有关部门批复项目建议书或可行性研究报告前须征询同级信息化行政部门意见。 -/
def approvalConsultationCompliant
    (approvesProposal approvesFeasibility consultedSameLevelBefore : Bool) : Bool :=
  !(approvesProposal || approvesFeasibility) || consultedSameLevelBefore

theorem consultBeforeEitherApproval (p f c : Bool) (h : (p || f) = true) :
    approvalConsultationCompliant p f c = c := by
  unfold approvalConsultationCompliant
  rw [h]
  rfl

example : approvalConsultationCompliant false true true = true := by decide
example : approvalConsultationCompliant true false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市信息化条例»
