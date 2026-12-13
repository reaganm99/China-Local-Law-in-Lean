import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第二十二条（节选）　公安机关应当对家庭暴力警情单列统计，规范录入工作。
整句前提与履行义务
-/
def check_dc0456dfb0b0_22 : Rule :=
  ⟨"公安机关", "公安机关", "", "对家庭暴力警情单列统计，规范录入工作", .duty⟩
theorem rule_dc0456dfb0b0_22 (e : Evidence) :
    review check_dc0456dfb0b0_22 e = outcome check_dc0456dfb0b0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc0456dfb0b0_22.context = .yes ∧ e.party check_dc0456dfb0b0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc0456dfb0b0_22.action = .yes ∧ qualification check_dc0456dfb0b0_22 e = .yes :=
  review_iff check_dc0456dfb0b0_22 e
example : tests check_dc0456dfb0b0_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第五十条（节选）　市、区县（自治县）人民政府及有关部门应当建立健全网络安全保障体系、数据安全治理体系和个人信息保护体系，依法实施网络安全等级保护、数据安全审查等制度，完善风险评估、监测预警、应急处置等机制。
整句前提与履行义务
-/
def check_99ba332f51f2_50 : Rule :=
  ⟨"市、区县（自治县）人民政府及有关部门", "市、区县（自治县）人民政府及有关部门", "", "建立健全网络安全保障体系、数据安全治理体系和个人信息保护体系，依法实施网络安全等级保护、数据安全审查等制度，完善风险评估、监测预警、应急处置等机制", .duty⟩
theorem rule_99ba332f51f2_50 (e : Evidence) :
    review check_99ba332f51f2_50 e = outcome check_99ba332f51f2_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_99ba332f51f2_50.context = .yes ∧ e.party check_99ba332f51f2_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99ba332f51f2_50.action = .yes ∧ qualification check_99ba332f51f2_50 e = .yes :=
  review_iff check_99ba332f51f2_50 e
example : tests check_99ba332f51f2_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第八条（节选）　未经本人或者其监护人同意，任何单位或者个人不得公开感染者和病人及其家庭成员的个人信息。
整句前提与禁止行为
-/
def check_bf2be12d91e4_8 : Rule :=
  ⟨"未经本人或者其监护人同意", "任何单位或者个人", "公开", "感染者和病人及其家庭成员的个人信息", .ban⟩
theorem rule_bf2be12d91e4_8 (e : Evidence) :
    review check_bf2be12d91e4_8 e = outcome check_bf2be12d91e4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2be12d91e4_8.context = .yes ∧ e.party check_bf2be12d91e4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2be12d91e4_8.action = .yes ∧ qualification check_bf2be12d91e4_8 e = .yes :=
  review_iff check_bf2be12d91e4_8 e
example : tests check_bf2be12d91e4_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
