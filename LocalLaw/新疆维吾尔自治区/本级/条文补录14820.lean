import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第十六条（节选）　探矿权人应当在领取勘查许可证后的6个月内实施勘查作业。
适用语境与履行义务
-/
def check_262cd64c1084_16 : Rule :=
  ⟨"探矿权人", "探矿权人", "", "在领取勘查许可证后的6个月内实施勘查作业", .duty⟩
theorem rule_262cd64c1084_16 (e : Evidence) :
    review check_262cd64c1084_16 e = outcome check_262cd64c1084_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_16.context = .yes ∧ e.party check_262cd64c1084_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_16.action = .yes ∧ qualification check_262cd64c1084_16 e = .yes :=
  review_iff check_262cd64c1084_16 e
example : tests check_262cd64c1084_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第十条（节选）　敬老月期间，国家机关、社会团体、企事业单位和其他组织应当开展敬老、助老活动。
适用语境与履行义务
-/
def check_5483536fd485_10 : Rule :=
  ⟨"敬老月期间", "国家机关、社会团体、企事业单位和其他组织", "", "开展敬老、助老活动", .duty⟩
theorem rule_5483536fd485_10 (e : Evidence) :
    review check_5483536fd485_10 e = outcome check_5483536fd485_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5483536fd485_10.context = .yes ∧ e.party check_5483536fd485_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5483536fd485_10.action = .yes ∧ qualification check_5483536fd485_10 e = .yes :=
  review_iff check_5483536fd485_10 e
example : tests check_5483536fd485_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十三条（节选）　职工代表依法行使职权，任何组织和个人不得进行压制、阻挠和打击报复。
适用语境与禁止行为
-/
def check_f5bd4de48afe_23 : Rule :=
  ⟨"职工代表依法行使职权", "任何组织和个人", "", "进行压制、阻挠和打击报复", .ban⟩
theorem rule_f5bd4de48afe_23 (e : Evidence) :
    review check_f5bd4de48afe_23 e = outcome check_f5bd4de48afe_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bd4de48afe_23.context = .yes ∧ e.party check_f5bd4de48afe_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bd4de48afe_23.action = .yes ∧ qualification check_f5bd4de48afe_23 e = .yes :=
  review_iff check_f5bd4de48afe_23 e
example : tests check_f5bd4de48afe_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
