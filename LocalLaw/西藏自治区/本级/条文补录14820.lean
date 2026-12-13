import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第七条（节选）　任何单位和个人都有权举报违反财政法律、法规的行为。
并列主体的权利行使
-/
def check_0ca0e597db78_7 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "举报违反财政法律、法规的行为"⟩
theorem rule_0ca0e597db78_7 (e : Evidence) :
    assess check_0ca0e597db78_7 e = judge check_0ca0e597db78_7.mode .yes ↔ e.applied check_0ca0e597db78_7.context = .yes ∧
      (∃ c ∈ check_0ca0e597db78_7.categories, e.identity c = .yes) ∧ e.observed check_0ca0e597db78_7.action = .yes :=
  observed_iff check_0ca0e597db78_7 e
example : tests check_0ca0e597db78_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
