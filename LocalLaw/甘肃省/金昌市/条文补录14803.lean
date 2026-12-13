import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第十三条（节选）　生活垃圾的具体分类，市、县（区）人民政府可以根据经济社会发展水平、生活垃圾特性和处置利用需要予以调整。
适用语境与选择办理
-/
def check_640436e9e365_13 : Rule :=
  ⟨"生活垃圾的具体分类", "市、县（区）人民政府", "", "根据经济社会发展水平、生活垃圾特性和处置利用需要予以调整", .choice⟩
theorem rule_640436e9e365_13 (e : Evidence) :
    review check_640436e9e365_13 e = outcome check_640436e9e365_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_640436e9e365_13.context = .yes ∧ e.party check_640436e9e365_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640436e9e365_13.action = .yes ∧ qualification check_640436e9e365_13 e = .yes :=
  review_iff check_640436e9e365_13 e
example : tests check_640436e9e365_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第六十一条（节选）　业主不得违反法律、法规以及管理规约，将住宅改变为经营性用房。
适用语境与禁止行为
-/
def check_376494846322_61 : Rule :=
  ⟨"业主", "业主", "", "违反法律、法规以及管理规约，将住宅改变为经营性用房", .ban⟩
theorem rule_376494846322_61 (e : Evidence) :
    review check_376494846322_61 e = outcome check_376494846322_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_376494846322_61.context = .yes ∧ e.party check_376494846322_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_376494846322_61.action = .yes ∧ qualification check_376494846322_61 e = .yes :=
  review_iff check_376494846322_61 e
example : tests check_376494846322_61 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
