import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d12e171e09d9_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d12e171e09d9_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d12e171e09d9_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d12e171e09d9_4]
example : tierCheck_d12e171e09d9_4 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d12e171e09d9_4 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d12e171e09d9_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d12e171e09d9_4 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d12e171e09d9_8 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d12e171e09d9_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d12e171e09d9_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d12e171e09d9_8]
example : tierCheck_d12e171e09d9_8 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d12e171e09d9_8 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d12e171e09d9_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d12e171e09d9_8 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0534e4eb8b9b_13 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0534e4eb8b9b_13 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0534e4eb8b9b_13 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0534e4eb8b9b_13]
example : tierCheck_0534e4eb8b9b_13 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0534e4eb8b9b_13 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0534e4eb8b9b_13 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0534e4eb8b9b_13 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_94404d7f15c9_16 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_94404d7f15c9_16 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_94404d7f15c9_16 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_94404d7f15c9_16]
example : tierCheck_94404d7f15c9_16 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_94404d7f15c9_16 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_94404d7f15c9_16 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_94404d7f15c9_16 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第二十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_01a0511e2fc0_20 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_01a0511e2fc0_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_01a0511e2fc0_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_01a0511e2fc0_20]
example : tierCheck_01a0511e2fc0_20 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_01a0511e2fc0_20 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_01a0511e2fc0_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_01a0511e2fc0_20 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第四十条（节选）　县级以上行业主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_01a0511e2fc0_40 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "行业主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_01a0511e2fc0_40 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_01a0511e2fc0_40 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "行业主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_01a0511e2fc0_40]
example : tierCheck_01a0511e2fc0_40 true true "行业主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_01a0511e2fc0_40 true true "行业主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_01a0511e2fc0_40 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_01a0511e2fc0_40 true false "行业主管部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
