import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十六条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议，但有关重大事实不清的，可以依法组织关于特定问题的调查委员会进行调查，提出调查报告，常务委员会根据调查报告，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c9aadab148a_46 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议，但有关重大事实不清的，", "本分句依上下文确定的适用主体", "依法", "组织关于特定问题的调查委员会进行调查，提出调查报告，常务委员会根据调查报告", .choice⟩
theorem rule_8c9aadab148a_46 (e : Evidence) :
    review check_8c9aadab148a_46 e = outcome check_8c9aadab148a_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9aadab148a_46.context = .yes ∧ e.party check_8c9aadab148a_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9aadab148a_46.action = .yes ∧ qualification check_8c9aadab148a_46 e = .yes :=
  review_iff check_8c9aadab148a_46 e
example : tests check_8c9aadab148a_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
