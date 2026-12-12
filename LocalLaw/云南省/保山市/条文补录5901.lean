import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第三条（节选）　集中式饮用水水源地保护坚持政府主导、科学规划、保护优先、综合治理、强化监管、保障安全的原则。
多项原则分项复核
-/
def check_98ccfe2faed2_3 : Rule :=
  ⟨"集中式饮用水水源地保护", "坚持", "政府主导", "科学规划", ["保护优先", "综合治理", "强化监管", "保障安全"]⟩
theorem rule_98ccfe2faed2_3 (e : Evidence) :
    review check_98ccfe2faed2_3 e = .met ↔ confirmed check_98ccfe2faed2_3 e :=
  met_iff check_98ccfe2faed2_3 e
example : tests check_98ccfe2faed2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
