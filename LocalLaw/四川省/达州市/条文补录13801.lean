import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第二十二条（节选）　对已经依法查处的违法建设，未经查处机关同意，任何单位和个人不得进场施工。
适用语境与禁止行为
-/
def check_6ac9d1651f08_22 : Rule :=
  ⟨"对已经依法查处的违法建设，未经查处机关同意", "任何单位和个人", "", "进场施工", .ban⟩
theorem rule_6ac9d1651f08_22 (e : Evidence) :
    review check_6ac9d1651f08_22 e = outcome check_6ac9d1651f08_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac9d1651f08_22.context = .yes ∧ e.party check_6ac9d1651f08_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac9d1651f08_22.action = .yes ∧ qualification check_6ac9d1651f08_22 e = .yes :=
  review_iff check_6ac9d1651f08_22 e
example : tests check_6ac9d1651f08_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第九条（节选）　市、县级人民政府及负有集中式饮用水水源监督管理职责的有关部门、单位应当依法公开集中式饮用水水源环境信息，公布举报电话、电子邮箱和网络平台等，完善公众参与渠道。
适用语境与履行义务
-/
def check_2e4ec1da35e5_9 : Rule :=
  ⟨"市、县级人民政府及负有集中式饮用水水源监督管理职责的有关部门、单位", "市、县级人民政府及负有集中式饮用水水源监督管理职责的有关部门、单位", "", "依法公开集中式饮用水水源环境信息，公布举报电话、电子邮箱和网络平台等，完善公众参与渠道", .duty⟩
theorem rule_2e4ec1da35e5_9 (e : Evidence) :
    review check_2e4ec1da35e5_9 e = outcome check_2e4ec1da35e5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e4ec1da35e5_9.context = .yes ∧ e.party check_2e4ec1da35e5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e4ec1da35e5_9.action = .yes ∧ qualification check_2e4ec1da35e5_9 e = .yes :=
  review_iff check_2e4ec1da35e5_9 e
example : tests check_2e4ec1da35e5_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
