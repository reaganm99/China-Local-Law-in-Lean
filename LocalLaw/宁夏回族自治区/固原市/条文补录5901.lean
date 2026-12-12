import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第四条（节选）　固原古城遗址保护工作坚持保护第一、加强管理、挖掘价值、有效利用、让文物活起来的原则。
多项原则分项复核
-/
def check_0f3af937d1a9_4 : Rule :=
  ⟨"固原古城遗址保护工作", "坚持", "保护第一", "加强管理", ["挖掘价值", "有效利用", "让文物活起来"]⟩
theorem rule_0f3af937d1a9_4 (e : Evidence) :
    review check_0f3af937d1a9_4 e = .met ↔ confirmed check_0f3af937d1a9_4 e :=
  met_iff check_0f3af937d1a9_4 e
example : tests check_0f3af937d1a9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第四条（节选）　红色文化遗址保护应当遵循保护为主、合理利用的原则，
并列原则分项复核
-/
def check_131dc940e8c6_4 : Rule :=
  ⟨"红色文化遗址保护应当", "遵循", "保护为主", "合理利用", []⟩
theorem rule_131dc940e8c6_4 (e : Evidence) :
    review check_131dc940e8c6_4 e = .met ↔ confirmed check_131dc940e8c6_4 e :=
  met_iff check_131dc940e8c6_4 e
example : tests check_131dc940e8c6_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
