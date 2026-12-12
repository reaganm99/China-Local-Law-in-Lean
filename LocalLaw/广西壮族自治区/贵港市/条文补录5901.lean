import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第五条（节选）　古码头保护利用遵循保护优先、科学管理、合理利用、传承发展的原则。
多项原则分项复核
-/
def check_1956de628438_5 : Rule :=
  ⟨"古码头保护利用", "遵循", "保护优先", "科学管理", ["合理利用", "传承发展"]⟩
theorem rule_1956de628438_5 (e : Evidence) :
    review check_1956de628438_5 e = .met ↔ confirmed check_1956de628438_5 e :=
  met_iff check_1956de628438_5 e
example : tests check_1956de628438_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
