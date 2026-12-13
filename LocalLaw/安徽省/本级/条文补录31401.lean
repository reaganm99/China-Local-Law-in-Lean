import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第三十六条（节选）　省人民政府药品监督管理部门
本地机关的归属和特定职务
-/
def jurisdiction_bf5cddcf6d71_36 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"])
theorem rule_bf5cddcf6d71_36 (withinArea : Bool) (body seat level : String) :
    jurisdiction_bf5cddcf6d71_36 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_bf5cddcf6d71_36]
example : jurisdiction_bf5cddcf6d71_36 true "人民政府" "药品监督管理部门" "省" = true := by decide
example : jurisdiction_bf5cddcf6d71_36 true "人民政府" "药品监督管理部门" "其他层级" = false := by decide
example : jurisdiction_bf5cddcf6d71_36 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_bf5cddcf6d71_36 false "人民政府" "药品监督管理部门" "省" = false := by decide

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三十一条（节选）　乡镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_c2c6ff74b783_31 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_c2c6ff74b783_31 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c2c6ff74b783_31 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_c2c6ff74b783_31]
example : jurisdiction_c2c6ff74b783_31 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_c2c6ff74b783_31 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_c2c6ff74b783_31 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_c2c6ff74b783_31 false "人民代表大会" "代表" "乡" = false := by decide

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三十三条（节选）　乡镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_c2c6ff74b783_33 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_c2c6ff74b783_33 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c2c6ff74b783_33 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_c2c6ff74b783_33]
example : jurisdiction_c2c6ff74b783_33 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_c2c6ff74b783_33 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_c2c6ff74b783_33 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_c2c6ff74b783_33 false "人民代表大会" "代表" "乡" = false := by decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第一条（节选）　省人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_696ac2433f5d_1 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"])
theorem rule_696ac2433f5d_1 (withinArea : Bool) (body seat level : String) :
    jurisdiction_696ac2433f5d_1 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_696ac2433f5d_1]
example : jurisdiction_696ac2433f5d_1 true "人民代表大会" "常务委员会" "省" = true := by decide
example : jurisdiction_696ac2433f5d_1 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_696ac2433f5d_1 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_696ac2433f5d_1 false "人民代表大会" "常务委员会" "省" = false := by decide

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第一条（节选）　省人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_00c214b84e8b_1 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"])
theorem rule_00c214b84e8b_1 (withinArea : Bool) (body seat level : String) :
    jurisdiction_00c214b84e8b_1 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_00c214b84e8b_1]
example : jurisdiction_00c214b84e8b_1 true "人民代表大会" "常务委员会" "省" = true := by decide
example : jurisdiction_00c214b84e8b_1 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_00c214b84e8b_1 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_00c214b84e8b_1 false "人民代表大会" "常务委员会" "省" = false := by decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第十一条（节选）　乡镇人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_6cdff15f2dab_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_6cdff15f2dab_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6cdff15f2dab_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_6cdff15f2dab_11]
example : jurisdiction_6cdff15f2dab_11 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_6cdff15f2dab_11 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_6cdff15f2dab_11 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_6cdff15f2dab_11 false "人民政府" "机关本身" "乡" = false := by decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第十二条（节选）　县级人民政府自然资源主管部门
本地机关的归属和特定职务
-/
def jurisdiction_6cdff15f2dab_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "自然资源主管部门" ∧ level ∈ ["县级"])
theorem rule_6cdff15f2dab_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6cdff15f2dab_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "自然资源主管部门" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_6cdff15f2dab_12]
example : jurisdiction_6cdff15f2dab_12 true "人民政府" "自然资源主管部门" "县级" = true := by decide
example : jurisdiction_6cdff15f2dab_12 true "人民政府" "自然资源主管部门" "其他层级" = false := by decide
example : jurisdiction_6cdff15f2dab_12 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_6cdff15f2dab_12 false "人民政府" "自然资源主管部门" "县级" = false := by decide

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第四十条（节选）　本级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_18ed021294cb_40 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"])
theorem rule_18ed021294cb_40 (withinArea : Bool) (body seat level : String) :
    jurisdiction_18ed021294cb_40 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_18ed021294cb_40]
example : jurisdiction_18ed021294cb_40 true "人民代表大会" "代表" "本级" = true := by decide
example : jurisdiction_18ed021294cb_40 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_18ed021294cb_40 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_18ed021294cb_40 false "人民代表大会" "代表" "本级" = false := by decide

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第二十九条（节选）　所在地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_497408186716_29 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"])
theorem rule_497408186716_29 (withinArea : Bool) (body seat level : String) :
    jurisdiction_497408186716_29 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"] := by
  simp [jurisdiction_497408186716_29]
example : jurisdiction_497408186716_29 true "人民政府" "机关本身" "所在地" = true := by decide
example : jurisdiction_497408186716_29 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_497408186716_29 true "人民政府" "其他职务" "所在地" = false := by decide
example : jurisdiction_497408186716_29 false "人民政府" "机关本身" "所在地" = false := by decide

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第九条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_95cb8e645411_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_95cb8e645411_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_95cb8e645411_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_95cb8e645411_9]
example : jurisdiction_95cb8e645411_9 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_95cb8e645411_9 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_95cb8e645411_9 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_95cb8e645411_9 false "人民政府" "机关本身" "当地" = false := by decide

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第十七条（节选）　县级以上人民政府
县级以上机关的属地与职能
-/
def jurisdiction_03ed492b3fcc_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_03ed492b3fcc_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_03ed492b3fcc_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_03ed492b3fcc_17]
example : jurisdiction_03ed492b3fcc_17 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_03ed492b3fcc_17 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_03ed492b3fcc_17 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_03ed492b3fcc_17 false "人民政府" "机关本身" "县级" = false := by decide

end LocalLaw.Supplement
