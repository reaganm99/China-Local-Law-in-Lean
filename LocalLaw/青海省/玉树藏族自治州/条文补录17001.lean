import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第十七条（节选）　州、县（市）人民政府应当依法保护野生动植物藏药材资源，对藏药用野生动植物资源进行动态监测和定期普查，建立野生动植物藏药材目录以及重点保护藏药材物种名录，构建藏药资源数据库和信息共享平台，支持依法开展珍贵、濒危藏药用野生动植物的保护、繁育及其相关研究。
同一主体整组行为的履行义务
-/
def check_1ac4fad5f85f_17 : Rule :=
  ⟨"本条适用范围与共同条件", "州、县（市）人民政府", "", "依法保护野生动植物藏药材资源，对藏药用野生动植物资源进行动态监测和定期普查，建立野生动植物藏药材目录以及重点保护藏药材物种名录，构建藏药资源数据库和信息共享平台，支持依法开展珍贵、濒危藏药用野生动植物的保护、繁育及其相关研究", .duty⟩
theorem rule_1ac4fad5f85f_17 (e : Evidence) :
    review check_1ac4fad5f85f_17 e = outcome check_1ac4fad5f85f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac4fad5f85f_17.context = .yes ∧ e.party check_1ac4fad5f85f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac4fad5f85f_17.action = .yes ∧ qualification check_1ac4fad5f85f_17 e = .yes :=
  review_iff check_1ac4fad5f85f_17 e
example : tests check_1ac4fad5f85f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
