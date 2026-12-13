import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第三十条（节选）　占用超过二分之一的，可以综合利用相邻路面，设置不少于一米宽的人行通道，确保行人通行安全。
适用语境与选择办理
-/
def check_64044345efd6_30 : Rule :=
  ⟨"占用超过二分之一的", "占用超过二分之一的", "", "综合利用相邻路面，设置不少于一米宽的人行通道，确保行人通行安全", .choice⟩
theorem rule_64044345efd6_30 (e : Evidence) :
    review check_64044345efd6_30 e = outcome check_64044345efd6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_64044345efd6_30.context = .yes ∧ e.party check_64044345efd6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64044345efd6_30.action = .yes ∧ qualification check_64044345efd6_30 e = .yes :=
  review_iff check_64044345efd6_30 e
example : tests check_64044345efd6_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第二十条（节选）　利用系留气球、无人驾驶自由气球、飞艇等进行户外广告宣传的，广告设置人应当向气象部门、航空管制部门申请办理许可手续。
适用语境与履行义务
-/
def check_25818a237a10_20 : Rule :=
  ⟨"利用系留气球、无人驾驶自由气球、飞艇等进行户外广告宣传的", "广告设置人", "", "向气象部门、航空管制部门申请办理许可手续", .duty⟩
theorem rule_25818a237a10_20 (e : Evidence) :
    review check_25818a237a10_20 e = outcome check_25818a237a10_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_25818a237a10_20.context = .yes ∧ e.party check_25818a237a10_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25818a237a10_20.action = .yes ∧ qualification check_25818a237a10_20 e = .yes :=
  review_iff check_25818a237a10_20 e
example : tests check_25818a237a10_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
