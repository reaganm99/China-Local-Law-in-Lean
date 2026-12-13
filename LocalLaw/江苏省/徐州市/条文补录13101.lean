import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第二十五条（节选）　任何单位和个人均有权向爱卫会反映、检举违反本条例的行为。
并列主体的权利行使
-/
def check_e049e6c4dd10_25 : Rule :=
  ⟨"任何单位和个人均", [.unit, .individual], .right, "向爱卫会反映、检举违反本条例的行为"⟩
theorem rule_e049e6c4dd10_25 (e : Evidence) :
    assess check_e049e6c4dd10_25 e = judge check_e049e6c4dd10_25.mode .yes ↔ e.applied check_e049e6c4dd10_25.context = .yes ∧
      (∃ c ∈ check_e049e6c4dd10_25.categories, e.identity c = .yes) ∧ e.observed check_e049e6c4dd10_25.action = .yes :=
  observed_iff check_e049e6c4dd10_25 e
example : tests check_e049e6c4dd10_25 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
