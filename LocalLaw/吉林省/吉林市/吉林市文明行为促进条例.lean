import Std

/- 《吉林市文明行为促进条例》
吉林市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-08-07
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市文明行为促进条例»

/- 原文
第十二条　市精神文明建设工作机构可以根据文明行为促进工作需要，确定其他需要重点治理的不文明行为，经本级精神文明建设委员会讨论通过后向社会公布；根据本区域文明行为促进工作的现状和目标，提出重点治理工作方案，经本级精神文明建设委员会同意后组织实施；根据文明行为促进工作的实际，可以对重点治理的不文明行为以适当形式予以曝光。
推进与保障
-/

/- 重点治理行为公布与方案实施。市精神文明建设工作机构公布根据工作需要确定的其他重点治理行为，须经本级委员会讨论通过；实施根据本区域现状和目标提出的工作方案，须经本级委员会同意。 -/
def mayPublishPriorityConduct (promotionNeeds committeePassed : Bool) : Prop :=
  promotionNeeds = true ∧ committeePassed = true

def mayImplementPriorityPlan (basedOnLocalConditionsAndGoals committeeAgreed : Bool) : Prop :=
  basedOnLocalConditionsAndGoals = true ∧ committeeAgreed = true

theorem publication_requires_committee_passage {needs passed : Bool}
    (h : mayPublishPriorityConduct needs passed) : passed = true := h.2

example : mayPublishPriorityConduct true true := by unfold mayPublishPriorityConduct; decide
example : ¬ mayPublishPriorityConduct true false := by unfold mayPublishPriorityConduct; decide
example : mayImplementPriorityPlan true true := by unfold mayImplementPriorityPlan; decide
example : ¬ mayImplementPriorityPlan true false := by unfold mayImplementPriorityPlan; decide

/- 原文
第十五条　市、县（市）区人民政府及有关部门应当制定关爱道德模范、身边好人、优秀志愿者等文明行为先进人物的政策，对生活有困难的文明行为先进人物给予帮扶；对因实施文明行为遇到纠纷的先进人物提供必要的法律援助或司法救助。
鼓励用人单位在同等条件下优先录用或者聘用文明行为先进人物。
-/

/- 先进人物帮扶与法律援助或司法救助。困难帮扶以先进人物生活困难为条件，救助义务以先进人物因实施文明行为遇到纠纷为条件。 -/
def livelihoodSupportRequired (recognized hardship : Bool) : Prop :=
  recognized = true ∧ hardship = true

def legalSupportRequired (recognized disputeFromCivilConduct : Bool) : Prop :=
  recognized = true ∧ disputeFromCivilConduct = true

theorem civil_conduct_dispute_triggers_assistance : legalSupportRequired true true :=
  ⟨rfl, rfl⟩

example : livelihoodSupportRequired true true := by unfold livelihoodSupportRequired; decide
example : ¬ livelihoodSupportRequired true false := by unfold livelihoodSupportRequired; decide
example : legalSupportRequired true true := by unfold legalSupportRequired; decide
example : ¬ legalSupportRequired true false := by unfold legalSupportRequired; decide

/- 原文
第十九条　违反本条例文明行为规定，情节恶劣、社会影响较大的，行政执法部门可以依法将单位或者个人不文明行为纳入信用记录，必要时可以向其上级主管部门或者所在单位通报。
-/

/- 信用记录与必要时通报。行政执法部门依法纳入信用记录须具备违反条例、情节恶劣和社会影响较大等条件；如需通报，还须有必要性，通报对象为上级主管部门或所在单位。 -/
def creditEntryEligible (violation egregious majorImpact lawful : Bool) : Prop :=
  violation = true ∧ egregious = true ∧ majorImpact = true ∧ lawful = true

def notificationEligible (violation egregious majorImpact lawful necessary : Bool) : Prop :=
  creditEntryEligible violation egregious majorImpact lawful ∧ necessary = true

theorem notification_requires_necessity {violation egregious majorImpact lawful necessary : Bool}
    (h : notificationEligible violation egregious majorImpact lawful necessary) :
    necessary = true := h.2

example : creditEntryEligible true true true true := by unfold creditEntryEligible; decide
example : ¬ creditEntryEligible true true false true := by unfold creditEntryEligible; decide
example : notificationEligible true true true true true := by
  unfold notificationEligible creditEntryEligible
  decide
example : ¬ notificationEligible true true true true false := by
  unfold notificationEligible creditEntryEligible
  decide

end LocalLaw.«吉林省».«吉林市».«吉林市文明行为促进条例»
