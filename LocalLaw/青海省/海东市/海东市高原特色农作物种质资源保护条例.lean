import Std

/- 《海东市高原特色农作物种质资源保护条例》
海东市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
-/

namespace LocalLaw.«青海省».«海东市».«海东市高原特色农作物种质资源保护条例»

/- 原文
第五条　市、县（区）人民政府农业农村主管部门负责农作物种质资源的申报、保护和利用工作。
农作物种质资源保护和利用属于公益性事业，市、县（区）人民政府有关部门应当采取措施予以支持。发展和改革部门应当将种质资源工作纳入国民经济和社会发展计划和规划；财政部门应当将农作物种质资源保护经费列入财政预算；科技部门应当设立农作物种质资源保护科学研究项目；自然资源和规划部门在编制国土规划时应当合理安排农作物种质资源用地；生态环境部门做好环境监测和保护的相关工作；交通运输、水务、电力部门负责相应的道路、水利、供电等基础设施建设和保障。
-/

/- 财政预算和发展规划职责。市、县（区）发展改革部门将相关工作纳入国民经济和社会发展计划和规划，财政部门将保护经费列入财政预算 -/
def planningAndBudgetDutiesMet
    (inDevelopmentPlan inDevelopmentPlanning protectionFundingBudgeted : Bool) : Prop :=
  inDevelopmentPlan = true ∧ inDevelopmentPlanning = true ∧ protectionFundingBudgeted = true

theorem planning_required_alongside_budget (inPlan : Bool) :
    ¬ planningAndBudgetDutiesMet inPlan false true := by
  intro h
  cases h.2.1

example : planningAndBudgetDutiesMet true true true := by
  unfold planningAndBudgetDutiesMet
  decide
example : ¬ planningAndBudgetDutiesMet true true false := by
  unfold planningAndBudgetDutiesMet
  decide

/- 原文
第六条　市、县（区）人民政府对在农作物种质资源保护和利用工作中成绩显著的单位和个人，按照有关规定给予表彰和奖励。
-/

/- 政府表彰和奖励。市、县（区）人民政府根据有关规定对在保护和利用工作中成绩显著的单位和个人给予表彰和奖励 -/
inductive AwardRecipient where
  | unit | individual | other
  deriving DecidableEq

def recognitionAndRewardRequired (recipient : AwardRecipient)
    (notableAchievement applicableRulesSatisfied : Bool) : Prop :=
  (recipient = .unit ∨ recipient = .individual) ∧
    notableAchievement = true ∧ applicableRulesSatisfied = true

theorem award_requires_applicable_rules (recipient : AwardRecipient) :
    ¬ recognitionAndRewardRequired recipient true false := by
  intro h
  cases h.2.2

example : recognitionAndRewardRequired .individual true true := by
  unfold recognitionAndRewardRequired
  decide
example : ¬ recognitionAndRewardRequired .unit false true := by
  unfold recognitionAndRewardRequired
  decide

end LocalLaw.«青海省».«海东市».«海东市高原特色农作物种质资源保护条例»
