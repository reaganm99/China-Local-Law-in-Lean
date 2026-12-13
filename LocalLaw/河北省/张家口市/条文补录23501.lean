import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第二十八条（节选）　张家口堡保护范围内的单位和个人应当做好消防安全工作，按照要求配备必要的消防设施和器材，确保消防通道畅通。
同一事项的主体范围与履行义务
-/
def check_31bb5a12b321_28 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "张家口堡保护范围内的单位和个人", "", "做好消防安全工作，按照要求配备必要的消防设施和器材，确保消防通道畅通", .duty⟩
theorem rule_31bb5a12b321_28 (e : Evidence) :
    review check_31bb5a12b321_28 e = outcome check_31bb5a12b321_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_31bb5a12b321_28.context = .yes ∧ e.party check_31bb5a12b321_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31bb5a12b321_28.action = .yes ∧ qualification check_31bb5a12b321_28 e = .yes :=
  review_iff check_31bb5a12b321_28 e
example : tests check_31bb5a12b321_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第十一条（节选）　（二）不得编造、发布、传播虚假信息或者违法信息；
同一事项的主体范围与禁止行为
-/
def check_29ecb65061d1_11 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "编造、发布、传播虚假信息或者违法信息", .ban⟩
theorem rule_29ecb65061d1_11 (e : Evidence) :
    review check_29ecb65061d1_11 e = outcome check_29ecb65061d1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_29ecb65061d1_11.context = .yes ∧ e.party check_29ecb65061d1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29ecb65061d1_11.action = .yes ∧ qualification check_29ecb65061d1_11 e = .yes :=
  review_iff check_29ecb65061d1_11 e
example : tests check_29ecb65061d1_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第六十二条（节选）　物业服务人应当对物业管理区域内的电梯、消防设施等易于发生安全风险的部位和设施设备加强日常巡查和定期养护，采取必要的安全保障措施，消除安全隐患。
同一事项的主体范围与履行义务
-/
def check_499e39475d2a_62 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "物业服务人", "", "对物业管理区域内的电梯、消防设施等易于发生安全风险的部位和设施设备加强日常巡查和定期养护，采取必要的安全保障措施，消除安全隐患", .duty⟩
theorem rule_499e39475d2a_62 (e : Evidence) :
    review check_499e39475d2a_62 e = outcome check_499e39475d2a_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_499e39475d2a_62.context = .yes ∧ e.party check_499e39475d2a_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_499e39475d2a_62.action = .yes ∧ qualification check_499e39475d2a_62 e = .yes :=
  review_iff check_499e39475d2a_62 e
example : tests check_499e39475d2a_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
