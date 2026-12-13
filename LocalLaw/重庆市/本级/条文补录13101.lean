import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第二十四条（节选）　单位和个人有权制止和举报违反本条例的行为。
并列主体的权利行使
-/
def check_bd80839530a4_24 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .right, "制止和举报违反本条例的行为"⟩
theorem rule_bd80839530a4_24 (e : Evidence) :
    assess check_bd80839530a4_24 e = judge check_bd80839530a4_24.mode .yes ↔ e.applied check_bd80839530a4_24.context = .yes ∧
      (∃ c ∈ check_bd80839530a4_24.categories, e.identity c = .yes) ∧ e.observed check_bd80839530a4_24.action = .yes :=
  observed_iff check_bd80839530a4_24 e
example : tests check_bd80839530a4_24 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
