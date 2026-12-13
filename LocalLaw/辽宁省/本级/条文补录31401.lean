import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第三十五条（节选）　省人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_0021bdbda01c_35 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"])
theorem rule_0021bdbda01c_35 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0021bdbda01c_35 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0021bdbda01c_35]
example : jurisdiction_0021bdbda01c_35 true "人民代表大会" "常务委员会" "省" = true := by decide
example : jurisdiction_0021bdbda01c_35 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_0021bdbda01c_35 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_0021bdbda01c_35 false "人民代表大会" "常务委员会" "省" = false := by decide

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二十五条（节选）　乡、镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_645dd113abd4_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_645dd113abd4_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_645dd113abd4_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_645dd113abd4_25]
example : jurisdiction_645dd113abd4_25 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_645dd113abd4_25 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_645dd113abd4_25 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_645dd113abd4_25 false "人民代表大会" "代表" "乡" = false := by decide

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二十六条（节选）　乡、镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_645dd113abd4_26 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_645dd113abd4_26 (withinArea : Bool) (body seat level : String) :
    jurisdiction_645dd113abd4_26 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_645dd113abd4_26]
example : jurisdiction_645dd113abd4_26 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_645dd113abd4_26 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_645dd113abd4_26 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_645dd113abd4_26 false "人民代表大会" "代表" "乡" = false := by decide

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第三十一条（节选）　乡、镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_645dd113abd4_31 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_645dd113abd4_31 (withinArea : Bool) (body seat level : String) :
    jurisdiction_645dd113abd4_31 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_645dd113abd4_31]
example : jurisdiction_645dd113abd4_31 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_645dd113abd4_31 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_645dd113abd4_31 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_645dd113abd4_31 false "人民代表大会" "代表" "乡" = false := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_43e1d2b81e64_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_43e1d2b81e64_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_43e1d2b81e64_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_43e1d2b81e64_2]
example : jurisdiction_43e1d2b81e64_2 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_43e1d2b81e64_2 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_43e1d2b81e64_2 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_43e1d2b81e64_2 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四十三条（节选）　省人民代表大会常务委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_43e1d2b81e64_43 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会组成人员" ∧ level ∈ ["省"])
theorem rule_43e1d2b81e64_43 (withinArea : Bool) (body seat level : String) :
    jurisdiction_43e1d2b81e64_43 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_43e1d2b81e64_43]
example : jurisdiction_43e1d2b81e64_43 true "人民代表大会" "常务委员会组成人员" "省" = true := by decide
example : jurisdiction_43e1d2b81e64_43 true "人民代表大会" "常务委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_43e1d2b81e64_43 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_43e1d2b81e64_43 false "人民代表大会" "常务委员会组成人员" "省" = false := by decide

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二十八条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_6624395082bc_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_6624395082bc_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6624395082bc_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_6624395082bc_28]
example : jurisdiction_6624395082bc_28 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_6624395082bc_28 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_6624395082bc_28 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_6624395082bc_28 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第四条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_6d71afaefa2a_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_6d71afaefa2a_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6d71afaefa2a_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_6d71afaefa2a_4]
example : jurisdiction_6d71afaefa2a_4 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_6d71afaefa2a_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_6d71afaefa2a_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_6d71afaefa2a_4 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
