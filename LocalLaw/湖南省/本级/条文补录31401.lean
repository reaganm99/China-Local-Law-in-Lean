import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第十条（节选）　省人民代表大会专门委员会
本地机关的归属和特定职务
-/
def jurisdiction_78973d791531_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["省"])
theorem rule_78973d791531_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_78973d791531_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_78973d791531_10]
example : jurisdiction_78973d791531_10 true "人民代表大会" "专门委员会" "省" = true := by decide
example : jurisdiction_78973d791531_10 true "人民代表大会" "专门委员会" "其他层级" = false := by decide
example : jurisdiction_78973d791531_10 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_78973d791531_10 false "人民代表大会" "专门委员会" "省" = false := by decide

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二十五条（节选）　省人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_6b30b4b9e108_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"])
theorem rule_6b30b4b9e108_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6b30b4b9e108_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_6b30b4b9e108_25]
example : jurisdiction_6b30b4b9e108_25 true "人民代表大会" "常务委员会" "省" = true := by decide
example : jurisdiction_6b30b4b9e108_25 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_6b30b4b9e108_25 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_6b30b4b9e108_25 false "人民代表大会" "常务委员会" "省" = false := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第八条（节选）　各级人民政府的主要负责人
本地机关的归属和特定职务
-/
def jurisdiction_043552042f00_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_043552042f00_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_043552042f00_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_043552042f00_8]
example : jurisdiction_043552042f00_8 true "人民政府" "主要负责人" "乡级" = true := by decide
example : jurisdiction_043552042f00_8 true "人民政府" "主要负责人" "其他层级" = false := by decide
example : jurisdiction_043552042f00_8 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_043552042f00_8 false "人民政府" "主要负责人" "乡级" = false := by decide

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第三十一条（节选）　所在地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_f909db27834b_31 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"])
theorem rule_f909db27834b_31 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f909db27834b_31 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"] := by
  simp [jurisdiction_f909db27834b_31]
example : jurisdiction_f909db27834b_31 true "人民政府" "机关本身" "所在地" = true := by decide
example : jurisdiction_f909db27834b_31 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_f909db27834b_31 true "人民政府" "其他职务" "所在地" = false := by decide
example : jurisdiction_f909db27834b_31 false "人民政府" "机关本身" "所在地" = false := by decide

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第十六条（节选）　乡镇人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1d70a33be870_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_1d70a33be870_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1d70a33be870_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_1d70a33be870_16]
example : jurisdiction_1d70a33be870_16 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_1d70a33be870_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1d70a33be870_16 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_1d70a33be870_16 false "人民政府" "机关本身" "乡" = false := by decide

end LocalLaw.Supplement
