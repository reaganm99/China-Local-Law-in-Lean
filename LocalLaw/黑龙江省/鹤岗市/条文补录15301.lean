import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第六十三条（节选）　建设单位或者个人拒不执行城市管理综合执法部门作出的责令停止建设或者限期拆除决定，继续进行建设或者逾期不拆除的，建设工程所在地县级以上地方人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f83da281729f_63 : Rule :=
  ⟨"建设单位或者个人拒不执行城市管理综合执法部门作出的责令停止建设或者限期拆除决定，继续进行建设或者逾期不拆除的", "建设工程所在地县级以上地方人民政府", "", "责成有关部门采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_f83da281729f_63 (e : Evidence) :
    review check_f83da281729f_63 e = outcome check_f83da281729f_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_f83da281729f_63.context = .yes ∧ e.party check_f83da281729f_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f83da281729f_63.action = .yes ∧ qualification check_f83da281729f_63 e = .yes :=
  review_iff check_f83da281729f_63 e
example : tests check_f83da281729f_63 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
