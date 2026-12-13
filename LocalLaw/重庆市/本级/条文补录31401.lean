import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第二十一条（节选）　本级人民代表大会主席
本地机关的归属和特定职务
-/
def jurisdiction_2469a33f4d6e_21 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["本级"])
theorem rule_2469a33f4d6e_21 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2469a33f4d6e_21 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_2469a33f4d6e_21]
example : jurisdiction_2469a33f4d6e_21 true "人民代表大会" "主席" "本级" = true := by decide
example : jurisdiction_2469a33f4d6e_21 true "人民代表大会" "主席" "其他层级" = false := by decide
example : jurisdiction_2469a33f4d6e_21 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_2469a33f4d6e_21 false "人民代表大会" "主席" "本级" = false := by decide

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第三十条（节选）　市人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_60e5784da9e6_30 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["市"])
theorem rule_60e5784da9e6_30 (withinArea : Bool) (body seat level : String) :
    jurisdiction_60e5784da9e6_30 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["市"] := by
  simp [jurisdiction_60e5784da9e6_30]
example : jurisdiction_60e5784da9e6_30 true "人民代表大会" "常委会" "市" = true := by decide
example : jurisdiction_60e5784da9e6_30 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_60e5784da9e6_30 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_60e5784da9e6_30 false "人民代表大会" "常委会" "市" = false := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第十八条（节选）　市人民政府组成人员
本地机关的归属和特定职务
-/
def jurisdiction_d51fe30272d4_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["市"])
theorem rule_d51fe30272d4_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d51fe30272d4_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["市"] := by
  simp [jurisdiction_d51fe30272d4_18]
example : jurisdiction_d51fe30272d4_18 true "人民政府" "组成人员" "市" = true := by decide
example : jurisdiction_d51fe30272d4_18 true "人民政府" "组成人员" "其他层级" = false := by decide
example : jurisdiction_d51fe30272d4_18 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_d51fe30272d4_18 false "人民政府" "组成人员" "市" = false := by decide

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十九条（节选）　各级人民政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_d6e6436cdffa_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_d6e6436cdffa_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d6e6436cdffa_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_d6e6436cdffa_19]
example : jurisdiction_d6e6436cdffa_19 true "人民政府" "卫生行政部门" "乡级" = true := by decide
example : jurisdiction_d6e6436cdffa_19 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_d6e6436cdffa_19 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_d6e6436cdffa_19 false "人民政府" "卫生行政部门" "乡级" = false := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第八条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_a76a38920ba6_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_a76a38920ba6_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a76a38920ba6_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_a76a38920ba6_8]
example : jurisdiction_a76a38920ba6_8 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_a76a38920ba6_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_a76a38920ba6_8 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_a76a38920ba6_8 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第十九条（节选）　本级人民代表大会各专门委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_a75e051f3c19_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"])
theorem rule_a75e051f3c19_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a75e051f3c19_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_a75e051f3c19_19]
example : jurisdiction_a75e051f3c19_19 true "人民代表大会" "各专门委员会组成人员" "本级" = true := by decide
example : jurisdiction_a75e051f3c19_19 true "人民代表大会" "各专门委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_a75e051f3c19_19 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_a75e051f3c19_19 false "人民代表大会" "各专门委员会组成人员" "本级" = false := by decide

end LocalLaw.Supplement
