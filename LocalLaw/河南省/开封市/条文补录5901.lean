import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第四条（节选）　城市饮用水水源保护应当坚持预防为主、防治结合、综合治理的原则，
多项原则分项复核
-/
def check_bf13622f74fc_4 : Rule :=
  ⟨"城市饮用水水源保护应当", "坚持", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_bf13622f74fc_4 (e : Evidence) :
    review check_bf13622f74fc_4 e = .met ↔ confirmed check_bf13622f74fc_4 e :=
  met_iff check_bf13622f74fc_4 e
example : tests check_bf13622f74fc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
