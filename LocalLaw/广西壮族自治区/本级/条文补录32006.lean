import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第三条（节选）　乡镇人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_46bc5766f329_3 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_46bc5766f329_3 (withinArea : Bool) (body seat level : String) :
    jurisdiction_46bc5766f329_3 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_46bc5766f329_3]
example : jurisdiction_46bc5766f329_3 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_46bc5766f329_3 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_46bc5766f329_3 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_46bc5766f329_3 false "人民政府" "机关本身" "乡" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第七条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_46bc5766f329_7 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_46bc5766f329_7 (withinArea : Bool) (body seat level : String) :
    jurisdiction_46bc5766f329_7 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_46bc5766f329_7]
example : jurisdiction_46bc5766f329_7 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_46bc5766f329_7 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_46bc5766f329_7 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_46bc5766f329_7 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第十一条（节选）　市人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_46bc5766f329_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"])
theorem rule_46bc5766f329_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_46bc5766f329_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["市"] := by
  simp [jurisdiction_46bc5766f329_11]
example : jurisdiction_46bc5766f329_11 true "人民政府" "机关本身" "市" = true := by decide
example : jurisdiction_46bc5766f329_11 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_46bc5766f329_11 true "人民政府" "其他职务" "市" = false := by decide
example : jurisdiction_46bc5766f329_11 false "人民政府" "机关本身" "市" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第十九条（节选）　自治区人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_46bc5766f329_19 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"])
theorem rule_46bc5766f329_19 (withinArea : Bool) (body seat level : String) :
    jurisdiction_46bc5766f329_19 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["自治区"] := by
  simp [jurisdiction_46bc5766f329_19]
example : jurisdiction_46bc5766f329_19 true "人民政府" "机关本身" "自治区" = true := by decide
example : jurisdiction_46bc5766f329_19 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_46bc5766f329_19 true "人民政府" "其他职务" "自治区" = false := by decide
example : jurisdiction_46bc5766f329_19 false "人民政府" "机关本身" "自治区" = false := by decide

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第十一条（节选）　乡、镇人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_50dd268ac7a5_11 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_50dd268ac7a5_11 (withinArea : Bool) (body seat level : String) :
    jurisdiction_50dd268ac7a5_11 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_50dd268ac7a5_11]
example : jurisdiction_50dd268ac7a5_11 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_50dd268ac7a5_11 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_50dd268ac7a5_11 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_50dd268ac7a5_11 false "人民政府" "机关本身" "乡" = false := by decide

end LocalLaw.Supplement
