import Std

/- 《安庆市文明行为促进条例》
安庆市人民代表大会常务委员会 · 索引公布日 2022-10-14，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市文明行为促进条例»

/- 原文
第二十四条　市、县（市、区）人民政府有关部门应当公布不文明行为投诉、举报电话、信箱等，依法及时处理投诉、举报，并将处理结果及时反馈投诉人、举报人并为投诉人、举报人保密。
-/

/- 收到投诉或举报后的义务。有关部门应当依法及时处理不文明行为投诉、举报，及时反馈处理结果并为投诉人、举报人保密。 -/
def complaintHandlingCompliant (received timelyLawfulHandling timelyFeedback confidential : Bool) : Bool :=
  !received || (timelyLawfulHandling && timelyFeedback && confidential)

theorem handledReportRequiresFeedbackAndConfidentiality
    (timelyLawfulHandling timelyFeedback confidential : Bool)
    (compliant : complaintHandlingCompliant true timelyLawfulHandling timelyFeedback confidential = true) :
    timelyFeedback = true ∧ confidential = true := by
  cases timelyLawfulHandling <;> cases timelyFeedback <;> cases confidential <;>
    simp_all [complaintHandlingCompliant]

example : complaintHandlingCompliant true true false true = false := by decide
example : complaintHandlingCompliant true true true true = true := by decide

/- 原文
第三十九条　市、县（市、区）人民政府及有关部门制定文明行为促进工作相关的就业、就学、住房、医疗、社会保障等经济社会公共政策，应当符合社会文明进步要求。
-/

/- 相关经济社会公共政策。适用主体制定与文明行为促进工作相关的经济社会公共政策时，政策应当符合社会文明进步要求。 -/
def policyViolation (coveredAuthority socioeconomicPolicy relatedToPromotion meetsProgressRequirements : Bool) : Bool :=
  coveredAuthority && socioeconomicPolicy && relatedToPromotion && !meetsProgressRequirements

theorem coveredInconsistentPolicyViolatesArticle (coveredAuthority socioeconomicPolicy relatedToPromotion : Bool) :
    policyViolation coveredAuthority socioeconomicPolicy relatedToPromotion false = true ↔
      coveredAuthority = true ∧ socioeconomicPolicy = true ∧ relatedToPromotion = true := by
  cases coveredAuthority <;> cases socioeconomicPolicy <;> cases relatedToPromotion <;>
    simp_all [policyViolation]

example : policyViolation true true true false = true := by decide
example : policyViolation true true false false = false := by decide

end LocalLaw.«安徽省».«安庆市».«安庆市文明行为促进条例»


/- 《安庆市文明行为促进条例》
安庆市人民代表大会常务委员会 · 索引公布日 2022-10-14，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市文明行为促进条例».Extra23

/- 原文
第二十三条　单位和个人实施慈善公益、志愿服务、见义勇为等文明行为的信息、因实施文明行为受到表彰的信息，按照国家有关规定录入公共信用信息系统，但单位和个人自愿放弃的除外。
-/

/- 单位和个人的文明行为信息及因文明行为受到表彰的信息。有关信息应按国家有关规定录入公共信用信息系统，单位或个人自愿放弃的除外。 -/
inductive InformationKind where
  | charitableActivity
  | volunteerService
  | courageousConduct
  | otherCivilizedConduct
  | commendationForCivilizedConduct
  | unrelated

def recordingRequired (kind : InformationKind) (voluntaryWaiver : Bool) : Bool :=
  if voluntaryWaiver then false else
    match kind with
    | .charitableActivity | .volunteerService | .courageousConduct
    | .otherCivilizedConduct | .commendationForCivilizedConduct => true
    | .unrelated => false

def fulfillsRecordingDuty (kind : InformationKind) (voluntaryWaiver
    recordedInPublicCreditSystem compliesWithNationalRules : Bool) : Bool :=
  !recordingRequired kind voluntaryWaiver ||
    (recordedInPublicCreditSystem && compliesWithNationalRules)

theorem voluntaryWaiverRemovesRecordingDuty (kind : InformationKind) :
    recordingRequired kind true = false := rfl

example : recordingRequired .volunteerService false = true := rfl
example : recordingRequired .commendationForCivilizedConduct true = false := rfl
example : recordingRequired .unrelated false = false := rfl
example : fulfillsRecordingDuty .courageousConduct false true true = true := rfl
example : fulfillsRecordingDuty .charitableActivity false true false = false := rfl

end LocalLaw.«安徽省».«安庆市».«安庆市文明行为促进条例».Extra23
