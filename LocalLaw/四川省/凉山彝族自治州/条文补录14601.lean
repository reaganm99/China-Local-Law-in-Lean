import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十二条（节选）　住房城乡建设或者其他城市市容和环境卫生主管部门以及有关行政执法部门应当坚持执法与服务、处罚与教育、管理与疏导相结合，做到严格执法、规范执法、文明执法。
适用语境与履行义务
-/
def check_5fbb5c80a713_52 : Rule :=
  ⟨"住房城乡建设或者其他城市市容和环境卫生主管部门以及有关行政执法部门", "住房城乡建设或者其他城市市容和环境卫生主管部门以及有关行政执法部门", "", "坚持执法与服务、处罚与教育、管理与疏导相结合，做到严格执法、规范执法、文明执法", .duty⟩
theorem rule_5fbb5c80a713_52 (e : Evidence) :
    review check_5fbb5c80a713_52 e = outcome check_5fbb5c80a713_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fbb5c80a713_52.context = .yes ∧ e.party check_5fbb5c80a713_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fbb5c80a713_52.action = .yes ∧ qualification check_5fbb5c80a713_52 e = .yes :=
  review_iff check_5fbb5c80a713_52 e
example : tests check_5fbb5c80a713_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
