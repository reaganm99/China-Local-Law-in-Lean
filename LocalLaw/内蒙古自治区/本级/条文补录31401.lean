import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第二十二条（节选）　自治区人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_3f6593e7d9cb_22 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["自治区"])
theorem rule_3f6593e7d9cb_22 (withinArea : Bool) (body seat level : String) :
    jurisdiction_3f6593e7d9cb_22 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_3f6593e7d9cb_22]
example : jurisdiction_3f6593e7d9cb_22 true "人民代表大会" "代表" "自治区" = true := by decide
example : jurisdiction_3f6593e7d9cb_22 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_3f6593e7d9cb_22 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_3f6593e7d9cb_22 false "人民代表大会" "代表" "自治区" = false := by decide

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第九条（节选）　自治区监察委员会
地方机关的辖区与机构类别
-/
def jurisdiction_b034799a37f9_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "监察委员会" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_b034799a37f9_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_b034799a37f9_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "监察委员会" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_b034799a37f9_9]
example : jurisdiction_b034799a37f9_9 true "监察委员会" "机关本身" "自治区" = true := by decide
example : jurisdiction_b034799a37f9_9 true "监察委员会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_b034799a37f9_9 true "监察委员会" "其他职务" "自治区" = false := by decide
example : jurisdiction_b034799a37f9_9 false "监察委员会" "机关本身" "自治区" = false := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第六十六条（节选）　自治区人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_f3c0ede61e6b_66 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["自治区"])
theorem rule_f3c0ede61e6b_66 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f3c0ede61e6b_66 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_f3c0ede61e6b_66]
example : jurisdiction_f3c0ede61e6b_66 true "人民代表大会" "代表" "自治区" = true := by decide
example : jurisdiction_f3c0ede61e6b_66 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_f3c0ede61e6b_66 true "人民代表大会" "其他职务" "自治区" = false := by decide
example : jurisdiction_f3c0ede61e6b_66 false "人民代表大会" "代表" "自治区" = false := by decide

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第二十五条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_f030eb92fbd2_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_f030eb92fbd2_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f030eb92fbd2_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_f030eb92fbd2_25]
example : jurisdiction_f030eb92fbd2_25 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_f030eb92fbd2_25 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_f030eb92fbd2_25 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_f030eb92fbd2_25 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第二十六条（节选）　本级人民代表大会代表
本地机关的归属和特定职务
-/
def jurisdiction_af4a7468d5b3_26 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"])
theorem rule_af4a7468d5b3_26 (withinArea : Bool) (body seat level : String) :
    jurisdiction_af4a7468d5b3_26 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "代表" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_af4a7468d5b3_26]
example : jurisdiction_af4a7468d5b3_26 true "人民代表大会" "代表" "本级" = true := by decide
example : jurisdiction_af4a7468d5b3_26 true "人民代表大会" "代表" "其他层级" = false := by decide
example : jurisdiction_af4a7468d5b3_26 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_af4a7468d5b3_26 false "人民代表大会" "代表" "本级" = false := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第七条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_462d6246078b_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_462d6246078b_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_462d6246078b_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_462d6246078b_7]
example : jurisdiction_462d6246078b_7 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_462d6246078b_7 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_462d6246078b_7 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_462d6246078b_7 false "人民政府" "行政首长" "乡级" = false := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十六条（节选）　所在地人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_462d6246078b_46 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"])
theorem rule_462d6246078b_46 (withinArea : Bool) (body seat level : String) :
    jurisdiction_462d6246078b_46 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["所在地"] := by
  simp [jurisdiction_462d6246078b_46]
example : jurisdiction_462d6246078b_46 true "人民政府" "机关本身" "所在地" = true := by decide
example : jurisdiction_462d6246078b_46 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_462d6246078b_46 true "人民政府" "其他职务" "所在地" = false := by decide
example : jurisdiction_462d6246078b_46 false "人民政府" "机关本身" "所在地" = false := by decide

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第三十五条（节选）　旗县级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_907ec407a9dd_35 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["旗县级"])
theorem rule_907ec407a9dd_35 (withinArea : Bool) (body seat level : String) :
    jurisdiction_907ec407a9dd_35 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["旗县级"] := by
  simp [jurisdiction_907ec407a9dd_35]
example : jurisdiction_907ec407a9dd_35 true "人民政府" "机关本身" "旗县级" = true := by decide
example : jurisdiction_907ec407a9dd_35 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_907ec407a9dd_35 true "人民政府" "其他职务" "旗县级" = false := by decide
example : jurisdiction_907ec407a9dd_35 false "人民政府" "机关本身" "旗县级" = false := by decide

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第九条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_455e1f8db19a_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_455e1f8db19a_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_455e1f8db19a_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_455e1f8db19a_9]
example : jurisdiction_455e1f8db19a_9 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_455e1f8db19a_9 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_455e1f8db19a_9 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_455e1f8db19a_9 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第四十二条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_455e1f8db19a_42 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_455e1f8db19a_42 (withinArea : Bool) (body seat level : String) :
    jurisdiction_455e1f8db19a_42 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_455e1f8db19a_42]
example : jurisdiction_455e1f8db19a_42 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_455e1f8db19a_42 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_455e1f8db19a_42 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_455e1f8db19a_42 false "人民政府" "机关本身" "自治区" = false := by decide

end LocalLaw.Supplement
