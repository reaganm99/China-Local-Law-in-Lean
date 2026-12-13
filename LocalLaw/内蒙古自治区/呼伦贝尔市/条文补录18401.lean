import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四十六条（节选）　市、旗（市、区）人民政府应当加强农业面源污染防治的监督管理，
首项明确行为的履行义务
-/
def check_23f7c63f326b_46 : Rule :=
  ⟨"本条适用范围与共同条件", "市、旗（市、区）人民政府", "", "加强农业面源污染防治的监督管理", .duty⟩
theorem rule_23f7c63f326b_46 (e : Evidence) :
    review check_23f7c63f326b_46 e = outcome check_23f7c63f326b_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_23f7c63f326b_46.context = .yes ∧ e.party check_23f7c63f326b_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23f7c63f326b_46.action = .yes ∧ qualification check_23f7c63f326b_46 e = .yes :=
  review_iff check_23f7c63f326b_46 e
example : tests check_23f7c63f326b_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第三十五条（节选）　市、旗（市、区）人民政府应当引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动，
首项明确行为的履行义务
-/
def check_41f11edd2e60_35 : Rule :=
  ⟨"本条适用范围与共同条件", "市、旗（市、区）人民政府", "", "引导公民采取文明低碳方式举办婚庆、庆典和祭祀活动", .duty⟩
theorem rule_41f11edd2e60_35 (e : Evidence) :
    review check_41f11edd2e60_35 e = outcome check_41f11edd2e60_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_41f11edd2e60_35.context = .yes ∧ e.party check_41f11edd2e60_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41f11edd2e60_35.action = .yes ∧ qualification check_41f11edd2e60_35 e = .yes :=
  review_iff check_41f11edd2e60_35 e
example : tests check_41f11edd2e60_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
