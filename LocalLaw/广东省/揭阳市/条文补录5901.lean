import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三条（节选）　揭阳古城保护遵循科学规划、保护为主、严格管理、合理利用的原则，
多项原则分项复核
-/
def check_be9b879c95b4_3 : Rule :=
  ⟨"揭阳古城保护", "遵循", "科学规划", "保护为主", ["严格管理", "合理利用"]⟩
theorem rule_be9b879c95b4_3 (e : Evidence) :
    review check_be9b879c95b4_3 e = .met ↔ confirmed check_be9b879c95b4_3 e :=
  met_iff check_be9b879c95b4_3 e
example : tests check_be9b879c95b4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
