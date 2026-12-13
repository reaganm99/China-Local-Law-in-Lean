import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十条（节选）　市人大常委会主任会议每年围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，可以研究确定若干件代表建议、批评和意见，由主任会议成员领衔督办，市人大有关专门委员会、常委会有关工作机构重点督办。
分句前提与独立选择许可核查
-/
def check_f8b6c7fc22d6_30 : Rule :=
  ⟨"市人大常委会主任会议每年围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，", "本分句依上下文确定的适用主体", "", "研究确定若干件代表建议、批评和意见", .choice⟩
theorem rule_f8b6c7fc22d6_30 (e : Evidence) :
    review check_f8b6c7fc22d6_30 e = outcome check_f8b6c7fc22d6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8b6c7fc22d6_30.context = .yes ∧ e.party check_f8b6c7fc22d6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8b6c7fc22d6_30.action = .yes ∧ qualification check_f8b6c7fc22d6_30 e = .yes :=
  review_iff check_f8b6c7fc22d6_30 e
example : tests check_f8b6c7fc22d6_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
