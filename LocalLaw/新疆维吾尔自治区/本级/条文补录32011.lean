import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第二十条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_53433dbe71d5_20 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_53433dbe71d5_20 (withinArea : Bool) (body seat level : String) :
    jurisdiction_53433dbe71d5_20 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_53433dbe71d5_20]
example : jurisdiction_53433dbe71d5_20 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_53433dbe71d5_20 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_53433dbe71d5_20 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_53433dbe71d5_20 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第二十一条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_53433dbe71d5_21 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_53433dbe71d5_21 (withinArea : Bool) (body seat level : String) :
    jurisdiction_53433dbe71d5_21 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_53433dbe71d5_21]
example : jurisdiction_53433dbe71d5_21 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_53433dbe71d5_21 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_53433dbe71d5_21 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_53433dbe71d5_21 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第五条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_5696afbbb09f_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_5696afbbb09f_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5696afbbb09f_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_5696afbbb09f_5]
example : jurisdiction_5696afbbb09f_5 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_5696afbbb09f_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_5696afbbb09f_5 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_5696afbbb09f_5 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第十一条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_5696afbbb09f_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_5696afbbb09f_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5696afbbb09f_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_5696afbbb09f_11]
example : jurisdiction_5696afbbb09f_11 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_5696afbbb09f_11 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_5696afbbb09f_11 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_5696afbbb09f_11 false "人民政府" "机关本身" "市" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第十三条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_5696afbbb09f_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_5696afbbb09f_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5696afbbb09f_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_5696afbbb09f_13]
example : jurisdiction_5696afbbb09f_13 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_5696afbbb09f_13 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_5696afbbb09f_13 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_5696afbbb09f_13 false "人民政府" "机关本身" "市" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第十六条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e68acf1bd3be_16 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_e68acf1bd3be_16 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e68acf1bd3be_16 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_e68acf1bd3be_16]
example : jurisdiction_e68acf1bd3be_16 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_e68acf1bd3be_16 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e68acf1bd3be_16 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_e68acf1bd3be_16 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
