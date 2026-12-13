import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第十八条（节选）　市、县人民政府应当对岷县当归非物质文化遗产、重要学术成果、传统加工技艺、中医食疗药膳等进行挖掘整理、保护传承和传播推介。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ea9200a929a_18 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "对岷县当归非物质文化遗产、重要学术成果、传统加工技艺、中医食疗药膳等进行挖掘整理、保护传承和传播推介", .duty⟩
theorem rule_4ea9200a929a_18 (e : Evidence) :
    review check_4ea9200a929a_18 e = outcome check_4ea9200a929a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ea9200a929a_18.context = .yes ∧ e.party check_4ea9200a929a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ea9200a929a_18.action = .yes ∧ qualification check_4ea9200a929a_18 e = .yes :=
  review_iff check_4ea9200a929a_18 e
example : tests check_4ea9200a929a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
