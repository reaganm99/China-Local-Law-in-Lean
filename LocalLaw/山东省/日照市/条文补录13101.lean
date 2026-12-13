import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第十一条（节选）　任何单位和个人有权对违反本条例规定的行为，向农业农村、市场监督管理等有关部门投诉、举报。
并列主体的权利行使
-/
def check_c8919a5c769c_11 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对违反本条例规定的行为，向农业农村、市场监督管理等有关部门投诉、举报"⟩
theorem rule_c8919a5c769c_11 (e : Evidence) :
    assess check_c8919a5c769c_11 e = judge check_c8919a5c769c_11.mode .yes ↔ e.applied check_c8919a5c769c_11.context = .yes ∧
      (∃ c ∈ check_c8919a5c769c_11.categories, e.identity c = .yes) ∧ e.observed check_c8919a5c769c_11.action = .yes :=
  observed_iff check_c8919a5c769c_11 e
example : tests check_c8919a5c769c_11 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
