import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_d7341324dec9_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d7341324dec9_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d7341324dec9_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d7341324dec9_5]
example : tierCheck_d7341324dec9_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d7341324dec9_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d7341324dec9_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d7341324dec9_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1ad0fbf75278_7 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1ad0fbf75278_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1ad0fbf75278_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1ad0fbf75278_7]
example : tierCheck_1ad0fbf75278_7 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1ad0fbf75278_7 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1ad0fbf75278_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1ad0fbf75278_7 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二十五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_1ad0fbf75278_25 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_1ad0fbf75278_25 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_1ad0fbf75278_25 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_1ad0fbf75278_25]
example : tierCheck_1ad0fbf75278_25 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_1ad0fbf75278_25 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_1ad0fbf75278_25 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_1ad0fbf75278_25 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
