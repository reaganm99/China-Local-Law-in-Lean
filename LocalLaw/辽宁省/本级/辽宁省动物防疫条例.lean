import Std

/- 《辽宁省动物防疫条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2015-11-27，施行日 2016-02-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省动物防疫条例»

/- 原文
第四条　县以上兽医主管部门负责动物防疫工作。
发展改革、财政、公安、卫生计生、林业、食品药品监管、人社、交通、环保、出入境检验检疫等部门按照各自的职责做好动物防疫相关工作。
-/

/- 主管部门和有关部门的职责。县以上兽医主管部门负责本项行政工作。其他有关部门按各自职责办理相关工作。 -/
inductive DepartmentRole where
  | veterinaryAuthority
  | relatedDepartment

def assignedDuty (role : DepartmentRole) (countyOrAbove withinOwnRemit : Bool) : Bool :=
  match role with
  | .veterinaryAuthority => countyOrAbove
  | .relatedDepartment => withinOwnRemit

theorem allocated_duties (level remit : Bool) :
    assignedDuty .veterinaryAuthority level remit = level ∧
    assignedDuty .relatedDepartment level remit = remit := by
  exact ⟨rfl, rfl⟩

example : assignedDuty .veterinaryAuthority true false = true := by decide
example : assignedDuty .relatedDepartment true false = false := by decide

/- 原文
第三十六条　乡镇人民政府、涉农街道办事处应当经县兽医主管部门审核同意聘用村级动物防疫员，并为村级动物防疫员提供必要的防疫经费和器材。
县以上人民政府应当保障村级动物防疫员所需工作补贴经费，逐步提高村级动物防疫员工作补贴标准。
-/

/- 人员聘用审核与补贴预算。乡镇政府和涉农街道聘用村级人员须获县级主管部门审核同意。县以上政府保障工作补贴资金。 -/
def hiringRoute (townshipOrAgriculturalStreet countyApproval : Bool) : Bool :=
  townshipOrAgriculturalStreet && countyApproval

def allowanceBudgetDuty (government countyOrAbove : Bool) : Bool :=
  government && countyOrAbove

theorem approval_and_budget_responsibilities (localBody approval government countyOrAbove : Bool) :
    (hiringRoute localBody approval = true ↔ localBody = true ∧ approval = true) ∧
    (allowanceBudgetDuty government countyOrAbove = true ↔ government = true ∧ countyOrAbove = true) := by
  simp [hiringRoute, allowanceBudgetDuty]

example : hiringRoute true true = true ∧ allowanceBudgetDuty true true = true := by decide
example : hiringRoute true false = false ∧ allowanceBudgetDuty true false = false := by decide
example : allowanceBudgetDuty false true = false := by rfl

end LocalLaw.«辽宁省».«本级».«辽宁省动物防疫条例»
