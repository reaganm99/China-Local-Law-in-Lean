import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文节选
第三条（节选）　所在地县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0edf19583ac1_3 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"])
theorem rule_0edf19583ac1_3 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0edf19583ac1_3 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_0edf19583ac1_3]
example : jurisdiction_0edf19583ac1_3 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_0edf19583ac1_3 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0edf19583ac1_3 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_0edf19583ac1_3 false "人民政府" "机关本身" "县级" = false := by decide

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第四十四条（节选）　省人民代表大会常务委员会
本地机关的归属和特定职务
-/
def jurisdiction_7aa0757f96b2_44 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"])
theorem rule_7aa0757f96b2_44 (withinArea : Bool) (body seat level : String) :
    jurisdiction_7aa0757f96b2_44 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常务委员会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_7aa0757f96b2_44]
example : jurisdiction_7aa0757f96b2_44 true "人民代表大会" "常务委员会" "省" = true := by decide
example : jurisdiction_7aa0757f96b2_44 true "人民代表大会" "常务委员会" "其他层级" = false := by decide
example : jurisdiction_7aa0757f96b2_44 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_7aa0757f96b2_44 false "人民代表大会" "常务委员会" "省" = false := by decide

end LocalLaw.Supplement
