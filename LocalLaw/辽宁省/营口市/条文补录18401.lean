import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第十一条（节选）　市人民代表大会及常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，可以依法对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，
首项明确行为的选择办理
-/
def check_0bcc604ae9f4_11 : Rule :=
  ⟨"市人民代表大会及常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，", "本分句依上下文确定的适用主体", "依法", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .choice⟩
theorem rule_0bcc604ae9f4_11 (e : Evidence) :
    review check_0bcc604ae9f4_11 e = outcome check_0bcc604ae9f4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bcc604ae9f4_11.context = .yes ∧ e.party check_0bcc604ae9f4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bcc604ae9f4_11.action = .yes ∧ qualification check_0bcc604ae9f4_11 e = .yes :=
  review_iff check_0bcc604ae9f4_11 e
example : tests check_0bcc604ae9f4_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第十六条（节选）　养老服务设施的规划、建设和使用，应当严格遵循相关公共设施建设标准、设计规范，
首项明确行为的履行义务
-/
def check_55da72512b7b_16 : Rule :=
  ⟨"养老服务设施的规划、建设和使用，", "本分句依上下文确定的适用主体", "严格", "遵循相关公共设施建设标准、设计规范", .duty⟩
theorem rule_55da72512b7b_16 (e : Evidence) :
    review check_55da72512b7b_16 e = outcome check_55da72512b7b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_55da72512b7b_16.context = .yes ∧ e.party check_55da72512b7b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55da72512b7b_16.action = .yes ∧ qualification check_55da72512b7b_16 e = .yes :=
  review_iff check_55da72512b7b_16 e
example : tests check_55da72512b7b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第六条（节选）　市人民政府应当安排辽河老街历史文化街区保护资金，
首项明确行为的履行义务
-/
def check_02d0249ae2b0_6 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民政府", "", "安排辽河老街历史文化街区保护资金", .duty⟩
theorem rule_02d0249ae2b0_6 (e : Evidence) :
    review check_02d0249ae2b0_6 e = outcome check_02d0249ae2b0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_02d0249ae2b0_6.context = .yes ∧ e.party check_02d0249ae2b0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02d0249ae2b0_6.action = .yes ∧ qualification check_02d0249ae2b0_6 e = .yes :=
  review_iff check_02d0249ae2b0_6 e
example : tests check_02d0249ae2b0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
