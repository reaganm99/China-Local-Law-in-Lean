import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_fe6b5380da82_17 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_fe6b5380da82_17 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_fe6b5380da82_17 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_fe6b5380da82_17]
example : tierCheck_fe6b5380da82_17 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_fe6b5380da82_17 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_fe6b5380da82_17 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_fe6b5380da82_17 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_fe6b5380da82_23 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_fe6b5380da82_23 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_fe6b5380da82_23 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_fe6b5380da82_23]
example : tierCheck_fe6b5380da82_23 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_fe6b5380da82_23 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_fe6b5380da82_23 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_fe6b5380da82_23 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二十八条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_fe6b5380da82_28 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_fe6b5380da82_28 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_fe6b5380da82_28 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_fe6b5380da82_28]
example : tierCheck_fe6b5380da82_28 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_fe6b5380da82_28 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_fe6b5380da82_28 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_fe6b5380da82_28 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
