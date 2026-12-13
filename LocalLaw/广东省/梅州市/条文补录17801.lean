import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当平等对待各类市场主体，消除要素获取、资质认定等方面壁垒，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ca920355f6b8_7 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府及其有关部门", "", "平等对待各类市场主体，消除要素获取、资质认定等方面壁垒", .duty⟩
theorem rule_ca920355f6b8_7 (e : Evidence) :
    review check_ca920355f6b8_7 e = outcome check_ca920355f6b8_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca920355f6b8_7.context = .yes ∧ e.party check_ca920355f6b8_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca920355f6b8_7.action = .yes ∧ qualification check_ca920355f6b8_7 e = .yes :=
  review_iff check_ca920355f6b8_7 e
example : tests check_ca920355f6b8_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第二十二条（节选）　尊重他人隐私，不得非法公开他人个人信息；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_33f646c2e048_22 : Rule :=
  ⟨"尊重他人隐私，", "本分句依上下文确定的适用主体", "", "非法公开他人个人信息", .ban⟩
theorem rule_33f646c2e048_22 (e : Evidence) :
    review check_33f646c2e048_22 e = outcome check_33f646c2e048_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_33f646c2e048_22.context = .yes ∧ e.party check_33f646c2e048_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33f646c2e048_22.action = .yes ∧ qualification check_33f646c2e048_22 e = .yes :=
  review_iff check_33f646c2e048_22 e
example : tests check_33f646c2e048_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
