import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第十七条（节选）　经依法批准的山体保护专项规划是国土空间规划的重要组成部分，是实施山体土地用途管制、保护山体土地资源、统筹山体土地利用活动的重要依据，任何单位和个人不得擅自改变。
限定方式与禁止行为
-/
def check_351d3dfb8959_17 : Rule :=
  ⟨"经依法批准的山体保护专项规划是国土空间规划的重要组成部分，是实施山体土地用途管制、保护山体土地资源、统筹山体土地利用活动的重要依据", "任何单位和个人", "擅自", "改变", .ban⟩
theorem rule_351d3dfb8959_17 (e : Evidence) :
    review check_351d3dfb8959_17 e = outcome check_351d3dfb8959_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_351d3dfb8959_17.context = .yes ∧ e.party check_351d3dfb8959_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_351d3dfb8959_17.action = .yes ∧ qualification check_351d3dfb8959_17 e = .yes :=
  review_iff check_351d3dfb8959_17 e
example : tests check_351d3dfb8959_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第十二条（节选）　任何单位和个人发现有保护价值的历史风貌建筑，可以向市、县（区）人民政府住房城乡建设主管部门推荐。
适用语境与选择办理
-/
def check_05671ee0ffd9_12 : Rule :=
  ⟨"任何单位和个人发现有保护价值的历史风貌建筑", "任何单位和个人发现有保护价值的历史风貌建筑", "", "向市、县（区）人民政府住房城乡建设主管部门推荐", .choice⟩
theorem rule_05671ee0ffd9_12 (e : Evidence) :
    review check_05671ee0ffd9_12 e = outcome check_05671ee0ffd9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_05671ee0ffd9_12.context = .yes ∧ e.party check_05671ee0ffd9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05671ee0ffd9_12.action = .yes ∧ qualification check_05671ee0ffd9_12 e = .yes :=
  review_iff check_05671ee0ffd9_12 e
example : tests check_05671ee0ffd9_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第四十四条（节选）　在泸州历史城区保护范围内，禁止破坏或者擅自占用古城垣、通行危害古城垣安全的机动车辆、铺设影响古城垣历史风貌的管线设施等行为。
适用语境与禁止行为
-/
def check_05671ee0ffd9_44 : Rule :=
  ⟨"在泸州历史城区保护范围内", "在泸州历史城区保护范围内", "", "破坏或者擅自占用古城垣、通行危害古城垣安全的机动车辆、铺设影响古城垣历史风貌的管线设施等行为", .ban⟩
theorem rule_05671ee0ffd9_44 (e : Evidence) :
    review check_05671ee0ffd9_44 e = outcome check_05671ee0ffd9_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_05671ee0ffd9_44.context = .yes ∧ e.party check_05671ee0ffd9_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05671ee0ffd9_44.action = .yes ∧ qualification check_05671ee0ffd9_44 e = .yes :=
  review_iff check_05671ee0ffd9_44 e
example : tests check_05671ee0ffd9_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
