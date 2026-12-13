import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第六十九条（节选）　建设单位、业主应当按照规定交存住宅专项维修资金。
适用语境与履行义务
-/
def check_9df7081475d8_69 : Rule :=
  ⟨"建设单位、业主", "建设单位、业主", "", "按照规定交存住宅专项维修资金", .duty⟩
theorem rule_9df7081475d8_69 (e : Evidence) :
    review check_9df7081475d8_69 e = outcome check_9df7081475d8_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_9df7081475d8_69.context = .yes ∧ e.party check_9df7081475d8_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9df7081475d8_69.action = .yes ∧ qualification check_9df7081475d8_69 e = .yes :=
  review_iff check_9df7081475d8_69 e
example : tests check_9df7081475d8_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第十七条（节选）　县道、乡道建设项目应当依法办理施工许可。
限定方式与履行义务
-/
def check_0bdce701464a_17 : Rule :=
  ⟨"县道、乡道建设项目", "县道、乡道建设项目", "依法", "办理施工许可", .duty⟩
theorem rule_0bdce701464a_17 (e : Evidence) :
    review check_0bdce701464a_17 e = outcome check_0bdce701464a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bdce701464a_17.context = .yes ∧ e.party check_0bdce701464a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bdce701464a_17.action = .yes ∧ qualification check_0bdce701464a_17 e = .yes :=
  review_iff check_0bdce701464a_17 e
example : tests check_0bdce701464a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_e7605cb52c4c_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_e7605cb52c4c_3 (e : Evidence) :
    review check_e7605cb52c4c_3 e = outcome check_e7605cb52c4c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7605cb52c4c_3.context = .yes ∧ e.party check_e7605cb52c4c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7605cb52c4c_3.action = .yes ∧ qualification check_e7605cb52c4c_3 e = .yes :=
  review_iff check_e7605cb52c4c_3 e
example : tests check_e7605cb52c4c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第十八条（节选）　生产经营单位不得因从业人员依法行使安全生产权利而降低其工资、福利等待遇或者解除与其订立的劳动合同。
适用语境与禁止行为
-/
def check_e7605cb52c4c_18 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "因从业人员依法行使安全生产权利而降低其工资、福利等待遇或者解除与其订立的劳动合同", .ban⟩
theorem rule_e7605cb52c4c_18 (e : Evidence) :
    review check_e7605cb52c4c_18 e = outcome check_e7605cb52c4c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7605cb52c4c_18.context = .yes ∧ e.party check_e7605cb52c4c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7605cb52c4c_18.action = .yes ∧ qualification check_e7605cb52c4c_18 e = .yes :=
  review_iff check_e7605cb52c4c_18 e
example : tests check_e7605cb52c4c_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第十条（节选）　湿地资源调查数据应当作为编制和调整湿地保护规划，开展湿地保护、利用、修复及相关管理活动的重要依据。
适用语境与履行义务
-/
def check_9c2b30aeec61_10 : Rule :=
  ⟨"湿地资源调查数据", "湿地资源调查数据", "", "作为编制和调整湿地保护规划，开展湿地保护、利用、修复及相关管理活动的重要依据", .duty⟩
theorem rule_9c2b30aeec61_10 (e : Evidence) :
    review check_9c2b30aeec61_10 e = outcome check_9c2b30aeec61_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c2b30aeec61_10.context = .yes ∧ e.party check_9c2b30aeec61_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c2b30aeec61_10.action = .yes ∧ qualification check_9c2b30aeec61_10 e = .yes :=
  review_iff check_9c2b30aeec61_10 e
example : tests check_9c2b30aeec61_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第二十九条（节选）　市人民政府对骆马湖水环境保护工作不力、问题突出、群众反映意见集中的部门或者单位，可以约谈其主要负责人，并要求其采取措施及时整改。
适用语境与选择办理
-/
def check_2c8c98e524ed_29 : Rule :=
  ⟨"市人民政府对骆马湖水环境保护工作不力、问题突出、群众反映意见集中的部门或者单位", "市人民政府对骆马湖水环境保护工作不力、问题突出、群众反映意见集中的部门或者单位", "", "约谈其主要负责人，并要求其采取措施及时整改", .choice⟩
theorem rule_2c8c98e524ed_29 (e : Evidence) :
    review check_2c8c98e524ed_29 e = outcome check_2c8c98e524ed_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c8c98e524ed_29.context = .yes ∧ e.party check_2c8c98e524ed_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c8c98e524ed_29.action = .yes ∧ qualification check_2c8c98e524ed_29 e = .yes :=
  review_iff check_2c8c98e524ed_29 e
example : tests check_2c8c98e524ed_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
