import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第四条（节选）　物业管理遵循以人为本、公开公平、诚实信用、市场竞争、服务规范的原则，
多项原则分项复核
-/
def check_a9ee6ca36ba4_4 : Rule :=
  ⟨"物业管理", "遵循", "以人为本", "公开公平", ["诚实信用", "市场竞争", "服务规范"]⟩
theorem rule_a9ee6ca36ba4_4 (e : Evidence) :
    review check_a9ee6ca36ba4_4 e = .met ↔ confirmed check_a9ee6ca36ba4_4 e :=
  met_iff check_a9ee6ca36ba4_4 e
example : tests check_a9ee6ca36ba4_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
