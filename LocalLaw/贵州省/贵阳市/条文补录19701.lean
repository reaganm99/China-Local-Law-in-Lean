import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第十六条（节选）　企业和社会组织，应当严格执行国家禁止、限制使用一次性塑料制品的规定，节约使用和重复利用办公用品。
分句前提与独立义务核查
-/
def check_2e9920133357_16 : Rule :=
  ⟨"企业和社会组织，", "本分句依上下文确定的适用主体", "严格", "执行国家禁止、限制使用一次性塑料制品的规定", .duty⟩
theorem rule_2e9920133357_16 (e : Evidence) :
    review check_2e9920133357_16 e = outcome check_2e9920133357_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e9920133357_16.context = .yes ∧ e.party check_2e9920133357_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e9920133357_16.action = .yes ∧ qualification check_2e9920133357_16 e = .yes :=
  review_iff check_2e9920133357_16 e
example : tests check_2e9920133357_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第四条（节选）　各级人民政府应当将开展禁止选择性终止妊娠的工作，纳入人口和计划生育目标管理责任制的考核内容，并加强宣传教育。
分句前提与独立义务核查
-/
def check_4eca6855f486_4 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "将开展禁止选择性终止妊娠的工作", .duty⟩
theorem rule_4eca6855f486_4 (e : Evidence) :
    review check_4eca6855f486_4 e = outcome check_4eca6855f486_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4eca6855f486_4.context = .yes ∧ e.party check_4eca6855f486_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4eca6855f486_4.action = .yes ∧ qualification check_4eca6855f486_4 e = .yes :=
  review_iff check_4eca6855f486_4 e
example : tests check_4eca6855f486_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
