import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第七条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_2dcc2e042df1_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_2dcc2e042df1_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_2dcc2e042df1_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_2dcc2e042df1_7]
example : tierCheck_2dcc2e042df1_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_2dcc2e042df1_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_2dcc2e042df1_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_2dcc2e042df1_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第七条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_491f1fac0240_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_491f1fac0240_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_491f1fac0240_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_491f1fac0240_7]
example : tierCheck_491f1fac0240_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_491f1fac0240_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_491f1fac0240_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_491f1fac0240_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第十条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_491f1fac0240_10 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_491f1fac0240_10 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_491f1fac0240_10 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_491f1fac0240_10]
example : tierCheck_491f1fac0240_10 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_491f1fac0240_10 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_491f1fac0240_10 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_491f1fac0240_10 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第十二条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_491f1fac0240_12 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_491f1fac0240_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_491f1fac0240_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_491f1fac0240_12]
example : tierCheck_491f1fac0240_12 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_491f1fac0240_12 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_491f1fac0240_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_491f1fac0240_12 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第二十二条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_491f1fac0240_22 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_491f1fac0240_22 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_491f1fac0240_22 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_491f1fac0240_22]
example : tierCheck_491f1fac0240_22 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_491f1fac0240_22 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_491f1fac0240_22 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_491f1fac0240_22 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第二十六条（节选）　县级以上地方人民政府有关部门
县级以上地方机关的种类和层级
-/
def tierCheck_d3a595e3c30e_26 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d3a595e3c30e_26 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d3a595e3c30e_26 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d3a595e3c30e_26]
example : tierCheck_d3a595e3c30e_26 true true "人民政府有关部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d3a595e3c30e_26 true true "人民政府有关部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_26 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_26 true false "人民政府有关部门" "县级" "县级" (some "地级") = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第二十七条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d3a595e3c30e_27 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d3a595e3c30e_27 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d3a595e3c30e_27 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d3a595e3c30e_27]
example : tierCheck_d3a595e3c30e_27 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d3a595e3c30e_27 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_27 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_27 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第三十二条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d3a595e3c30e_32 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d3a595e3c30e_32 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d3a595e3c30e_32 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d3a595e3c30e_32]
example : tierCheck_d3a595e3c30e_32 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d3a595e3c30e_32 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_32 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_32 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第三十八条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d3a595e3c30e_38 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d3a595e3c30e_38 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d3a595e3c30e_38 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d3a595e3c30e_38]
example : tierCheck_d3a595e3c30e_38 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d3a595e3c30e_38 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_38 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_38 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第四十四条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d3a595e3c30e_44 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d3a595e3c30e_44 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d3a595e3c30e_44 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d3a595e3c30e_44]
example : tierCheck_d3a595e3c30e_44 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d3a595e3c30e_44 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_44 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_44 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第四十六条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d3a595e3c30e_46 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d3a595e3c30e_46 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d3a595e3c30e_46 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d3a595e3c30e_46]
example : tierCheck_d3a595e3c30e_46 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d3a595e3c30e_46 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_46 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_46 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第四十七条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d3a595e3c30e_47 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d3a595e3c30e_47 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d3a595e3c30e_47 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d3a595e3c30e_47]
example : tierCheck_d3a595e3c30e_47 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d3a595e3c30e_47 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_47 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d3a595e3c30e_47 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第三十条（节选）　县级以上地方人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_05f9d2d1a38a_30 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_05f9d2d1a38a_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_05f9d2d1a38a_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_05f9d2d1a38a_30]
example : tierCheck_05f9d2d1a38a_30 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_05f9d2d1a38a_30 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_05f9d2d1a38a_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_05f9d2d1a38a_30 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
