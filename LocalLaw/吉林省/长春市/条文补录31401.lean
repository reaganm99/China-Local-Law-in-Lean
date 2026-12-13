import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第十四条（节选）　市人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_0aaffe2a5415_14 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_0aaffe2a5415_14 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0aaffe2a5415_14 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_0aaffe2a5415_14]
example : jurisdiction_0aaffe2a5415_14 true "人民代表大会" "机关本身" "市" = true := by decide
example : jurisdiction_0aaffe2a5415_14 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0aaffe2a5415_14 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_0aaffe2a5415_14 false "人民代表大会" "机关本身" "市" = false := by decide

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第二十四条（节选）　市人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_0aaffe2a5415_24 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_0aaffe2a5415_24 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0aaffe2a5415_24 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_0aaffe2a5415_24]
example : jurisdiction_0aaffe2a5415_24 true "人民代表大会" "机关本身" "市" = true := by decide
example : jurisdiction_0aaffe2a5415_24 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0aaffe2a5415_24 true "人民代表大会" "其他职务" "市" = false := by decide
example : jurisdiction_0aaffe2a5415_24 false "人民代表大会" "机关本身" "市" = false := by decide

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第四条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_0b4d06f02c98_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_0b4d06f02c98_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0b4d06f02c98_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_0b4d06f02c98_4]
example : jurisdiction_0b4d06f02c98_4 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_0b4d06f02c98_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0b4d06f02c98_4 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_0b4d06f02c98_4 false "人民政府" "机关本身" "市" = false := by decide

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第三十五条（节选）　区人民政府有关部门
本地机关的归属和特定职务
-/
def jurisdiction_df78ac8642fc_35 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["区"])
theorem rule_df78ac8642fc_35 (withinArea : Bool) (body seat level : String) :
    jurisdiction_df78ac8642fc_35 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["区"] := by
  simp [jurisdiction_df78ac8642fc_35]
example : jurisdiction_df78ac8642fc_35 true "人民政府" "有关部门" "区" = true := by decide
example : jurisdiction_df78ac8642fc_35 true "人民政府" "有关部门" "其他层级" = false := by decide
example : jurisdiction_df78ac8642fc_35 true "人民政府" "其他职务" "区" = false := by decide
example : jurisdiction_df78ac8642fc_35 false "人民政府" "有关部门" "区" = false := by decide

end LocalLaw.Supplement
