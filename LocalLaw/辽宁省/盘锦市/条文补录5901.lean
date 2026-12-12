import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三条（节选）　大气污染防治，应当以改善大气环境质量为目标，遵循规划先行、源头防治、突出重点、综合施策、全民共治、协同控制和损害担责的原则。
多项原则分项复核
-/
def check_cd7a6bbd4b11_3 : Rule :=
  ⟨"大气污染防治，应当以改善大气环境质量为目标，", "遵循", "规划先行", "源头防治", ["突出重点", "综合施策", "全民共治", "协同控制和损害担责"]⟩
theorem rule_cd7a6bbd4b11_3 (e : Evidence) :
    review check_cd7a6bbd4b11_3 e = .met ↔ confirmed check_cd7a6bbd4b11_3 e :=
  met_iff check_cd7a6bbd4b11_3 e
example : tests check_cd7a6bbd4b11_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第十条（节选）　本市大气污染防治实行网格化监督管理制度，按照属地管理、分级负责、全面覆盖、条块结合、无缝对接的原则，
多项原则分项复核
-/
def check_cd7a6bbd4b11_10 : Rule :=
  ⟨"本市大气污染防治实行网格化监督管理制度，", "按照", "属地管理", "分级负责", ["全面覆盖", "条块结合", "无缝对接"]⟩
theorem rule_cd7a6bbd4b11_10 (e : Evidence) :
    review check_cd7a6bbd4b11_10 e = .met ↔ confirmed check_cd7a6bbd4b11_10 e :=
  met_iff check_cd7a6bbd4b11_10 e
example : tests check_cd7a6bbd4b11_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第三条（节选）　本市机动车停放坚持社会共治、共享利用、严格执法的原则，
多项原则分项复核
-/
def check_0fe9c2265cb7_3 : Rule :=
  ⟨"本市机动车停放", "坚持", "社会共治", "共享利用", ["严格执法"]⟩
theorem rule_0fe9c2265cb7_3 (e : Evidence) :
    review check_0fe9c2265cb7_3 e = .met ↔ confirmed check_0fe9c2265cb7_3 e :=
  met_iff check_0fe9c2265cb7_3 e
example : tests check_0fe9c2265cb7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第三条（节选）　气象灾害防御工作应当遵循以人民为中心、科学防御、统筹规划、属地管理、分级负责的原则，
多项原则分项复核
-/
def check_5f91d40d7d95_3 : Rule :=
  ⟨"气象灾害防御工作应当", "遵循", "以人民为中心", "科学防御", ["统筹规划", "属地管理", "分级负责"]⟩
theorem rule_5f91d40d7d95_3 (e : Evidence) :
    review check_5f91d40d7d95_3 e = .met ↔ confirmed check_5f91d40d7d95_3 e :=
  met_iff check_5f91d40d7d95_3 e
example : tests check_5f91d40d7d95_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第三条（节选）　湿地保护遵循统筹规划、保护优先、科学修复、合理利用和可持续发展原则。
多项原则分项复核
-/
def check_5cacc39e9402_3 : Rule :=
  ⟨"湿地保护", "遵循", "统筹规划", "保护优先", ["科学修复", "合理利用和可持续发展"]⟩
theorem rule_5cacc39e9402_3 (e : Evidence) :
    review check_5cacc39e9402_3 e = .met ↔ confirmed check_5cacc39e9402_3 e :=
  met_iff check_5cacc39e9402_3 e
example : tests check_5cacc39e9402_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
