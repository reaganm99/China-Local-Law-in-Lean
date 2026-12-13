import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第九条（节选）　养犬人应当办理城市养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e46247ea50f9_9 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "办理城市养犬登记", .duty⟩
theorem rule_e46247ea50f9_9 (e : Evidence) :
    review check_e46247ea50f9_9 e = outcome check_e46247ea50f9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e46247ea50f9_9.context = .yes ∧ e.party check_e46247ea50f9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e46247ea50f9_9.action = .yes ∧ qualification check_e46247ea50f9_9 e = .yes :=
  review_iff check_e46247ea50f9_9 e
example : tests check_e46247ea50f9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第十六条（节选）　市、县（市）人民政府应当通过组织建设、购买服务或者其他方式设置犬只的收留场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e46247ea50f9_16 : Rule :=
  ⟨"市、县（市）人民政府", "市、县（市）人民政府", "", "通过组织建设、购买服务或者其他方式设置犬只的收留场所", .duty⟩
theorem rule_e46247ea50f9_16 (e : Evidence) :
    review check_e46247ea50f9_16 e = outcome check_e46247ea50f9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e46247ea50f9_16.context = .yes ∧ e.party check_e46247ea50f9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e46247ea50f9_16.action = .yes ∧ qualification check_e46247ea50f9_16 e = .yes :=
  review_iff check_e46247ea50f9_16 e
example : tests check_e46247ea50f9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第二十三条（节选）　在不可移动物质工业遗产保护范围和建设控制地带内从事旅游或者其他经营活动，应当符合工业遗产保护专项规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3914d4ff0e53_23 : Rule :=
  ⟨"在不可移动物质工业遗产保护范围和建设控制地带内从事旅游或者其他经营活动，", "本分句依上下文确定的适用主体", "", "符合工业遗产保护专项规划", .duty⟩
theorem rule_3914d4ff0e53_23 (e : Evidence) :
    review check_3914d4ff0e53_23 e = outcome check_3914d4ff0e53_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3914d4ff0e53_23.context = .yes ∧ e.party check_3914d4ff0e53_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3914d4ff0e53_23.action = .yes ∧ qualification check_3914d4ff0e53_23 e = .yes :=
  review_iff check_3914d4ff0e53_23 e
example : tests check_3914d4ff0e53_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
