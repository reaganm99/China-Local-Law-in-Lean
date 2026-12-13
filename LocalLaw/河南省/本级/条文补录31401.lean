import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第六十一条（节选）　省政府
地方机关的辖区与机构类别
-/
def jurisdiction_47349151b751_61 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_47349151b751_61 (withinArea : Bool) (body seat level : String) :
    jurisdiction_47349151b751_61 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_47349151b751_61]
example : jurisdiction_47349151b751_61 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_47349151b751_61 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_47349151b751_61 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_47349151b751_61 false "人民政府" "机关本身" "省" = false := by decide

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第二十五条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_8fdd60fcc0de_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_8fdd60fcc0de_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_8fdd60fcc0de_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_8fdd60fcc0de_25]
example : jurisdiction_8fdd60fcc0de_25 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_8fdd60fcc0de_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_8fdd60fcc0de_25 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_8fdd60fcc0de_25 false "人民政府" "机关本身" "当地" = false := by decide

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第十五条（节选）　省人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_5030e1fb82bc_15 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"])
theorem rule_5030e1fb82bc_15 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5030e1fb82bc_15 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["省"] := by
  simp [jurisdiction_5030e1fb82bc_15]
example : jurisdiction_5030e1fb82bc_15 true "人民代表大会" "主席团" "省" = true := by decide
example : jurisdiction_5030e1fb82bc_15 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_5030e1fb82bc_15 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_5030e1fb82bc_15 false "人民代表大会" "主席团" "省" = false := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第五条（节选）　省人大常委会主任会议
本地机关的归属和特定职务
-/
def jurisdiction_a3d9d05d8c08_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会主任会议" ∧ level ∈ ["省"])
theorem rule_a3d9d05d8c08_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a3d9d05d8c08_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会主任会议" ∧ level ∈ ["省"] := by
  simp [jurisdiction_a3d9d05d8c08_5]
example : jurisdiction_a3d9d05d8c08_5 true "人民代表大会" "常委会主任会议" "省" = true := by decide
example : jurisdiction_a3d9d05d8c08_5 true "人民代表大会" "常委会主任会议" "其他层级" = false := by decide
example : jurisdiction_a3d9d05d8c08_5 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_a3d9d05d8c08_5 false "人民代表大会" "常委会主任会议" "省" = false := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十条（节选）　省监察委员会主任
本地机关的归属和特定职务
-/
def jurisdiction_a3d9d05d8c08_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "监察委员会" ∧ seat = "主任" ∧ level ∈ ["省"])
theorem rule_a3d9d05d8c08_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a3d9d05d8c08_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "监察委员会" ∧ seat = "主任" ∧ level ∈ ["省"] := by
  simp [jurisdiction_a3d9d05d8c08_20]
example : jurisdiction_a3d9d05d8c08_20 true "监察委员会" "主任" "省" = true := by decide
example : jurisdiction_a3d9d05d8c08_20 true "监察委员会" "主任" "其他层级" = false := by decide
example : jurisdiction_a3d9d05d8c08_20 true "监察委员会" "其他职务" "省" = false := by decide
example : jurisdiction_a3d9d05d8c08_20 false "监察委员会" "主任" "省" = false := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三十三条（节选）　省人民检察院检察长
本地机关的归属和特定职务
-/
def jurisdiction_a3d9d05d8c08_33 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民检察院" ∧ seat = "检察长" ∧ level ∈ ["省"])
theorem rule_a3d9d05d8c08_33 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a3d9d05d8c08_33 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民检察院" ∧ seat = "检察长" ∧ level ∈ ["省"] := by
  simp [jurisdiction_a3d9d05d8c08_33]
example : jurisdiction_a3d9d05d8c08_33 true "人民检察院" "检察长" "省" = true := by decide
example : jurisdiction_a3d9d05d8c08_33 true "人民检察院" "检察长" "其他层级" = false := by decide
example : jurisdiction_a3d9d05d8c08_33 true "人民检察院" "其他职务" "省" = false := by decide
example : jurisdiction_a3d9d05d8c08_33 false "人民检察院" "检察长" "省" = false := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第五十一条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_a3d9d05d8c08_51 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_a3d9d05d8c08_51 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a3d9d05d8c08_51 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_a3d9d05d8c08_51]
example : jurisdiction_a3d9d05d8c08_51 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_a3d9d05d8c08_51 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_a3d9d05d8c08_51 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_a3d9d05d8c08_51 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第五十二条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_a3d9d05d8c08_52 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_a3d9d05d8c08_52 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a3d9d05d8c08_52 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_a3d9d05d8c08_52]
example : jurisdiction_a3d9d05d8c08_52 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_a3d9d05d8c08_52 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_a3d9d05d8c08_52 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_a3d9d05d8c08_52 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第十三条（节选）　省人民政府组成人员
本地机关的归属和特定职务
-/
def jurisdiction_f58f26040028_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"])
theorem rule_f58f26040028_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f58f26040028_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_f58f26040028_13]
example : jurisdiction_f58f26040028_13 true "人民政府" "组成人员" "省" = true := by decide
example : jurisdiction_f58f26040028_13 true "人民政府" "组成人员" "其他层级" = false := by decide
example : jurisdiction_f58f26040028_13 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_f58f26040028_13 false "人民政府" "组成人员" "省" = false := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第十七条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_8de74ae6bae2_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_8de74ae6bae2_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_8de74ae6bae2_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_8de74ae6bae2_17]
example : jurisdiction_8de74ae6bae2_17 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_8de74ae6bae2_17 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_8de74ae6bae2_17 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_8de74ae6bae2_17 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第二十条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_8de74ae6bae2_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_8de74ae6bae2_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_8de74ae6bae2_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_8de74ae6bae2_20]
example : jurisdiction_8de74ae6bae2_20 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_8de74ae6bae2_20 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_8de74ae6bae2_20 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_8de74ae6bae2_20 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第七条（节选）　县级以上地方各级人民代表大会的代表
县级以上机关的属地与职能
-/
def jurisdiction_e172c3ca7463_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_e172c3ca7463_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e172c3ca7463_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_e172c3ca7463_7]
example : jurisdiction_e172c3ca7463_7 true "人民代表大会" "代表" "县级" = true := by decide
example : jurisdiction_e172c3ca7463_7 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_e172c3ca7463_7 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_e172c3ca7463_7 false "人民代表大会" "代表" "县级" = false := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第十二条（节选）　省人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_e172c3ca7463_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"])
theorem rule_e172c3ca7463_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e172c3ca7463_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["省"] := by
  simp [jurisdiction_e172c3ca7463_12]
example : jurisdiction_e172c3ca7463_12 true "人民代表大会" "代表" "省" = true := by decide
example : jurisdiction_e172c3ca7463_12 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_e172c3ca7463_12 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_e172c3ca7463_12 false "人民代表大会" "代表" "省" = false := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第十九条（节选）　各级人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_e172c3ca7463_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_e172c3ca7463_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e172c3ca7463_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_e172c3ca7463_19]
example : jurisdiction_e172c3ca7463_19 true "人民代表大会" "常务委员会" "乡级" = true := by decide
example : jurisdiction_e172c3ca7463_19 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_e172c3ca7463_19 true "人民代表大会" "其他职务" "乡级" = false := by decide
example : jurisdiction_e172c3ca7463_19 false "人民代表大会" "常务委员会" "乡级" = false := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第三十七条（节选）　上一级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_e172c3ca7463_37 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["上一级"])
theorem rule_e172c3ca7463_37 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e172c3ca7463_37 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["上一级"] := by
  simp [jurisdiction_e172c3ca7463_37]
example : jurisdiction_e172c3ca7463_37 true "人民代表大会" "代表" "上一级" = true := by decide
example : jurisdiction_e172c3ca7463_37 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_e172c3ca7463_37 true "人民代表大会" "其他职务" "上一级" = false := by decide
example : jurisdiction_e172c3ca7463_37 false "人民代表大会" "代表" "上一级" = false := by decide

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第二十三条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_2c856d295ec0_23 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_2c856d295ec0_23 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2c856d295ec0_23 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_2c856d295ec0_23]
example : jurisdiction_2c856d295ec0_23 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_2c856d295ec0_23 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_2c856d295ec0_23 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_2c856d295ec0_23 false "人民政府" "行政首长" "乡级" = false := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第五条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_af5eaa2da33e_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_af5eaa2da33e_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_af5eaa2da33e_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_af5eaa2da33e_5]
example : jurisdiction_af5eaa2da33e_5 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_af5eaa2da33e_5 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_af5eaa2da33e_5 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_af5eaa2da33e_5 false "人民政府" "行政首长" "乡级" = false := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第二十九条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_af5eaa2da33e_29 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_af5eaa2da33e_29 (withinArea : Bool) (body seat level : String) :
    jurisdiction_af5eaa2da33e_29 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_af5eaa2da33e_29]
example : jurisdiction_af5eaa2da33e_29 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_af5eaa2da33e_29 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_af5eaa2da33e_29 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_af5eaa2da33e_29 false "人民政府" "机关本身" "省" = false := by decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第十六条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e2026acef7d8_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_e2026acef7d8_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e2026acef7d8_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_e2026acef7d8_16]
example : jurisdiction_e2026acef7d8_16 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_e2026acef7d8_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e2026acef7d8_16 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_e2026acef7d8_16 false "人民政府" "机关本身" "当地" = false := by decide

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第六条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_7c426a115fcb_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_7c426a115fcb_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7c426a115fcb_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_7c426a115fcb_6]
example : jurisdiction_7c426a115fcb_6 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_7c426a115fcb_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_7c426a115fcb_6 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_7c426a115fcb_6 false "人民政府" "机关本身" "乡" = false := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第三十八条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_f4d2cdaac189_38 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_f4d2cdaac189_38 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f4d2cdaac189_38 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_f4d2cdaac189_38]
example : jurisdiction_f4d2cdaac189_38 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_f4d2cdaac189_38 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_f4d2cdaac189_38 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_f4d2cdaac189_38 false "人民政府" "机关本身" "省" = false := by decide

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第二十五条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_5f8c0b41b568_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_5f8c0b41b568_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5f8c0b41b568_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_5f8c0b41b568_25]
example : jurisdiction_5f8c0b41b568_25 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_5f8c0b41b568_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_5f8c0b41b568_25 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_5f8c0b41b568_25 false "人民政府" "机关本身" "省" = false := by decide

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第四条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_beedab703199_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_beedab703199_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_beedab703199_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_beedab703199_4]
example : jurisdiction_beedab703199_4 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_beedab703199_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_beedab703199_4 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_beedab703199_4 false "人民政府" "机关本身" "省" = false := by decide

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二十条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_2ddc3bb664dd_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_2ddc3bb664dd_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2ddc3bb664dd_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_2ddc3bb664dd_20]
example : jurisdiction_2ddc3bb664dd_20 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_2ddc3bb664dd_20 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_2ddc3bb664dd_20 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_2ddc3bb664dd_20 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
