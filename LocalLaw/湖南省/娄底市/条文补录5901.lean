import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第三条（节选）　孙水河保护遵循统筹规划、生态优先、合理利用、属地管理的原则，
多项原则分项复核
-/
def check_eda45f650239_3 : Rule :=
  ⟨"孙水河保护", "遵循", "统筹规划", "生态优先", ["合理利用", "属地管理"]⟩
theorem rule_eda45f650239_3 (e : Evidence) :
    review check_eda45f650239_3 e = .met ↔ confirmed check_eda45f650239_3 e :=
  met_iff check_eda45f650239_3 e
example : tests check_eda45f650239_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第三条（节选）　湄江风景名胜区的规划、建设、保护和管理，应当突出湄江风景名胜资源的自然风貌和文化内涵，遵循科学规划、生态优先、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_b65071f4cc50_3 : Rule :=
  ⟨"湄江风景名胜区的规划、建设、保护和管理，应当突出湄江风景名胜资源的自然风貌和文化内涵，", "遵循", "科学规划", "生态优先", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_b65071f4cc50_3 (e : Evidence) :
    review check_b65071f4cc50_3 e = .met ↔ confirmed check_b65071f4cc50_3 e :=
  met_iff check_b65071f4cc50_3 e
example : tests check_b65071f4cc50_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
