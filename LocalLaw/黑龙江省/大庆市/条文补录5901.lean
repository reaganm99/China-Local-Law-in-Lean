import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第三条（节选）　安肇新河流域水污染防治应当坚持预防为主、防治结合、综合治理、协同共治的原则，
多项原则分项复核
-/
def check_f29a83a2fd30_3 : Rule :=
  ⟨"安肇新河流域水污染防治应当", "坚持", "预防为主", "防治结合", ["综合治理", "协同共治"]⟩
theorem rule_f29a83a2fd30_3 (e : Evidence) :
    review check_f29a83a2fd30_3 e = .met ↔ confirmed check_f29a83a2fd30_3 e :=
  met_iff check_f29a83a2fd30_3 e
example : tests check_f29a83a2fd30_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
