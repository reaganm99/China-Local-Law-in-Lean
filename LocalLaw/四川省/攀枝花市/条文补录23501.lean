import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十八条（节选）　对发现的森林草原火灾隐患，市、县（区）人民政府林业和草原行政主管部门应当及时下达森林草原火灾隐患整改通知书，责令限期整改，消除隐患。
同一事项的主体范围与履行义务
-/
def check_c23d817f35af_28 : Rule :=
  ⟨"对发现的森林草原火灾隐患", "市、县（区）人民政府林业和草原行政主管部门", "及时", "下达森林草原火灾隐患整改通知书，责令限期整改，消除隐患", .duty⟩
theorem rule_c23d817f35af_28 (e : Evidence) :
    review check_c23d817f35af_28 e = outcome check_c23d817f35af_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c23d817f35af_28.context = .yes ∧ e.party check_c23d817f35af_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c23d817f35af_28.action = .yes ∧ qualification check_c23d817f35af_28 e = .yes :=
  review_iff check_c23d817f35af_28 e
example : tests check_c23d817f35af_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
