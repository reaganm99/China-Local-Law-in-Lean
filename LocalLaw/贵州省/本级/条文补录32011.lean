import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第六条（节选）　乡镇人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1cba9b5b6430_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_1cba9b5b6430_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1cba9b5b6430_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_1cba9b5b6430_6]
example : jurisdiction_1cba9b5b6430_6 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_1cba9b5b6430_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1cba9b5b6430_6 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_1cba9b5b6430_6 false "人民政府" "机关本身" "乡" = false := by decide

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第十八条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_1cba9b5b6430_18 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_1cba9b5b6430_18 (withinArea : Bool) (body seat level : String) :
    jurisdiction_1cba9b5b6430_18 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_1cba9b5b6430_18]
example : jurisdiction_1cba9b5b6430_18 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_1cba9b5b6430_18 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_1cba9b5b6430_18 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_1cba9b5b6430_18 false "人民政府" "机关本身" "省" = false := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第四条（节选）　县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c6be35123998_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"])
theorem rule_c6be35123998_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c6be35123998_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_c6be35123998_4]
example : jurisdiction_c6be35123998_4 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_c6be35123998_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c6be35123998_4 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_c6be35123998_4 false "人民政府" "机关本身" "县级" = false := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第十二条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c1eca703cd1d_12 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_c1eca703cd1d_12 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c1eca703cd1d_12 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_c1eca703cd1d_12]
example : jurisdiction_c1eca703cd1d_12 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_c1eca703cd1d_12 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c1eca703cd1d_12 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_c1eca703cd1d_12 false "人民政府" "机关本身" "乡级" = false := by decide

end LocalLaw.Supplement
