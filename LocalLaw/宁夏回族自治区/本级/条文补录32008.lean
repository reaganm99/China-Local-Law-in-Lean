import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第五条（节选）　同级人民政府
同级机关与参照层级的匹配
-/
def tierCheck_256171ac2db3_5 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_256171ac2db3_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_256171ac2db3_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_256171ac2db3_5]
example : tierCheck_256171ac2db3_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_256171ac2db3_5 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第四十二条（节选）　同级人民政府和主管部门
同级机关与参照层级的匹配
-/
def tierCheck_256171ac2db3_42 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府和主管部门" ∧ tier = reference)
theorem rule_256171ac2db3_42 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_256171ac2db3_42 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府和主管部门" ∧ tier = reference := by
  simp [tierCheck_256171ac2db3_42]
example : tierCheck_256171ac2db3_42 true true "人民政府和主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_256171ac2db3_42 true true "人民政府和主管部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_42 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_256171ac2db3_42 true false "人民政府和主管部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
