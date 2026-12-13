import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第七条（节选）　扶贫开发应当与生态建设、环境保护、社会主义新农村新牧区建设、城乡一体化建设和人口统筹发展协调推进。
适用语境与履行义务
-/
def check_c79355125bd7_7 : Rule :=
  ⟨"扶贫开发", "扶贫开发", "", "与生态建设、环境保护、社会主义新农村新牧区建设、城乡一体化建设和人口统筹发展协调推进", .duty⟩
theorem rule_c79355125bd7_7 (e : Evidence) :
    review check_c79355125bd7_7 e = outcome check_c79355125bd7_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c79355125bd7_7.context = .yes ∧ e.party check_c79355125bd7_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c79355125bd7_7.action = .yes ∧ qualification check_c79355125bd7_7 e = .yes :=
  review_iff check_c79355125bd7_7 e
example : tests check_c79355125bd7_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第三十九条（节选）　各类农村牧区扶贫开发资金不得用于与扶贫开发无关的项目。
适用语境与禁止行为
-/
def check_c79355125bd7_39 : Rule :=
  ⟨"各类农村牧区扶贫开发资金", "各类农村牧区扶贫开发资金", "", "用于与扶贫开发无关的项目", .ban⟩
theorem rule_c79355125bd7_39 (e : Evidence) :
    review check_c79355125bd7_39 e = outcome check_c79355125bd7_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_c79355125bd7_39.context = .yes ∧ e.party check_c79355125bd7_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c79355125bd7_39.action = .yes ∧ qualification check_c79355125bd7_39 e = .yes :=
  review_iff check_c79355125bd7_39 e
example : tests check_c79355125bd7_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第四十四条（节选）　嘎查村民委员会和嘎查村民有权对本嘎查村扶贫开发资金使用情况进行监督。
适用语境与行使权利
-/
def check_c79355125bd7_44 : Rule :=
  ⟨"嘎查村民委员会和嘎查村民", "嘎查村民委员会和嘎查村民", "", "对本嘎查村扶贫开发资金使用情况进行监督", .right⟩
theorem rule_c79355125bd7_44 (e : Evidence) :
    review check_c79355125bd7_44 e = outcome check_c79355125bd7_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_c79355125bd7_44.context = .yes ∧ e.party check_c79355125bd7_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c79355125bd7_44.action = .yes ∧ qualification check_c79355125bd7_44 e = .yes :=
  review_iff check_c79355125bd7_44 e
example : tests check_c79355125bd7_44 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
