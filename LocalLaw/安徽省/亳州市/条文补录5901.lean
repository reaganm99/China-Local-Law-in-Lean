import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第三条（节选）　旅游业发展应当坚持自然资源、历史文化资源保护与利用并重，遵循政府引导、市场主导、创新驱动、产业融合的原则，
多项原则分项复核
-/
def check_a488190405c7_3 : Rule :=
  ⟨"旅游业发展应当坚持自然资源、历史文化资源保护与利用并重，", "遵循", "政府引导", "市场主导", ["创新驱动", "产业融合"]⟩
theorem rule_a488190405c7_3 (e : Evidence) :
    review check_a488190405c7_3 e = .met ↔ confirmed check_a488190405c7_3 e :=
  met_iff check_a488190405c7_3 e
example : tests check_a488190405c7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
