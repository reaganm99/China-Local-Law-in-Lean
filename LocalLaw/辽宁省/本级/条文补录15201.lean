import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二十五条（节选）　国民经济和社会发展规划纲要、计划调整方案、预算调整方案、决算草案应当在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_fce6857bffaa_25 : Rule :=
  ⟨"国民经济和社会发展规划纲要、计划调整方案、预算调整方案、决算草案", "国民经济和社会发展规划纲要、计划调整方案、预算调整方案、决算草案", "", "在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查", .duty⟩
theorem rule_fce6857bffaa_25 (e : Evidence) :
    review check_fce6857bffaa_25 e = outcome check_fce6857bffaa_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_fce6857bffaa_25.context = .yes ∧ e.party check_fce6857bffaa_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fce6857bffaa_25.action = .yes ∧ qualification check_fce6857bffaa_25 e = .yes :=
  review_iff check_fce6857bffaa_25 e
example : tests check_fce6857bffaa_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第三条（节选）　煤矿安全生产工作应当以人为本，坚持安全发展，贯彻安全第一、预防为主、综合治理的方针，强化和落实煤矿企业的主体责任，建立煤矿企业负责、职工参与、政府监管、行业自律和社会监督的机制。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_80cae21d12f7_3 : Rule :=
  ⟨"煤矿安全生产工作", "煤矿安全生产工作", "", "以人为本，坚持安全发展，贯彻安全第一、预防为主、综合治理的方针，强化和落实煤矿企业的主体责任，建立煤矿企业负责、职工参与、政府监管、行业自律和社会监督的机制", .duty⟩
theorem rule_80cae21d12f7_3 (e : Evidence) :
    review check_80cae21d12f7_3 e = outcome check_80cae21d12f7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_80cae21d12f7_3.context = .yes ∧ e.party check_80cae21d12f7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80cae21d12f7_3.action = .yes ∧ qualification check_80cae21d12f7_3 e = .yes :=
  review_iff check_80cae21d12f7_3 e
example : tests check_80cae21d12f7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
