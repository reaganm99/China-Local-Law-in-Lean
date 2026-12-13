import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第五十一条（节选）　任何单位和个人不得侵占、截留或者挪用、扣减义务教育经费。
并列主体的禁止行为
-/
def check_824ff4829c3a_51 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "侵占、截留或者挪用、扣减义务教育经费"⟩
theorem rule_824ff4829c3a_51 (e : Evidence) :
    assess check_824ff4829c3a_51 e = judge check_824ff4829c3a_51.mode .yes ↔ e.applied check_824ff4829c3a_51.context = .yes ∧
      (∃ c ∈ check_824ff4829c3a_51.categories, e.identity c = .yes) ∧ e.observed check_824ff4829c3a_51.action = .yes :=
  observed_iff check_824ff4829c3a_51 e
example : tests check_824ff4829c3a_51 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
