import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第四条（节选）　农贸市场建设、改造和监督管理工作实行统一领导、科学规划、方便群众、分类管理的原则。
多项原则分项复核
-/
def check_46ffe9ea3ee1_4 : Rule :=
  ⟨"农贸市场建设、改造和监督管理工作", "实行", "统一领导", "科学规划", ["方便群众", "分类管理"]⟩
theorem rule_46ffe9ea3ee1_4 (e : Evidence) :
    review check_46ffe9ea3ee1_4 e = .met ↔ confirmed check_46ffe9ea3ee1_4 e :=
  met_iff check_46ffe9ea3ee1_4 e
example : tests check_46ffe9ea3ee1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第四条（节选）　建筑垃圾的处置实行减量化、资源化、无害化和谁产生谁承担处置责任的原则。
多项原则分项复核
-/
def check_896600d8b3fc_4 : Rule :=
  ⟨"建筑垃圾的处置", "实行", "减量化", "资源化", ["无害化和谁产生谁承担处置责任"]⟩
theorem rule_896600d8b3fc_4 (e : Evidence) :
    review check_896600d8b3fc_4 e = .met ↔ confirmed check_896600d8b3fc_4 e :=
  met_iff check_896600d8b3fc_4 e
example : tests check_896600d8b3fc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
