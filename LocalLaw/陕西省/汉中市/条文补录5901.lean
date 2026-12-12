import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第三条（节选）　青木川名镇保护应当坚持以人民为中心，以保护历史文化价值为导向，遵循科学规划、严格保护、合理利用、融合发展的原则，
多项原则分项复核
-/
def check_eba5f5834ae0_3 : Rule :=
  ⟨"青木川名镇保护应当坚持以人民为中心，以保护历史文化价值为导向，", "遵循", "科学规划", "严格保护", ["合理利用", "融合发展"]⟩
theorem rule_eba5f5834ae0_3 (e : Evidence) :
    review check_eba5f5834ae0_3 e = .met ↔ confirmed check_eba5f5834ae0_3 e :=
  met_iff check_eba5f5834ae0_3 e
example : tests check_eba5f5834ae0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
