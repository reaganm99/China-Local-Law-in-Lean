import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第二条（节选）　乡、镇人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_2cc02d9c2927_2 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_2cc02d9c2927_2 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2cc02d9c2927_2 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_2cc02d9c2927_2]
example : jurisdiction_2cc02d9c2927_2 true "人民代表大会" "机关本身" "乡" = true := by decide
example : jurisdiction_2cc02d9c2927_2 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_2cc02d9c2927_2 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_2cc02d9c2927_2 false "人民代表大会" "机关本身" "乡" = false := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第九条（节选）　乡、镇人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_2cc02d9c2927_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_2cc02d9c2927_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2cc02d9c2927_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_2cc02d9c2927_9]
example : jurisdiction_2cc02d9c2927_9 true "人民代表大会" "机关本身" "乡" = true := by decide
example : jurisdiction_2cc02d9c2927_9 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_2cc02d9c2927_9 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_2cc02d9c2927_9 false "人民代表大会" "机关本身" "乡" = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第五十四条（节选）　自治区人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_0d2d23e4876d_54 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_0d2d23e4876d_54 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0d2d23e4876d_54 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_0d2d23e4876d_54]
example : jurisdiction_0d2d23e4876d_54 true "人民代表大会" "机关本身" "自治区" = true := by decide
example : jurisdiction_0d2d23e4876d_54 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_0d2d23e4876d_54 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_0d2d23e4876d_54 false "人民代表大会" "机关本身" "自治区" = false := by decide

end LocalLaw.Supplement
