import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第四条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_bed2130fce79_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_bed2130fce79_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_bed2130fce79_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_bed2130fce79_4]
example : jurisdiction_bed2130fce79_4 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_bed2130fce79_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_bed2130fce79_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_bed2130fce79_4 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第十一条（节选）　当地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_bed2130fce79_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"])
theorem rule_bed2130fce79_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_bed2130fce79_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["当地"] := by
  simp [jurisdiction_bed2130fce79_11]
example : jurisdiction_bed2130fce79_11 true "人民政府" "机关本身" "当地" = true := by decide
example : jurisdiction_bed2130fce79_11 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_bed2130fce79_11 true "人民政府" "其他职务" "当地" = false := by decide
example : jurisdiction_bed2130fce79_11 false "人民政府" "机关本身" "当地" = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第十九条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_bed2130fce79_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_bed2130fce79_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_bed2130fce79_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_bed2130fce79_19]
example : jurisdiction_bed2130fce79_19 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_bed2130fce79_19 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_bed2130fce79_19 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_bed2130fce79_19 false "人民政府" "机关本身" "省" = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第十三条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_34a2ba448c9c_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_34a2ba448c9c_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_34a2ba448c9c_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_34a2ba448c9c_13]
example : jurisdiction_34a2ba448c9c_13 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_34a2ba448c9c_13 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_34a2ba448c9c_13 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_34a2ba448c9c_13 false "人民政府" "机关本身" "乡" = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第四十七条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_34a2ba448c9c_47 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_34a2ba448c9c_47 (withinArea : Bool) (body seat level : String) :
    jurisdiction_34a2ba448c9c_47 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_34a2ba448c9c_47]
example : jurisdiction_34a2ba448c9c_47 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_34a2ba448c9c_47 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_34a2ba448c9c_47 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_34a2ba448c9c_47 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第五十二条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_34a2ba448c9c_52 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_34a2ba448c9c_52 (withinArea : Bool) (body seat level : String) :
    jurisdiction_34a2ba448c9c_52 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_34a2ba448c9c_52]
example : jurisdiction_34a2ba448c9c_52 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_34a2ba448c9c_52 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_34a2ba448c9c_52 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_34a2ba448c9c_52 false "人民政府" "机关本身" "省" = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第五十三条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_34a2ba448c9c_53 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_34a2ba448c9c_53 (withinArea : Bool) (body seat level : String) :
    jurisdiction_34a2ba448c9c_53 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_34a2ba448c9c_53]
example : jurisdiction_34a2ba448c9c_53 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_34a2ba448c9c_53 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_34a2ba448c9c_53 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_34a2ba448c9c_53 false "人民政府" "机关本身" "省" = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第五十四条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_34a2ba448c9c_54 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_34a2ba448c9c_54 (withinArea : Bool) (body seat level : String) :
    jurisdiction_34a2ba448c9c_54 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_34a2ba448c9c_54]
example : jurisdiction_34a2ba448c9c_54 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_34a2ba448c9c_54 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_34a2ba448c9c_54 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_34a2ba448c9c_54 false "人民政府" "机关本身" "省" = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第四条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0a42eeb04ecb_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_0a42eeb04ecb_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0a42eeb04ecb_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_0a42eeb04ecb_4]
example : jurisdiction_0a42eeb04ecb_4 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_0a42eeb04ecb_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0a42eeb04ecb_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_0a42eeb04ecb_4 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第十条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0a42eeb04ecb_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_0a42eeb04ecb_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0a42eeb04ecb_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_0a42eeb04ecb_10]
example : jurisdiction_0a42eeb04ecb_10 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_0a42eeb04ecb_10 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0a42eeb04ecb_10 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_0a42eeb04ecb_10 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第十七条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0a42eeb04ecb_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_0a42eeb04ecb_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0a42eeb04ecb_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0a42eeb04ecb_17]
example : jurisdiction_0a42eeb04ecb_17 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_0a42eeb04ecb_17 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0a42eeb04ecb_17 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_0a42eeb04ecb_17 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
