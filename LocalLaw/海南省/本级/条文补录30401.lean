import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三十七条（节选）　本级人民代表大会
本级机关与本地层级的匹配
-/
def tierCheck_3763467d367c_37 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会" ∧ tier = reference)
theorem rule_3763467d367c_37 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_3763467d367c_37 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会" ∧ tier = reference := by
  simp [tierCheck_3763467d367c_37]
example : tierCheck_3763467d367c_37 true true "人民代表大会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_3763467d367c_37 true true "人民代表大会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_3763467d367c_37 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_3763467d367c_37 true false "人民代表大会" "县级" "县级" (some "地级") = false := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第四十九条（节选）　县级以上人民政府农业农村主管部门
县级以上地方机关的种类和层级
-/
def tierCheck_d9e6a14006ed_49 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_d9e6a14006ed_49 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_d9e6a14006ed_49 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府农业农村主管部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_d9e6a14006ed_49]
example : tierCheck_d9e6a14006ed_49 true true "人民政府农业农村主管部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_d9e6a14006ed_49 true true "人民政府农业农村主管部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_d9e6a14006ed_49 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_d9e6a14006ed_49 true false "人民政府农业农村主管部门" "县级" "县级" (some "地级") = false := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第四十二条（节选）　县级以上人民政府劳动行政部门
县级以上地方机关的种类和层级
-/
def tierCheck_c4ae13643224_42 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府劳动行政部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c4ae13643224_42 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c4ae13643224_42 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府劳动行政部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c4ae13643224_42]
example : tierCheck_c4ae13643224_42 true true "人民政府劳动行政部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c4ae13643224_42 true true "人民政府劳动行政部门" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c4ae13643224_42 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c4ae13643224_42 true false "人民政府劳动行政部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
