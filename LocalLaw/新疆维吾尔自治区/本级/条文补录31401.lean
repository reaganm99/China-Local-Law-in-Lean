import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第十四条（节选）　自治区人民代表大会专门委员会
本地机关的归属和特定职务
-/
def jurisdiction_a43a4efdddf9_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["自治区"])
theorem rule_a43a4efdddf9_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a43a4efdddf9_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_a43a4efdddf9_14]
example : jurisdiction_a43a4efdddf9_14 true "人民代表大会" "专门委员会" "自治区" = true := by decide
example : jurisdiction_a43a4efdddf9_14 true "人民代表大会" "专门委员会" "其他层级" = false := by decide
example : jurisdiction_a43a4efdddf9_14 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_a43a4efdddf9_14 false "人民代表大会" "专门委员会" "自治区" = false := by decide

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二十八条（节选）　自治区人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_f8fbae7d799a_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["自治区"])
theorem rule_f8fbae7d799a_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f8fbae7d799a_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_f8fbae7d799a_28]
example : jurisdiction_f8fbae7d799a_28 true "人民代表大会" "常务委员会" "自治区" = true := by decide
example : jurisdiction_f8fbae7d799a_28 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_f8fbae7d799a_28 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_f8fbae7d799a_28 false "人民代表大会" "常务委员会" "自治区" = false := by decide

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0741402ce39f_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_0741402ce39f_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0741402ce39f_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_0741402ce39f_2]
example : jurisdiction_0741402ce39f_2 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_0741402ce39f_2 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0741402ce39f_2 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_0741402ce39f_2 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第五条（节选）　县级人民代表大会的代表
本地机关的归属和特定职务
-/
def jurisdiction_2661f2031802_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级"])
theorem rule_2661f2031802_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2661f2031802_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_2661f2031802_5]
example : jurisdiction_2661f2031802_5 true "人民代表大会" "代表" "县级" = true := by decide
example : jurisdiction_2661f2031802_5 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_2661f2031802_5 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_2661f2031802_5 false "人民代表大会" "代表" "县级" = false := by decide

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十七条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_8786994bacf9_27 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_8786994bacf9_27 (withinArea : Bool) (body seat level : String) :
    jurisdiction_8786994bacf9_27 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_8786994bacf9_27]
example : jurisdiction_8786994bacf9_27 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_8786994bacf9_27 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_8786994bacf9_27 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_8786994bacf9_27 false "人民政府" "行政首长" "乡级" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第十一条（节选）　地方各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_63e1be03f22c_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_63e1be03f22c_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_63e1be03f22c_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_63e1be03f22c_11]
example : jurisdiction_63e1be03f22c_11 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_63e1be03f22c_11 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_63e1be03f22c_11 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_63e1be03f22c_11 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第十六条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_63e1be03f22c_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_63e1be03f22c_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_63e1be03f22c_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_63e1be03f22c_16]
example : jurisdiction_63e1be03f22c_16 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_63e1be03f22c_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_63e1be03f22c_16 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_63e1be03f22c_16 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十五条（节选）　所在地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_63e1be03f22c_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"])
theorem rule_63e1be03f22c_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_63e1be03f22c_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"] := by
  simp [jurisdiction_63e1be03f22c_25]
example : jurisdiction_63e1be03f22c_25 true "人民政府" "机关本身" "所在地" = true := by decide
example : jurisdiction_63e1be03f22c_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_63e1be03f22c_25 true "人民政府" "其他职务" "所在地" = false := by decide
example : jurisdiction_63e1be03f22c_25 false "人民政府" "机关本身" "所在地" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十八条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_bed1f4886268_88 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_bed1f4886268_88 (withinArea : Bool) (body seat level : String) :
    jurisdiction_bed1f4886268_88 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_bed1f4886268_88]
example : jurisdiction_bed1f4886268_88 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_bed1f4886268_88 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_bed1f4886268_88 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_bed1f4886268_88 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第四条（节选）　县级以上人民政府各部门
县级以上机关的属地与职能
-/
def jurisdiction_411e0661be46_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "各部门" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_411e0661be46_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_411e0661be46_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "各部门" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_411e0661be46_4]
example : jurisdiction_411e0661be46_4 true "人民政府" "各部门" "县级" = true := by decide
example : jurisdiction_411e0661be46_4 true "人民政府" "各部门" "其他层级" = false := by decide
example : jurisdiction_411e0661be46_4 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_411e0661be46_4 false "人民政府" "各部门" "县级" = false := by decide

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第十三条（节选）　市人民政府有关部门
本地机关的归属和特定职务
-/
def jurisdiction_5e04ada246c0_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["市"])
theorem rule_5e04ada246c0_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5e04ada246c0_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["市"] := by
  simp [jurisdiction_5e04ada246c0_13]
example : jurisdiction_5e04ada246c0_13 true "人民政府" "有关部门" "市" = true := by decide
example : jurisdiction_5e04ada246c0_13 true "人民政府" "有关部门" "其他层级" = false := by decide
example : jurisdiction_5e04ada246c0_13 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_5e04ada246c0_13 false "人民政府" "有关部门" "市" = false := by decide

end LocalLaw.Supplement
