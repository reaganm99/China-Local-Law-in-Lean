import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二十七条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般在会议举行的十五日前将法规草案及有关资料发给代表，并可以适时组织代表研读讨论，征求代表的意见。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f9df89fcc933_27 : Rule :=
  ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般在会议举行的十五日前将法规草案及有关资料发给代表，并", "本分句依上下文确定的适用主体", "适时", "组织代表研读讨论，征求代表的意见", .choice⟩
theorem rule_f9df89fcc933_27 (e : Evidence) :
    review check_f9df89fcc933_27 e = outcome check_f9df89fcc933_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9df89fcc933_27.context = .yes ∧ e.party check_f9df89fcc933_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9df89fcc933_27.action = .yes ∧ qualification check_f9df89fcc933_27 e = .yes :=
  review_iff check_f9df89fcc933_27 e
example : tests check_f9df89fcc933_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第二十六条（节选）　鞍山市城市市区内禁止饲养猪、羊、兔、鸡、鸭、鹅等畜禽。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_04c0d6be4552_26 : Rule :=
  ⟨"鞍山市城市市区内", "本分句依上下文确定的适用主体", "", "饲养猪、羊、兔、鸡、鸭、鹅等畜禽", .ban⟩
theorem rule_04c0d6be4552_26 (e : Evidence) :
    review check_04c0d6be4552_26 e = outcome check_04c0d6be4552_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_04c0d6be4552_26.context = .yes ∧ e.party check_04c0d6be4552_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04c0d6be4552_26.action = .yes ∧ qualification check_04c0d6be4552_26 e = .yes :=
  review_iff check_04c0d6be4552_26 e
example : tests check_04c0d6be4552_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第十五条（节选）　采矿权人应当在采矿许可证批准的范围和标高内开采矿产资源，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4e0bb8463de4_15 : Rule :=
  ⟨"采矿权人", "本分句依上下文确定的适用主体", "", "在采矿许可证批准的范围和标高内开采矿产资源", .duty⟩
theorem rule_4e0bb8463de4_15 (e : Evidence) :
    review check_4e0bb8463de4_15 e = outcome check_4e0bb8463de4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e0bb8463de4_15.context = .yes ∧ e.party check_4e0bb8463de4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e0bb8463de4_15.action = .yes ∧ qualification check_4e0bb8463de4_15 e = .yes :=
  review_iff check_4e0bb8463de4_15 e
example : tests check_4e0bb8463de4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
