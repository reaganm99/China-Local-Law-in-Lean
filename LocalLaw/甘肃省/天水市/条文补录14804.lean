import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第十五条（节选）　任何单位和个人有权对违反本条例的行为予以劝阻，或者向养犬管理相关部门举报、投诉。
并列主体的权利行使
-/
def check_00d8551127d1_15 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对违反本条例的行为予以劝阻，或者向养犬管理相关部门举报、投诉"⟩
theorem rule_00d8551127d1_15 (e : Evidence) :
    assess check_00d8551127d1_15 e = judge check_00d8551127d1_15.mode .yes ↔ e.applied check_00d8551127d1_15.context = .yes ∧
      (∃ c ∈ check_00d8551127d1_15.categories, e.identity c = .yes) ∧ e.observed check_00d8551127d1_15.action = .yes :=
  observed_iff check_00d8551127d1_15 e
example : tests check_00d8551127d1_15 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement
