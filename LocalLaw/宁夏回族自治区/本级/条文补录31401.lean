import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十条（节选）　自治区人民政府药品监督管理部门
本地机关的归属和特定职务
-/
def jurisdiction_76a53ed93c63_30 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["自治区"])
theorem rule_76a53ed93c63_30 (withinArea : Bool) (body seat level : String) :
    jurisdiction_76a53ed93c63_30 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "药品监督管理部门" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_76a53ed93c63_30]
example : jurisdiction_76a53ed93c63_30 true "人民政府" "药品监督管理部门" "自治区" = true := by decide
example : jurisdiction_76a53ed93c63_30 true "人民政府" "药品监督管理部门" "其他层级" = false := by decide
example : jurisdiction_76a53ed93c63_30 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_76a53ed93c63_30 false "人民政府" "药品监督管理部门" "自治区" = false := by decide

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第十六条（节选）　自治区人民检察院检察长
本地机关的归属和特定职务
-/
def jurisdiction_68a99bfa92ab_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民检察院" ∧ seat = "检察长" ∧ level ∈ ["自治区"])
theorem rule_68a99bfa92ab_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_68a99bfa92ab_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民检察院" ∧ seat = "检察长" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_68a99bfa92ab_16]
example : jurisdiction_68a99bfa92ab_16 true "人民检察院" "检察长" "自治区" = true := by decide
example : jurisdiction_68a99bfa92ab_16 true "人民检察院" "检察长" "其他层级" = false := by decide
example : jurisdiction_68a99bfa92ab_16 true "人民检察院" "其他职务" "自治区" = false := by decide
example : jurisdiction_68a99bfa92ab_16 false "人民检察院" "检察长" "自治区" = false := by decide

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第十条（节选）　自治区人大常委会主任会议
本地机关的归属和特定职务
-/
def jurisdiction_400a51e4ba9e_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会主任会议" ∧ level ∈ ["自治区"])
theorem rule_400a51e4ba9e_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_400a51e4ba9e_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会主任会议" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_400a51e4ba9e_10]
example : jurisdiction_400a51e4ba9e_10 true "人民代表大会" "常委会主任会议" "自治区" = true := by decide
example : jurisdiction_400a51e4ba9e_10 true "人民代表大会" "常委会主任会议" "其他层级" = false := by decide
example : jurisdiction_400a51e4ba9e_10 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_400a51e4ba9e_10 false "人民代表大会" "常委会主任会议" "自治区" = false := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第六十六条（节选）　自治区人民代表大会常务委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_86c365e18969_66 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会组成人员" ∧ level ∈ ["自治区"])
theorem rule_86c365e18969_66 (withinArea : Bool) (body seat level : String) :
    jurisdiction_86c365e18969_66 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会组成人员" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_86c365e18969_66]
example : jurisdiction_86c365e18969_66 true "人民代表大会" "常务委员会组成人员" "自治区" = true := by decide
example : jurisdiction_86c365e18969_66 true "人民代表大会" "常务委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_86c365e18969_66 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_86c365e18969_66 false "人民代表大会" "常务委员会组成人员" "自治区" = false := by decide

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第三条（节选）　各级人民检察院
地方机关的辖区与机构类别
-/
def jurisdiction_f69ec1744fd5_3 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民检察院" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_f69ec1744fd5_3 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f69ec1744fd5_3 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民检察院" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_f69ec1744fd5_3]
example : jurisdiction_f69ec1744fd5_3 true "人民检察院" "机关本身" "乡级" = true := by decide
example : jurisdiction_f69ec1744fd5_3 true "人民检察院" "机关本身" "其他层级" = false := by decide
example : jurisdiction_f69ec1744fd5_3 true "人民检察院" "其他职务" "乡级" = false := by decide
example : jurisdiction_f69ec1744fd5_3 false "人民检察院" "机关本身" "乡级" = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第十六条（节选）　自治区人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_4a2c796ccf81_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["自治区"])
theorem rule_4a2c796ccf81_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_4a2c796ccf81_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_4a2c796ccf81_16]
example : jurisdiction_4a2c796ccf81_16 true "人民政府" "农业农村主管部门" "自治区" = true := by decide
example : jurisdiction_4a2c796ccf81_16 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_4a2c796ccf81_16 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_4a2c796ccf81_16 false "人民政府" "农业农村主管部门" "自治区" = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第四十条（节选）　自治区人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_4a2c796ccf81_40 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["自治区"])
theorem rule_4a2c796ccf81_40 (withinArea : Bool) (body seat level : String) :
    jurisdiction_4a2c796ccf81_40 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_4a2c796ccf81_40]
example : jurisdiction_4a2c796ccf81_40 true "人民政府" "农业农村主管部门" "自治区" = true := by decide
example : jurisdiction_4a2c796ccf81_40 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_4a2c796ccf81_40 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_4a2c796ccf81_40 false "人民政府" "农业农村主管部门" "自治区" = false := by decide

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第十三条（节选）　县级以上人民政府
县级以上机关的属地与职能
-/
def jurisdiction_09f06efc14a4_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_09f06efc14a4_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_09f06efc14a4_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_09f06efc14a4_13]
example : jurisdiction_09f06efc14a4_13 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_09f06efc14a4_13 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_09f06efc14a4_13 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_09f06efc14a4_13 false "人民政府" "机关本身" "县级" = false := by decide

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第六条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_8f7023be3ad0_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_8f7023be3ad0_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_8f7023be3ad0_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_8f7023be3ad0_6]
example : jurisdiction_8f7023be3ad0_6 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_8f7023be3ad0_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_8f7023be3ad0_6 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_8f7023be3ad0_6 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二十二条（节选）　乡、镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_da67b11b6fa3_22 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_da67b11b6fa3_22 (withinArea : Bool) (body seat level : String) :
    jurisdiction_da67b11b6fa3_22 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_da67b11b6fa3_22]
example : jurisdiction_da67b11b6fa3_22 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_da67b11b6fa3_22 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_da67b11b6fa3_22 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_da67b11b6fa3_22 false "人民代表大会" "代表" "乡" = false := by decide

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第四条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_d4cfe08f06ad_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_d4cfe08f06ad_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d4cfe08f06ad_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_d4cfe08f06ad_4]
example : jurisdiction_d4cfe08f06ad_4 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_d4cfe08f06ad_4 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_d4cfe08f06ad_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_d4cfe08f06ad_4 false "人民政府" "行政首长" "乡级" = false := by decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第二十五条（节选）　县级人民政府民政部门
本地机关的归属和特定职务
-/
def jurisdiction_719fa6e5c2d3_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "民政部门" ∧ level ∈ ["县级"])
theorem rule_719fa6e5c2d3_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_719fa6e5c2d3_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "民政部门" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_719fa6e5c2d3_25]
example : jurisdiction_719fa6e5c2d3_25 true "人民政府" "民政部门" "县级" = true := by decide
example : jurisdiction_719fa6e5c2d3_25 true "人民政府" "民政部门" "其他层级" = false := by decide
example : jurisdiction_719fa6e5c2d3_25 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_719fa6e5c2d3_25 false "人民政府" "民政部门" "县级" = false := by decide

end LocalLaw.Supplement
