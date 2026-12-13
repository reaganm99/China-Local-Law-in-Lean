import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第七条（节选）　单位和个人对损害城市绿化及其设施的行为，有权进行劝阻、投诉和举报。
并列主体的权利行使
-/
def check_118ab32d3244_7 : Rule :=
  ⟨"单位和个人对损害城市绿化及其设施的行为，", [.unit, .individual], .right, "进行劝阻、投诉和举报"⟩
theorem rule_118ab32d3244_7 (e : Evidence) :
    assess check_118ab32d3244_7 e = judge check_118ab32d3244_7.mode .yes ↔ e.applied check_118ab32d3244_7.context = .yes ∧
      (∃ c ∈ check_118ab32d3244_7.categories, e.identity c = .yes) ∧ e.observed check_118ab32d3244_7.action = .yes :=
  observed_iff check_118ab32d3244_7 e
example : tests check_118ab32d3244_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
