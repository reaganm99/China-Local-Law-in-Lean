import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文节选
第三条（节选）　本市与珠海市、江门市固体废物污染协同防治坚持减量化、资源化、无害化和污染担责原则，
多项原则分项复核
-/
def check_aaae104b5097_3 : Rule :=
  ⟨"本市与珠海市、江门市固体废物污染协同防治", "坚持", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_aaae104b5097_3 (e : Evidence) :
    review check_aaae104b5097_3 e = .met ↔ confirmed check_aaae104b5097_3 e :=
  met_iff check_aaae104b5097_3 e
example : tests check_aaae104b5097_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
