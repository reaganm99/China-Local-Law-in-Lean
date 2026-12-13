import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第二十九条（节选）　犬只销售、展览、美容、寄养、训练等经营服务场所，应当远离学校、居民小区等人群密集区域，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1697c28ebab5_29 : Rule :=
  ⟨"犬只销售、展览、美容、寄养、训练等经营服务场所，", "本分句依上下文确定的适用主体", "", "远离学校、居民小区等人群密集区域", .duty⟩
theorem rule_1697c28ebab5_29 (e : Evidence) :
    review check_1697c28ebab5_29 e = outcome check_1697c28ebab5_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1697c28ebab5_29.context = .yes ∧ e.party check_1697c28ebab5_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1697c28ebab5_29.action = .yes ∧ qualification check_1697c28ebab5_29 e = .yes :=
  review_iff check_1697c28ebab5_29 e
example : tests check_1697c28ebab5_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第七条（节选）　风景区内的河溪、瀑布等，不得截流、改向或者进行其他人为改变。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd4986b2bce7_7 : Rule :=
  ⟨"风景区内的河溪、瀑布等，", "本分句依上下文确定的适用主体", "", "截流、改向或者进行其他人为改变", .ban⟩
theorem rule_cd4986b2bce7_7 (e : Evidence) :
    review check_cd4986b2bce7_7 e = outcome check_cd4986b2bce7_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4986b2bce7_7.context = .yes ∧ e.party check_cd4986b2bce7_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4986b2bce7_7.action = .yes ∧ qualification check_cd4986b2bce7_7 e = .yes :=
  review_iff check_cd4986b2bce7_7 e
example : tests check_cd4986b2bce7_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
