import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第八条（节选）　任何单位和个人有权对损害历史文化名城的行为进行劝阻、投诉和举报。
并列主体的权利行使
-/
def check_1729a8f7a203_8 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对损害历史文化名城的行为进行劝阻、投诉和举报"⟩
theorem rule_1729a8f7a203_8 (e : Evidence) :
    assess check_1729a8f7a203_8 e = judge check_1729a8f7a203_8.mode .yes ↔ e.applied check_1729a8f7a203_8.context = .yes ∧
      (∃ c ∈ check_1729a8f7a203_8.categories, e.identity c = .yes) ∧ e.observed check_1729a8f7a203_8.action = .yes :=
  observed_iff check_1729a8f7a203_8 e
example : tests check_1729a8f7a203_8 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
