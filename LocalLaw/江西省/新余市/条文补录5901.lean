import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第五条（节选）　仙女湖水体保护坚持科学规划、保护优先、合理利用、综合治理的原则。
多项原则分项复核
-/
def check_2b5c4e9dd3b9_5 : Rule :=
  ⟨"仙女湖水体保护", "坚持", "科学规划", "保护优先", ["合理利用", "综合治理"]⟩
theorem rule_2b5c4e9dd3b9_5 (e : Evidence) :
    review check_2b5c4e9dd3b9_5 e = .met ↔ confirmed check_2b5c4e9dd3b9_5 e :=
  met_iff check_2b5c4e9dd3b9_5 e
example : tests check_2b5c4e9dd3b9_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
