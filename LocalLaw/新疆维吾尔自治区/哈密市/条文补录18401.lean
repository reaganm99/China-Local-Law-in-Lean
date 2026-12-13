import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十八条（节选）　热用户应当正确使用供热设施，
首项明确行为的履行义务
-/
def check_6b3f4aedbbce_28 : Rule :=
  ⟨"热用户", "本分句依上下文确定的适用主体", "", "正确使用供热设施", .duty⟩
theorem rule_6b3f4aedbbce_28 (e : Evidence) :
    review check_6b3f4aedbbce_28 e = outcome check_6b3f4aedbbce_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b3f4aedbbce_28.context = .yes ∧ e.party check_6b3f4aedbbce_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b3f4aedbbce_28.action = .yes ∧ qualification check_6b3f4aedbbce_28 e = .yes :=
  review_iff check_6b3f4aedbbce_28 e
example : tests check_6b3f4aedbbce_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十六条（节选）　居家养老服务设施应当按照老年人照料设施设计标准进行建设，
首项明确行为的履行义务
-/
def check_794d13e6434f_16 : Rule :=
  ⟨"本条适用范围与共同条件", "居家养老服务设施", "", "按照老年人照料设施设计标准进行建设", .duty⟩
theorem rule_794d13e6434f_16 (e : Evidence) :
    review check_794d13e6434f_16 e = outcome check_794d13e6434f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_794d13e6434f_16.context = .yes ∧ e.party check_794d13e6434f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_794d13e6434f_16.action = .yes ∧ qualification check_794d13e6434f_16 e = .yes :=
  review_iff check_794d13e6434f_16 e
example : tests check_794d13e6434f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第二十七条（节选）　取水单位和个人应当在取水许可证有效期限届满45日前向原审批机关提出延续申请，
首项明确行为的履行义务
-/
def check_e74a124d20f1_27 : Rule :=
  ⟨"本条适用范围与共同条件", "取水单位和个人", "", "在取水许可证有效期限届满45日前向原审批机关提出延续申请", .duty⟩
theorem rule_e74a124d20f1_27 (e : Evidence) :
    review check_e74a124d20f1_27 e = outcome check_e74a124d20f1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e74a124d20f1_27.context = .yes ∧ e.party check_e74a124d20f1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e74a124d20f1_27.action = .yes ∧ qualification check_e74a124d20f1_27 e = .yes :=
  review_iff check_e74a124d20f1_27 e
example : tests check_e74a124d20f1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
