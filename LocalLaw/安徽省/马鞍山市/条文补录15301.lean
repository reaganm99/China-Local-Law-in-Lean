import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第六条（节选）　卫生健康、文化旅游、教育、交通运输等部门应当在各自职责范围内做好养犬管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_816d71ce1a18_6 : Rule :=
  ⟨"卫生健康、文化旅游、教育、交通运输等部门", "卫生健康、文化旅游、教育、交通运输等部门", "", "在各自职责范围内做好养犬管理的相关工作", .duty⟩
theorem rule_816d71ce1a18_6 (e : Evidence) :
    review check_816d71ce1a18_6 e = outcome check_816d71ce1a18_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_816d71ce1a18_6.context = .yes ∧ e.party check_816d71ce1a18_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_816d71ce1a18_6.action = .yes ∧ qualification check_816d71ce1a18_6 e = .yes :=
  review_iff check_816d71ce1a18_6 e
example : tests check_816d71ce1a18_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第四条（节选）　非物质文化遗产工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db93bfc20414_4 : Rule :=
  ⟨"非物质文化遗产工作", "非物质文化遗产工作", "", "贯彻保护为主、抢救第一、合理利用、传承发展的方针", .duty⟩
theorem rule_db93bfc20414_4 (e : Evidence) :
    review check_db93bfc20414_4 e = outcome check_db93bfc20414_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_db93bfc20414_4.context = .yes ∧ e.party check_db93bfc20414_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db93bfc20414_4.action = .yes ∧ qualification check_db93bfc20414_4 e = .yes :=
  review_iff check_db93bfc20414_4 e
example : tests check_db93bfc20414_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
