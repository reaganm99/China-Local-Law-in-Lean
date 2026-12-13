import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第十条（节选）　省、市、县人民政府应当鼓励和支持农业种质资源保护、种业基础研究、重大科技育种攻关，扶持和服务地方特色优势种业发展，根据需要建设相对集中、长期稳定的种子科研和生产基地，推动种子企业培育、繁殖、推广一体化发展。
明示主体的整句履行义务
-/
def check_eb0bbe4c8b6d_10 : Rule :=
  ⟨"省、市、县人民政府", "省、市、县人民政府", "", "鼓励和支持农业种质资源保护、种业基础研究、重大科技育种攻关，扶持和服务地方特色优势种业发展，根据需要建设相对集中、长期稳定的种子科研和生产基地，推动种子企业培育、繁殖、推广一体化发展", .duty⟩
theorem rule_eb0bbe4c8b6d_10 (e : Evidence) :
    review check_eb0bbe4c8b6d_10 e = outcome check_eb0bbe4c8b6d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb0bbe4c8b6d_10.context = .yes ∧ e.party check_eb0bbe4c8b6d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb0bbe4c8b6d_10.action = .yes ∧ qualification check_eb0bbe4c8b6d_10 e = .yes :=
  review_iff check_eb0bbe4c8b6d_10 e
example : tests check_eb0bbe4c8b6d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
