import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第四十一条（节选）　已竣工验收交付使用的城市住宅区和住宅小区以外的房屋，以及未经竣工验收或验收不合格的房屋，实施房屋室内装饰装修有违反规划行为的，由城市管理综合执法部门查处，规划建设行政主管部门应当予以配合。
适用语境与履行义务
-/
def check_41179af19f2f_41 : Rule :=
  ⟨"已竣工验收交付使用的城市住宅区和住宅小区以外的房屋，以及未经竣工验收或验收不合格的房屋，实施房屋室内装饰装修有违反规划行为的，由城市管理综合执法部门查处", "规划建设行政主管部门", "", "予以配合", .duty⟩
theorem rule_41179af19f2f_41 (e : Evidence) :
    review check_41179af19f2f_41 e = outcome check_41179af19f2f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_41179af19f2f_41.context = .yes ∧ e.party check_41179af19f2f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41179af19f2f_41.action = .yes ∧ qualification check_41179af19f2f_41 e = .yes :=
  review_iff check_41179af19f2f_41 e
example : tests check_41179af19f2f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_65ffe5cd980a_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_65ffe5cd980a_3 (e : Evidence) :
    review check_65ffe5cd980a_3 e = outcome check_65ffe5cd980a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_65ffe5cd980a_3.context = .yes ∧ e.party check_65ffe5cd980a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65ffe5cd980a_3.action = .yes ∧ qualification check_65ffe5cd980a_3 e = .yes :=
  review_iff check_65ffe5cd980a_3 e
example : tests check_65ffe5cd980a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第十五条（节选）　生产经营单位不得因从业人员依法行使安全生产权利而降低其工资、福利等待遇或者解除与其订立的劳动合同。
适用语境与禁止行为
-/
def check_65ffe5cd980a_15 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "因从业人员依法行使安全生产权利而降低其工资、福利等待遇或者解除与其订立的劳动合同", .ban⟩
theorem rule_65ffe5cd980a_15 (e : Evidence) :
    review check_65ffe5cd980a_15 e = outcome check_65ffe5cd980a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_65ffe5cd980a_15.context = .yes ∧ e.party check_65ffe5cd980a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65ffe5cd980a_15.action = .yes ∧ qualification check_65ffe5cd980a_15 e = .yes :=
  review_iff check_65ffe5cd980a_15 e
example : tests check_65ffe5cd980a_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
