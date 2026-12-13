import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第四十七条（节选）　乡镇人民代表大会主席
本地机关的归属和特定职务
-/
def jurisdiction_1c91a4cc3275_47 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["乡", "镇"])
theorem rule_1c91a4cc3275_47 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1c91a4cc3275_47 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_1c91a4cc3275_47]
example : jurisdiction_1c91a4cc3275_47 true "人民代表大会" "主席" "乡" = true := by decide
example : jurisdiction_1c91a4cc3275_47 true "人民代表大会" "主席" "其他层级" = false := by decide
example : jurisdiction_1c91a4cc3275_47 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_1c91a4cc3275_47 false "人民代表大会" "主席" "乡" = false := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_12b985e4e692_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_12b985e4e692_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_12b985e4e692_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_12b985e4e692_2]
example : jurisdiction_12b985e4e692_2 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_12b985e4e692_2 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_12b985e4e692_2 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_12b985e4e692_2 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第十一条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_b231509666f4_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_b231509666f4_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_b231509666f4_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_b231509666f4_11]
example : jurisdiction_b231509666f4_11 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_b231509666f4_11 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_b231509666f4_11 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_b231509666f4_11 false "人民政府" "机关本身" "省" = false := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第九条（节选）　县级以上人民政府
县级以上机关的属地与职能
-/
def jurisdiction_d2738782f38e_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_d2738782f38e_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d2738782f38e_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_d2738782f38e_9]
example : jurisdiction_d2738782f38e_9 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_d2738782f38e_9 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d2738782f38e_9 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_d2738782f38e_9 false "人民政府" "机关本身" "县级" = false := by decide

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第九条（节选）　各级人民政府主要负责人
本地机关的归属和特定职务
-/
def jurisdiction_2c9bd9d35166_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_2c9bd9d35166_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2c9bd9d35166_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "主要负责人" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_2c9bd9d35166_9]
example : jurisdiction_2c9bd9d35166_9 true "人民政府" "主要负责人" "乡级" = true := by decide
example : jurisdiction_2c9bd9d35166_9 true "人民政府" "主要负责人" "其他层级" = false := by decide
example : jurisdiction_2c9bd9d35166_9 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_2c9bd9d35166_9 false "人民政府" "主要负责人" "乡级" = false := by decide

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第三十条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_f2dfcc3c08bb_30 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_f2dfcc3c08bb_30 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f2dfcc3c08bb_30 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_f2dfcc3c08bb_30]
example : jurisdiction_f2dfcc3c08bb_30 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_f2dfcc3c08bb_30 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_f2dfcc3c08bb_30 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_f2dfcc3c08bb_30 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
