import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第八十三条（节选）　市网信部门应当协调公安机关、政务服务数据管理等部门完善网络安全基础设施，建设网络安全综合监管平台，开展网络安全信息收集、分析和通报工作，按照规定统一发布网络安全监测预警信息；
整句前提与履行义务
-/
def check_7fd2a85a6232_83 : Rule :=
  ⟨"市网信部门", "市网信部门", "", "协调公安机关、政务服务数据管理等部门完善网络安全基础设施，建设网络安全综合监管平台，开展网络安全信息收集、分析和通报工作，按照规定统一发布网络安全监测预警信息", .duty⟩
theorem rule_7fd2a85a6232_83 (e : Evidence) :
    review check_7fd2a85a6232_83 e = outcome check_7fd2a85a6232_83.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd2a85a6232_83.context = .yes ∧ e.party check_7fd2a85a6232_83.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd2a85a6232_83.action = .yes ∧ qualification check_7fd2a85a6232_83 e = .yes :=
  review_iff check_7fd2a85a6232_83 e
example : tests check_7fd2a85a6232_83 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
