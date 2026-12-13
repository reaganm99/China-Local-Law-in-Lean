import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第二十六条（节选）　养犬人应当妥善管理和饲养犬只，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4695495632b4_26 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "妥善管理和饲养犬只", .duty⟩
theorem rule_4695495632b4_26 (e : Evidence) :
    review check_4695495632b4_26 e = outcome check_4695495632b4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4695495632b4_26.context = .yes ∧ e.party check_4695495632b4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4695495632b4_26.action = .yes ∧ qualification check_4695495632b4_26 e = .yes :=
  review_iff check_4695495632b4_26 e
example : tests check_4695495632b4_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第十九条（节选）　在文物收藏单位的文物库房、展馆周围五十米内，任何单位、团体和个人不得擅自兴建、增设威胁文物安全的建筑和设施，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_57bc783eebab_19 : Rule :=
  ⟨"在文物收藏单位的文物库房、展馆周围五十米内", "任何单位、团体和个人", "擅自", "兴建、增设威胁文物安全的建筑和设施", .ban⟩
theorem rule_57bc783eebab_19 (e : Evidence) :
    review check_57bc783eebab_19 e = outcome check_57bc783eebab_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_57bc783eebab_19.context = .yes ∧ e.party check_57bc783eebab_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57bc783eebab_19.action = .yes ∧ qualification check_57bc783eebab_19 e = .yes :=
  review_iff check_57bc783eebab_19 e
example : tests check_57bc783eebab_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第二十一条（节选）　对违反本条例的行为，消防救援、自然资源和规划、行政审批、住房城乡建设、城管执法、交通运输、公安机关交通管理、公安派出所以及综合行政执法机构等有关部门和单位应当在各自职责范围内，依法予以处理。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_27c0784fdc5b_21 : Rule :=
  ⟨"对违反本条例的行为", "消防救援、自然资源和规划、行政审批、住房城乡建设、城管执法、交通运输、公安机关交通管理、公安派出所以及综合行政执法机构等有关部门和单位", "", "在各自职责范围内，依法予以处理", .duty⟩
theorem rule_27c0784fdc5b_21 (e : Evidence) :
    review check_27c0784fdc5b_21 e = outcome check_27c0784fdc5b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c0784fdc5b_21.context = .yes ∧ e.party check_27c0784fdc5b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c0784fdc5b_21.action = .yes ∧ qualification check_27c0784fdc5b_21 e = .yes :=
  review_iff check_27c0784fdc5b_21 e
example : tests check_27c0784fdc5b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
