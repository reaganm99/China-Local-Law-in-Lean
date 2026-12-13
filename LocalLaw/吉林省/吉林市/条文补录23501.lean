import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第十六条（节选）　（一）对市人民政府提请市人民代表大会或市人民代表大会常务委员会审议的地方性法规草案，有关专门委员会应当进行审议，向市人民代表大会或市人民代表大会常务委员会提出审议报告，再由市人民代表大会或市人民代表大会常务委员会会议审议；
同一事项的主体范围与履行义务
-/
def check_64dc60b689b6_16 : Rule :=
  ⟨"（一）对市人民政府提请市人民代表大会或市人民代表大会常务委员会审议的地方性法规草案", "有关专门委员会", "", "进行审议，向市人民代表大会或市人民代表大会常务委员会提出审议报告，再由市人民代表大会或市人民代表大会常务委员会会议审议", .duty⟩
theorem rule_64dc60b689b6_16 (e : Evidence) :
    review check_64dc60b689b6_16 e = outcome check_64dc60b689b6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_64dc60b689b6_16.context = .yes ∧ e.party check_64dc60b689b6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64dc60b689b6_16.action = .yes ∧ qualification check_64dc60b689b6_16 e = .yes :=
  review_iff check_64dc60b689b6_16 e
example : tests check_64dc60b689b6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
