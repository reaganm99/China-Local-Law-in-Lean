import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第十条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_7fc69fc23cde_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_7fc69fc23cde_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7fc69fc23cde_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_7fc69fc23cde_10]
example : jurisdiction_7fc69fc23cde_10 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_7fc69fc23cde_10 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_7fc69fc23cde_10 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_7fc69fc23cde_10 false "人民政府" "机关本身" "省" = false := by decide

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第十五条（节选）　省人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_e2fabd448f96_15 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"])
theorem rule_e2fabd448f96_15 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2fabd448f96_15 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e2fabd448f96_15]
example : jurisdiction_e2fabd448f96_15 true "人民代表大会" "主席团" "省" = true := by decide
example : jurisdiction_e2fabd448f96_15 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_e2fabd448f96_15 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_e2fabd448f96_15 false "人民代表大会" "主席团" "省" = false := by decide

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第十七条（节选）　省人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_e2fabd448f96_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"])
theorem rule_e2fabd448f96_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2fabd448f96_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e2fabd448f96_17]
example : jurisdiction_e2fabd448f96_17 true "人民代表大会" "主席团" "省" = true := by decide
example : jurisdiction_e2fabd448f96_17 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_e2fabd448f96_17 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_e2fabd448f96_17 false "人民代表大会" "主席团" "省" = false := by decide

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第十九条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_e2fabd448f96_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_e2fabd448f96_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2fabd448f96_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e2fabd448f96_19]
example : jurisdiction_e2fabd448f96_19 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_e2fabd448f96_19 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e2fabd448f96_19 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_e2fabd448f96_19 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十条（节选）　省人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_e2fabd448f96_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"])
theorem rule_e2fabd448f96_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2fabd448f96_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e2fabd448f96_20]
example : jurisdiction_e2fabd448f96_20 true "人民代表大会" "常务委员会" "省" = true := by decide
example : jurisdiction_e2fabd448f96_20 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_e2fabd448f96_20 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_e2fabd448f96_20 false "人民代表大会" "常务委员会" "省" = false := by decide

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十四条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e2fabd448f96_24 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_e2fabd448f96_24 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2fabd448f96_24 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e2fabd448f96_24]
example : jurisdiction_e2fabd448f96_24 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_e2fabd448f96_24 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e2fabd448f96_24 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_e2fabd448f96_24 false "人民政府" "机关本身" "省" = false := by decide

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十八条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_e2fabd448f96_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_e2fabd448f96_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2fabd448f96_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e2fabd448f96_28]
example : jurisdiction_e2fabd448f96_28 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_e2fabd448f96_28 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e2fabd448f96_28 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_e2fabd448f96_28 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十九条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_e2fabd448f96_29 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_e2fabd448f96_29 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2fabd448f96_29 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e2fabd448f96_29]
example : jurisdiction_e2fabd448f96_29 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_e2fabd448f96_29 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e2fabd448f96_29 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_e2fabd448f96_29 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第二条（节选）　省人大代表
本地机关的归属和特定职务
-/
def jurisdiction_9923312a773f_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"])
theorem rule_9923312a773f_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9923312a773f_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"] := by
  simp [jurisdiction_9923312a773f_2]
example : jurisdiction_9923312a773f_2 true "人民代表大会" "代表" "省" = true := by decide
example : jurisdiction_9923312a773f_2 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_9923312a773f_2 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_9923312a773f_2 false "人民代表大会" "代表" "省" = false := by decide

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第四条（节选）　省人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_9923312a773f_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"])
theorem rule_9923312a773f_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9923312a773f_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_9923312a773f_4]
example : jurisdiction_9923312a773f_4 true "人民代表大会" "常委会" "省" = true := by decide
example : jurisdiction_9923312a773f_4 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_9923312a773f_4 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_9923312a773f_4 false "人民代表大会" "常委会" "省" = false := by decide

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第十七条（节选）　省人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_9923312a773f_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"])
theorem rule_9923312a773f_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9923312a773f_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_9923312a773f_17]
example : jurisdiction_9923312a773f_17 true "人民代表大会" "常委会" "省" = true := by decide
example : jurisdiction_9923312a773f_17 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_9923312a773f_17 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_9923312a773f_17 false "人民代表大会" "常委会" "省" = false := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第十四条（节选）　省人民政府组成人员
本地机关的归属和特定职务
-/
def jurisdiction_294b2a91c307_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"])
theorem rule_294b2a91c307_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_294b2a91c307_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_294b2a91c307_14]
example : jurisdiction_294b2a91c307_14 true "人民政府" "组成人员" "省" = true := by decide
example : jurisdiction_294b2a91c307_14 true "人民政府" "组成人员" "其他层级" = false := by decide
example : jurisdiction_294b2a91c307_14 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_294b2a91c307_14 false "人民政府" "组成人员" "省" = false := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第二十一条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1328765c49c7_21 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_1328765c49c7_21 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1328765c49c7_21 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_1328765c49c7_21]
example : jurisdiction_1328765c49c7_21 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_1328765c49c7_21 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1328765c49c7_21 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_1328765c49c7_21 false "人民政府" "机关本身" "当地" = false := by decide

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第十条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_84326c0042c0_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_84326c0042c0_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_84326c0042c0_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_84326c0042c0_10]
example : jurisdiction_84326c0042c0_10 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_84326c0042c0_10 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_84326c0042c0_10 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_84326c0042c0_10 false "人民政府" "机关本身" "省" = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第三条（节选）　各级政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_2393661c19f3_3 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_2393661c19f3_3 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2393661c19f3_3 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_2393661c19f3_3]
example : jurisdiction_2393661c19f3_3 true "人民政府" "卫生行政部门" "乡级" = true := by decide
example : jurisdiction_2393661c19f3_3 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_2393661c19f3_3 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_2393661c19f3_3 false "人民政府" "卫生行政部门" "乡级" = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第十三条（节选）　当地政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_2393661c19f3_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["当地"])
theorem rule_2393661c19f3_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2393661c19f3_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_2393661c19f3_13]
example : jurisdiction_2393661c19f3_13 true "人民政府" "卫生行政部门" "当地" = true := by decide
example : jurisdiction_2393661c19f3_13 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_2393661c19f3_13 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_2393661c19f3_13 false "人民政府" "卫生行政部门" "当地" = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第十六条（节选）　省政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_2393661c19f3_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["省"])
theorem rule_2393661c19f3_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2393661c19f3_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_2393661c19f3_16]
example : jurisdiction_2393661c19f3_16 true "人民政府" "卫生行政部门" "省" = true := by decide
example : jurisdiction_2393661c19f3_16 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_2393661c19f3_16 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_2393661c19f3_16 false "人民政府" "卫生行政部门" "省" = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二十六条（节选）　各级政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_2393661c19f3_26 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_2393661c19f3_26 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2393661c19f3_26 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_2393661c19f3_26]
example : jurisdiction_2393661c19f3_26 true "人民政府" "卫生行政部门" "乡级" = true := by decide
example : jurisdiction_2393661c19f3_26 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_2393661c19f3_26 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_2393661c19f3_26 false "人民政府" "卫生行政部门" "乡级" = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第四十三条（节选）　同级政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_2393661c19f3_43 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["同级"])
theorem rule_2393661c19f3_43 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2393661c19f3_43 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["同级"] := by
  simp [jurisdiction_2393661c19f3_43]
example : jurisdiction_2393661c19f3_43 true "人民政府" "卫生行政部门" "同级" = true := by decide
example : jurisdiction_2393661c19f3_43 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_2393661c19f3_43 true "人民政府" "其他职务" "同级" = false := by decide
example : jurisdiction_2393661c19f3_43 false "人民政府" "卫生行政部门" "同级" = false := by decide

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十二条（节选）　本级人民代表大会各专门委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_082aca1a2496_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"])
theorem rule_082aca1a2496_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_082aca1a2496_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_082aca1a2496_12]
example : jurisdiction_082aca1a2496_12 true "人民代表大会" "各专门委员会组成人员" "本级" = true := by decide
example : jurisdiction_082aca1a2496_12 true "人民代表大会" "各专门委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_082aca1a2496_12 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_082aca1a2496_12 false "人民代表大会" "各专门委员会组成人员" "本级" = false := by decide

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三十六条（节选）　县级人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_082aca1a2496_36 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["县级"])
theorem rule_082aca1a2496_36 (withinArea : Bool) (body seat level : String) :
    jurisdiction_082aca1a2496_36 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_082aca1a2496_36]
example : jurisdiction_082aca1a2496_36 true "人民代表大会" "常务委员会" "县级" = true := by decide
example : jurisdiction_082aca1a2496_36 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_082aca1a2496_36 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_082aca1a2496_36 false "人民代表大会" "常务委员会" "县级" = false := by decide

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第十六条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_222e627e9f62_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_222e627e9f62_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_222e627e9f62_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_222e627e9f62_16]
example : jurisdiction_222e627e9f62_16 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_222e627e9f62_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_222e627e9f62_16 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_222e627e9f62_16 false "人民政府" "机关本身" "当地" = false := by decide

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第九条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0a7fe08d0cdf_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_0a7fe08d0cdf_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0a7fe08d0cdf_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0a7fe08d0cdf_9]
example : jurisdiction_0a7fe08d0cdf_9 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_0a7fe08d0cdf_9 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0a7fe08d0cdf_9 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_0a7fe08d0cdf_9 false "人民政府" "机关本身" "省" = false := by decide

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第三十二条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1ee820d50066_32 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_1ee820d50066_32 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1ee820d50066_32 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_1ee820d50066_32]
example : jurisdiction_1ee820d50066_32 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_1ee820d50066_32 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1ee820d50066_32 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_1ee820d50066_32 false "人民政府" "机关本身" "省" = false := by decide

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第三十五条（节选）　所在地县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_63d1cbdae674_35 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"])
theorem rule_63d1cbdae674_35 (withinArea : Bool) (body seat level : String) :
    jurisdiction_63d1cbdae674_35 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_63d1cbdae674_35]
example : jurisdiction_63d1cbdae674_35 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_63d1cbdae674_35 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_63d1cbdae674_35 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_63d1cbdae674_35 false "人民政府" "机关本身" "县级" = false := by decide

end LocalLaw.Supplement
