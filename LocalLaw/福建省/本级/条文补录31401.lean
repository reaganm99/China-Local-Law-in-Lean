import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第二条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_2b5ab6ebacc1_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_2b5ab6ebacc1_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2b5ab6ebacc1_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_2b5ab6ebacc1_2]
example : jurisdiction_2b5ab6ebacc1_2 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_2b5ab6ebacc1_2 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_2b5ab6ebacc1_2 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_2b5ab6ebacc1_2 false "人民政府" "机关本身" "省" = false := by decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第十五条（节选）　所在地县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1a48c0d79d73_15 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"])
theorem rule_1a48c0d79d73_15 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1a48c0d79d73_15 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_1a48c0d79d73_15]
example : jurisdiction_1a48c0d79d73_15 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_1a48c0d79d73_15 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1a48c0d79d73_15 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_1a48c0d79d73_15 false "人民政府" "机关本身" "县级" = false := by decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第十六条（节选）　所在地县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1a48c0d79d73_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"])
theorem rule_1a48c0d79d73_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1a48c0d79d73_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_1a48c0d79d73_16]
example : jurisdiction_1a48c0d79d73_16 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_1a48c0d79d73_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1a48c0d79d73_16 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_1a48c0d79d73_16 false "人民政府" "机关本身" "县级" = false := by decide

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第十三条（节选）　县级人民政府教育行政部门
本地机关的归属和特定职务
-/
def jurisdiction_6d460a97e7f6_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "教育行政部门" ∧ level ∈ ["县级"])
theorem rule_6d460a97e7f6_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6d460a97e7f6_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "教育行政部门" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_6d460a97e7f6_13]
example : jurisdiction_6d460a97e7f6_13 true "人民政府" "教育行政部门" "县级" = true := by decide
example : jurisdiction_6d460a97e7f6_13 true "人民政府" "教育行政部门" "其他层级" = false := by decide
example : jurisdiction_6d460a97e7f6_13 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_6d460a97e7f6_13 false "人民政府" "教育行政部门" "县级" = false := by decide

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第九条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_08620a7be872_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_08620a7be872_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_08620a7be872_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_08620a7be872_9]
example : jurisdiction_08620a7be872_9 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_08620a7be872_9 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_08620a7be872_9 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_08620a7be872_9 false "人民政府" "机关本身" "省" = false := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第十四条（节选）　省人民政府组成人员
本地机关的归属和特定职务
-/
def jurisdiction_5c39907991c8_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"])
theorem rule_5c39907991c8_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5c39907991c8_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "组成人员" ∧ level ∈ ["省"] := by
  simp [jurisdiction_5c39907991c8_14]
example : jurisdiction_5c39907991c8_14 true "人民政府" "组成人员" "省" = true := by decide
example : jurisdiction_5c39907991c8_14 true "人民政府" "组成人员" "其他层级" = false := by decide
example : jurisdiction_5c39907991c8_14 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_5c39907991c8_14 false "人民政府" "组成人员" "省" = false := by decide

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第四条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_cb1dedc137d1_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_cb1dedc137d1_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_cb1dedc137d1_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_cb1dedc137d1_4]
example : jurisdiction_cb1dedc137d1_4 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_cb1dedc137d1_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_cb1dedc137d1_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_cb1dedc137d1_4 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第四条（节选）　县级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_27c48bbf3fdd_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级"])
theorem rule_27c48bbf3fdd_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_27c48bbf3fdd_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_27c48bbf3fdd_4]
example : jurisdiction_27c48bbf3fdd_4 true "人民代表大会" "代表" "县级" = true := by decide
example : jurisdiction_27c48bbf3fdd_4 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_27c48bbf3fdd_4 true "人民代表大会" "其他职务" "县级" = false := by decide
example : jurisdiction_27c48bbf3fdd_4 false "人民代表大会" "代表" "县级" = false := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第二十三条（节选）　县人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_27c48bbf3fdd_23 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县"])
theorem rule_27c48bbf3fdd_23 (withinArea : Bool) (body seat level : String) :
    jurisdiction_27c48bbf3fdd_23 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["县"] := by
  simp [jurisdiction_27c48bbf3fdd_23]
example : jurisdiction_27c48bbf3fdd_23 true "人民代表大会" "代表" "县" = true := by decide
example : jurisdiction_27c48bbf3fdd_23 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_27c48bbf3fdd_23 true "人民代表大会" "其他职务" "县" = false := by decide
example : jurisdiction_27c48bbf3fdd_23 false "人民代表大会" "代表" "县" = false := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第四十九条（节选）　县级以上地方人民政府
县级以上机关的属地与职能
-/
def jurisdiction_1559be5bd051_49 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_1559be5bd051_49 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1559be5bd051_49 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_1559be5bd051_49]
example : jurisdiction_1559be5bd051_49 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_1559be5bd051_49 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1559be5bd051_49 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_1559be5bd051_49 false "人民政府" "机关本身" "县级" = false := by decide

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第三十一条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_437065f75dd8_31 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_437065f75dd8_31 (withinArea : Bool) (body seat level : String) :
    jurisdiction_437065f75dd8_31 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_437065f75dd8_31]
example : jurisdiction_437065f75dd8_31 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_437065f75dd8_31 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_437065f75dd8_31 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_437065f75dd8_31 false "人民政府" "机关本身" "省" = false := by decide

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第四十三条（节选）　地方各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1b7ae0a399a8_43 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_1b7ae0a399a8_43 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1b7ae0a399a8_43 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_1b7ae0a399a8_43]
example : jurisdiction_1b7ae0a399a8_43 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_1b7ae0a399a8_43 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1b7ae0a399a8_43 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_1b7ae0a399a8_43 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三十八条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_536d3066d874_38 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_536d3066d874_38 (withinArea : Bool) (body seat level : String) :
    jurisdiction_536d3066d874_38 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_536d3066d874_38]
example : jurisdiction_536d3066d874_38 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_536d3066d874_38 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_536d3066d874_38 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_536d3066d874_38 false "人民政府" "机关本身" "省" = false := by decide

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二十一条（节选）　省人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_1f0192212018_21 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"])
theorem rule_1f0192212018_21 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1f0192212018_21 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_1f0192212018_21]
example : jurisdiction_1f0192212018_21 true "人民代表大会" "常务委员会" "省" = true := by decide
example : jurisdiction_1f0192212018_21 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_1f0192212018_21 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_1f0192212018_21 false "人民代表大会" "常务委员会" "省" = false := by decide

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二十七条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1f0192212018_27 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_1f0192212018_27 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1f0192212018_27 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_1f0192212018_27]
example : jurisdiction_1f0192212018_27 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_1f0192212018_27 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1f0192212018_27 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_1f0192212018_27 false "人民政府" "机关本身" "省" = false := by decide

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第八条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e28281b09d7b_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_e28281b09d7b_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e28281b09d7b_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_e28281b09d7b_8]
example : jurisdiction_e28281b09d7b_8 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_e28281b09d7b_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e28281b09d7b_8 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_e28281b09d7b_8 false "人民政府" "机关本身" "当地" = false := by decide

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第十八条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e28281b09d7b_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_e28281b09d7b_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e28281b09d7b_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_e28281b09d7b_18]
example : jurisdiction_e28281b09d7b_18 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_e28281b09d7b_18 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e28281b09d7b_18 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_e28281b09d7b_18 false "人民政府" "机关本身" "当地" = false := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三十九条（节选）　所在地县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_cdf282c000bd_39 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"])
theorem rule_cdf282c000bd_39 (withinArea : Bool) (body seat level : String) :
    jurisdiction_cdf282c000bd_39 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_cdf282c000bd_39]
example : jurisdiction_cdf282c000bd_39 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_cdf282c000bd_39 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_cdf282c000bd_39 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_cdf282c000bd_39 false "人民政府" "机关本身" "县级" = false := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第二十三条（节选）　所在地县级人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_f61940fa982d_23 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["县级"])
theorem rule_f61940fa982d_23 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f61940fa982d_23 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_f61940fa982d_23]
example : jurisdiction_f61940fa982d_23 true "人民政府" "农业农村主管部门" "县级" = true := by decide
example : jurisdiction_f61940fa982d_23 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_f61940fa982d_23 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_f61940fa982d_23 false "人民政府" "农业农村主管部门" "县级" = false := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第二十七条（节选）　所在地县级人民政府农业农村主管部门
本地机关的归属和特定职务
-/
def jurisdiction_f61940fa982d_27 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["县级"])
theorem rule_f61940fa982d_27 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f61940fa982d_27 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "农业农村主管部门" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_f61940fa982d_27]
example : jurisdiction_f61940fa982d_27 true "人民政府" "农业农村主管部门" "县级" = true := by decide
example : jurisdiction_f61940fa982d_27 true "人民政府" "农业农村主管部门" "其他层级" = false := by decide
example : jurisdiction_f61940fa982d_27 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_f61940fa982d_27 false "人民政府" "农业农村主管部门" "县级" = false := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第三十七条（节选）　省人民政府司法行政部门
本地机关的归属和特定职务
-/
def jurisdiction_573f0acfc483_37 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "司法行政部门" ∧ level ∈ ["省"])
theorem rule_573f0acfc483_37 (withinArea : Bool) (body seat level : String) :
    jurisdiction_573f0acfc483_37 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "司法行政部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_573f0acfc483_37]
example : jurisdiction_573f0acfc483_37 true "人民政府" "司法行政部门" "省" = true := by decide
example : jurisdiction_573f0acfc483_37 true "人民政府" "司法行政部门" "其他层级" = false := by decide
example : jurisdiction_573f0acfc483_37 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_573f0acfc483_37 false "人民政府" "司法行政部门" "省" = false := by decide

end LocalLaw.Supplement
