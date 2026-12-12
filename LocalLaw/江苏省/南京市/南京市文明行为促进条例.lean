import Std

/- 《南京市文明行为促进条例》
南京市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-08-20
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
-/

namespace LocalLaw.«江苏省».«南京市».«南京市文明行为促进条例»

/- 原文
第二十五条　本市建立不文明行为重点治理清单制度，对常见的、突出的不文明行为实施重点治理。
市精神文明建设指导委员会工作机构应当制定并适时调整不文明行为重点治理清单，公开征求社会意见，经市人民政府批准后向社会公布。
-/

/- 第二十五条第二款。建立或调整重点治理清单时，工作机构须公开征求社会意见，经市人民政府批准后向社会公布 -/
def listPublicationCompliant
    (publicConsultation cityApprovalBeforePublication publiclyPublished : Prop) : Prop :=
  publicConsultation ∧ cityApprovalBeforePublication ∧ publiclyPublished

theorem consultationAndPriorApprovalRequired
    (publicConsultation cityApprovalBeforePublication publiclyPublished : Prop)
    (missing : ¬ publicConsultation ∨ ¬ cityApprovalBeforePublication) :
    ¬ listPublicationCompliant publicConsultation cityApprovalBeforePublication publiclyPublished :=
  fun compliant => missing.elim (fun noConsultation => noConsultation compliant.1)
    (fun noApproval => noApproval compliant.2.1)

example : listPublicationCompliant True True True := by
  unfold listPublicationCompliant
  decide

example : ¬ listPublicationCompliant True False True := by
  unfold listPublicationCompliant
  decide

/- 原文
第四十八条　违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为促进工作有关的社会服务的，有关行政主管部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，有关行政主管部门应当从轻、减轻或者免予处罚。
-/

/- 第四十八条。应予罚款的行为人自愿参加有关社会服务时，主管部门可按规定安排；参加并完成相应服务后应从轻、减轻或者免予处罚 -/
def serviceArrangementPermitted (fineDue volunteers relatedService : Prop) : Prop :=
  fineDue ∧ volunteers ∧ relatedService

def penaltyReliefRequired (fineDue volunteers relatedService participated completed : Prop) : Prop :=
  serviceArrangementPermitted fineDue volunteers relatedService ∧ participated ∧ completed

theorem participationWithoutCompletionInsufficient
    (fineDue volunteers relatedService participated completed : Prop)
    (incomplete : ¬ completed) :
    ¬ penaltyReliefRequired fineDue volunteers relatedService participated completed :=
  fun required => incomplete required.2.2

example : penaltyReliefRequired True True True True True := by
  unfold penaltyReliefRequired serviceArrangementPermitted
  decide

example : serviceArrangementPermitted True True True ∧
    ¬ penaltyReliefRequired True True True True False := by
  unfold penaltyReliefRequired serviceArrangementPermitted
  decide

end LocalLaw.«江苏省».«南京市».«南京市文明行为促进条例»
