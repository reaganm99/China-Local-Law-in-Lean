import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第五条（节选）　省人民政府公安机关
本地机关的归属和特定职务
-/
def jurisdiction_9a3a72d2880f_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "公安机关" ∧ level ∈ ["省"])
theorem rule_9a3a72d2880f_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9a3a72d2880f_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "公安机关" ∧ level ∈ ["省"] := by
  simp [jurisdiction_9a3a72d2880f_5]
example : jurisdiction_9a3a72d2880f_5 true "人民政府" "公安机关" "省" = true := by decide
example : jurisdiction_9a3a72d2880f_5 true "人民政府" "公安机关" "其他层级" = false := by decide
example : jurisdiction_9a3a72d2880f_5 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_9a3a72d2880f_5 false "人民政府" "公安机关" "省" = false := by decide

end LocalLaw.Supplement
