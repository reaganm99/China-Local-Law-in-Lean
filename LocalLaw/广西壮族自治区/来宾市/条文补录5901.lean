import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第三十五条（节选）　北之江流域的水资源应当根据水资源保护规划，按照科学利用、节约用水、严格管理的原则，
多项原则分项复核
-/
def check_657404751534_35 : Rule :=
  ⟨"北之江流域的水资源应当根据水资源保护规划，", "按照", "科学利用", "节约用水", ["严格管理"]⟩
theorem rule_657404751534_35 (e : Evidence) :
    review check_657404751534_35 e = .met ↔ confirmed check_657404751534_35 e :=
  met_iff check_657404751534_35 e
example : tests check_657404751534_35 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
