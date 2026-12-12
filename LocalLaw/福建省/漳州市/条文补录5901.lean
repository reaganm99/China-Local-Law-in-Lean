import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第四条（节选）　漳州古城保护遵循科学规划、严格保护、规范管理、合理利用的原则。
多项原则分项复核
-/
def check_ee2e672cd247_4 : Rule :=
  ⟨"漳州古城保护", "遵循", "科学规划", "严格保护", ["规范管理", "合理利用"]⟩
theorem rule_ee2e672cd247_4 (e : Evidence) :
    review check_ee2e672cd247_4 e = .met ↔ confirmed check_ee2e672cd247_4 e :=
  met_iff check_ee2e672cd247_4 e
example : tests check_ee2e672cd247_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第四条（节选）　市区内河管理应当维护市区内河自然形态和历史风貌，遵循全面规划、生态优先、统筹兼顾、系统治理、合理利用的原则，
多项原则分项复核
-/
def check_f69eb893d04a_4 : Rule :=
  ⟨"市区内河管理应当维护市区内河自然形态和历史风貌，", "遵循", "全面规划", "生态优先", ["统筹兼顾", "系统治理", "合理利用"]⟩
theorem rule_f69eb893d04a_4 (e : Evidence) :
    review check_f69eb893d04a_4 e = .met ↔ confirmed check_f69eb893d04a_4 e :=
  met_iff check_f69eb893d04a_4 e
example : tests check_f69eb893d04a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
