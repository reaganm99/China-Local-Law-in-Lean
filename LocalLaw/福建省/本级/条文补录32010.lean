import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第四条（节选）　地方各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_491f1fac0240_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_491f1fac0240_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_491f1fac0240_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_491f1fac0240_4]
example : jurisdiction_491f1fac0240_4 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_491f1fac0240_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_491f1fac0240_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_491f1fac0240_4 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第二十八条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_d97fede34703_28 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_d97fede34703_28 (withinArea : Bool) (body seat level : String) :
    jurisdiction_d97fede34703_28 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_d97fede34703_28]
example : jurisdiction_d97fede34703_28 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_d97fede34703_28 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_d97fede34703_28 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_d97fede34703_28 false "人民政府" "机关本身" "省" = false := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第五条（节选）　地方各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_05f9d2d1a38a_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_05f9d2d1a38a_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_05f9d2d1a38a_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_05f9d2d1a38a_5]
example : jurisdiction_05f9d2d1a38a_5 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_05f9d2d1a38a_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_05f9d2d1a38a_5 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_05f9d2d1a38a_5 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第二十四条（节选）　设区的市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_9a3a72d2880f_24 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["设区的市"])
theorem rule_9a3a72d2880f_24 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9a3a72d2880f_24 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["设区的市"] := by
  simp [jurisdiction_9a3a72d2880f_24]
example : jurisdiction_9a3a72d2880f_24 true "人民政府" "机关本身" "设区的市" = true := by decide
example : jurisdiction_9a3a72d2880f_24 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_9a3a72d2880f_24 true "人民政府" "其他职务" "设区的市" = false := by decide
example : jurisdiction_9a3a72d2880f_24 false "人民政府" "机关本身" "设区的市" = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第四十一条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_9a3a72d2880f_41 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_9a3a72d2880f_41 (withinArea : Bool) (body seat level : String) :
    jurisdiction_9a3a72d2880f_41 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_9a3a72d2880f_41]
example : jurisdiction_9a3a72d2880f_41 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_9a3a72d2880f_41 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_9a3a72d2880f_41 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_9a3a72d2880f_41 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
