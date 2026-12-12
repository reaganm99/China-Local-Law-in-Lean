import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第三条（节选）　农村村民住房建设应当符合乡村振兴要求，遵循保护耕地、规划先行、一户一宅、生态环保的原则，
多项原则分项复核
-/
def check_200235256754_3 : Rule :=
  ⟨"农村村民住房建设应当符合乡村振兴要求，", "遵循", "保护耕地", "规划先行", ["一户一宅", "生态环保"]⟩
theorem rule_200235256754_3 (e : Evidence) :
    review check_200235256754_3 e = .met ↔ confirmed check_200235256754_3 e :=
  met_iff check_200235256754_3 e
example : tests check_200235256754_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
