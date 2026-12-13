import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第六条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_09fa367ed826_6 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_09fa367ed826_6 (withinArea : Bool) (body seat level : String) :
    jurisdiction_09fa367ed826_6 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_09fa367ed826_6]
example : jurisdiction_09fa367ed826_6 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_09fa367ed826_6 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_09fa367ed826_6 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_09fa367ed826_6 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第三十六条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_09fa367ed826_36 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_09fa367ed826_36 (withinArea : Bool) (body seat level : String) :
    jurisdiction_09fa367ed826_36 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_09fa367ed826_36]
example : jurisdiction_09fa367ed826_36 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_09fa367ed826_36 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_09fa367ed826_36 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_09fa367ed826_36 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第三十七条（节选）　设区的市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_09fa367ed826_37 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["设区的市"])
theorem rule_09fa367ed826_37 (withinArea : Bool) (body seat level : String) :
    jurisdiction_09fa367ed826_37 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["设区的市"] := by
  simp [jurisdiction_09fa367ed826_37]
example : jurisdiction_09fa367ed826_37 true "人民政府" "机关本身" "设区的市" = true := by decide
example : jurisdiction_09fa367ed826_37 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_09fa367ed826_37 true "人民政府" "其他职务" "设区的市" = false := by decide
example : jurisdiction_09fa367ed826_37 false "人民政府" "机关本身" "设区的市" = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四十一条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_09fa367ed826_41 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_09fa367ed826_41 (withinArea : Bool) (body seat level : String) :
    jurisdiction_09fa367ed826_41 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_09fa367ed826_41]
example : jurisdiction_09fa367ed826_41 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_09fa367ed826_41 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_09fa367ed826_41 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_09fa367ed826_41 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四十三条（节选）　所在地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_09fa367ed826_43 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"])
theorem rule_09fa367ed826_43 (withinArea : Bool) (body seat level : String) :
    jurisdiction_09fa367ed826_43 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"] := by
  simp [jurisdiction_09fa367ed826_43]
example : jurisdiction_09fa367ed826_43 true "人民政府" "机关本身" "所在地" = true := by decide
example : jurisdiction_09fa367ed826_43 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_09fa367ed826_43 true "人民政府" "其他职务" "所在地" = false := by decide
example : jurisdiction_09fa367ed826_43 false "人民政府" "机关本身" "所在地" = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第十七条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_ff7f1656ee46_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_ff7f1656ee46_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_ff7f1656ee46_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_ff7f1656ee46_17]
example : jurisdiction_ff7f1656ee46_17 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_ff7f1656ee46_17 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_ff7f1656ee46_17 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_ff7f1656ee46_17 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
