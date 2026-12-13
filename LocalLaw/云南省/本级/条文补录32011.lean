import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第十二条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e58606bd90ad_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_e58606bd90ad_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e58606bd90ad_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_e58606bd90ad_12]
example : jurisdiction_e58606bd90ad_12 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_e58606bd90ad_12 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e58606bd90ad_12 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_e58606bd90ad_12 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第八条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d16edf810fe1_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_d16edf810fe1_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d16edf810fe1_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_d16edf810fe1_8]
example : jurisdiction_d16edf810fe1_8 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_d16edf810fe1_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d16edf810fe1_8 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_d16edf810fe1_8 false "人民政府" "机关本身" "乡" = false := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第二十一条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d16edf810fe1_21 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_d16edf810fe1_21 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d16edf810fe1_21 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_d16edf810fe1_21]
example : jurisdiction_d16edf810fe1_21 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_d16edf810fe1_21 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d16edf810fe1_21 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_d16edf810fe1_21 false "人民政府" "机关本身" "乡" = false := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第八条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_18edefbcb7cf_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_18edefbcb7cf_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_18edefbcb7cf_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_18edefbcb7cf_8]
example : jurisdiction_18edefbcb7cf_8 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_18edefbcb7cf_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_18edefbcb7cf_8 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_18edefbcb7cf_8 false "人民政府" "机关本身" "市" = false := by decide

end LocalLaw.Supplement
