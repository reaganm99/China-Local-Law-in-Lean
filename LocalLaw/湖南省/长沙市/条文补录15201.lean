import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第六十二条（节选）　农村村民散居区域的生活垃圾管理，区县（市）人民政府可以根据本条例相关规定，因地制宜确定生活垃圾分类投放、收集、运输和处理的具体模式。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_9a13eacbc090_62 : Rule :=
  ⟨"农村村民散居区域的生活垃圾管理", "区县（市）人民政府", "", "根据本条例相关规定，因地制宜确定生活垃圾分类投放、收集、运输和处理的具体模式", .choice⟩
theorem rule_9a13eacbc090_62 (e : Evidence) :
    review check_9a13eacbc090_62 e = outcome check_9a13eacbc090_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a13eacbc090_62.context = .yes ∧ e.party check_9a13eacbc090_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a13eacbc090_62.action = .yes ∧ qualification check_9a13eacbc090_62 e = .yes :=
  review_iff check_9a13eacbc090_62 e
example : tests check_9a13eacbc090_62 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
