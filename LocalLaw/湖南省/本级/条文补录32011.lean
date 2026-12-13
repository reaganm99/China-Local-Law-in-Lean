import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e41c11b29d9b_8 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e41c11b29d9b_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e41c11b29d9b_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e41c11b29d9b_8]
example : tierCheck_e41c11b29d9b_8 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e41c11b29d9b_8 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_8 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e41c11b29d9b_10 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e41c11b29d9b_10 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e41c11b29d9b_10 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e41c11b29d9b_10]
example : tierCheck_e41c11b29d9b_10 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e41c11b29d9b_10 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_10 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_10 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e41c11b29d9b_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e41c11b29d9b_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e41c11b29d9b_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e41c11b29d9b_12]
example : tierCheck_e41c11b29d9b_12 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e41c11b29d9b_12 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_12 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e41c11b29d9b_13 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e41c11b29d9b_13 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e41c11b29d9b_13 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e41c11b29d9b_13]
example : tierCheck_e41c11b29d9b_13 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e41c11b29d9b_13 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_13 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_13 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第三十二条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e41c11b29d9b_32 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e41c11b29d9b_32 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e41c11b29d9b_32 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e41c11b29d9b_32]
example : tierCheck_e41c11b29d9b_32 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e41c11b29d9b_32 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_32 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_32 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第三十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e41c11b29d9b_35 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e41c11b29d9b_35 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e41c11b29d9b_35 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e41c11b29d9b_35]
example : tierCheck_e41c11b29d9b_35 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e41c11b29d9b_35 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_35 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e41c11b29d9b_35 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第二十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_99c123dc9228_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_99c123dc9228_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_99c123dc9228_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_99c123dc9228_28]
example : tierCheck_99c123dc9228_28 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_99c123dc9228_28 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_99c123dc9228_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_99c123dc9228_28 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第二十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_99c123dc9228_29 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_99c123dc9228_29 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_99c123dc9228_29 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_99c123dc9228_29]
example : tierCheck_99c123dc9228_29 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_99c123dc9228_29 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_99c123dc9228_29 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_99c123dc9228_29 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第三十条（节选）　县级以上人民政府主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_99c123dc9228_30 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_99c123dc9228_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_99c123dc9228_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_99c123dc9228_30]
example : tierCheck_99c123dc9228_30 true true "人民政府主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_99c123dc9228_30 true true "人民政府主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_99c123dc9228_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_99c123dc9228_30 true false "人民政府主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_22c157c3bc7f_14 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_22c157c3bc7f_14 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_22c157c3bc7f_14 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_22c157c3bc7f_14]
example : tierCheck_22c157c3bc7f_14 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_22c157c3bc7f_14 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_22c157c3bc7f_14 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_22c157c3bc7f_14 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第四十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_872ae7fb70a9_46 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_872ae7fb70a9_46 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_872ae7fb70a9_46 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_872ae7fb70a9_46]
example : tierCheck_872ae7fb70a9_46 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_872ae7fb70a9_46 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_872ae7fb70a9_46 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_872ae7fb70a9_46 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第五十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_b68416f482f4_57 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_b68416f482f4_57 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b68416f482f4_57 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_b68416f482f4_57]
example : tierCheck_b68416f482f4_57 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b68416f482f4_57 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_b68416f482f4_57 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b68416f482f4_57 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
