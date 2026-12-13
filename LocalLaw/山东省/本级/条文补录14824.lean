import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第八条（节选）　司法鉴定遵循依法、独立、客观、公正原则，
多项原则分项复核
-/
def check_980f8451f170_8 : Rule :=
  ⟨"司法鉴定", "遵循", "依法", "独立", ["客观", "公正"]⟩
theorem rule_980f8451f170_8 (e : Evidence) :
    review check_980f8451f170_8 e = .met ↔ confirmed check_980f8451f170_8 e :=
  met_iff check_980f8451f170_8 e
example : tests check_980f8451f170_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
