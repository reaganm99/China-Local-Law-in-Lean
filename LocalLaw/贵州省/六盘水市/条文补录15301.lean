import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第二十一条（节选）　因运营维护不当造成海绵城市设施损坏或者无法正常运行的，运营维护责任主体应当按照海绵城市建设标准和规范及时进行修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e478f5c14a75_21 : Rule :=
  ⟨"因运营维护不当造成海绵城市设施损坏或者无法正常运行的", "运营维护责任主体", "", "按照海绵城市建设标准和规范及时进行修复", .duty⟩
theorem rule_e478f5c14a75_21 (e : Evidence) :
    review check_e478f5c14a75_21 e = outcome check_e478f5c14a75_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e478f5c14a75_21.context = .yes ∧ e.party check_e478f5c14a75_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e478f5c14a75_21.action = .yes ∧ qualification check_e478f5c14a75_21 e = .yes :=
  review_iff check_e478f5c14a75_21 e
example : tests check_e478f5c14a75_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
