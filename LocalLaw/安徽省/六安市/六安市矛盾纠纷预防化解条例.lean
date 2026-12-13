import Std

/- 《六安市矛盾纠纷预防化解条例》
六安市人民代表大会常务委员会 · 索引公布日 2026-01-08，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
-/

namespace LocalLaw.«安徽省».«六安市».«六安市矛盾纠纷预防化解条例»

/- 原文
第四条　统筹协调社会治安综合治理的部门（以下简称综治统筹协调部门）负责督促矛盾纠纷预防化解工作落实，推动预防化解影响稳定的社会矛盾和风险，协调行政机关、人民法院、人民检察院、仲裁机构、公证机构和调解组织等共同做好矛盾纠纷预防化解工作。
-/

/- 统筹协调部门职责。督促落实、推动预防化解相关矛盾风险、协调有关机构 -/
def coordinationDutiesComplete (supervision riskPrevention institutionalCoordination : Bool) : Bool := supervision && riskPrevention && institutionalCoordination
theorem coordinationDutiesCompleteRule : coordinationDutiesComplete true true false = false ∧ coordinationDutiesComplete true true true = true := by decide
example : coordinationDutiesComplete true true true = true := by decide
example : coordinationDutiesComplete false true true = false := by decide

/- 原文
第十三条　公安机关在办理治安、交通事故、轻微刑事等案件中，对符合条件的，可以协调当事人和解、调解。
在办理非警务事项的矛盾纠纷时，应当做好释法说理，引导当事人达成和解，对符合“警民联调”情形的，可以组织当事人调解。
-/

/- 非警务事项处理。符合警民联调情形时，可以组织当事人调解 -/
def mayArrangeJointMediation (nonPoliceDispute meetsJointCriteria : Bool) : Bool := nonPoliceDispute && meetsJointCriteria
theorem mayArrangeJointMediationRule : mayArrangeJointMediation true true = true ∧ mayArrangeJointMediation true false = false := by decide
example : mayArrangeJointMediation true true = true := by decide
example : mayArrangeJointMediation false true = false := by decide

end LocalLaw.«安徽省».«六安市».«六安市矛盾纠纷预防化解条例»
