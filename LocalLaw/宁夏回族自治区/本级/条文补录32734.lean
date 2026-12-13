import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第十二条（节选）　本级人民代表大会
本级机关与本地层级的匹配
-/
def tierCheck_2cc02d9c2927_12 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会" ∧ tier = reference)
theorem rule_2cc02d9c2927_12 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_2cc02d9c2927_12 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会" ∧ tier = reference := by
  simp [tierCheck_2cc02d9c2927_12]
example : tierCheck_2cc02d9c2927_12 true true "人民代表大会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_2cc02d9c2927_12 true true "人民代表大会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_2cc02d9c2927_12 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_2cc02d9c2927_12 true false "人民代表大会" "县级" "县级" (some "地级") = false := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第三十一条（节选）　本级人民代表大会
本级机关与本地层级的匹配
-/
def tierCheck_2cc02d9c2927_31 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民代表大会" ∧ tier = reference)
theorem rule_2cc02d9c2927_31 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_2cc02d9c2927_31 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民代表大会" ∧ tier = reference := by
  simp [tierCheck_2cc02d9c2927_31]
example : tierCheck_2cc02d9c2927_31 true true "人民代表大会" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_2cc02d9c2927_31 true true "人民代表大会" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_2cc02d9c2927_31 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_2cc02d9c2927_31 true false "人民代表大会" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
