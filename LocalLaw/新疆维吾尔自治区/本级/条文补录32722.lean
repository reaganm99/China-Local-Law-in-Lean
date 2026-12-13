import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_0c077ca88687_6 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_0c077ca88687_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_0c077ca88687_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_0c077ca88687_6]
example : tierCheck_0c077ca88687_6 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_0c077ca88687_6 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_0c077ca88687_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_0c077ca88687_6 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第二十六条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_141abe6d9494_26 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_141abe6d9494_26 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_141abe6d9494_26 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_141abe6d9494_26]
example : tierCheck_141abe6d9494_26 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_141abe6d9494_26 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_141abe6d9494_26 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_141abe6d9494_26 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
