import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第五条（节选）　县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0534e4eb8b9b_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"])
theorem rule_0534e4eb8b9b_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0534e4eb8b9b_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_0534e4eb8b9b_5]
example : jurisdiction_0534e4eb8b9b_5 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_0534e4eb8b9b_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0534e4eb8b9b_5 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_0534e4eb8b9b_5 false "人民政府" "机关本身" "县级" = false := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第五条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_94404d7f15c9_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_94404d7f15c9_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_94404d7f15c9_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_94404d7f15c9_5]
example : jurisdiction_94404d7f15c9_5 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_94404d7f15c9_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_94404d7f15c9_5 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_94404d7f15c9_5 false "人民政府" "机关本身" "乡" = false := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第七条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_94404d7f15c9_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_94404d7f15c9_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_94404d7f15c9_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_94404d7f15c9_7]
example : jurisdiction_94404d7f15c9_7 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_94404d7f15c9_7 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_94404d7f15c9_7 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_94404d7f15c9_7 false "人民政府" "机关本身" "乡" = false := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第十七条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_94404d7f15c9_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_94404d7f15c9_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_94404d7f15c9_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_94404d7f15c9_17]
example : jurisdiction_94404d7f15c9_17 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_94404d7f15c9_17 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_94404d7f15c9_17 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_94404d7f15c9_17 false "人民政府" "机关本身" "省" = false := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第十八条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_94404d7f15c9_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_94404d7f15c9_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_94404d7f15c9_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_94404d7f15c9_18]
example : jurisdiction_94404d7f15c9_18 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_94404d7f15c9_18 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_94404d7f15c9_18 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_94404d7f15c9_18 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第十四条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_01a0511e2fc0_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_01a0511e2fc0_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_01a0511e2fc0_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_01a0511e2fc0_14]
example : jurisdiction_01a0511e2fc0_14 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_01a0511e2fc0_14 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_01a0511e2fc0_14 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_01a0511e2fc0_14 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
