import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当对本行政区域内化学品生产企业以及工业集聚区、垃圾填埋场、加油站、矿山开采区、尾矿库、危险废物处置场等地下水重点污染源以及周边地下水环境风险隐患开展调查评估，并采取风险防范和整治措施。
同一主体整组行为的履行义务
-/
def check_adbd0f335c7d_43 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "对本行政区域内化学品生产企业以及工业集聚区、垃圾填埋场、加油站、矿山开采区、尾矿库、危险废物处置场等地下水重点污染源以及周边地下水环境风险隐患开展调查评估，并采取风险防范和整治措施", .duty⟩
theorem rule_adbd0f335c7d_43 (e : Evidence) :
    review check_adbd0f335c7d_43 e = outcome check_adbd0f335c7d_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_adbd0f335c7d_43.context = .yes ∧ e.party check_adbd0f335c7d_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adbd0f335c7d_43.action = .yes ∧ qualification check_adbd0f335c7d_43 e = .yes :=
  review_iff check_adbd0f335c7d_43 e
example : tests check_adbd0f335c7d_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
