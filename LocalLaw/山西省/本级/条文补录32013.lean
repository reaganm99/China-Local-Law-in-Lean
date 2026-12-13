import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_eee1ab8ac9ee_3 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_eee1ab8ac9ee_3 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_eee1ab8ac9ee_3 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_eee1ab8ac9ee_3]
example : tierCheck_eee1ab8ac9ee_3 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_eee1ab8ac9ee_3 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_eee1ab8ac9ee_3 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_eee1ab8ac9ee_3 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_eee1ab8ac9ee_27 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_eee1ab8ac9ee_27 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_eee1ab8ac9ee_27 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_eee1ab8ac9ee_27]
example : tierCheck_eee1ab8ac9ee_27 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_eee1ab8ac9ee_27 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_eee1ab8ac9ee_27 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_eee1ab8ac9ee_27 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_eee1ab8ac9ee_29 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_eee1ab8ac9ee_29 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_eee1ab8ac9ee_29 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_eee1ab8ac9ee_29]
example : tierCheck_eee1ab8ac9ee_29 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_eee1ab8ac9ee_29 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_eee1ab8ac9ee_29 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_eee1ab8ac9ee_29 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第四十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_eee1ab8ac9ee_40 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_eee1ab8ac9ee_40 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_eee1ab8ac9ee_40 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_eee1ab8ac9ee_40]
example : tierCheck_eee1ab8ac9ee_40 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_eee1ab8ac9ee_40 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_eee1ab8ac9ee_40 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_eee1ab8ac9ee_40 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c3ed34ecc74f_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c3ed34ecc74f_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c3ed34ecc74f_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c3ed34ecc74f_18]
example : tierCheck_c3ed34ecc74f_18 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c3ed34ecc74f_18 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_18 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第十九条（节选）　县级以上人民政府有关部门
县级以上地方机关的种类和层级
-/
def tierCheck_c3ed34ecc74f_19 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c3ed34ecc74f_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c3ed34ecc74f_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c3ed34ecc74f_19]
example : tierCheck_c3ed34ecc74f_19 true true "人民政府有关部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c3ed34ecc74f_19 true true "人民政府有关部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_19 true false "人民政府有关部门" "县级" "县级" (some "地级") = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第二十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c3ed34ecc74f_27 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c3ed34ecc74f_27 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c3ed34ecc74f_27 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c3ed34ecc74f_27]
example : tierCheck_c3ed34ecc74f_27 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c3ed34ecc74f_27 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_27 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_27 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第三十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c3ed34ecc74f_30 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c3ed34ecc74f_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c3ed34ecc74f_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c3ed34ecc74f_30]
example : tierCheck_c3ed34ecc74f_30 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c3ed34ecc74f_30 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_30 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第四十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c3ed34ecc74f_41 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c3ed34ecc74f_41 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c3ed34ecc74f_41 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c3ed34ecc74f_41]
example : tierCheck_c3ed34ecc74f_41 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c3ed34ecc74f_41 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_41 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c3ed34ecc74f_41 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_f9f04e62cf01_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_f9f04e62cf01_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_f9f04e62cf01_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_f9f04e62cf01_4]
example : tierCheck_f9f04e62cf01_4 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_f9f04e62cf01_4 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_f9f04e62cf01_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_f9f04e62cf01_4 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
