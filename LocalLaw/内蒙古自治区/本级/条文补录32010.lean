import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二十条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1ea174deb3c7_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_1ea174deb3c7_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1ea174deb3c7_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_1ea174deb3c7_20]
example : jurisdiction_1ea174deb3c7_20 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_1ea174deb3c7_20 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1ea174deb3c7_20 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_1ea174deb3c7_20 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第六条（节选）　乡镇人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_54f2369f4c56_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_54f2369f4c56_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_54f2369f4c56_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_54f2369f4c56_6]
example : jurisdiction_54f2369f4c56_6 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_54f2369f4c56_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_54f2369f4c56_6 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_54f2369f4c56_6 false "人民政府" "机关本身" "乡" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第八条（节选）　旗县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_54f2369f4c56_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["旗县级"])
theorem rule_54f2369f4c56_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_54f2369f4c56_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["旗县级"] := by
  simp [jurisdiction_54f2369f4c56_8]
example : jurisdiction_54f2369f4c56_8 true "人民政府" "机关本身" "旗县级" = true := by decide
example : jurisdiction_54f2369f4c56_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_54f2369f4c56_8 true "人民政府" "其他职务" "旗县级" = false := by decide
example : jurisdiction_54f2369f4c56_8 false "人民政府" "机关本身" "旗县级" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第二十六条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_54f2369f4c56_26 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_54f2369f4c56_26 (withinArea : Bool) (body seat level : String) :
    jurisdiction_54f2369f4c56_26 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_54f2369f4c56_26]
example : jurisdiction_54f2369f4c56_26 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_54f2369f4c56_26 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_54f2369f4c56_26 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_54f2369f4c56_26 false "人民政府" "机关本身" "自治区" = false := by decide

end LocalLaw.Supplement
