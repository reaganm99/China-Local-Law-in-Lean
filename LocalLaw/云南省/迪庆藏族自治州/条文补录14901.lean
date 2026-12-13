import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十一条（节选）　自治州、县（市）人民政府应当对合理利用非物质文化遗产资源的单位和个人在规划用地、场所建设、标识标牌设置、宣传推介、市场准入、产品营销、金融信贷、技术改造、电子商务、品牌创建、人才培养、知识产权保护、财政扶持等方面给予支持。
明示主体的整句履行义务
-/
def check_5ec0b2def8e8_21 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "对合理利用非物质文化遗产资源的单位和个人在规划用地、场所建设、标识标牌设置、宣传推介、市场准入、产品营销、金融信贷、技术改造、电子商务、品牌创建、人才培养、知识产权保护、财政扶持等方面给予支持", .duty⟩
theorem rule_5ec0b2def8e8_21 (e : Evidence) :
    review check_5ec0b2def8e8_21 e = outcome check_5ec0b2def8e8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ec0b2def8e8_21.context = .yes ∧ e.party check_5ec0b2def8e8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ec0b2def8e8_21.action = .yes ∧ qualification check_5ec0b2def8e8_21 e = .yes :=
  review_iff check_5ec0b2def8e8_21 e
example : tests check_5ec0b2def8e8_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
