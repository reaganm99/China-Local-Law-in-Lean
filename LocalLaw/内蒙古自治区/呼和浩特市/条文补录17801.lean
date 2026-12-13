import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第二十九条（节选）　对违反本规定的行为，任何单位和个人都有权批评、劝阻，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_56534298c201_29 : Rule :=
  ⟨"对违反本规定的行为，任何单位和个人都", "本分句依上下文确定的适用主体", "", "批评、劝阻", .right⟩
theorem rule_56534298c201_29 (e : Evidence) :
    review check_56534298c201_29 e = outcome check_56534298c201_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_56534298c201_29.context = .yes ∧ e.party check_56534298c201_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56534298c201_29.action = .yes ∧ qualification check_56534298c201_29 e = .yes :=
  review_iff check_56534298c201_29 e
example : tests check_56534298c201_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第十九条（节选）　在大黑河郊野公园生态保护区域内开展生态旅游、经营服务等活动，应当维护生态功能和生物多样性，实现生态资源可持续利用，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2fa5d33bf04_19 : Rule :=
  ⟨"在大黑河郊野公园生态保护区域内开展生态旅游、经营服务等活动，", "本分句依上下文确定的适用主体", "", "维护生态功能和生物多样性，实现生态资源可持续利用", .duty⟩
theorem rule_e2fa5d33bf04_19 (e : Evidence) :
    review check_e2fa5d33bf04_19 e = outcome check_e2fa5d33bf04_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2fa5d33bf04_19.context = .yes ∧ e.party check_e2fa5d33bf04_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2fa5d33bf04_19.action = .yes ∧ qualification check_e2fa5d33bf04_19 e = .yes :=
  review_iff check_e2fa5d33bf04_19 e
example : tests check_e2fa5d33bf04_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第二十八条（节选）　任何单位和个人开展病媒生物预防控制活动时，应当确保人、畜安全，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0efe65f382f1_28 : Rule :=
  ⟨"任何单位和个人开展病媒生物预防控制活动时，", "本分句依上下文确定的适用主体", "", "确保人、畜安全", .duty⟩
theorem rule_0efe65f382f1_28 (e : Evidence) :
    review check_0efe65f382f1_28 e = outcome check_0efe65f382f1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efe65f382f1_28.context = .yes ∧ e.party check_0efe65f382f1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efe65f382f1_28.action = .yes ∧ qualification check_0efe65f382f1_28 e = .yes :=
  review_iff check_0efe65f382f1_28 e
example : tests check_0efe65f382f1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
