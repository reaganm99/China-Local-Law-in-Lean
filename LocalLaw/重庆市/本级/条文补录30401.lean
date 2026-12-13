import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第四条（节选）　上一级公安机关
上一级机关与直接上级的匹配
-/
def tierCheck_bdcd4dad9c90_4 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ directSuperior = some tier)
theorem rule_bdcd4dad9c90_4 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_bdcd4dad9c90_4 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ directSuperior = some tier := by
  simp [tierCheck_bdcd4dad9c90_4]
example : tierCheck_bdcd4dad9c90_4 true true "公安机关" "地级" "县级" (some "地级") = true := by decide
example : tierCheck_bdcd4dad9c90_4 true true "公安机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_bdcd4dad9c90_4 true true "其他机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_bdcd4dad9c90_4 true false "公安机关" "地级" "县级" (some "地级") = false := by decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第十三条（节选）　县级以上公安机关
县级以上地方机关的种类和层级
-/
def tierCheck_8424cf1e4166_13 (localMatter jurisdiction : Bool)
    (body tier _reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_8424cf1e4166_13 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_8424cf1e4166_13 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [tierCheck_8424cf1e4166_13]
example : tierCheck_8424cf1e4166_13 true true "公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_8424cf1e4166_13 true true "公安机关" "乡级" "县级" (some "地级") = false := by decide
example : tierCheck_8424cf1e4166_13 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_8424cf1e4166_13 true false "公安机关" "县级" "县级" (some "地级") = false := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第八条（节选）　同级人民政府
同级机关与参照层级的匹配
-/
def tierCheck_fc6ab9ce9327_8 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "人民政府" ∧ tier = reference)
theorem rule_fc6ab9ce9327_8 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_fc6ab9ce9327_8 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "人民政府" ∧ tier = reference := by
  simp [tierCheck_fc6ab9ce9327_8]
example : tierCheck_fc6ab9ce9327_8 true true "人民政府" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_fc6ab9ce9327_8 true true "人民政府" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_fc6ab9ce9327_8 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_fc6ab9ce9327_8 true false "人民政府" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
