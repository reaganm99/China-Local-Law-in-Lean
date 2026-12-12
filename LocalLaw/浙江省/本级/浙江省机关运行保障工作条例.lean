import Std

/- 《浙江省机关运行保障工作条例》
浙江省人民代表大会常务委员会 · 索引公布日 2023-11-24，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
-/

namespace LocalLaw.«浙江省».«本级».«浙江省机关运行保障工作条例»

/- 原文
第十九条　县级以上人民政府机关事务主管部门按照规定职责统一组织实施的机关用地规划利用、办公用房和周转住房配置及维修、公务用车配备及更新、办公区后勤服务、节能管理等机关运行保障事项，所需经费纳入本级机关事务主管部门的部门预算，并根据实际需求安排使用。
-/

/- 本级机关事务主管部门部门预算。县级以上主管部门按职责统一实施机关运行保障事项时，相应经费纳入本级部门预算，并按实际需求安排使用。 -/
def DepartmentBudgetTrigger (countyOrAbove prescribedDuty unifiedImplementation supportMatter : Bool) : Prop :=
  countyOrAbove = true ∧ prescribedDuty = true ∧ unifiedImplementation = true ∧ supportMatter = true

theorem no_unified_implementation_no_budget_trigger (supportMatter : Bool) :
    ¬ DepartmentBudgetTrigger true true false supportMatter := by
  intro qualifying
  exact Bool.noConfusion qualifying.2.2.1

example : DepartmentBudgetTrigger true true true true := by
  unfold DepartmentBudgetTrigger
  decide

example : ¬ DepartmentBudgetTrigger false true true true := by
  unfold DepartmentBudgetTrigger
  decide

/- 原文
第四十一条　县级以上人民政府机关事务主管部门、其他有关部门及其工作人员在机关运行保障工作中有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对负有责任的领导人员和其他直接责任人员依法给予处理。
-/

/- 机关运行保障工作中的人员责任。由有权机关依法处理负有责任的领导人员及其他直接责任人员。触发事由包括滥用职权、玩忽职守和徇私舞弊。 -/
def HandlingTrigger (coveredWork abuse neglect favoritism responsibleLeader otherDirectlyResponsible : Bool) : Prop :=
  coveredWork = true ∧ (abuse = true ∨ neglect = true ∨ favoritism = true) ∧
    (responsibleLeader = true ∨ otherDirectlyResponsible = true)

theorem misconduct_does_not_remove_responsibility_condition (neglect favoritism : Bool) :
    ¬ HandlingTrigger true true neglect favoritism false false := by
  intro qualifying
  rcases qualifying.2.2 with leader | directlyResponsible
  · exact Bool.noConfusion leader
  · exact Bool.noConfusion directlyResponsible

example : HandlingTrigger true false false true false true := by
  unfold HandlingTrigger
  decide

example : ¬ HandlingTrigger true false false false true false := by
  unfold HandlingTrigger
  decide

end LocalLaw.«浙江省».«本级».«浙江省机关运行保障工作条例»
