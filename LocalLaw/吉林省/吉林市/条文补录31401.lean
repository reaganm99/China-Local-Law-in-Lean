import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第五十六条（节选）　市人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_f5f90def05f0_56 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["市"])
theorem rule_f5f90def05f0_56 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f5f90def05f0_56 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["市"] := by
  simp [jurisdiction_f5f90def05f0_56]
example : jurisdiction_f5f90def05f0_56 true "人民代表大会" "常务委员会" "市" = true := by decide
example : jurisdiction_f5f90def05f0_56 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_f5f90def05f0_56 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_f5f90def05f0_56 false "人民代表大会" "常务委员会" "市" = false := by decide

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第二十五条（节选）　市人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_23b58d4111ba_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["市"])
theorem rule_23b58d4111ba_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_23b58d4111ba_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["市"] := by
  simp [jurisdiction_23b58d4111ba_25]
example : jurisdiction_23b58d4111ba_25 true "人民代表大会" "常务委员会" "市" = true := by decide
example : jurisdiction_23b58d4111ba_25 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_23b58d4111ba_25 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_23b58d4111ba_25 false "人民代表大会" "常务委员会" "市" = false := by decide

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第八条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_79a6d7b4b86b_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_79a6d7b4b86b_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_79a6d7b4b86b_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_79a6d7b4b86b_8]
example : jurisdiction_79a6d7b4b86b_8 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_79a6d7b4b86b_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_79a6d7b4b86b_8 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_79a6d7b4b86b_8 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
