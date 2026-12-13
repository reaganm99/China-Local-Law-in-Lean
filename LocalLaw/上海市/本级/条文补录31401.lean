import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第十二条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_638d23623fa4_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_638d23623fa4_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_638d23623fa4_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_638d23623fa4_12]
example : jurisdiction_638d23623fa4_12 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_638d23623fa4_12 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_638d23623fa4_12 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_638d23623fa4_12 false "人民政府" "机关本身" "市" = false := by decide

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第十一条（节选）　市人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_67e45eb19923_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["市"])
theorem rule_67e45eb19923_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_67e45eb19923_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["市"] := by
  simp [jurisdiction_67e45eb19923_11]
example : jurisdiction_67e45eb19923_11 true "人民代表大会" "主席团" "市" = true := by decide
example : jurisdiction_67e45eb19923_11 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_67e45eb19923_11 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_67e45eb19923_11 false "人民代表大会" "主席团" "市" = false := by decide

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第二条（节选）　市人民代表大会常务委员会主任
本地机关的归属和特定职务
-/
def jurisdiction_b6d160302ee2_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会主任" ∧ level ∈ ["市"])
theorem rule_b6d160302ee2_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_b6d160302ee2_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会主任" ∧ level ∈ ["市"] := by
  simp [jurisdiction_b6d160302ee2_2]
example : jurisdiction_b6d160302ee2_2 true "人民代表大会" "常务委员会主任" "市" = true := by decide
example : jurisdiction_b6d160302ee2_2 true "人民代表大会" "常务委员会主任" "其他层级" = false := by decide
example : jurisdiction_b6d160302ee2_2 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_b6d160302ee2_2 false "人民代表大会" "常务委员会主任" "市" = false := by decide

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第三条（节选）　市人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_5b5b877011dc_3 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["市"])
theorem rule_5b5b877011dc_3 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5b5b877011dc_3 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["市"] := by
  simp [jurisdiction_5b5b877011dc_3]
example : jurisdiction_5b5b877011dc_3 true "人民代表大会" "常委会" "市" = true := by decide
example : jurisdiction_5b5b877011dc_3 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_5b5b877011dc_3 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_5b5b877011dc_3 false "人民代表大会" "常委会" "市" = false := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二条（节选）　市人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_7de648ef3620_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_7de648ef3620_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7de648ef3620_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_7de648ef3620_2]
example : jurisdiction_7de648ef3620_2 true "人民代表大会" "机关本身" "市" = true := by decide
example : jurisdiction_7de648ef3620_2 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_7de648ef3620_2 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_7de648ef3620_2 false "人民代表大会" "机关本身" "市" = false := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第十四条（节选）　市人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_7de648ef3620_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["市"])
theorem rule_7de648ef3620_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7de648ef3620_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["市"] := by
  simp [jurisdiction_7de648ef3620_14]
example : jurisdiction_7de648ef3620_14 true "人民代表大会" "代表" "市" = true := by decide
example : jurisdiction_7de648ef3620_14 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_7de648ef3620_14 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_7de648ef3620_14 false "人民代表大会" "代表" "市" = false := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第七十八条（节选）　市人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_46784262d050_78 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_46784262d050_78 (withinArea : Bool) (body seat level : String) :
    jurisdiction_46784262d050_78 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_46784262d050_78]
example : jurisdiction_46784262d050_78 true "人民代表大会" "机关本身" "市" = true := by decide
example : jurisdiction_46784262d050_78 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_46784262d050_78 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_46784262d050_78 false "人民代表大会" "机关本身" "市" = false := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八十三条（节选）　市人民代表大会常务委员会工作机构
本地机关的归属和特定职务
-/
def jurisdiction_46784262d050_83 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会工作机构" ∧ level ∈ ["市"])
theorem rule_46784262d050_83 (withinArea : Bool) (body seat level : String) :
    jurisdiction_46784262d050_83 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会工作机构" ∧ level ∈ ["市"] := by
  simp [jurisdiction_46784262d050_83]
example : jurisdiction_46784262d050_83 true "人民代表大会" "常务委员会工作机构" "市" = true := by decide
example : jurisdiction_46784262d050_83 true "人民代表大会" "常务委员会工作机构" "其他层级" = false := by decide
example : jurisdiction_46784262d050_83 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_46784262d050_83 false "人民代表大会" "常务委员会工作机构" "市" = false := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第五条（节选）　区人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_c4eb1675a11e_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["区"])
theorem rule_c4eb1675a11e_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c4eb1675a11e_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["区"] := by
  simp [jurisdiction_c4eb1675a11e_5]
example : jurisdiction_c4eb1675a11e_5 true "人民代表大会" "代表" "区" = true := by decide
example : jurisdiction_c4eb1675a11e_5 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_c4eb1675a11e_5 true "人民代表大会" "其他职务" "区" = false := by decide
example : jurisdiction_c4eb1675a11e_5 false "人民代表大会" "代表" "区" = false := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第十八条（节选）　本区人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_c4eb1675a11e_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["区"])
theorem rule_c4eb1675a11e_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c4eb1675a11e_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["区"] := by
  simp [jurisdiction_c4eb1675a11e_18]
example : jurisdiction_c4eb1675a11e_18 true "人民代表大会" "代表" "区" = true := by decide
example : jurisdiction_c4eb1675a11e_18 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_c4eb1675a11e_18 true "人民代表大会" "其他职务" "区" = false := by decide
example : jurisdiction_c4eb1675a11e_18 false "人民代表大会" "代表" "区" = false := by decide

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二十条（节选）　本级人民代表大会各专门委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_862463fa6200_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"])
theorem rule_862463fa6200_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_862463fa6200_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_862463fa6200_20]
example : jurisdiction_862463fa6200_20 true "人民代表大会" "各专门委员会组成人员" "本级" = true := by decide
example : jurisdiction_862463fa6200_20 true "人民代表大会" "各专门委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_862463fa6200_20 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_862463fa6200_20 false "人民代表大会" "各专门委员会组成人员" "本级" = false := by decide

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第四条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_9902f1bb7bab_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_9902f1bb7bab_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9902f1bb7bab_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_9902f1bb7bab_4]
example : jurisdiction_9902f1bb7bab_4 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_9902f1bb7bab_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_9902f1bb7bab_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_9902f1bb7bab_4 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第七条（节选）　乡、镇人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_9b22b1f1488f_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["乡", "镇"])
theorem rule_9b22b1f1488f_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9b22b1f1488f_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_9b22b1f1488f_7]
example : jurisdiction_9b22b1f1488f_7 true "人民代表大会" "主席团" "乡" = true := by decide
example : jurisdiction_9b22b1f1488f_7 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_9b22b1f1488f_7 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_9b22b1f1488f_7 false "人民代表大会" "主席团" "乡" = false := by decide

end LocalLaw.Supplement
