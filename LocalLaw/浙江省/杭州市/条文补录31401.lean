import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第七条（节选）　市政府
地方机关的辖区与机构类别
-/
def jurisdiction_e7856c8760e3_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_e7856c8760e3_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e7856c8760e3_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_e7856c8760e3_7]
example : jurisdiction_e7856c8760e3_7 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_e7856c8760e3_7 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e7856c8760e3_7 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_e7856c8760e3_7 false "人民政府" "机关本身" "市" = false := by decide

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第七条（节选）　本级人民政府各部门
本地机关的归属和特定职务
-/
def jurisdiction_1fa10459c64f_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "各部门" ∧ level ∈ ["本级"])
theorem rule_1fa10459c64f_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1fa10459c64f_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "各部门" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_1fa10459c64f_7]
example : jurisdiction_1fa10459c64f_7 true "人民政府" "各部门" "本级" = true := by decide
example : jurisdiction_1fa10459c64f_7 true "人民政府" "各部门" "其他层级" = false := by decide
example : jurisdiction_1fa10459c64f_7 true "人民政府" "其他职务" "本级" = false := by decide
example : jurisdiction_1fa10459c64f_7 false "人民政府" "各部门" "本级" = false := by decide

end LocalLaw.Supplement
