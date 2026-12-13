import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五十五条（节选）　自治州人民代表大会专门委员会
本地机关的归属和特定职务
-/
def jurisdiction_5618bb46c001_55 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["自治州"])
theorem rule_5618bb46c001_55 (withinArea : Bool) (body seat level : String) :
    jurisdiction_5618bb46c001_55 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "专门委员会" ∧ level ∈ ["自治州"] := by
  simp [jurisdiction_5618bb46c001_55]
example : jurisdiction_5618bb46c001_55 true "人民代表大会" "专门委员会" "自治州" = true := by decide
example : jurisdiction_5618bb46c001_55 true "人民代表大会" "专门委员会" "其他层级" = false := by decide
example : jurisdiction_5618bb46c001_55 true "人民代表大会" "其他职务" "自治州" = false := by decide
example : jurisdiction_5618bb46c001_55 false "人民代表大会" "专门委员会" "自治州" = false := by decide

end LocalLaw.Supplement
