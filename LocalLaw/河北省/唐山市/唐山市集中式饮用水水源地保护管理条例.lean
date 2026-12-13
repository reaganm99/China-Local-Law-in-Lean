import Std

/- 《唐山市集中式饮用水水源地保护管理条例》
唐山市人民代表大会 · 索引公布日 2025-06-03，施行日 2025-06-03
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市集中式饮用水水源地保护管理条例»

/- 原文
第四条　市、县级人民政府统筹做好本行政区域内集中式饮用水水源地的保护管理工作，将其纳入国民经济和社会发展规划、国土空间规划和水资源综合规划，建立健全部门联动和重大事项会商机制，加大投入，将保护经费纳入本级财政预算。
乡镇人民政府、街道办事处依法组织开展本辖区内集中式饮用水水源地的保护管理工作。
-/

/- 市县两级规划与财政预算。将集中式饮用水水源地保护管理纳入三类规划，并将保护经费纳入本级财政预算 -/
def plansAndBudget (development spatial water budget : Bool) : Bool :=
  development && spatial && water && budget

theorem budgetIncluded {development spatial water budget : Bool}
    (h : plansAndBudget development spatial water budget = true) :
    budget = true := by
  cases budget <;> simp [plansAndBudget] at h ⊢

example : plansAndBudget true true true true = true := by decide
example : plansAndBudget true true true false = false := by decide

/- 原文
第三十条　违反本条例规定，造成饮用水水源污染或者生态破坏的，应当依法承担损害赔偿责任，赔偿费用包括：消除污染、修复生态环境、修复期间服务功能的损失、生态环境功能永久性损害造成的损失以及生态环境损害赔偿调查、鉴定评估等费用。
市、县级人民政府及其有关部门应当建立饮用水水源损害赔偿磋商工作机制，研究制定磋商规则，明确磋商主体、程序、司法确认和保障措施等。
因饮用水水源污染、生态破坏受到损害的单位和个人，有权依法要求污染者承担停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失等民事责任。
-/

/- 饮用水水源损害赔偿责任。违反条例并造成饮用水水源污染或者生态破坏的，触发依法承担损害赔偿责任的条件 -/
def compensationLiability (violation pollution ecologicalDamage : Bool) : Bool :=
  violation && (pollution || ecologicalDamage)

theorem ecologicalDamageTriggersLiability (pollution : Bool) :
    compensationLiability true pollution true = true := by
  cases pollution <;> decide

example : compensationLiability true false true = true := by decide
example : compensationLiability false true true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市集中式饮用水水源地保护管理条例»
