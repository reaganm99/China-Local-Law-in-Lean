import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第十八条（节选）　自治州各级人民政府应当结合古村落、古建筑、名胜古迹、特色村寨和乡村风貌等保护，加强绿化规划建设区域内的护村林、景观林的保护以及村寨居民崇敬自然、传承文化共同视为龙山龙树的山林和树木的保护，保持乡村自然生态系统的原真性和完整性，促进人文景观与自然景观有机融合。
适用语境与履行义务
-/
def check_86d9aa2f4eb2_18 : Rule :=
  ⟨"自治州各级人民政府", "自治州各级人民政府", "", "结合古村落、古建筑、名胜古迹、特色村寨和乡村风貌等保护，加强绿化规划建设区域内的护村林、景观林的保护以及村寨居民崇敬自然、传承文化共同视为龙山龙树的山林和树木的保护，保持乡村自然生态系统的原真性和完整性，促进人文景观与自然景观有机融合", .duty⟩
theorem rule_86d9aa2f4eb2_18 (e : Evidence) :
    review check_86d9aa2f4eb2_18 e = outcome check_86d9aa2f4eb2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_86d9aa2f4eb2_18.context = .yes ∧ e.party check_86d9aa2f4eb2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86d9aa2f4eb2_18.action = .yes ∧ qualification check_86d9aa2f4eb2_18 e = .yes :=
  review_iff check_86d9aa2f4eb2_18 e
example : tests check_86d9aa2f4eb2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
