import Std

/- 《赣南脐橙保护条例》
赣州市人民代表大会常务委员会 · 索引公布日 2023-10-12，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
-/

namespace LocalLaw.«江西省».«赣州市».«赣南脐橙保护条例»

/- 原文
第四条　市、县（市、区）人民政府应当将赣南脐橙产业发展与保护纳入本级国民经济和社会发展规划，将赣南脐橙产业发展资金列入本级财政预算，建立健全协调机制，制定和完善政策措施，研究解决重大问题。
乡（镇）人民政府、街道办事处应当做好本辖区内的赣南脐橙产业发展与保护工作，协助县（市、区）有关部门做好新开发脐橙果园（含恢复重建）联审联办、柑橘黄龙病防控等工作，依法制止损害赣南脐橙产业发展与保护的违法行为并配合相关部门调查处理。
村（居）民委员会应当在乡（镇）人民政府、街道办事处的指导下做好相关工作，依法将赣南脐橙产业发展与保护工作的要求纳入村规民约、居民公约，发现相关违法行为，应当及时劝导并向乡（镇）人民政府、街道办事处报告。
-/

/- 第一款市、县（市、区）政府的规划及预算义务。产业发展与保护纳入本级发展规划，产业发展资金纳入本级财政预算 -/
def orangePlanningAndBudgetComplete (plan budget : Bool) : Bool :=
  plan && budget

theorem planAloneInsufficient (plan budget : Bool) (missingBudget : budget = false) :
    orangePlanningAndBudgetComplete plan budget = false := by
  simp [orangePlanningAndBudgetComplete, missingBudget]

example : orangePlanningAndBudgetComplete true true = true := by decide
example : orangePlanningAndBudgetComplete true false = false := by decide

/- 原文
第四十条　本条例所称的赣南脐橙，是指在赣州市辖区内生产的，其产品质量符合赣南脐橙国家、地方标准的脐橙果品；赣南脐橙产业，包括苗木繁育、果树管理、果品加工销售等全链条生产经营活动。
本条例所称的赣南脐橙品牌，包括“赣南脐橙”特定产品名称、赣南脐橙地理标志证明商标和地理标志专用标志。
-/

/- 第一款赣南脐橙果品定义。在赣州市辖区内生产的脐橙果品，且产品质量符合有关国家和地方标准 -/
def isGannanOrange (navelOrange localProduction nationalQuality localQuality : Bool) : Bool :=
  navelOrange && localProduction && nationalQuality && localQuality

theorem outsideGanzhouExcluded (fruit localProduction nationalQuality localQuality : Bool)
    (h : localProduction = false) :
    isGannanOrange fruit localProduction nationalQuality localQuality = false := by
  simp [isGannanOrange, h]

example : isGannanOrange true true true true = true := by decide
example : isGannanOrange true false true true = false := by decide

end LocalLaw.«江西省».«赣州市».«赣南脐橙保护条例»
