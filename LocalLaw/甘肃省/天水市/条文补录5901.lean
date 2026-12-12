import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第四条（节选）　古树名木保护坚持政府主导、分级负责、属地管理、全面保护、依法管护、科学养护的原则。
多项原则分项复核
-/
def check_218e73942c8d_4 : Rule :=
  ⟨"古树名木保护", "坚持", "政府主导", "分级负责", ["属地管理", "全面保护", "依法管护", "科学养护"]⟩
theorem rule_218e73942c8d_4 (e : Evidence) :
    review check_218e73942c8d_4 e = .met ↔ confirmed check_218e73942c8d_4 e :=
  met_iff check_218e73942c8d_4 e
example : tests check_218e73942c8d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
