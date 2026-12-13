import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十五条（节选）　劳动者因事假未提供劳动期间，用人单位可以不支付工资。
同一主体整组行为的选择办理
-/
def check_f9550d03b971_25 : Rule :=
  ⟨"劳动者因事假未提供劳动期间", "用人单位", "", "不支付工资", .choice⟩
theorem rule_f9550d03b971_25 (e : Evidence) :
    review check_f9550d03b971_25 e = outcome check_f9550d03b971_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9550d03b971_25.context = .yes ∧ e.party check_f9550d03b971_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9550d03b971_25.action = .yes ∧ qualification check_f9550d03b971_25 e = .yes :=
  review_iff check_f9550d03b971_25 e
example : tests check_f9550d03b971_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二十二条（节选）　行政机关应当在受理行政许可时将上述事项所需时间以书面形式告知申请人。
同一主体整组行为的履行义务
-/
def check_dcb392ab084b_22 : Rule :=
  ⟨"本条适用范围与共同条件", "行政机关", "", "在受理行政许可时将上述事项所需时间以书面形式告知申请人", .duty⟩
theorem rule_dcb392ab084b_22 (e : Evidence) :
    review check_dcb392ab084b_22 e = outcome check_dcb392ab084b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcb392ab084b_22.context = .yes ∧ e.party check_dcb392ab084b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcb392ab084b_22.action = .yes ∧ qualification check_dcb392ab084b_22 e = .yes :=
  review_iff check_dcb392ab084b_22 e
example : tests check_dcb392ab084b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第三十二条（节选）　公安机关、国家安全机关、保密工作部门、密码管理部门等有关部门应当按照国家规定，对计算机信息系统运营、使用单位的安全保护工作进行监督管理。
同一主体整组行为的履行义务
-/
def check_ff0f08617738_32 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、国家安全机关、保密工作部门、密码管理部门等有关部门", "", "按照国家规定，对计算机信息系统运营、使用单位的安全保护工作进行监督管理", .duty⟩
theorem rule_ff0f08617738_32 (e : Evidence) :
    review check_ff0f08617738_32 e = outcome check_ff0f08617738_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff0f08617738_32.context = .yes ∧ e.party check_ff0f08617738_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff0f08617738_32.action = .yes ∧ qualification check_ff0f08617738_32 e = .yes :=
  review_iff check_ff0f08617738_32 e
example : tests check_ff0f08617738_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
