import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第二十三条（节选）　经过调解未达成协议或者调解书生效后当事人一方不履行的，农机监理机构不再调解，当事人可以向人民法院提起诉讼。
整句前提与选择办理
-/
def check_20cb3e65ad13_23 : Rule :=
  ⟨"经过调解未达成协议或者调解书生效后当事人一方不履行的，农机监理机构不再调解", "当事人", "", "向人民法院提起诉讼", .choice⟩
theorem rule_20cb3e65ad13_23 (e : Evidence) :
    review check_20cb3e65ad13_23 e = outcome check_20cb3e65ad13_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_20cb3e65ad13_23.context = .yes ∧ e.party check_20cb3e65ad13_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20cb3e65ad13_23.action = .yes ∧ qualification check_20cb3e65ad13_23 e = .yes :=
  review_iff check_20cb3e65ad13_23 e
example : tests check_20cb3e65ad13_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第十六条（节选）　县级以上红十字会应当依法参与开展造血干细胞捐献的宣传动员、血样采集、信息录入、捐献服务等工作。
整句前提与履行义务
-/
def check_73c3d006b287_16 : Rule :=
  ⟨"县级以上红十字会", "县级以上红十字会", "依法", "参与开展造血干细胞捐献的宣传动员、血样采集、信息录入、捐献服务等工作", .duty⟩
theorem rule_73c3d006b287_16 (e : Evidence) :
    review check_73c3d006b287_16 e = outcome check_73c3d006b287_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_73c3d006b287_16.context = .yes ∧ e.party check_73c3d006b287_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73c3d006b287_16.action = .yes ∧ qualification check_73c3d006b287_16 e = .yes :=
  review_iff check_73c3d006b287_16 e
example : tests check_73c3d006b287_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
