import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化、便利化原则，
多项原则分项复核
-/
def check_493a3e7989c6_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化", "便利化"]⟩
theorem rule_493a3e7989c6_3 (e : Evidence) :
    review check_493a3e7989c6_3 e = .met ↔ confirmed check_493a3e7989c6_3 e :=
  met_iff check_493a3e7989c6_3 e
example : tests check_493a3e7989c6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
