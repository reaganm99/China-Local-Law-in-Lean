import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第八条（节选）　对于违反规定的养犬行为，任何单位和个人都有权劝阻，依照本条例规定制止、投诉和举报。
并列主体的权利行使
-/
def check_3d12b3eb342e_8 : Rule :=
  ⟨"对于违反规定的养犬行为，任何单位和个人都", [.unit, .individual], .right, "劝阻，依照本条例规定制止、投诉和举报"⟩
theorem rule_3d12b3eb342e_8 (e : Evidence) :
    assess check_3d12b3eb342e_8 e = judge check_3d12b3eb342e_8.mode .yes ↔ e.applied check_3d12b3eb342e_8.context = .yes ∧
      (∃ c ∈ check_3d12b3eb342e_8.categories, e.identity c = .yes) ∧ e.observed check_3d12b3eb342e_8.action = .yes :=
  observed_iff check_3d12b3eb342e_8 e
example : tests check_3d12b3eb342e_8 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
