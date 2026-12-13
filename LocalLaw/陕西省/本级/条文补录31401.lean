import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第十一条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_614625c854e5_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_614625c854e5_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_614625c854e5_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_614625c854e5_11]
example : jurisdiction_614625c854e5_11 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_614625c854e5_11 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_614625c854e5_11 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_614625c854e5_11 false "人民政府" "机关本身" "市" = false := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第五十六条（节选）　县级以上人民政府
县级以上机关的属地与职能
-/
def jurisdiction_6f3bf14badb0_56 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"])
theorem rule_6f3bf14badb0_56 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6f3bf14badb0_56 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级", "地级", "省级"] := by
  simp [jurisdiction_6f3bf14badb0_56]
example : jurisdiction_6f3bf14badb0_56 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_6f3bf14badb0_56 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_6f3bf14badb0_56 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_6f3bf14badb0_56 false "人民政府" "机关本身" "县级" = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第七条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_ea4629deffd2_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_ea4629deffd2_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_ea4629deffd2_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_ea4629deffd2_7]
example : jurisdiction_ea4629deffd2_7 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_ea4629deffd2_7 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_ea4629deffd2_7 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_ea4629deffd2_7 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第四十三条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_ea4629deffd2_43 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_ea4629deffd2_43 (withinArea : Bool) (body seat level : String) :
    jurisdiction_ea4629deffd2_43 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_ea4629deffd2_43]
example : jurisdiction_ea4629deffd2_43 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_ea4629deffd2_43 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_ea4629deffd2_43 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_ea4629deffd2_43 false "人民政府" "机关本身" "乡" = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三十九条（节选）　所在地县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_c71534bd0c83_39 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"])
theorem rule_c71534bd0c83_39 (withinArea : Bool) (body seat level : String) :
    jurisdiction_c71534bd0c83_39 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["县级"] := by
  simp [jurisdiction_c71534bd0c83_39]
example : jurisdiction_c71534bd0c83_39 true "人民政府" "机关本身" "县级" = true := by decide
example : jurisdiction_c71534bd0c83_39 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_c71534bd0c83_39 true "人民政府" "其他职务" "县级" = false := by decide
example : jurisdiction_c71534bd0c83_39 false "人民政府" "机关本身" "县级" = false := by decide

end LocalLaw.Supplement
