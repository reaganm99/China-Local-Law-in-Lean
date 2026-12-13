import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第八条（节选）　任何单位和个人有权劝阻、监督、举报违反本条例的行为。
并列主体的权利行使
-/
def check_617c9c77aa82_8 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "劝阻、监督、举报违反本条例的行为"⟩
theorem rule_617c9c77aa82_8 (e : Evidence) :
    assess check_617c9c77aa82_8 e = judge check_617c9c77aa82_8.mode .yes ↔ e.applied check_617c9c77aa82_8.context = .yes ∧
      (∃ c ∈ check_617c9c77aa82_8.categories, e.identity c = .yes) ∧ e.observed check_617c9c77aa82_8.action = .yes :=
  observed_iff check_617c9c77aa82_8 e
example : tests check_617c9c77aa82_8 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
