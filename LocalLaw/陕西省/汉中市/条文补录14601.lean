import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第二十三条（节选）　物业服务人可以根据物业服务合同约定，聘请专业性服务组织或者其他第三人承担设施设备维修养护、清洁卫生、园林绿化、工程施工等专项服务，并就该部分专项服务事项向业主负责。
适用语境与选择办理
-/
def check_6e1c84881818_23 : Rule :=
  ⟨"物业服务人", "物业服务人", "", "根据物业服务合同约定，聘请专业性服务组织或者其他第三人承担设施设备维修养护、清洁卫生、园林绿化、工程施工等专项服务，并就该部分专项服务事项向业主负责", .choice⟩
theorem rule_6e1c84881818_23 (e : Evidence) :
    review check_6e1c84881818_23 e = outcome check_6e1c84881818_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e1c84881818_23.context = .yes ∧ e.party check_6e1c84881818_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e1c84881818_23.action = .yes ∧ qualification check_6e1c84881818_23 e = .yes :=
  review_iff check_6e1c84881818_23 e
example : tests check_6e1c84881818_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
