import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第三十条（节选）　本级人民政府有关部门
本级机关与本地层级的匹配
-/
def tierCheck_d16edf810fe1_30 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府有关部门" ∧ tier = reference)
theorem rule_d16edf810fe1_30 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d16edf810fe1_30 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府有关部门" ∧ tier = reference := by
  simp [tierCheck_d16edf810fe1_30]
example : tierCheck_d16edf810fe1_30 true true "人民政府有关部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d16edf810fe1_30 true true "人民政府有关部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_d16edf810fe1_30 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d16edf810fe1_30 true false "人民政府有关部门" "县级" "县级" (some "地级") = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第四条（节选）　本级人民政府公安机关
本级机关与本地层级的匹配
-/
def tierCheck_476f89d34f92_4 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府公安机关" ∧ tier = reference)
theorem rule_476f89d34f92_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_476f89d34f92_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府公安机关" ∧ tier = reference := by
  simp [tierCheck_476f89d34f92_4]
example : tierCheck_476f89d34f92_4 true true "人民政府公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_476f89d34f92_4 true true "人民政府公安机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_476f89d34f92_4 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_476f89d34f92_4 true false "人民政府公安机关" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
