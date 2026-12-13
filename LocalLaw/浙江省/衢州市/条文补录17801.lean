import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当确定专门人员负责前款规定的居家养老服务日常工作。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7d352b9b692_7 : Rule :=
  ⟨"本条适用范围与共同条件", "乡（镇）人民政府、街道办事处", "", "确定专门人员负责前款规定的居家养老服务日常工作", .duty⟩
theorem rule_e7d352b9b692_7 (e : Evidence) :
    review check_e7d352b9b692_7 e = outcome check_e7d352b9b692_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d352b9b692_7.context = .yes ∧ e.party check_e7d352b9b692_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d352b9b692_7.action = .yes ∧ qualification check_e7d352b9b692_7 e = .yes :=
  review_iff check_e7d352b9b692_7 e
example : tests check_e7d352b9b692_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第二十二条（节选）　村（社区）居家养老服务照料中心应当根据服务区域居家老年人的需求，针对性提供前款规定的居家养老服务，并根据实际情况为居家老年人提供上门服务或者个性化服务。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7d352b9b692_22 : Rule :=
  ⟨"村（社区）居家养老服务照料中心", "本分句依上下文确定的适用主体", "", "根据服务区域居家老年人的需求，针对性提供前款规定的居家养老服务，并根据实际情况为居家老年人提供上门服务或者个性化服务", .duty⟩
theorem rule_e7d352b9b692_22 (e : Evidence) :
    review check_e7d352b9b692_22 e = outcome check_e7d352b9b692_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d352b9b692_22.context = .yes ∧ e.party check_e7d352b9b692_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d352b9b692_22.action = .yes ∧ qualification check_e7d352b9b692_22 e = .yes :=
  review_iff check_e7d352b9b692_22 e
example : tests check_e7d352b9b692_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第四十六条（节选）　物业管理区域内，车辆应当在划定的车位内有序停放，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_40bd46e35bce_46 : Rule :=
  ⟨"物业管理区域内，车辆", "本分句依上下文确定的适用主体", "", "在划定的车位内有序停放", .duty⟩
theorem rule_40bd46e35bce_46 (e : Evidence) :
    review check_40bd46e35bce_46 e = outcome check_40bd46e35bce_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_40bd46e35bce_46.context = .yes ∧ e.party check_40bd46e35bce_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40bd46e35bce_46.action = .yes ∧ qualification check_40bd46e35bce_46 e = .yes :=
  review_iff check_40bd46e35bce_46 e
example : tests check_40bd46e35bce_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
