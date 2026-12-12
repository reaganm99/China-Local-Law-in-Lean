import Std

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
西藏自治区人民代表大会常务委员会 · 索引公布日 2008-05-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
-/

namespace LocalLaw.«西藏自治区».«本级».«西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定»

/- 原文
第五条　执法检查要根据执法检查年度计划制定实施方案。实施方案应当包括检查的内容、组织、时间、地点、方式和要求等。自治区人民代表大会常务委员会的执法检查方案，经自治区人民代表大会常务委员会主任会议通过，由自治区人民代表大会常务委员会办事机构通知自治区人民政府及其有关法律法规实施主管机关、高级人民法院、人民检察院、自治区人民代表大会常务委员会地区工作委员会及有关的市、县（市）人民代表大会常务委员会。
-/

/- 执法检查实施方案的编制和通知。实施方案以年度计划为依据，须载明检查的内容、组织、时间、地点、方式和要求，经主任会议通过后由常委会办事机构通知条文列举的各方。 -/
def art5PlanCompliant
    (basedOnAnnualPlan hasContent hasOrganization hasTime hasPlace hasMethod hasRequirements
      approvedByDirectorsMeeting officeNotifiedRecipients : Bool) : Bool :=
  basedOnAnnualPlan && hasContent && hasOrganization && hasTime && hasPlace &&
    hasMethod && hasRequirements && approvedByDirectorsMeeting && officeNotifiedRecipients

theorem art5ApprovalIsRequired
    (annual content organization timing place method requirements notice : Bool) :
    art5PlanCompliant annual content organization timing place method requirements false notice =
      false := by
  simp [art5PlanCompliant]

example : art5PlanCompliant true true true true true true true true true = true := by decide
example : art5PlanCompliant true true true true true true true false true = false := by decide
example : art5PlanCompliant true true true true false true true true true = false := by decide

/- 原文
第十三条　执法检查结束后，执法检查组应当及提出执法检查报告。执法检查报告包括对所检查法律、法规实施状况的全面评价，法律、法规实施中存在的问题及原因分析，对改进执法工作的建议，对法规修改、补充、解释的建议等。报告必须客观真实地反映情况，不回避矛盾。
-/

/- 执法检查报告的内容和真实性。模型覆盖报告的全面评价、问题与原因分析、工作改进建议、法规修改补充解释建议，以及客观真实反映情况和不回避矛盾的要求。 -/
def art13ReportCompliant
    (comprehensiveEvaluation problemsAndCauses workRecommendations
      regulationRecommendations objectiveAndTruthful addressesContradictions : Bool) : Bool :=
  comprehensiveEvaluation && problemsAndCauses && workRecommendations &&
    regulationRecommendations && objectiveAndTruthful && addressesContradictions

theorem art13OmittingContradictionsFails
    (evaluation analysis workSuggestions regulationSuggestions truthful : Bool) :
    art13ReportCompliant evaluation analysis workSuggestions regulationSuggestions truthful false =
      false := by
  simp [art13ReportCompliant]

example : art13ReportCompliant true true true true true true = true := by decide
example : art13ReportCompliant true true true true true false = false := by decide
example : art13ReportCompliant true false true true true true = false := by decide

end LocalLaw.«西藏自治区».«本级».«西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定»
