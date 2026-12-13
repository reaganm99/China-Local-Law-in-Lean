import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第四条（节选）　乡镇人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_e41c11b29d9b_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_e41c11b29d9b_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_e41c11b29d9b_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_e41c11b29d9b_4]
example : jurisdiction_e41c11b29d9b_4 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_e41c11b29d9b_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_e41c11b29d9b_4 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_e41c11b29d9b_4 false "人民政府" "机关本身" "乡" = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第四条（节选）　地方各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_99c123dc9228_4 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_99c123dc9228_4 (withinArea : Bool) (body seat level : String) :
    jurisdiction_99c123dc9228_4 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_99c123dc9228_4]
example : jurisdiction_99c123dc9228_4 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_99c123dc9228_4 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_99c123dc9228_4 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_99c123dc9228_4 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第八条（节选）　乡（镇）人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_22c157c3bc7f_8 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"])
theorem rule_22c157c3bc7f_8 (withinArea : Bool) (body seat level : String) :
    jurisdiction_22c157c3bc7f_8 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡", "镇"] := by
  simp [jurisdiction_22c157c3bc7f_8]
example : jurisdiction_22c157c3bc7f_8 true "人民政府" "机关本身" "乡" = true := by decide
example : jurisdiction_22c157c3bc7f_8 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_22c157c3bc7f_8 true "人民政府" "其他职务" "乡" = false := by decide
example : jurisdiction_22c157c3bc7f_8 false "人民政府" "机关本身" "乡" = false := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第五条（节选）　各级人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_6a3d19fac669_5 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"])
theorem rule_6a3d19fac669_5 (withinArea : Bool) (body seat level : String) :
    jurisdiction_6a3d19fac669_5 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["乡级", "县级", "地级", "省级"] := by
  simp [jurisdiction_6a3d19fac669_5]
example : jurisdiction_6a3d19fac669_5 true "人民政府" "机关本身" "乡级" = true := by decide
example : jurisdiction_6a3d19fac669_5 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_6a3d19fac669_5 true "人民政府" "其他职务" "乡级" = false := by decide
example : jurisdiction_6a3d19fac669_5 false "人民政府" "机关本身" "乡级" = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第十五条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_b68416f482f4_15 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_b68416f482f4_15 (withinArea : Bool) (body seat level : String) :
    jurisdiction_b68416f482f4_15 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_b68416f482f4_15]
example : jurisdiction_b68416f482f4_15 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_b68416f482f4_15 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_b68416f482f4_15 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_b68416f482f4_15 false "人民政府" "机关本身" "省" = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第四十五条（节选）　省人民政府
地方机关的辖区与机构类别
-/
def jurisdiction_b68416f482f4_45 (withinArea : Bool) (body seat level : String) : Bool :=
  decide (withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"])
theorem rule_b68416f482f4_45 (withinArea : Bool) (body seat level : String) :
    jurisdiction_b68416f482f4_45 withinArea body seat level = true ↔ withinArea = true ∧ body = "人民政府" ∧ seat = "机关本身" ∧ level ∈ ["省"] := by
  simp [jurisdiction_b68416f482f4_45]
example : jurisdiction_b68416f482f4_45 true "人民政府" "机关本身" "省" = true := by decide
example : jurisdiction_b68416f482f4_45 true "人民政府" "机关本身" "其他层级" = false := by decide
example : jurisdiction_b68416f482f4_45 true "人民政府" "其他职务" "省" = false := by decide
example : jurisdiction_b68416f482f4_45 false "人民政府" "机关本身" "省" = false := by decide

end LocalLaw.Supplement
