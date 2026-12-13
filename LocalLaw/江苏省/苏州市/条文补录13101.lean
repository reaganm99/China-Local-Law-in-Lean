import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第五十三条（节选）　任何单位或者个人不得非法拥有、使用低空航空器反制设备，或者以其他非法手段干扰、破坏低空航空器的正常飞行状态。
并列主体的禁止行为
-/
def check_5960372a926a_53 : Rule :=
  ⟨"任何单位或者个人", [.unit, .individual], .ban, "非法拥有、使用低空航空器反制设备，或者以其他非法手段干扰、破坏低空航空器的正常飞行状态"⟩
theorem rule_5960372a926a_53 (e : Evidence) :
    assess check_5960372a926a_53 e = judge check_5960372a926a_53.mode .yes ↔ e.applied check_5960372a926a_53.context = .yes ∧
      (∃ c ∈ check_5960372a926a_53.categories, e.identity c = .yes) ∧ e.observed check_5960372a926a_53.action = .yes :=
  observed_iff check_5960372a926a_53 e
example : tests check_5960372a926a_53 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
