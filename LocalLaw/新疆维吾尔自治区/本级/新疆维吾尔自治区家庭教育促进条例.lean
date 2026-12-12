import Std

/- 《新疆维吾尔自治区家庭教育促进条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区家庭教育促进条例»

/- 原文
第五条　县级以上人民政府应当将家庭教育事业纳入国民经济和社会发展规划，将家庭教育指导服务纳入城乡公共服务体系和政府购买服务目录，将相关经费列入本级财政预算。
-/

/- 县级以上政府的家庭教育制度保障。家庭教育事业纳入发展规划，指导服务纳入公共服务体系和购买服务目录，经费列入本级预算。 -/
def PlanningComplete (developmentPlan publicServices procurement localBudget : Bool) : Prop :=
  developmentPlan = true ∧ publicServices = true ∧ procurement = true ∧ localBudget = true

theorem familyEducationRequiresBudgetAndCatalogue (plan services procurement budget : Bool)
    (h : PlanningComplete plan services procurement budget) :
    procurement = true ∧ budget = true :=
  h.2.2

example : PlanningComplete true true true true := by unfold PlanningComplete; decide
example : ¬ PlanningComplete true true true false := by unfold PlanningComplete; decide

/- 原文
第十条　中小学校、幼儿园应当建立健全家庭教育指导服务工作制度，将家庭教育指导服务纳入工作计划，建立家长学校及家庭教育指导工作队伍，开展家庭教育指导服务活动。
中小学校、幼儿园应当将家庭教育指导服务工作纳入教职工业务培训内容，并将教师开展家庭教育讲座、家庭教育指导服务等计入工作量。
-/

/- 中小学和幼儿园的家庭教育组织保障。建立指导服务制度、计划、家长学校和指导队伍，开展活动，同时纳入教职工培训并计入教师工作量。 -/
def SchoolSupportComplete
    (system plan parentSchool guidanceTeam activities staffTraining workloadCredit : Bool) : Prop :=
  system = true ∧ plan = true ∧ parentSchool = true ∧ guidanceTeam = true ∧
    activities = true ∧ staffTraining = true ∧ workloadCredit = true

theorem teacherSupportRequiresTrainingAndWorkloadCredit
    (system plan parentSchool guidanceTeam activities training credit : Bool)
    (h : SchoolSupportComplete system plan parentSchool guidanceTeam activities training credit) :
    training = true ∧ credit = true :=
  h.2.2.2.2.2

example : SchoolSupportComplete true true true true true true true := by unfold SchoolSupportComplete; decide
example : ¬ SchoolSupportComplete true true true true true true false := by unfold SchoolSupportComplete; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区家庭教育促进条例»
