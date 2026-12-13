import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第四条（节选）　景区实行科学规划、严格保护、统一管理、永续利用、协调发展的原则。
多项原则分项复核
-/
def check_aa508585ef3c_4 : Rule :=
  ⟨"景区", "实行", "科学规划", "严格保护", ["统一管理", "永续利用", "协调发展"]⟩
theorem rule_aa508585ef3c_4 (e : Evidence) :
    review check_aa508585ef3c_4 e = .met ↔ confirmed check_aa508585ef3c_4 e :=
  met_iff check_aa508585ef3c_4 e
example : tests check_aa508585ef3c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
