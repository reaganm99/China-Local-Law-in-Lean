import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第二十七条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_f85d4123949c_27 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_f85d4123949c_27 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_f85d4123949c_27 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_f85d4123949c_27]
example : tierCheck_f85d4123949c_27 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_f85d4123949c_27 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_f85d4123949c_27 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_f85d4123949c_27 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第三条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c32c259efb03_3 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c32c259efb03_3 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c32c259efb03_3 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c32c259efb03_3]
example : tierCheck_c32c259efb03_3 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c32c259efb03_3 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c32c259efb03_3 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c32c259efb03_3 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第十九条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_c32c259efb03_19 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_c32c259efb03_19 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_c32c259efb03_19 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_c32c259efb03_19]
example : tierCheck_c32c259efb03_19 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_c32c259efb03_19 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_c32c259efb03_19 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_c32c259efb03_19 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第五条（节选）　县级以上人民政府
县级以上地方机关的种类和层级
-/
def tierCheck_e6d1aa177d08_5 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_e6d1aa177d08_5 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_e6d1aa177d08_5 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_e6d1aa177d08_5]
example : tierCheck_e6d1aa177d08_5 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_e6d1aa177d08_5 true true "人民政府" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_e6d1aa177d08_5 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_e6d1aa177d08_5 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
