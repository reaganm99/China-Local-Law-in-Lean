import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第二十八条（节选）　长乐海蚌资源增殖保护区等水产种质资源的主要生长繁育区，海洋与渔业主管部门应当会同生态环境等有关部门，定期监测海洋环境质量，采取水污染防治、苗种增殖放流等保护修复措施，改善湿地自然资源的生态环境状况。
同一主体整组行为的履行义务
-/
def check_39f63e2f1184_28 : Rule :=
  ⟨"长乐海蚌资源增殖保护区等水产种质资源的主要生长繁育区", "海洋与渔业主管部门", "", "会同生态环境等有关部门，定期监测海洋环境质量，采取水污染防治、苗种增殖放流等保护修复措施，改善湿地自然资源的生态环境状况", .duty⟩
theorem rule_39f63e2f1184_28 (e : Evidence) :
    review check_39f63e2f1184_28 e = outcome check_39f63e2f1184_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_39f63e2f1184_28.context = .yes ∧ e.party check_39f63e2f1184_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39f63e2f1184_28.action = .yes ∧ qualification check_39f63e2f1184_28 e = .yes :=
  review_iff check_39f63e2f1184_28 e
example : tests check_39f63e2f1184_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第三十七条（节选）　轨道交通运营单位应当通过多种途径和方式向乘客告知上述器材和设施设备的位置、使用方式，普及应急救援知识，提高乘客应急救援意识。
同一主体整组行为的履行义务
-/
def check_c1c8ed7b74ac_37 : Rule :=
  ⟨"本条适用范围与共同条件", "轨道交通运营单位", "", "通过多种途径和方式向乘客告知上述器材和设施设备的位置、使用方式，普及应急救援知识，提高乘客应急救援意识", .duty⟩
theorem rule_c1c8ed7b74ac_37 (e : Evidence) :
    review check_c1c8ed7b74ac_37 e = outcome check_c1c8ed7b74ac_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1c8ed7b74ac_37.context = .yes ∧ e.party check_c1c8ed7b74ac_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1c8ed7b74ac_37.action = .yes ∧ qualification check_c1c8ed7b74ac_37 e = .yes :=
  review_iff check_c1c8ed7b74ac_37 e
example : tests check_c1c8ed7b74ac_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
