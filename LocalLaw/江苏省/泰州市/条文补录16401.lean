import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第二十五条（节选）　农药使用者应当妥善收集农药包装废弃物，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ffefa8f52340_25 : Rule :=
  ⟨"本条适用范围与共同条件", "农药使用者", "", "妥善收集农药包装废弃物", .duty⟩
theorem rule_ffefa8f52340_25 (e : Evidence) :
    review check_ffefa8f52340_25 e = outcome check_ffefa8f52340_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffefa8f52340_25.context = .yes ∧ e.party check_ffefa8f52340_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffefa8f52340_25.action = .yes ∧ qualification check_ffefa8f52340_25 e = .yes :=
  review_iff check_ffefa8f52340_25 e
example : tests check_ffefa8f52340_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第十九条（节选）　公安机关、司法行政等部门以及疾病预防控制机构应当向献血工作信息平台提供具有高危行为的人员名单并及时更新。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_75d69d44958f_19 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政等部门以及疾病预防控制机构", "", "向献血工作信息平台提供具有高危行为的人员名单并及时更新", .duty⟩
theorem rule_75d69d44958f_19 (e : Evidence) :
    review check_75d69d44958f_19 e = outcome check_75d69d44958f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d69d44958f_19.context = .yes ∧ e.party check_75d69d44958f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d69d44958f_19.action = .yes ∧ qualification check_75d69d44958f_19 e = .yes :=
  review_iff check_75d69d44958f_19 e
example : tests check_75d69d44958f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第二十一条（节选）　献血者在献血时应当出示本人有效身份证件，并如实提供健康信息。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_75d69d44958f_21 : Rule :=
  ⟨"献血者在献血时", "本分句依上下文确定的适用主体", "", "出示本人有效身份证件，并如实提供健康信息", .duty⟩
theorem rule_75d69d44958f_21 (e : Evidence) :
    review check_75d69d44958f_21 e = outcome check_75d69d44958f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_75d69d44958f_21.context = .yes ∧ e.party check_75d69d44958f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75d69d44958f_21.action = .yes ∧ qualification check_75d69d44958f_21 e = .yes :=
  review_iff check_75d69d44958f_21 e
example : tests check_75d69d44958f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
