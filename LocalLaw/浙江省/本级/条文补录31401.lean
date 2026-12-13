import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第六条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_f257573178d3_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_f257573178d3_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f257573178d3_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_f257573178d3_6]
example : jurisdiction_f257573178d3_6 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_f257573178d3_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_f257573178d3_6 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_f257573178d3_6 false "人民政府" "机关本身" "省" = false := by decide

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第四十一条（节选）　各级人民政府工作人员
本地机关的归属和特定职务
-/
def jurisdiction_1987789056d3_41 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "工作人员" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_1987789056d3_41 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1987789056d3_41 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "工作人员" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_1987789056d3_41]
example : jurisdiction_1987789056d3_41 true "人民政府" "工作人员" "乡级" = true := by decide
example : jurisdiction_1987789056d3_41 true "人民政府" "工作人员" "其他层级" = false := by decide
example : jurisdiction_1987789056d3_41 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_1987789056d3_41 false "人民政府" "工作人员" "乡级" = false := by decide

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第四条（节选）　省人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_79caa0aa885c_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"])
theorem rule_79caa0aa885c_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_79caa0aa885c_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_79caa0aa885c_4]
example : jurisdiction_79caa0aa885c_4 true "人民代表大会" "常务委员会" "省" = true := by decide
example : jurisdiction_79caa0aa885c_4 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_79caa0aa885c_4 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_79caa0aa885c_4 false "人民代表大会" "常务委员会" "省" = false := by decide

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_c378060d1ceb_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_c378060d1ceb_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c378060d1ceb_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_c378060d1ceb_2]
example : jurisdiction_c378060d1ceb_2 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_c378060d1ceb_2 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c378060d1ceb_2 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_c378060d1ceb_2 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第五十三条（节选）　本级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_7dd7269b174e_53 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"])
theorem rule_7dd7269b174e_53 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7dd7269b174e_53 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_7dd7269b174e_53]
example : jurisdiction_7dd7269b174e_53 true "人民代表大会" "代表" "本级" = true := by decide
example : jurisdiction_7dd7269b174e_53 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_7dd7269b174e_53 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_7dd7269b174e_53 false "人民代表大会" "代表" "本级" = false := by decide

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第五条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_148161758c79_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_148161758c79_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_148161758c79_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_148161758c79_5]
example : jurisdiction_148161758c79_5 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_148161758c79_5 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_148161758c79_5 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_148161758c79_5 false "人民政府" "行政首长" "乡级" = false := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十一条（节选）　自治县人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_c36d7bfedabb_81 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["自治县"])
theorem rule_c36d7bfedabb_81 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c36d7bfedabb_81 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["自治县"] := by
  simp [jurisdiction_c36d7bfedabb_81]
example : jurisdiction_c36d7bfedabb_81 true "人民代表大会" "机关本身" "自治县" = true := by decide
example : jurisdiction_c36d7bfedabb_81 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c36d7bfedabb_81 true "人民代表大会" "其他职务" "自治县" = false := by decide
example : jurisdiction_c36d7bfedabb_81 false "人民代表大会" "机关本身" "自治县" = false := by decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第十二条（节选）　县级人民政府民政部门
本地机关的归属和特定职务
-/
def jurisdiction_f99aa438d81a_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "民政部门" ∧ level ∈ ["县级"])
theorem rule_f99aa438d81a_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f99aa438d81a_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "民政部门" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_f99aa438d81a_12]
example : jurisdiction_f99aa438d81a_12 true "人民政府" "民政部门" "县级" = true := by decide
example : jurisdiction_f99aa438d81a_12 true "人民政府" "民政部门" "其他层级" = false := by decide
example : jurisdiction_f99aa438d81a_12 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_f99aa438d81a_12 false "人民政府" "民政部门" "县级" = false := by decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第五条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_95084866da84_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_95084866da84_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_95084866da84_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_95084866da84_5]
example : jurisdiction_95084866da84_5 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_95084866da84_5 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_95084866da84_5 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_95084866da84_5 false "人民政府" "行政首长" "乡级" = false := by decide

end LocalLaw.Supplement
