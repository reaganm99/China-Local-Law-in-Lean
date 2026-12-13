import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第二十条（节选）　乡村民宿经营者应当以提供住宿服务为主，
首项明确行为的履行义务
-/
def check_c97512fdbe0e_20 : Rule :=
  ⟨"本条适用范围与共同条件", "乡村民宿经营者", "", "以提供住宿服务为主", .duty⟩
theorem rule_c97512fdbe0e_20 (e : Evidence) :
    review check_c97512fdbe0e_20 e = outcome check_c97512fdbe0e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c97512fdbe0e_20.context = .yes ∧ e.party check_c97512fdbe0e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c97512fdbe0e_20.action = .yes ∧ qualification check_c97512fdbe0e_20 e = .yes :=
  review_iff check_c97512fdbe0e_20 e
example : tests check_c97512fdbe0e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省省级地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，
首项明确行为的选择办理
-/
def check_f499fe853f4c_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省省级地方性法规相抵触的前提下，", "本分句依上下文确定的适用主体", "", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .choice⟩
theorem rule_f499fe853f4c_8 (e : Evidence) :
    review check_f499fe853f4c_8 e = outcome check_f499fe853f4c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f499fe853f4c_8.context = .yes ∧ e.party check_f499fe853f4c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f499fe853f4c_8.action = .yes ∧ qualification check_f499fe853f4c_8 e = .yes :=
  review_iff check_f499fe853f4c_8 e
example : tests check_f499fe853f4c_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
