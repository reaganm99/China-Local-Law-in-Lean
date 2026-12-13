import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_6697d04bee62_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_6697d04bee62_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_6697d04bee62_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_6697d04bee62_6]
example : tierCheck_6697d04bee62_6 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_6697d04bee62_6 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_6697d04bee62_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_6697d04bee62_6 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第十五条（节选）　县级以上人民政府农业农村主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_6697d04bee62_15 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_6697d04bee62_15 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_6697d04bee62_15 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_6697d04bee62_15]
example : tierCheck_6697d04bee62_15 true true "人民政府农业农村主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_6697d04bee62_15 true true "人民政府农业农村主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_6697d04bee62_15 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_6697d04bee62_15 true false "人民政府农业农村主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第三十八条（节选）　县级以上人民政府价格主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_a286ee24b324_38 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府价格主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_a286ee24b324_38 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_a286ee24b324_38 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府价格主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_a286ee24b324_38]
example : tierCheck_a286ee24b324_38 true true "人民政府价格主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_a286ee24b324_38 true true "人民政府价格主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_a286ee24b324_38 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_a286ee24b324_38 true false "人民政府价格主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_9a527fc6e3f4_20 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_9a527fc6e3f4_20 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_9a527fc6e3f4_20 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_9a527fc6e3f4_20]
example : tierCheck_9a527fc6e3f4_20 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_9a527fc6e3f4_20 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_9a527fc6e3f4_20 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_9a527fc6e3f4_20 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三十条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_8df9b92c80c1_30 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_8df9b92c80c1_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8df9b92c80c1_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_8df9b92c80c1_30]
example : tierCheck_8df9b92c80c1_30 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_8df9b92c80c1_30 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_8df9b92c80c1_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8df9b92c80c1_30 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
