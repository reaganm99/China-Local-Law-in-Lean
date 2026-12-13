import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第二十一条（节选）　不得侮辱、诽谤、威胁、伤害医务人员，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b4325cb4e769_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "侮辱、诽谤、威胁、伤害医务人员", .ban⟩
theorem rule_b4325cb4e769_21 (e : Evidence) :
    review check_b4325cb4e769_21 e = outcome check_b4325cb4e769_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4325cb4e769_21.context = .yes ∧ e.party check_b4325cb4e769_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4325cb4e769_21.action = .yes ∧ qualification check_b4325cb4e769_21 e = .yes :=
  review_iff check_b4325cb4e769_21 e
example : tests check_b4325cb4e769_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第九条（节选）　严格保护芝罘岛自然岸线，保持芝罘岛岛屿形状和风貌，禁止开山、取土、采石、炸礁等破坏生态的活动，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_80597f13aeed_9 : Rule :=
  ⟨"严格保护芝罘岛自然岸线，保持芝罘岛岛屿形状和风貌，", "本分句依上下文确定的适用主体", "", "开山、取土、采石、炸礁等破坏生态的活动", .ban⟩
theorem rule_80597f13aeed_9 (e : Evidence) :
    review check_80597f13aeed_9 e = outcome check_80597f13aeed_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_80597f13aeed_9.context = .yes ∧ e.party check_80597f13aeed_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80597f13aeed_9.action = .yes ∧ qualification check_80597f13aeed_9 e = .yes :=
  review_iff check_80597f13aeed_9 e
example : tests check_80597f13aeed_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
