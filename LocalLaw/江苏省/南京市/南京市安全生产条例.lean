import Std

/- 《南京市安全生产条例》
南京市人民代表大会常务委员会 · 索引公布日 2023-06-19，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
-/

namespace LocalLaw.«江苏省».«南京市».«南京市安全生产条例»

/- 原文
第五条　生产经营单位的工会依法组织本单位从业人员参加安全生产工作的民主管理和民主监督，参与生产安全事故调查，提出保障安全生产的意见和建议，督促本单位纠正违法行为、消除事故隐患，维护从业人员的合法权益。生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当听取工会的意见。
未组建工会的生产经营单位，应当有从业人员代表参加本单位安全生产工作的民主管理和民主监督，维护从业人员的合法权益。
-/

/- 工会意见与职工代表参与。在已组建工会的单位中，制定或修改相关规章制度或作出相关决定时应听取工会意见。未组建工会的单位应有从业人员代表参加民主管理和民主监督。 -/
def workerParticipationCompliant (hasUnion makesRules amendsRules makesDecision
    heardUnion representativeInManagement representativeInSupervision : Bool) : Bool :=
  if hasUnion then
    !(makesRules || amendsRules || makesDecision) || heardUnion
  else
    representativeInManagement && representativeInSupervision

theorem workerParticipation_requiresBothWithoutUnion
    (makesRules amendsRules makesDecision heardUnion inManagement inSupervision : Bool)
    (compliant : workerParticipationCompliant false makesRules amendsRules makesDecision
      heardUnion inManagement inSupervision = true) :
    inManagement = true ∧ inSupervision = true := by
  simpa [workerParticipationCompliant] using compliant

example : workerParticipationCompliant true false true false true false false = true := by decide
example : workerParticipationCompliant true false true false false false false = false := by decide
example : workerParticipationCompliant false false false false false true false = false := by decide

/- 原文
第七条　市、区人民政府和江北新区管理机构应当组建安全生产委员会。安全生产委员会在本级人民政府领导下负责本行政区域内安全生产工作的统筹协调、监督检查、巡查考核。安全生产委员会办公室设在应急管理行政主管部门，承担本级安全生产委员会的日常工作。
新兴行业、领域的安全生产监督管理职责不明确的，由市安全生产委员会按照业务相近原则，提出职责分工建议，经市人民政府批准后执行。
-/

/- 新兴行业、领域职责不明确时的分工建议。职责不明确时，市安全生产委员会按业务相近原则提出职责分工建议，经市人民政府批准后执行。 -/
def assignmentProposalExecutable (emergingField unclearDuty
    proposedByCityCommittee similarBusiness cityApproved : Bool) : Bool :=
  emergingField && unclearDuty && proposedByCityCommittee && similarBusiness && cityApproved

theorem assignmentProposal_requiresCityApproval (emergingField unclearDuty
    proposedByCityCommittee similarBusiness : Bool) :
    assignmentProposalExecutable emergingField unclearDuty
      proposedByCityCommittee similarBusiness false = false := by
  simp [assignmentProposalExecutable]

example : assignmentProposalExecutable true true true true true = true := by decide
example : assignmentProposalExecutable true true true true false = false := by decide
example : assignmentProposalExecutable true false true true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市安全生产条例»
