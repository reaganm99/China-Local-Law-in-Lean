import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第九条（节选）　市、区（市）人民政府及有关部门应当支持企业申报国家、省重点科技创新项目；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb71a0211777_9 : Rule :=
  ⟨"市、区（市）人民政府及有关部门", "市、区（市）人民政府及有关部门", "", "支持企业申报国家、省重点科技创新项目", .duty⟩
theorem rule_cb71a0211777_9 (e : Evidence) :
    review check_cb71a0211777_9 e = outcome check_cb71a0211777_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb71a0211777_9.context = .yes ∧ e.party check_cb71a0211777_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb71a0211777_9.action = .yes ∧ qualification check_cb71a0211777_9 e = .yes :=
  review_iff check_cb71a0211777_9 e
example : tests check_cb71a0211777_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第二十一条（节选）　信江饮用水水源保护区和准保护区内的畜禽养殖场应当限期关闭或者搬迁。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b61346a612a5_21 : Rule :=
  ⟨"信江饮用水水源保护区和准保护区内的畜禽养殖场", "本分句依上下文确定的适用主体", "", "限期关闭或者搬迁", .duty⟩
theorem rule_b61346a612a5_21 (e : Evidence) :
    review check_b61346a612a5_21 e = outcome check_b61346a612a5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b61346a612a5_21.context = .yes ∧ e.party check_b61346a612a5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b61346a612a5_21.action = .yes ∧ qualification check_b61346a612a5_21 e = .yes :=
  review_iff check_b61346a612a5_21 e
example : tests check_b61346a612a5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
