import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第三十一条（节选）　自动驾驶汽车生产、车联网软件提供、通信运营等相关企业应当依法落实网络安全等级保护制度，建立网络安全风险管控机制，制定网络安全事件应急预案，按照有关规定及时优化升级自动驾驶系统软件，落实网络安全相关管理要求。
整句前提与履行义务
-/
def check_4f34282a3343_31 : Rule :=
  ⟨"自动驾驶汽车生产、车联网软件提供、通信运营等相关企业", "自动驾驶汽车生产、车联网软件提供、通信运营等相关企业", "依法", "落实网络安全等级保护制度，建立网络安全风险管控机制，制定网络安全事件应急预案，按照有关规定及时优化升级自动驾驶系统软件，落实网络安全相关管理要求", .duty⟩
theorem rule_4f34282a3343_31 (e : Evidence) :
    review check_4f34282a3343_31 e = outcome check_4f34282a3343_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f34282a3343_31.context = .yes ∧ e.party check_4f34282a3343_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f34282a3343_31.action = .yes ∧ qualification check_4f34282a3343_31 e = .yes :=
  review_iff check_4f34282a3343_31 e
example : tests check_4f34282a3343_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
