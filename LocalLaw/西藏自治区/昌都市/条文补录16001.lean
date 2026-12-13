import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第十四条（节选）　各级人民政府、街道办事处和村(居)民委员会、社区应当组织辖区内的单位和个人开展灭鼠灭蝇等病媒生物活动，控制、消除病媒生物孳生场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f81fb051c07_14 : Rule :=
  ⟨"各级人民政府、街道办事处和村(居)民委员会、社区", "本分句依上下文确定的适用主体", "", "组织辖区内的单位和个人开展灭鼠灭蝇等病媒生物活动，控制、消除病媒生物孳生场所", .duty⟩
theorem rule_3f81fb051c07_14 (e : Evidence) :
    review check_3f81fb051c07_14 e = outcome check_3f81fb051c07_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f81fb051c07_14.context = .yes ∧ e.party check_3f81fb051c07_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f81fb051c07_14.action = .yes ∧ qualification check_3f81fb051c07_14 e = .yes :=
  review_iff check_3f81fb051c07_14 e
example : tests check_3f81fb051c07_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
