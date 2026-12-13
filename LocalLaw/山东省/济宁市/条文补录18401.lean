import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全投诉举报和查处回应制度，
首项明确行为的履行义务
-/
def check_51c0390a6eaf_9 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府及其有关部门", "", "建立健全投诉举报和查处回应制度", .duty⟩
theorem rule_51c0390a6eaf_9 (e : Evidence) :
    review check_51c0390a6eaf_9 e = outcome check_51c0390a6eaf_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_51c0390a6eaf_9.context = .yes ∧ e.party check_51c0390a6eaf_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51c0390a6eaf_9.action = .yes ∧ qualification check_51c0390a6eaf_9 e = .yes :=
  review_iff check_51c0390a6eaf_9 e
example : tests check_51c0390a6eaf_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当持续深化行政审批制度改革，
首项明确行为的履行义务
-/
def check_51c0390a6eaf_31 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "持续深化行政审批制度改革", .duty⟩
theorem rule_51c0390a6eaf_31 (e : Evidence) :
    review check_51c0390a6eaf_31 e = outcome check_51c0390a6eaf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_51c0390a6eaf_31.context = .yes ∧ e.party check_51c0390a6eaf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51c0390a6eaf_31.action = .yes ∧ qualification check_51c0390a6eaf_31 e = .yes :=
  review_iff check_51c0390a6eaf_31 e
example : tests check_51c0390a6eaf_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三十三条（节选）　生态环境主管部门应当会同城乡水务、农业农村、住房和城乡建设等部门，
首项明确行为的履行义务
-/
def check_037a28b8c8f0_33 : Rule :=
  ⟨"本条适用范围与共同条件", "生态环境主管部门", "", "会同城乡水务、农业农村、住房和城乡建设等部门", .duty⟩
theorem rule_037a28b8c8f0_33 (e : Evidence) :
    review check_037a28b8c8f0_33 e = outcome check_037a28b8c8f0_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_037a28b8c8f0_33.context = .yes ∧ e.party check_037a28b8c8f0_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_037a28b8c8f0_33.action = .yes ∧ qualification check_037a28b8c8f0_33 e = .yes :=
  review_iff check_037a28b8c8f0_33 e
example : tests check_037a28b8c8f0_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
