import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第三条（节选）　水资源节约保护、开发利用和管理应当遵循节水优先、空间均衡、系统治理、两手发力的方针，坚持统一管理、科学规划、统筹兼顾、综合利用、注重生态的原则，
多项原则分项复核
-/
def check_e74a124d20f1_3 : Rule :=
  ⟨"水资源节约保护、开发利用和管理应当遵循节水优先、空间均衡、系统治理、两手发力的方针，", "坚持", "统一管理", "科学规划", ["统筹兼顾", "综合利用", "注重生态"]⟩
theorem rule_e74a124d20f1_3 (e : Evidence) :
    review check_e74a124d20f1_3 e = .met ↔ confirmed check_e74a124d20f1_3 e :=
  met_iff check_e74a124d20f1_3 e
example : tests check_e74a124d20f1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
