import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四十六条（节选）　经依法审定的规划设计方案实施完毕的建设项目，除了非营利性的公共配套服务设施外任何单位和个人不得再修改规划设计方案，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_adfa622165bf_46 : Rule :=
  ⟨"经依法审定的规划设计方案实施完毕的建设项目", "除了非营利性的公共配套服务设施外任何单位和个人", "", "再修改规划设计方案", .ban⟩
theorem rule_adfa622165bf_46 (e : Evidence) :
    review check_adfa622165bf_46 e = outcome check_adfa622165bf_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_adfa622165bf_46.context = .yes ∧ e.party check_adfa622165bf_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adfa622165bf_46.action = .yes ∧ qualification check_adfa622165bf_46 e = .yes :=
  review_iff check_adfa622165bf_46 e
example : tests check_adfa622165bf_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第十九条（节选）　禁止在集中式饮用水水源准保护区内新建、扩建对水体污染严重的建设项目；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_004236776583_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在集中式饮用水水源准保护区内新建、扩建对水体污染严重的建设项目", .ban⟩
theorem rule_004236776583_19 (e : Evidence) :
    review check_004236776583_19 e = outcome check_004236776583_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_004236776583_19.context = .yes ∧ e.party check_004236776583_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_004236776583_19.action = .yes ∧ qualification check_004236776583_19 e = .yes :=
  review_iff check_004236776583_19 e
example : tests check_004236776583_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
