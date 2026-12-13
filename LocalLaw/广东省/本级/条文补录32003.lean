import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第五条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_39cdaeadabad_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_39cdaeadabad_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_39cdaeadabad_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_39cdaeadabad_5]
example : jurisdiction_39cdaeadabad_5 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_39cdaeadabad_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_39cdaeadabad_5 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_39cdaeadabad_5 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第二十五条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_39cdaeadabad_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_39cdaeadabad_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_39cdaeadabad_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_39cdaeadabad_25]
example : jurisdiction_39cdaeadabad_25 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_39cdaeadabad_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_39cdaeadabad_25 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_39cdaeadabad_25 false "人民政府" "机关本身" "省" = false := by decide

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第十八条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_310e80837642_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_310e80837642_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_310e80837642_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_310e80837642_18]
example : jurisdiction_310e80837642_18 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_310e80837642_18 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_310e80837642_18 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_310e80837642_18 false "人民政府" "机关本身" "当地" = false := by decide

end LocalLaw.Supplement
