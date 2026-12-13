import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第七条（节选）　停车专项规划应当科学测算停车需求，统筹利用地上地下空间资源，综合交通影响评估结果，合理布局和配置停车设施。
适用语境与履行义务
-/
def check_7701f799edc0_7 : Rule :=
  ⟨"停车专项规划", "停车专项规划", "", "科学测算停车需求，统筹利用地上地下空间资源，综合交通影响评估结果，合理布局和配置停车设施", .duty⟩
theorem rule_7701f799edc0_7 (e : Evidence) :
    review check_7701f799edc0_7 e = outcome check_7701f799edc0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7701f799edc0_7.context = .yes ∧ e.party check_7701f799edc0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7701f799edc0_7.action = .yes ∧ qualification check_7701f799edc0_7 e = .yes :=
  review_iff check_7701f799edc0_7 e
example : tests check_7701f799edc0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第八条（节选）　建设项目停车设施配建标准的制定、修编应当征求各相关部门和社会公众的意见。
适用语境与履行义务
-/
def check_7701f799edc0_8 : Rule :=
  ⟨"建设项目停车设施配建标准的制定、修编", "建设项目停车设施配建标准的制定、修编", "", "征求各相关部门和社会公众的意见", .duty⟩
theorem rule_7701f799edc0_8 (e : Evidence) :
    review check_7701f799edc0_8 e = outcome check_7701f799edc0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7701f799edc0_8.context = .yes ∧ e.party check_7701f799edc0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7701f799edc0_8.action = .yes ∧ qualification check_7701f799edc0_8 e = .yes :=
  review_iff check_7701f799edc0_8 e
example : tests check_7701f799edc0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
