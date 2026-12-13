import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1e6ac418b375_13 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1e6ac418b375_13 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1e6ac418b375_13 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1e6ac418b375_13]
example : tierCheck_1e6ac418b375_13 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1e6ac418b375_13 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_13 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_13 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第二十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1e6ac418b375_21 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1e6ac418b375_21 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1e6ac418b375_21 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1e6ac418b375_21]
example : tierCheck_1e6ac418b375_21 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1e6ac418b375_21 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_21 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_21 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第二十四条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1e6ac418b375_24 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1e6ac418b375_24 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1e6ac418b375_24 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1e6ac418b375_24]
example : tierCheck_1e6ac418b375_24 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1e6ac418b375_24 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_24 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_24 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第二十五条（节选）　县级以上人民政府有关主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_1e6ac418b375_25 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府有关主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1e6ac418b375_25 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1e6ac418b375_25 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府有关主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1e6ac418b375_25]
example : tierCheck_1e6ac418b375_25 true true "人民政府有关主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1e6ac418b375_25 true true "人民政府有关主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_25 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_25 true false "人民政府有关主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第二十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1e6ac418b375_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1e6ac418b375_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1e6ac418b375_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1e6ac418b375_28]
example : tierCheck_1e6ac418b375_28 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1e6ac418b375_28 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_28 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第三十一条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1e6ac418b375_31 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1e6ac418b375_31 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1e6ac418b375_31 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1e6ac418b375_31]
example : tierCheck_1e6ac418b375_31 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1e6ac418b375_31 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_31 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1e6ac418b375_31 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第三十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_a2d805f53855_30 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a2d805f53855_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a2d805f53855_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a2d805f53855_30]
example : tierCheck_a2d805f53855_30 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a2d805f53855_30 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a2d805f53855_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a2d805f53855_30 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第三十二条（节选）　县级以上人民政府教育主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_313f0374b5f5_32 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府教育主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_313f0374b5f5_32 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_313f0374b5f5_32 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府教育主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_313f0374b5f5_32]
example : tierCheck_313f0374b5f5_32 true true "人民政府教育主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_313f0374b5f5_32 true true "人民政府教育主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_313f0374b5f5_32 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_313f0374b5f5_32 true false "人民政府教育主管部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
