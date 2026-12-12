import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第六条（节选）　建筑垃圾的处置遵循减量化、无害化、资源化和谁产生谁承担处置责任的原则。
多项原则分项复核
-/
def check_7f7b2673f39b_6 : Rule :=
  ⟨"建筑垃圾的处置", "遵循", "减量化", "无害化", ["资源化和谁产生谁承担处置责任"]⟩
theorem rule_7f7b2673f39b_6 (e : Evidence) :
    review check_7f7b2673f39b_6 e = .met ↔ confirmed check_7f7b2673f39b_6 e :=
  met_iff check_7f7b2673f39b_6 e
example : tests check_7f7b2673f39b_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
