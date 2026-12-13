import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第十条（节选）　乡镇人民代表大会
地方机关的辖区与机构类别
-/
def jurisdiction_f76d631a3164_10 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_f76d631a3164_10 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f76d631a3164_10 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_f76d631a3164_10]
example : jurisdiction_f76d631a3164_10 true "人民代表大会" "机关本身" "乡" = true := by decide
example : jurisdiction_f76d631a3164_10 true "人民代表大会" "机关本身" "其他层级" = false := by decide
example : jurisdiction_f76d631a3164_10 true "人民代表大会" "其他职务" "乡" = false := by decide
example : jurisdiction_f76d631a3164_10 false "人民代表大会" "机关本身" "乡" = false := by decide

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第十七条（节选）　本级人民代表大会各专门委员会组成人员
本地机关的归属和特定职务
-/
def jurisdiction_23bea56af515_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"])
theorem rule_23bea56af515_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_23bea56af515_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "各专门委员会组成人员" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_23bea56af515_17]
example : jurisdiction_23bea56af515_17 true "人民代表大会" "各专门委员会组成人员" "本级" = true := by decide
example : jurisdiction_23bea56af515_17 true "人民代表大会" "各专门委员会组成人员" "其他层级" = false := by decide
example : jurisdiction_23bea56af515_17 true "人民代表大会" "其他职务" "本级" = false := by decide
example : jurisdiction_23bea56af515_17 false "人民代表大会" "各专门委员会组成人员" "本级" = false := by decide

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第五条（节选）　省人民政府卫生行政部门
本地机关的归属和特定职务
-/
def jurisdiction_0a7041358959_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["省"])
theorem rule_0a7041358959_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_0a7041358959_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "卫生行政部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_0a7041358959_5]
example : jurisdiction_0a7041358959_5 true "人民政府" "卫生行政部门" "省" = true := by decide
example : jurisdiction_0a7041358959_5 true "人民政府" "卫生行政部门" "其他层级" = false := by decide
example : jurisdiction_0a7041358959_5 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_0a7041358959_5 false "人民政府" "卫生行政部门" "省" = false := by decide

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第二十五条（节选）　各级人民政府行政首长
本地机关的归属和特定职务
-/
def jurisdiction_765f52c60101_25 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_765f52c60101_25 (withinArea : Bool) (body seat level : String) :
    jurisdiction_765f52c60101_25 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "行政首长" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_765f52c60101_25]
example : jurisdiction_765f52c60101_25 true "人民政府" "行政首长" "乡级" = true := by decide
example : jurisdiction_765f52c60101_25 true "人民政府" "行政首长" "其他层级" = false := by decide
example : jurisdiction_765f52c60101_25 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_765f52c60101_25 false "人民政府" "行政首长" "乡级" = false := by decide

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第三条（节选）　本级人民政府的有关部门
本地机关的归属和特定职务
-/
def jurisdiction_f565d27448f3_3 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["本级"])
theorem rule_f565d27448f3_3 (withinArea : Bool) (body seat level : String) :
    jurisdiction_f565d27448f3_3 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "有关部门" ∧ level ∈ ["本级"] := by
  simp [jurisdiction_f565d27448f3_3]
example : jurisdiction_f565d27448f3_3 true "人民政府" "有关部门" "本级" = true := by decide
example : jurisdiction_f565d27448f3_3 true "人民政府" "有关部门" "其他层级" = false := by decide
example : jurisdiction_f565d27448f3_3 true "人民政府" "其他职务" "本级" = false := by decide
example : jurisdiction_f565d27448f3_3 false "人民政府" "有关部门" "本级" = false := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第三十条（节选）　省人大常委会
本地机关的归属和特定职务
-/
def jurisdiction_effea198ecce_30 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"])
theorem rule_effea198ecce_30 (withinArea : Bool) (body seat level : String) :
    jurisdiction_effea198ecce_30 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民代表大会" ∧ seat = "常委会" ∧ level ∈ ["省"] := by
  simp [jurisdiction_effea198ecce_30]
example : jurisdiction_effea198ecce_30 true "人民代表大会" "常委会" "省" = true := by decide
example : jurisdiction_effea198ecce_30 true "人民代表大会" "常委会" "其他层级" = false := by decide
example : jurisdiction_effea198ecce_30 true "人民代表大会" "其他职务" "省" = false := by decide
example : jurisdiction_effea198ecce_30 false "人民代表大会" "常委会" "省" = false := by decide

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第十七条（节选）　省人民政府科学技术行政部门
本地机关的归属和特定职务
-/
def jurisdiction_320154dd1bad_17 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "科学技术行政部门" ∧ level ∈ ["省"])
theorem rule_320154dd1bad_17 (withinArea : Bool) (body seat level : String) :
    jurisdiction_320154dd1bad_17 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "科学技术行政部门" ∧ level ∈ ["省"] := by
  simp [jurisdiction_320154dd1bad_17]
example : jurisdiction_320154dd1bad_17 true "人民政府" "科学技术行政部门" "省" = true := by decide
example : jurisdiction_320154dd1bad_17 true "人民政府" "科学技术行政部门" "其他层级" = false := by decide
example : jurisdiction_320154dd1bad_17 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_320154dd1bad_17 false "人民政府" "科学技术行政部门" "省" = false := by decide

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第九条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_cf0311615987_9 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_cf0311615987_9 (withinArea : Bool) (body seat level : String) :
    jurisdiction_cf0311615987_9 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_cf0311615987_9]
example : jurisdiction_cf0311615987_9 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_cf0311615987_9 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_cf0311615987_9 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_cf0311615987_9 false "人民政府" "机关本身" "市" = false := by decide

end LocalLaw.Supplement
