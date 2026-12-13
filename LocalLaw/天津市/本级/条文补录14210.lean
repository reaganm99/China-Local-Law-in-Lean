import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第二十一条（节选）　对风险较高的项目，应当采取有效措施进行重点监管。
适用语境与履行义务
-/
def check_1b004e01d568_21 : Rule :=
  ⟨"对风险较高的项目", "对风险较高的项目", "", "采取有效措施进行重点监管", .duty⟩
theorem rule_1b004e01d568_21 (e : Evidence) :
    review check_1b004e01d568_21 e = outcome check_1b004e01d568_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b004e01d568_21.context = .yes ∧ e.party check_1b004e01d568_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b004e01d568_21.action = .yes ∧ qualification check_1b004e01d568_21 e = .yes :=
  review_iff check_1b004e01d568_21 e
example : tests check_1b004e01d568_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第三十条（节选）　基因测序信息的使用应当获得受检者的知情和书面同意。
适用语境与履行义务
-/
def check_1b004e01d568_30 : Rule :=
  ⟨"基因测序信息的使用", "基因测序信息的使用", "", "获得受检者的知情和书面同意", .duty⟩
theorem rule_1b004e01d568_30 (e : Evidence) :
    review check_1b004e01d568_30 e = outcome check_1b004e01d568_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b004e01d568_30.context = .yes ∧ e.party check_1b004e01d568_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b004e01d568_30.action = .yes ∧ qualification check_1b004e01d568_30 e = .yes :=
  review_iff check_1b004e01d568_30 e
example : tests check_1b004e01d568_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第三十四条（节选）　委托生产的，委托企业和受托企业应当签订委托协议和质量协议，确保产品质量安全。
适用语境与履行义务
-/
def check_1b004e01d568_34 : Rule :=
  ⟨"委托生产的", "委托企业和受托企业", "", "签订委托协议和质量协议，确保产品质量安全", .duty⟩
theorem rule_1b004e01d568_34 (e : Evidence) :
    review check_1b004e01d568_34 e = outcome check_1b004e01d568_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b004e01d568_34.context = .yes ∧ e.party check_1b004e01d568_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b004e01d568_34.action = .yes ∧ qualification check_1b004e01d568_34 e = .yes :=
  review_iff check_1b004e01d568_34 e
example : tests check_1b004e01d568_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
