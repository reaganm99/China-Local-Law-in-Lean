import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第六条（节选）　同级公安机关
同级机关与参照层级的匹配
-/
def tierCheck_43572fc1f7f1_6 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "公安机关" ∧ tier = reference)
theorem rule_43572fc1f7f1_6 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_43572fc1f7f1_6 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "公安机关" ∧ tier = reference := by
  simp [tierCheck_43572fc1f7f1_6]
example : tierCheck_43572fc1f7f1_6 true true "公安机关" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_43572fc1f7f1_6 true true "公安机关" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_43572fc1f7f1_6 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_43572fc1f7f1_6 true false "公安机关" "县级" "县级" (some "地级") = false := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第七条（节选）　同级食品安全监督管理部门
同级机关与参照层级的匹配
-/
def tierCheck_19272fb95564_7 (localMatter jurisdiction : Bool)
    (body tier reference : String) (_directSuperior : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "食品安全监督管理部门" ∧ tier = reference)
theorem rule_19272fb95564_7 (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_19272fb95564_7 m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "食品安全监督管理部门" ∧ tier = reference := by
  simp [tierCheck_19272fb95564_7]
example : tierCheck_19272fb95564_7 true true "食品安全监督管理部门" "县级" "县级" (some "地级") = true := by decide
example : tierCheck_19272fb95564_7 true true "食品安全监督管理部门" "地级" "县级" (some "地级") = false := by decide
example : tierCheck_19272fb95564_7 true true "其他机关" "县级" "县级" (some "地级") = false := by decide
example : tierCheck_19272fb95564_7 true false "食品安全监督管理部门" "县级" "县级" (some "地级") = false := by decide

end LocalLaw.Supplement
