import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第三条（节选）　寒区试车产业发展应当坚持中国共产党的领导，遵循政府引导、市场运作、创新驱动、融合发展的原则，
多项原则分项复核
-/
def check_886aef6abb1e_3 : Rule :=
  ⟨"寒区试车产业发展应当坚持中国共产党的领导，", "遵循", "政府引导", "市场运作", ["创新驱动", "融合发展"]⟩
theorem rule_886aef6abb1e_3 (e : Evidence) :
    review check_886aef6abb1e_3 e = .met ↔ confirmed check_886aef6abb1e_3 e :=
  met_iff check_886aef6abb1e_3 e
example : tests check_886aef6abb1e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
