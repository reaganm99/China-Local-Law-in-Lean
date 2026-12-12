import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第四条（节选）　建筑垃圾管理遵循减量化、资源化、无害化和污染担责的原则，
多项原则分项复核
-/
def check_2c926536c027_4 : Rule :=
  ⟨"建筑垃圾管理", "遵循", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_2c926536c027_4 (e : Evidence) :
    review check_2c926536c027_4 e = .met ↔ confirmed check_2c926536c027_4 e :=
  met_iff check_2c926536c027_4 e
example : tests check_2c926536c027_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第三条（节选）　餐厨垃圾管理遵循减量化、资源化、无害化原则，
多项原则分项复核
-/
def check_98797d239613_3 : Rule :=
  ⟨"餐厨垃圾管理", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_98797d239613_3 (e : Evidence) :
    review check_98797d239613_3 e = .met ↔ confirmed check_98797d239613_3 e :=
  met_iff check_98797d239613_3 e
example : tests check_98797d239613_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
