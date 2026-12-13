import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第十五条（节选）　学校、幼儿园、医院、公园、文化体育娱乐场所、大型商业中心、车站、港口码头、铁路沿线、政务大厅等区域的管理或者运营单位应当按照有关法律法规和技术标准配备安防人员和设施设备，制定突发事件应急预案，定期组织应急演练，提高防控能力。
整句前提与履行义务
-/
def check_12f1d109c61f_15 : Rule :=
  ⟨"学校、幼儿园、医院、公园、文化体育娱乐场所、大型商业中心、车站、港口码头、铁路沿线、政务大厅等区域的管理或者运营单位", "学校、幼儿园、医院、公园、文化体育娱乐场所、大型商业中心、车站、港口码头、铁路沿线、政务大厅等区域的管理或者运营单位", "", "按照有关法律法规和技术标准配备安防人员和设施设备，制定突发事件应急预案，定期组织应急演练，提高防控能力", .duty⟩
theorem rule_12f1d109c61f_15 (e : Evidence) :
    review check_12f1d109c61f_15 e = outcome check_12f1d109c61f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_12f1d109c61f_15.context = .yes ∧ e.party check_12f1d109c61f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12f1d109c61f_15.action = .yes ∧ qualification check_12f1d109c61f_15 e = .yes :=
  review_iff check_12f1d109c61f_15 e
example : tests check_12f1d109c61f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
