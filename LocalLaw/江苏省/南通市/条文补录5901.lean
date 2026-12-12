import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第四条（节选）　风景区遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_a3db6795d574_4 : Rule :=
  ⟨"风景区", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_a3db6795d574_4 (e : Evidence) :
    review check_a3db6795d574_4 e = .met ↔ confirmed check_a3db6795d574_4 e :=
  met_iff check_a3db6795d574_4 e
example : tests check_a3db6795d574_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第四条（节选）　森林公园的管理遵循严格保护、科学规划、统一管理、合理利用、生态为民的原则，
多项原则分项复核
-/
def check_8ff9306daebf_4 : Rule :=
  ⟨"森林公园的管理", "遵循", "严格保护", "科学规划", ["统一管理", "合理利用", "生态为民"]⟩
theorem rule_8ff9306daebf_4 (e : Evidence) :
    review check_8ff9306daebf_4 e = .met ↔ confirmed check_8ff9306daebf_4 e :=
  met_iff check_8ff9306daebf_4 e
example : tests check_8ff9306daebf_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
