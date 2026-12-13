import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第十条（节选）　县级以上地方人民政府有关部门
县级以上机关的属地与职能
-/
def jurisdiction_3aff882d0371_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_3aff882d0371_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3aff882d0371_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_3aff882d0371_10]
example : jurisdiction_3aff882d0371_10 true "人民政府" "有关部门" "县级" = true := by decide
example : jurisdiction_3aff882d0371_10 true "人民政府" "有关部门" "其他层级" = false := by decide
example : jurisdiction_3aff882d0371_10 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_3aff882d0371_10 false "人民政府" "有关部门" "县级" = false := by decide

end LocalLaw.Supplement
