import Std

/- 《蚌埠市文明行为促进条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市文明行为促进条例»

/- 原文
第三十七条　任何单位和个人都有权对文明行为促进工作提出意见和建议，对不文明行为予以批评、劝阻、投诉、举报，对有关部门和单位及其工作人员文明执法、文明办事、文明服务情况进行监督。
-/

/- 单位和个人提出建议以及投诉举报的权利。单位和个人均可就文明行为促进工作提出建议，也可就不文明行为投诉和举报。 -/
inductive CivilConductParticipant where
  | individual | organization
inductive CivilConductSubject where
  | promotionWork | uncivilConduct | other
inductive CivilConductAction where
  | suggest | complain | report
def exercisesArticle37Right (_participant : CivilConductParticipant)
    (subject : CivilConductSubject) (action : CivilConductAction) : Bool :=
  match subject, action with
  | .promotionWork, .suggest => true
  | .uncivilConduct, .complain | .uncivilConduct, .report => true
  | _, _ => false
theorem individualsAndOrganizationsMayReport (participant : CivilConductParticipant) :
    exercisesArticle37Right participant .uncivilConduct .report = true := by rfl
example : exercisesArticle37Right .organization .promotionWork .suggest = true := by decide
example : exercisesArticle37Right .individual .other .report = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市文明行为促进条例»
