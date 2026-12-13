import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第二十条（节选）　（五）应当由完全民事行为能力人牵领或者携带犬只；
同一事项的主体范围与履行义务
-/
def check_f5c7de060190_20 : Rule :=
  ⟨"（五）", "依原条核实的行为主体或事项", "", "由完全民事行为能力人牵领或者携带犬只", .duty⟩
theorem rule_f5c7de060190_20 (e : Evidence) :
    review check_f5c7de060190_20 e = outcome check_f5c7de060190_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c7de060190_20.context = .yes ∧ e.party check_f5c7de060190_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c7de060190_20.action = .yes ∧ qualification check_f5c7de060190_20 e = .yes :=
  review_iff check_f5c7de060190_20 e
example : tests check_f5c7de060190_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第十一条（节选）　（四）文明使用公共设施，不得侵占、损毁或者以不恰当的方式使用公共设施；
同一事项的主体范围与禁止行为
-/
def check_8449a2a20fc1_11 : Rule :=
  ⟨"（四）文明使用公共设施", "依原条核实的行为主体或事项", "", "侵占、损毁或者以不恰当的方式使用公共设施", .ban⟩
theorem rule_8449a2a20fc1_11 (e : Evidence) :
    review check_8449a2a20fc1_11 e = outcome check_8449a2a20fc1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8449a2a20fc1_11.context = .yes ∧ e.party check_8449a2a20fc1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8449a2a20fc1_11.action = .yes ∧ qualification check_8449a2a20fc1_11 e = .yes :=
  review_iff check_8449a2a20fc1_11 e
example : tests check_8449a2a20fc1_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第十六条（节选）　（二）医务人员应当遵守行业规范，恪守医德，尊重患者，保障患者的知情权、同意权和隐私权，维护患者合法权益；
同一事项的主体范围与履行义务
-/
def check_8449a2a20fc1_16 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（二）医务人员", "", "遵守行业规范，恪守医德，尊重患者，保障患者的知情权、同意权和隐私权，维护患者合法权益", .duty⟩
theorem rule_8449a2a20fc1_16 (e : Evidence) :
    review check_8449a2a20fc1_16 e = outcome check_8449a2a20fc1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8449a2a20fc1_16.context = .yes ∧ e.party check_8449a2a20fc1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8449a2a20fc1_16.action = .yes ∧ qualification check_8449a2a20fc1_16 e = .yes :=
  review_iff check_8449a2a20fc1_16 e
example : tests check_8449a2a20fc1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
