import Std

/- 《甘孜藏族自治州饮用水水源保护条例》
甘孜藏族自治州人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-03-11
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
-/

namespace LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州饮用水水源保护条例»

/- 原文
第五条　自治州、县（市）人民政府负责本行政区域内饮用水水源的保护和管理工作，应当将饮用水水源保护纳入当地国民经济和社会发展规划、国土空间规划和水资源综合规划，并将饮用水水源保护经费纳入本级预算，加大对饮用水水源保护工作的投入，建立健全饮用水水源保护部门联动制度和重大事项会商机制，落实饮用水水源安全监管、检查巡查制度，实行目标责任制和考核评价制度。
乡（镇）人民政府、街道办事处根据各自职责做好本行政区域内饮用水水源保护相关工作。
-/

/- 州、县（市）人民政府的规划与预算义务。饮用水水源保护应纳入三类规划，保护经费应纳入本级预算。 -/
def planningBudgetMet (development spatial water budget : Bool) : Bool :=
  development && spatial && water && budget

theorem planning_without_budget_fails (development spatial water : Bool) :
    planningBudgetMet development spatial water false = false := by
  simp [planningBudgetMet]

example : planningBudgetMet true true true true = true := by decide
example : planningBudgetMet true true false true = false := by decide

/- 原文
第十四条　自治州、县（市）人民政府应当按照权责统一、合理补偿和谁受益、谁补偿的原则，建立健全财政纵向补偿、县（市）间横向补偿和市场机制补偿等饮用水水源地生态保护补偿机制，鼓励探索资金补偿、对口协作、产业转移、人才培训、共建园区、购买生态产品和服务等多元化补偿方式，促进饮用水水源保护区和相关地区的协调发展。
-/

/- 州、县（市）人民政府的生态保护补偿机制。财政纵向补偿、县（市）间横向补偿和市场机制补偿是条文明列的机制；多元化补偿方式属于鼓励探索事项。 -/
def listedCompensationMechanisms (fiscalVertical interCounty market : Bool) : Bool :=
  fiscalVertical && interCounty && market

theorem listed_mechanisms_need_horizontal (vertical market : Bool) :
    listedCompensationMechanisms vertical false market = false := by
  simp [listedCompensationMechanisms]

example : listedCompensationMechanisms true true true = true := by decide
example : listedCompensationMechanisms true false true = false := by decide

end LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州饮用水水源保护条例»
