import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第八条（节选）　各类市场主体依法平等适用各类支持发展的政策和措施，依法享有平等使用资金、技术、数据、人力资源、土地使用权及其他自然资源等各类生产要素和用水、用电、用气、用热、通信等公共服务资源的权利。
明文权利的行使记录
-/
def check_17ce3eecf48b_8 : Rule :=
  ⟨"各类市场主体依法平等适用各类支持发展的政策和措施，", "本分句依上下文确定的适用主体", "", "平等使用资金、技术、数据、人力资源、土地使用权及其他自然资源等各类生产要素和用水、用电、用气、用热、通信等公共服务资源", .right⟩
theorem rule_17ce3eecf48b_8 (e : Evidence) :
    review check_17ce3eecf48b_8 e = outcome check_17ce3eecf48b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ce3eecf48b_8.context = .yes ∧ e.party check_17ce3eecf48b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ce3eecf48b_8.action = .yes ∧ qualification check_17ce3eecf48b_8 e = .yes :=
  review_iff check_17ce3eecf48b_8 e
example : tests check_17ce3eecf48b_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
