import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第二十六条（节选）　公共停车场经营者不得出售或者以专用车位形式出租公共停车位。
适用语境与禁止行为
-/
def check_ba7e7447f6be_26 : Rule :=
  ⟨"公共停车场经营者", "公共停车场经营者", "", "出售或者以专用车位形式出租公共停车位", .ban⟩
theorem rule_ba7e7447f6be_26 (e : Evidence) :
    review check_ba7e7447f6be_26 e = outcome check_ba7e7447f6be_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba7e7447f6be_26.context = .yes ∧ e.party check_ba7e7447f6be_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba7e7447f6be_26.action = .yes ∧ qualification check_ba7e7447f6be_26 e = .yes :=
  review_iff check_ba7e7447f6be_26 e
example : tests check_ba7e7447f6be_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第三十八条（节选）　道路停车泊位经营者不得将停车泊位出租给单位或者个人专用。
适用语境与禁止行为
-/
def check_ba7e7447f6be_38 : Rule :=
  ⟨"道路停车泊位经营者", "道路停车泊位经营者", "", "将停车泊位出租给单位或者个人专用", .ban⟩
theorem rule_ba7e7447f6be_38 (e : Evidence) :
    review check_ba7e7447f6be_38 e = outcome check_ba7e7447f6be_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba7e7447f6be_38.context = .yes ∧ e.party check_ba7e7447f6be_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba7e7447f6be_38.action = .yes ∧ qualification check_ba7e7447f6be_38 e = .yes :=
  review_iff check_ba7e7447f6be_38 e
example : tests check_ba7e7447f6be_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第三十九条（节选）　在限制时段的道路停车泊位停车，应当按照规定时限停放。
适用语境与履行义务
-/
def check_ba7e7447f6be_39 : Rule :=
  ⟨"在限制时段的道路停车泊位停车", "在限制时段的道路停车泊位停车", "", "按照规定时限停放", .duty⟩
theorem rule_ba7e7447f6be_39 (e : Evidence) :
    review check_ba7e7447f6be_39 e = outcome check_ba7e7447f6be_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba7e7447f6be_39.context = .yes ∧ e.party check_ba7e7447f6be_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba7e7447f6be_39.action = .yes ∧ qualification check_ba7e7447f6be_39 e = .yes :=
  review_iff check_ba7e7447f6be_39 e
example : tests check_ba7e7447f6be_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
