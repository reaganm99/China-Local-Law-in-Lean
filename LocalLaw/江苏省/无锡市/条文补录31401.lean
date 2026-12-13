import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第四十六条（节选）　省人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_277a9dd402aa_46 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_277a9dd402aa_46 (withinArea : Bool) (body seat level : String) :
    jurisdiction_277a9dd402aa_46 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_277a9dd402aa_46]
example : jurisdiction_277a9dd402aa_46 true "人民代表大会" "机关本身" "省" = true := by decide
example : jurisdiction_277a9dd402aa_46 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_277a9dd402aa_46 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_277a9dd402aa_46 false "人民代表大会" "机关本身" "省" = false := by decide

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二十一条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_411d801f030f_21 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_411d801f030f_21 (withinArea : Bool) (body seat level : String) :
    jurisdiction_411d801f030f_21 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_411d801f030f_21]
example : jurisdiction_411d801f030f_21 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_411d801f030f_21 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_411d801f030f_21 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_411d801f030f_21 false "人民政府" "机关本身" "市" = false := by decide

end LocalLaw.Supplement
