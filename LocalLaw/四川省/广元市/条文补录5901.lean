import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_d8e580e6f49d_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_d8e580e6f49d_3 (e : Evidence) :
    review check_d8e580e6f49d_3 e = .met ↔ confirmed check_d8e580e6f49d_3 e :=
  met_iff check_d8e580e6f49d_3 e
example : tests check_d8e580e6f49d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第四条（节选）　剑门蜀道保护遵循科学规划、严格保护、合理利用、传承发展的原则，
多项原则分项复核
-/
def check_d683bfa29475_4 : Rule :=
  ⟨"剑门蜀道保护", "遵循", "科学规划", "严格保护", ["合理利用", "传承发展"]⟩
theorem rule_d683bfa29475_4 (e : Evidence) :
    review check_d683bfa29475_4 e = .met ↔ confirmed check_d683bfa29475_4 e :=
  met_iff check_d683bfa29475_4 e
example : tests check_d683bfa29475_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第四条（节选）　红色革命遗址遗迹的保护利用，应当坚持保护为主、抢救第一、合理利用、科学管理的原则，
多项原则分项复核
-/
def check_51abef99a56e_4 : Rule :=
  ⟨"红色革命遗址遗迹的保护利用，应当", "坚持", "保护为主", "抢救第一", ["合理利用", "科学管理"]⟩
theorem rule_51abef99a56e_4 (e : Evidence) :
    review check_51abef99a56e_4 e = .met ↔ confirmed check_51abef99a56e_4 e :=
  met_iff check_51abef99a56e_4 e
example : tests check_51abef99a56e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
