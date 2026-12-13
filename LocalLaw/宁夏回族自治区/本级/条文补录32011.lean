import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第十六条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_256171ac2db3_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_256171ac2db3_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_256171ac2db3_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_256171ac2db3_16]
example : jurisdiction_256171ac2db3_16 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_256171ac2db3_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_256171ac2db3_16 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_256171ac2db3_16 false "人民政府" "机关本身" "乡" = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第十七条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_256171ac2db3_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_256171ac2db3_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_256171ac2db3_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_256171ac2db3_17]
example : jurisdiction_256171ac2db3_17 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_256171ac2db3_17 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_256171ac2db3_17 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_256171ac2db3_17 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二十条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_256171ac2db3_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_256171ac2db3_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_256171ac2db3_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_256171ac2db3_20]
example : jurisdiction_256171ac2db3_20 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_256171ac2db3_20 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_256171ac2db3_20 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_256171ac2db3_20 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第三十六条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_256171ac2db3_36 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_256171ac2db3_36 (withinArea : Bool) (body seat level : String) :
    jurisdiction_256171ac2db3_36 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_256171ac2db3_36]
example : jurisdiction_256171ac2db3_36 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_256171ac2db3_36 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_256171ac2db3_36 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_256171ac2db3_36 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第三条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d3b9d52bebc2_3 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_d3b9d52bebc2_3 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d3b9d52bebc2_3 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_d3b9d52bebc2_3]
example : jurisdiction_d3b9d52bebc2_3 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_d3b9d52bebc2_3 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d3b9d52bebc2_3 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_d3b9d52bebc2_3 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第十条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d3b9d52bebc2_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_d3b9d52bebc2_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d3b9d52bebc2_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_d3b9d52bebc2_10]
example : jurisdiction_d3b9d52bebc2_10 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_d3b9d52bebc2_10 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d3b9d52bebc2_10 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_d3b9d52bebc2_10 false "人民政府" "机关本身" "乡" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第十八条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d3b9d52bebc2_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_d3b9d52bebc2_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d3b9d52bebc2_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_d3b9d52bebc2_18]
example : jurisdiction_d3b9d52bebc2_18 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_d3b9d52bebc2_18 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d3b9d52bebc2_18 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_d3b9d52bebc2_18 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
