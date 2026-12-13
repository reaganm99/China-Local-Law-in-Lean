import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第六条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_6946faa686b2_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_6946faa686b2_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6946faa686b2_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_6946faa686b2_6]
example : jurisdiction_6946faa686b2_6 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_6946faa686b2_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_6946faa686b2_6 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_6946faa686b2_6 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第二十条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_6946faa686b2_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_6946faa686b2_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6946faa686b2_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_6946faa686b2_20]
example : jurisdiction_6946faa686b2_20 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_6946faa686b2_20 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_6946faa686b2_20 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_6946faa686b2_20 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
