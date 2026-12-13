import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第四条（节选）　防御雷电灾害工作，实行安全第一、预防为主、防治结合的原则。
多项原则分项复核
-/
def check_1a042d6476bf_4 : Rule :=
  ⟨"防御雷电灾害工作，", "实行", "安全第一", "预防为主", ["防治结合"]⟩
theorem rule_1a042d6476bf_4 (e : Evidence) :
    review check_1a042d6476bf_4 e = .met ↔ confirmed check_1a042d6476bf_4 e :=
  met_iff check_1a042d6476bf_4 e
example : tests check_1a042d6476bf_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
