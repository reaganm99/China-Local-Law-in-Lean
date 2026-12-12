import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第三条（节选）　农村住房建设和管理遵循规划先行、先批后建、一户一宅、绿色环保的原则。
多项原则分项复核
-/
def check_3b9c2e28eaf3_3 : Rule :=
  ⟨"农村住房建设和管理", "遵循", "规划先行", "先批后建", ["一户一宅", "绿色环保"]⟩
theorem rule_3b9c2e28eaf3_3 (e : Evidence) :
    review check_3b9c2e28eaf3_3 e = .met ↔ confirmed check_3b9c2e28eaf3_3 e :=
  met_iff check_3b9c2e28eaf3_3 e
example : tests check_3b9c2e28eaf3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第三条（节选）　野外用火管理实行属地管理、分级负责、分区管控、综合治理的原则。
多项原则分项复核
-/
def check_3abda6679910_3 : Rule :=
  ⟨"野外用火管理", "实行", "属地管理", "分级负责", ["分区管控", "综合治理"]⟩
theorem rule_3abda6679910_3 (e : Evidence) :
    review check_3abda6679910_3 e = .met ↔ confirmed check_3abda6679910_3 e :=
  met_iff check_3abda6679910_3 e
example : tests check_3abda6679910_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
