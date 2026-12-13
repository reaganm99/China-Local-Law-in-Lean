import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_256171ac2db3_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_256171ac2db3_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_256171ac2db3_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_256171ac2db3_6]
example : tierCheck_256171ac2db3_6 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_256171ac2db3_6 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_6 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_256171ac2db3_18 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_256171ac2db3_18 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_256171ac2db3_18 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_256171ac2db3_18]
example : tierCheck_256171ac2db3_18 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_256171ac2db3_18 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_18 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_18 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_256171ac2db3_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_256171ac2db3_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_256171ac2db3_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_256171ac2db3_28]
example : tierCheck_256171ac2db3_28 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_256171ac2db3_28 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_28 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_9d7d8f4f1e0e_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_9d7d8f4f1e0e_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9d7d8f4f1e0e_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_9d7d8f4f1e0e_7]
example : tierCheck_9d7d8f4f1e0e_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9d7d8f4f1e0e_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_9d7d8f4f1e0e_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9d7d8f4f1e0e_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第二十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_9d7d8f4f1e0e_26 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_9d7d8f4f1e0e_26 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9d7d8f4f1e0e_26 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_9d7d8f4f1e0e_26]
example : tierCheck_9d7d8f4f1e0e_26 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9d7d8f4f1e0e_26 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_9d7d8f4f1e0e_26 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9d7d8f4f1e0e_26 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
原文节选
第十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d3b9d52bebc2_19 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d3b9d52bebc2_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d3b9d52bebc2_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d3b9d52bebc2_19]
example : tierCheck_d3b9d52bebc2_19 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d3b9d52bebc2_19 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d3b9d52bebc2_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d3b9d52bebc2_19 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
