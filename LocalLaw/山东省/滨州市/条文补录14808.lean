import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第十七条（节选）　经依法批准的城乡规划不得擅自修改。
限定方式与禁止行为
-/
def check_0c9ba6bfcf7f_17 : Rule :=
  ⟨"经依法批准的城乡规划", "经依法批准的城乡规划", "擅自", "修改", .ban⟩
theorem rule_0c9ba6bfcf7f_17 (e : Evidence) :
    review check_0c9ba6bfcf7f_17 e = outcome check_0c9ba6bfcf7f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9ba6bfcf7f_17.context = .yes ∧ e.party check_0c9ba6bfcf7f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9ba6bfcf7f_17.action = .yes ∧ qualification check_0c9ba6bfcf7f_17 e = .yes :=
  review_iff check_0c9ba6bfcf7f_17 e
example : tests check_0c9ba6bfcf7f_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第二十八条（节选）　公共自行车系统运营管理应当纳入政府购买服务。
适用语境与履行义务
-/
def check_ab4a4b09ee0a_28 : Rule :=
  ⟨"公共自行车系统运营管理", "公共自行车系统运营管理", "", "纳入政府购买服务", .duty⟩
theorem rule_ab4a4b09ee0a_28 (e : Evidence) :
    review check_ab4a4b09ee0a_28 e = outcome check_ab4a4b09ee0a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab4a4b09ee0a_28.context = .yes ∧ e.party check_ab4a4b09ee0a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab4a4b09ee0a_28.action = .yes ∧ qualification check_ab4a4b09ee0a_28 e = .yes :=
  review_iff check_ab4a4b09ee0a_28 e
example : tests check_ab4a4b09ee0a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第三十三条（节选）　市、县（区）人民政府应当制定城区道路冬季除雪预案，辖区内的机关、企事业单位、人民团体、临街商户等在其管理及经营范围的责任区内，均有清除冰雪的职责。
适用语境与履行义务
-/
def check_ab4a4b09ee0a_33 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "制定城区道路冬季除雪预案，辖区内的机关、企事业单位、人民团体、临街商户等在其管理及经营范围的责任区内，均有清除冰雪的职责", .duty⟩
theorem rule_ab4a4b09ee0a_33 (e : Evidence) :
    review check_ab4a4b09ee0a_33 e = outcome check_ab4a4b09ee0a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab4a4b09ee0a_33.context = .yes ∧ e.party check_ab4a4b09ee0a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab4a4b09ee0a_33.action = .yes ∧ qualification check_ab4a4b09ee0a_33 e = .yes :=
  review_iff check_ab4a4b09ee0a_33 e
example : tests check_ab4a4b09ee0a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
