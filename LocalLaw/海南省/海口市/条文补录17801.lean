import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十条（节选）　房屋租赁备案证明应当载明出租人和承租人的姓名或者名称、有效身份证件名称及号码，出租房屋的位置、租赁用途、租金数额、租赁期限等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_817aa7a2d896_20 : Rule :=
  ⟨"本条适用范围与共同条件", "房屋租赁备案证明", "", "载明出租人和承租人的姓名或者名称、有效身份证件名称及号码，出租房屋的位置、租赁用途、租金数额、租赁期限等", .duty⟩
theorem rule_817aa7a2d896_20 (e : Evidence) :
    review check_817aa7a2d896_20 e = outcome check_817aa7a2d896_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_817aa7a2d896_20.context = .yes ∧ e.party check_817aa7a2d896_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_817aa7a2d896_20.action = .yes ∧ qualification check_817aa7a2d896_20 e = .yes :=
  review_iff check_817aa7a2d896_20 e
example : tests check_817aa7a2d896_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第三十五条（节选）　任何单位和个人不得扰乱火灾事故现场调查秩序，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bb1b3e249e94_35 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "扰乱火灾事故现场调查秩序", .ban⟩
theorem rule_bb1b3e249e94_35 (e : Evidence) :
    review check_bb1b3e249e94_35 e = outcome check_bb1b3e249e94_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1b3e249e94_35.context = .yes ∧ e.party check_bb1b3e249e94_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1b3e249e94_35.action = .yes ∧ qualification check_bb1b3e249e94_35 e = .yes :=
  review_iff check_bb1b3e249e94_35 e
example : tests check_bb1b3e249e94_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十条（节选）　科普工作者的科普成果纳入政府科学技术成果登记和奖励范围，并可以作为相应专业技术职务资格评审和工作业绩考核的依据。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_beea3571e9a6_40 : Rule :=
  ⟨"科普工作者的科普成果纳入政府科学技术成果登记和奖励范围，并", "本分句依上下文确定的适用主体", "", "作为相应专业技术职务资格评审和工作业绩考核的依据", .choice⟩
theorem rule_beea3571e9a6_40 (e : Evidence) :
    review check_beea3571e9a6_40 e = outcome check_beea3571e9a6_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_beea3571e9a6_40.context = .yes ∧ e.party check_beea3571e9a6_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beea3571e9a6_40.action = .yes ∧ qualification check_beea3571e9a6_40 e = .yes :=
  review_iff check_beea3571e9a6_40 e
example : tests check_beea3571e9a6_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
