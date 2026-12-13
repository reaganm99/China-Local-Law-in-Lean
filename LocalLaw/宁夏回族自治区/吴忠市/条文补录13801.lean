import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第九条（节选）　停车场专项规划应当按照差别化供给和需求调控的基本原则，综合考虑土地开发状况、地上地下空间、车辆保有量状况、停车供需矛盾、道路交通承载能力和公共交通服务水平等因素，科学确定公共停车场、专用停车场和城市道路内停车泊位的区域布局、设置规模、中长期建设计划、建设时序等内容。
适用语境与履行义务
-/
def check_566527715ce2_9 : Rule :=
  ⟨"停车场专项规划", "停车场专项规划", "", "按照差别化供给和需求调控的基本原则，综合考虑土地开发状况、地上地下空间、车辆保有量状况、停车供需矛盾、道路交通承载能力和公共交通服务水平等因素，科学确定公共停车场、专用停车场和城市道路内停车泊位的区域布局、设置规模、中长期建设计划、建设时序等内容", .duty⟩
theorem rule_566527715ce2_9 (e : Evidence) :
    review check_566527715ce2_9 e = outcome check_566527715ce2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_566527715ce2_9.context = .yes ∧ e.party check_566527715ce2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_566527715ce2_9.action = .yes ∧ qualification check_566527715ce2_9 e = .yes :=
  review_iff check_566527715ce2_9 e
example : tests check_566527715ce2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第二十六条（节选）　根据停车条件和需要，停车场收费可以采取计时或者计次、包月、包年的计费方式。
适用语境与选择办理
-/
def check_566527715ce2_26 : Rule :=
  ⟨"根据停车条件和需要", "停车场收费", "", "采取计时或者计次、包月、包年的计费方式", .choice⟩
theorem rule_566527715ce2_26 (e : Evidence) :
    review check_566527715ce2_26 e = outcome check_566527715ce2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_566527715ce2_26.context = .yes ∧ e.party check_566527715ce2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_566527715ce2_26.action = .yes ∧ qualification check_566527715ce2_26 e = .yes :=
  review_iff check_566527715ce2_26 e
example : tests check_566527715ce2_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
