import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第二十八条（节选）　配套建设的幼儿园应当与住宅建设项目同时办理规划、土地、建设等审批手续，与住宅建设项目同步设计、同步施工、同步验收、同步交付使用。
适用语境与履行义务
-/
def check_582952536ed1_28 : Rule :=
  ⟨"配套建设的幼儿园", "配套建设的幼儿园", "", "与住宅建设项目同时办理规划、土地、建设等审批手续，与住宅建设项目同步设计、同步施工、同步验收、同步交付使用", .duty⟩
theorem rule_582952536ed1_28 (e : Evidence) :
    review check_582952536ed1_28 e = outcome check_582952536ed1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_582952536ed1_28.context = .yes ∧ e.party check_582952536ed1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_582952536ed1_28.action = .yes ∧ qualification check_582952536ed1_28 e = .yes :=
  review_iff check_582952536ed1_28 e
example : tests check_582952536ed1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第五条（节选）　本市销售的电动自行车应当符合国家安全技术标准并获得强制性产品认证。
适用语境与履行义务
-/
def check_ba19949f90c4_5 : Rule :=
  ⟨"本市销售的电动自行车", "本市销售的电动自行车", "", "符合国家安全技术标准并获得强制性产品认证", .duty⟩
theorem rule_ba19949f90c4_5 (e : Evidence) :
    review check_ba19949f90c4_5 e = outcome check_ba19949f90c4_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba19949f90c4_5.context = .yes ∧ e.party check_ba19949f90c4_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba19949f90c4_5.action = .yes ∧ qualification check_ba19949f90c4_5 e = .yes :=
  review_iff check_ba19949f90c4_5 e
example : tests check_ba19949f90c4_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
