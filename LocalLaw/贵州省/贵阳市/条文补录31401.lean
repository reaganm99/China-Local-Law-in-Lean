import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第二十八条（节选）　镇人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d95d3177fdf7_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["镇"])
theorem rule_d95d3177fdf7_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d95d3177fdf7_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["镇"] := by
  simp [jurisdiction_d95d3177fdf7_28]
example : jurisdiction_d95d3177fdf7_28 true "人民政府" "机关本身" "镇" = true := by decide
example : jurisdiction_d95d3177fdf7_28 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d95d3177fdf7_28 true "人民政府" "其他职务" "镇" = false := by decide
example : jurisdiction_d95d3177fdf7_28 false "人民政府" "机关本身" "镇" = false := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第四十四条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d95d3177fdf7_44 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_d95d3177fdf7_44 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d95d3177fdf7_44 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_d95d3177fdf7_44]
example : jurisdiction_d95d3177fdf7_44 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_d95d3177fdf7_44 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d95d3177fdf7_44 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_d95d3177fdf7_44 false "人民政府" "机关本身" "市" = false := by decide

end LocalLaw.Supplement
