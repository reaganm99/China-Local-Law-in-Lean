import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第十五条（节选）　政务服务中心应当逐步整合部门单设的办事窗口，实现“一窗受理、综合服务”，提供帮办代办、异地办事等服务，设置“办不成事”窗口，提供兜底服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6de6d2071930_15 : Rule :=
  ⟨"政务服务中心", "政务服务中心", "", "逐步整合部门单设的办事窗口，实现“一窗受理、综合服务”，提供帮办代办、异地办事等服务，设置“办不成事”窗口，提供兜底服务", .duty⟩
theorem rule_6de6d2071930_15 (e : Evidence) :
    review check_6de6d2071930_15 e = outcome check_6de6d2071930_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de6d2071930_15.context = .yes ∧ e.party check_6de6d2071930_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de6d2071930_15.action = .yes ∧ qualification check_6de6d2071930_15 e = .yes :=
  review_iff check_6de6d2071930_15 e
example : tests check_6de6d2071930_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第十一条（节选）　工业遗存所有权人、经营管理人和使用人以及其他单位、个人，可以向文物行政主管部门推荐工业遗产或者提出相关保护建议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6215f8bd69db_11 : Rule :=
  ⟨"工业遗存所有权人、经营管理人和使用人以及其他单位、个人，", "本分句依上下文确定的适用主体", "", "向文物行政主管部门推荐工业遗产或者提出相关保护建议", .choice⟩
theorem rule_6215f8bd69db_11 (e : Evidence) :
    review check_6215f8bd69db_11 e = outcome check_6215f8bd69db_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6215f8bd69db_11.context = .yes ∧ e.party check_6215f8bd69db_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6215f8bd69db_11.action = .yes ∧ qualification check_6215f8bd69db_11 e = .yes :=
  review_iff check_6215f8bd69db_11 e
example : tests check_6215f8bd69db_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第三十一条（节选）　网信、发展改革、教育、公安、民政、交通运输、农业农村、卫生健康、商务、文化和旅游、市场监管、城管执法等部门应当依据各自工作职责，及时制止、处理相关不文明行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96e99a09e514_31 : Rule :=
  ⟨"网信、发展改革、教育、公安、民政、交通运输、农业农村、卫生健康、商务、文化和旅游、市场监管、城管执法等部门", "网信、发展改革、教育、公安、民政、交通运输、农业农村、卫生健康、商务、文化和旅游、市场监管、城管执法等部门", "", "依据各自工作职责，及时制止、处理相关不文明行为", .duty⟩
theorem rule_96e99a09e514_31 (e : Evidence) :
    review check_96e99a09e514_31 e = outcome check_96e99a09e514_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_96e99a09e514_31.context = .yes ∧ e.party check_96e99a09e514_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96e99a09e514_31.action = .yes ∧ qualification check_96e99a09e514_31 e = .yes :=
  review_iff check_96e99a09e514_31 e
example : tests check_96e99a09e514_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
