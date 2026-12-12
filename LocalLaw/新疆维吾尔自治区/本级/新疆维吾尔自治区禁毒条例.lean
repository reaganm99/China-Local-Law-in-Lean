import Std

/- 《新疆维吾尔自治区禁毒条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-10-05，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区禁毒条例»

/- 原文
第四条　县级以上人民政府应当将禁毒工作纳入国民经济和社会发展规划，所需经费列入本级财政预算。
乡镇人民政府、街道办事处根据禁毒工作需要明确禁毒工作的机构和人员，并依法做好禁毒宣传教育、社区戒毒和社区康复、社会面吸毒人员的服务管理等工作。
村民委员会、居民委员会应当协助做好禁毒相关工作，并根据工作需要确定禁毒联络员。
-/

/- 第一款，县级以上人民政府发展规划与财政预算。县级以上人民政府应当纳入发展规划并将经费列入本级财政预算。 -/
def article4MeetsPlanningAndBudget (inPlan inOwnBudget : Bool) : Bool :=
  inPlan && inOwnBudget

theorem article4_missing_budget (inPlan : Bool) :
    article4MeetsPlanningAndBudget inPlan false = false := by
  simp [article4MeetsPlanningAndBudget]

example : article4MeetsPlanningAndBudget true true = true := by decide
example : article4MeetsPlanningAndBudget true false = false := by decide

/- 原文
第十二条　县级以上人民政府教育行政部门应当将禁毒知识纳入教育、教学内容，指导和督促学校开展毒品预防教育工作；推进青少年毒品预防教育数字化平台应用，加强毒品预防教育师资队伍建设。学校应当针对不同年龄阶段学生的心理特点和认知规律，组织开展禁毒教育活动。
公安、司法行政、卫生健康、市场监督管理等部门应当协助教育行政部门和学校开展禁毒宣传教育。
-/

/- 第一款，教育行政部门的教育、教学内容和学校工作指导。县级以上人民政府教育行政部门须纳入教育教学内容，并指导和督促学校开展预防教育。 -/
def article12MeetsContentAndGuidance (included guided supervised : Bool) : Bool :=
  included && guided && supervised

theorem article12_supervision_required (included guided : Bool) :
    article12MeetsContentAndGuidance included guided false = false := by
  simp [article12MeetsContentAndGuidance]

example : article12MeetsContentAndGuidance true true true = true := by decide
example : article12MeetsContentAndGuidance true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区禁毒条例»
