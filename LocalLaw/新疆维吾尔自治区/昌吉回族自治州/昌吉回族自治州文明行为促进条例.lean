import Std

/- 《昌吉回族自治州文明行为促进条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2026-10-30，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州文明行为促进条例»

/- 原文
第四条　自治州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，明确工作目标、任务和要求，所需经费纳入同级财政预算，建立健全文明行为规范实施工作长效机制，推动文明行为促进工作与经济社会协调发展。
乡（镇）人民政府、街道办事处应当做好本辖区内的文明行为促进工作。
村（居）民委员会应当加强文明行为的宣传和引导，推动将文明行为规范要求纳入村规民约、居民公约，协助做好文明行为促进工作。
-/

/- 自治州、县（市）人民政府的规划、预算及长效机制。同级财政预算应列入所需经费，同时须纳入发展规划、明确目标任务要求并建立健全长效机制。 -/
def meetsGovernmentPlanningRequirements
    (includedInPlan goalsTasksRequirementsSet sameLevelBudget standingMechanism : Prop) : Prop :=
  includedInPlan ∧ goalsTasksRequirementsSet ∧ sameLevelBudget ∧ standingMechanism

theorem planning_requirements_include_same_level_budget
    {includedInPlan goalsTasksRequirementsSet sameLevelBudget standingMechanism : Prop}
    (h : meetsGovernmentPlanningRequirements includedInPlan goalsTasksRequirementsSet
      sameLevelBudget standingMechanism) : sameLevelBudget :=
  h.2.2.1

example : meetsGovernmentPlanningRequirements True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro⟩

example : ¬ meetsGovernmentPlanningRequirements True True False True :=
  fun h => planning_requirements_include_same_level_budget h

/- 原文
第二十条　任何单位和个人有权对不文明行为提出意见建议，劝阻、投诉、举报不文明行为。
自治州、县（市）人民政府及其有关部门、精神文明建设工作机构应当建立统一的投诉举报平台，有关部门接到投诉举报应当及时调查处理。
-/

/- 有关部门接到不文明行为投诉举报后的处理。有关部门接到投诉或举报后应及时调查处理。 -/
def owesTimelyInvestigation
    (receivedComplaint receivedReport isRelevantDepartment : Prop) : Prop :=
  isRelevantDepartment ∧ (receivedComplaint ∨ receivedReport)

theorem report_alone_triggers_investigation
    {receivedComplaint receivedReport isRelevantDepartment : Prop}
    (department : isRelevantDepartment) (report : receivedReport) :
    owesTimelyInvestigation receivedComplaint receivedReport isRelevantDepartment :=
  ⟨department, Or.inr report⟩

example : owesTimelyInvestigation True False True :=
  ⟨True.intro, Or.inl True.intro⟩

example : ¬ owesTimelyInvestigation False False True :=
  fun h => h.2.elim id id

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州文明行为促进条例»
