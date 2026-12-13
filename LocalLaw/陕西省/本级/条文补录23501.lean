import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十六条（节选）　实行综合计算工时工作制的,劳动者在综合计算周期内总的工作时间超过总法定工作时间的部分,视为延长工作时间,用人单位应当按照本条例第十四条第(一)项的规定支付加班工资;
同一事项的主体范围与履行义务
-/
def check_0abbfd823baa_16 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "实行综合计算工时工作制的,劳动者在综合计算周期内总的工作时间超过总法定工作时间的部分,视为延长工作时间,用人单位", "", "按照本条例第十四条第(一)项的规定支付加班工资", .duty⟩
theorem rule_0abbfd823baa_16 (e : Evidence) :
    review check_0abbfd823baa_16 e = outcome check_0abbfd823baa_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abbfd823baa_16.context = .yes ∧ e.party check_0abbfd823baa_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abbfd823baa_16.action = .yes ∧ qualification check_0abbfd823baa_16 e = .yes :=
  review_iff check_0abbfd823baa_16 e
example : tests check_0abbfd823baa_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第十六条（节选）　（二）人身安全受到威胁时，可以报告当地公安部门，由公安部门根据情况采取适当保护措施；
同一事项的主体范围与选择办理
-/
def check_b7a54b5d0b4a_16 : Rule :=
  ⟨"（二）人身安全受到威胁时", "依原条核实的行为主体或事项", "", "报告当地公安部门，由公安部门根据情况采取适当保护措施", .choice⟩
theorem rule_b7a54b5d0b4a_16 (e : Evidence) :
    review check_b7a54b5d0b4a_16 e = outcome check_b7a54b5d0b4a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7a54b5d0b4a_16.context = .yes ∧ e.party check_b7a54b5d0b4a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7a54b5d0b4a_16.action = .yes ∧ qualification check_b7a54b5d0b4a_16 e = .yes :=
  review_iff check_b7a54b5d0b4a_16 e
example : tests check_b7a54b5d0b4a_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第十七条（节选）　禁止猎捕、杀害国家重点保护野生动物。
同一事项的主体范围与禁止行为
-/
def check_0c9f6a7a60d7_17 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "猎捕、杀害国家重点保护野生动物", .ban⟩
theorem rule_0c9f6a7a60d7_17 (e : Evidence) :
    review check_0c9f6a7a60d7_17 e = outcome check_0c9f6a7a60d7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9f6a7a60d7_17.context = .yes ∧ e.party check_0c9f6a7a60d7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9f6a7a60d7_17.action = .yes ∧ qualification check_0c9f6a7a60d7_17 e = .yes :=
  review_iff check_0c9f6a7a60d7_17 e
example : tests check_0c9f6a7a60d7_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第十六条（节选）　但因特殊情况需要进行其他建设工程的，应当报国务院文物行政部门同意后，由省人民政府批准，并采取相应措施，确保文物安全。
同一事项的主体范围与履行义务
-/
def check_8a1329c7f4f4_16 : Rule :=
  ⟨"但因特殊情况需要进行其他建设工程的", "依原条核实的行为主体或事项", "", "报国务院文物行政部门同意后，由省人民政府批准，并采取相应措施，确保文物安全", .duty⟩
theorem rule_8a1329c7f4f4_16 (e : Evidence) :
    review check_8a1329c7f4f4_16 e = outcome check_8a1329c7f4f4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a1329c7f4f4_16.context = .yes ∧ e.party check_8a1329c7f4f4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a1329c7f4f4_16.action = .yes ∧ qualification check_8a1329c7f4f4_16 e = .yes :=
  review_iff check_8a1329c7f4f4_16 e
example : tests check_8a1329c7f4f4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
