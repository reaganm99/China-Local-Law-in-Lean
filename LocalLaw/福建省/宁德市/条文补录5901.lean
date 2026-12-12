import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第四条（节选）　红色文化遗存的保护，应当遵循保护为主、抢救第一、属地管理、合理利用的原则，
多项原则分项复核
-/
def check_1ba834c66766_4 : Rule :=
  ⟨"红色文化遗存的保护，应当", "遵循", "保护为主", "抢救第一", ["属地管理", "合理利用"]⟩
theorem rule_1ba834c66766_4 (e : Evidence) :
    review check_1ba834c66766_4 e = .met ↔ confirmed check_1ba834c66766_4 e :=
  met_iff check_1ba834c66766_4 e
example : tests check_1ba834c66766_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
