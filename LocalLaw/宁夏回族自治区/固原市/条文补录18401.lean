import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第十六条（节选）　原州区人民政府文物行政主管部门应当制定重大文物安全事故应急预案并组织落实，
首项明确行为的履行义务
-/
def check_0f3af937d1a9_16 : Rule :=
  ⟨"本条适用范围与共同条件", "原州区人民政府文物行政主管部门", "", "制定重大文物安全事故应急预案并组织落实", .duty⟩
theorem rule_0f3af937d1a9_16 (e : Evidence) :
    review check_0f3af937d1a9_16 e = outcome check_0f3af937d1a9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f3af937d1a9_16.context = .yes ∧ e.party check_0f3af937d1a9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f3af937d1a9_16.action = .yes ∧ qualification check_0f3af937d1a9_16 e = .yes :=
  review_iff check_0f3af937d1a9_16 e
example : tests check_0f3af937d1a9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第四条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，可以对城乡建设与管理、环境保护、历史文化保护等方面的事项制定法规，
首项明确行为的选择办理
-/
def check_c1a3abfdb4f8_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，", "本分句依上下文确定的适用主体", "", "对城乡建设与管理、环境保护、历史文化保护等方面的事项制定法规", .choice⟩
theorem rule_c1a3abfdb4f8_4 (e : Evidence) :
    review check_c1a3abfdb4f8_4 e = outcome check_c1a3abfdb4f8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1a3abfdb4f8_4.context = .yes ∧ e.party check_c1a3abfdb4f8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1a3abfdb4f8_4.action = .yes ∧ qualification check_c1a3abfdb4f8_4 e = .yes :=
  review_iff check_c1a3abfdb4f8_4 e
example : tests check_c1a3abfdb4f8_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
