import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十六条（节选）　县人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e88c8f675ce4_26 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县"])
theorem rule_e88c8f675ce4_26 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e88c8f675ce4_26 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县"] := by
  simp [jurisdiction_e88c8f675ce4_26]
example : jurisdiction_e88c8f675ce4_26 true "人民政府" "机关本身" "县" = true := by decide
example : jurisdiction_e88c8f675ce4_26 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e88c8f675ce4_26 true "人民政府" "其他职务" "县" = false := by decide
example : jurisdiction_e88c8f675ce4_26 false "人民政府" "机关本身" "县" = false := by decide

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第十三条（节选）　州人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_a95818d1caca_13 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["州"])
theorem rule_a95818d1caca_13 (withinArea : Bool) (body seat level : String) :
    jurisdiction_a95818d1caca_13 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["州"] := by
  simp [jurisdiction_a95818d1caca_13]
example : jurisdiction_a95818d1caca_13 true "人民政府" "机关本身" "州" = true := by decide
example : jurisdiction_a95818d1caca_13 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_a95818d1caca_13 true "人民政府" "其他职务" "州" = false := by decide
example : jurisdiction_a95818d1caca_13 false "人民政府" "机关本身" "州" = false := by decide

end LocalLaw.Supplement
