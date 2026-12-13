import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128424b7f01cc
原文节选
第五条（节选）　上一级人民政府或行政主管机关
上一级机关与直接上级的匹配
-/
def tierCheck_50dd268ac7a5_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府或行政主管机关" ∧ directSuperior = some tier)
theorem rule_50dd268ac7a5_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_50dd268ac7a5_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府或行政主管机关" ∧ directSuperior = some tier := by
  simp [tierCheck_50dd268ac7a5_5]
example : tierCheck_50dd268ac7a5_5 true true "人民政府或行政主管机关" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_50dd268ac7a5_5 true true "人民政府或行政主管机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_50dd268ac7a5_5 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_50dd268ac7a5_5 true false "人民政府或行政主管机关" "地级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
