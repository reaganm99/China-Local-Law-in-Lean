import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三十三条（节选）　乡镇人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_3763467d367c_33 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["乡", "镇"])
theorem rule_3763467d367c_33 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3763467d367c_33 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_3763467d367c_33]
example : jurisdiction_3763467d367c_33 true "人民代表大会" "主席团" "乡" = true := by decide
example : jurisdiction_3763467d367c_33 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_3763467d367c_33 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_3763467d367c_33 false "人民代表大会" "主席团" "乡" = false := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三十八条（节选）　乡镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_3763467d367c_38 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_3763467d367c_38 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3763467d367c_38 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_3763467d367c_38]
example : jurisdiction_3763467d367c_38 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_3763467d367c_38 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_3763467d367c_38 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_3763467d367c_38 false "人民代表大会" "代表" "乡" = false := by decide

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第四十八条（节选）　乡镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_3763467d367c_48 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_3763467d367c_48 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3763467d367c_48 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_3763467d367c_48]
example : jurisdiction_3763467d367c_48 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_3763467d367c_48 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_3763467d367c_48 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_3763467d367c_48 false "人民代表大会" "代表" "乡" = false := by decide

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三十五条（节选）　省人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_2bb9efee1002_35 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"])
theorem rule_2bb9efee1002_35 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2bb9efee1002_35 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_2bb9efee1002_35]
example : jurisdiction_2bb9efee1002_35 true "人民代表大会" "常委会" "省" = true := by decide
example : jurisdiction_2bb9efee1002_35 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_2bb9efee1002_35 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_2bb9efee1002_35 false "人民代表大会" "常委会" "省" = false := by decide

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第二十三条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_b0ec215c7918_23 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_b0ec215c7918_23 (withinArea : Bool) (body seat level : String) :
    jurisdiction_b0ec215c7918_23 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_b0ec215c7918_23]
example : jurisdiction_b0ec215c7918_23 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_b0ec215c7918_23 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_b0ec215c7918_23 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_b0ec215c7918_23 false "人民政府" "机关本身" "省" = false := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第十二条（节选）　省人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_3a76c6a7c110_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["省"])
theorem rule_3a76c6a7c110_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3a76c6a7c110_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_3a76c6a7c110_12]
example : jurisdiction_3a76c6a7c110_12 true "人民政府" "农业农村主管部门" "省" = true := by decide
example : jurisdiction_3a76c6a7c110_12 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_3a76c6a7c110_12 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_3a76c6a7c110_12 false "人民政府" "农业农村主管部门" "省" = false := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第二十五条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_3a76c6a7c110_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_3a76c6a7c110_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3a76c6a7c110_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_3a76c6a7c110_25]
example : jurisdiction_3a76c6a7c110_25 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_3a76c6a7c110_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_3a76c6a7c110_25 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_3a76c6a7c110_25 false "人民政府" "机关本身" "省" = false := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第七条（节选）　各级人民政府的主要负责人
本地机关的归属和特定职务
-/
def jurisdiction_87004d71769d_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_87004d71769d_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_87004d71769d_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_87004d71769d_7]
example : jurisdiction_87004d71769d_7 true "人民政府" "主要负责人" "乡级" = true := by decide
example : jurisdiction_87004d71769d_7 true "人民政府" "主要负责人" "其他层级" = false := by decide
example : jurisdiction_87004d71769d_7 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_87004d71769d_7 false "人民政府" "主要负责人" "乡级" = false := by decide

end LocalLaw.Supplement
