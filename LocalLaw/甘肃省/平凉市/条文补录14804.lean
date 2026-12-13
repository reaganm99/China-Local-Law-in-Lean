import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第九条（节选）　对违法养犬行为，任何单位和个人有权进行劝阻、举报和投诉。
并列主体的权利行使
-/
def check_30107d6f4044_9 : Rule :=
  ⟨"对违法养犬行为，任何单位和个人", [.unit, .individual], .right, "进行劝阻、举报和投诉"⟩
theorem rule_30107d6f4044_9 (e : Evidence) :
    assess check_30107d6f4044_9 e = judge check_30107d6f4044_9.mode .yes ↔ e.applied check_30107d6f4044_9.context = .yes ∧
      (∃ c ∈ check_30107d6f4044_9.categories, e.identity c = .yes) ∧ e.observed check_30107d6f4044_9.action = .yes :=
  observed_iff check_30107d6f4044_9 e
example : tests check_30107d6f4044_9 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
