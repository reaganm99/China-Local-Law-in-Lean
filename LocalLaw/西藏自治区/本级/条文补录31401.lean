import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第二条（节选）　自治区人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_015693da6be6_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["自治区"])
theorem rule_015693da6be6_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_015693da6be6_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_015693da6be6_2]
example : jurisdiction_015693da6be6_2 true "人民代表大会" "常务委员会" "自治区" = true := by decide
example : jurisdiction_015693da6be6_2 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_015693da6be6_2 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_015693da6be6_2 false "人民代表大会" "常务委员会" "自治区" = false := by decide

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第三条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_f30a440b444a_3 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_f30a440b444a_3 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f30a440b444a_3 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_f30a440b444a_3]
example : jurisdiction_f30a440b444a_3 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_f30a440b444a_3 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_f30a440b444a_3 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_f30a440b444a_3 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第十四条（节选）　自治区人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_0e96f363da99_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["自治区"])
theorem rule_0e96f363da99_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0e96f363da99_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_0e96f363da99_14]
example : jurisdiction_0e96f363da99_14 true "人民代表大会" "常务委员会" "自治区" = true := by decide
example : jurisdiction_0e96f363da99_14 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_0e96f363da99_14 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_0e96f363da99_14 false "人民代表大会" "常务委员会" "自治区" = false := by decide

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第十六条（节选）　自治区人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_0e96f363da99_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["自治区"])
theorem rule_0e96f363da99_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0e96f363da99_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_0e96f363da99_16]
example : jurisdiction_0e96f363da99_16 true "人民代表大会" "常务委员会" "自治区" = true := by decide
example : jurisdiction_0e96f363da99_16 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_0e96f363da99_16 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_0e96f363da99_16 false "人民代表大会" "常务委员会" "自治区" = false := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第七条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_9996afb87eda_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_9996afb87eda_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9996afb87eda_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_9996afb87eda_7]
example : jurisdiction_9996afb87eda_7 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_9996afb87eda_7 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_9996afb87eda_7 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_9996afb87eda_7 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第十一条（节选）　自治区人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_9996afb87eda_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["自治区"])
theorem rule_9996afb87eda_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9996afb87eda_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_9996afb87eda_11]
example : jurisdiction_9996afb87eda_11 true "人民政府" "农业农村主管部门" "自治区" = true := by decide
example : jurisdiction_9996afb87eda_11 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_9996afb87eda_11 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_9996afb87eda_11 false "人民政府" "农业农村主管部门" "自治区" = false := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第十五条（节选）　自治区人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_9996afb87eda_15 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["自治区"])
theorem rule_9996afb87eda_15 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9996afb87eda_15 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_9996afb87eda_15]
example : jurisdiction_9996afb87eda_15 true "人民政府" "农业农村主管部门" "自治区" = true := by decide
example : jurisdiction_9996afb87eda_15 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_9996afb87eda_15 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_9996afb87eda_15 false "人民政府" "农业农村主管部门" "自治区" = false := by decide

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第十六条（节选）　自治区人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_41dd7a62095c_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["自治区"])
theorem rule_41dd7a62095c_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_41dd7a62095c_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_41dd7a62095c_16]
example : jurisdiction_41dd7a62095c_16 true "人民代表大会" "代表" "自治区" = true := by decide
example : jurisdiction_41dd7a62095c_16 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_41dd7a62095c_16 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_41dd7a62095c_16 false "人民代表大会" "代表" "自治区" = false := by decide

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第十八条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_942944ab0fa6_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_942944ab0fa6_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_942944ab0fa6_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_942944ab0fa6_18]
example : jurisdiction_942944ab0fa6_18 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_942944ab0fa6_18 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_942944ab0fa6_18 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_942944ab0fa6_18 false "人民政府" "机关本身" "当地" = false := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第三十一条（节选）　自治区人民政府药品监督管理部门
本地机关的归属和特定职务
-/
def jurisdiction_bcd8c72adc58_31 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["自治区"])
theorem rule_bcd8c72adc58_31 (withinArea : Bool) (body seat level : String) :
    jurisdiction_bcd8c72adc58_31 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_bcd8c72adc58_31]
example : jurisdiction_bcd8c72adc58_31 true "人民政府" "药品监督管理部门" "自治区" = true := by decide
example : jurisdiction_bcd8c72adc58_31 true "人民政府" "药品监督管理部门" "其他层级" = false := by decide
example : jurisdiction_bcd8c72adc58_31 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_bcd8c72adc58_31 false "人民政府" "药品监督管理部门" "自治区" = false := by decide

end LocalLaw.Supplement
