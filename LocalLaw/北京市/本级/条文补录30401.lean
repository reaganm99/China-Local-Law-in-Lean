import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第五条（节选）　同级人民政府
同级机关与参照层级的匹配
-/
def tierCheck_b82d056c48b1_5 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_b82d056c48b1_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_b82d056c48b1_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_b82d056c48b1_5]
example : tierCheck_b82d056c48b1_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_b82d056c48b1_5 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_b82d056c48b1_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_b82d056c48b1_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第十二条（节选）　本级人民政府
本级机关与本地层级的匹配
-/
def tierCheck_40a96db71e92_12 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_40a96db71e92_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_40a96db71e92_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_40a96db71e92_12]
example : tierCheck_40a96db71e92_12 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_40a96db71e92_12 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_40a96db71e92_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_40a96db71e92_12 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
