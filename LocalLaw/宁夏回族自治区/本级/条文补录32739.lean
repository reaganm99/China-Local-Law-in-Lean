import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第三十三条（节选）　乡、镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_2cc02d9c2927_33 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_2cc02d9c2927_33 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2cc02d9c2927_33 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_2cc02d9c2927_33]
example : jurisdiction_2cc02d9c2927_33 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_2cc02d9c2927_33 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_2cc02d9c2927_33 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_2cc02d9c2927_33 false "人民代表大会" "代表" "乡" = false := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第三十四条（节选）　乡、镇人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_2cc02d9c2927_34 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"])
theorem rule_2cc02d9c2927_34 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2cc02d9c2927_34 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_2cc02d9c2927_34]
example : jurisdiction_2cc02d9c2927_34 true "人民代表大会" "代表" "乡" = true := by decide
example : jurisdiction_2cc02d9c2927_34 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_2cc02d9c2927_34 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_2cc02d9c2927_34 false "人民代表大会" "代表" "乡" = false := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第四十三条（节选）　本级人民代表大会主席团
本地机关的归属和特定职务
-/
def jurisdiction_2cc02d9c2927_43 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["本级"])
theorem rule_2cc02d9c2927_43 (withinArea : Bool) (body seat level : String) :
    jurisdiction_2cc02d9c2927_43 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "主席团" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_2cc02d9c2927_43]
example : jurisdiction_2cc02d9c2927_43 true "人民代表大会" "主席团" "本级" = true := by decide
example : jurisdiction_2cc02d9c2927_43 true "人民代表大会" "主席团" "其他层级" = false := by decide
example : jurisdiction_2cc02d9c2927_43 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_2cc02d9c2927_43 false "人民代表大会" "主席团" "本级" = false := by decide

end LocalLaw.Supplement
