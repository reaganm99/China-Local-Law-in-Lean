import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第六条（节选）　劳动者依法享有平等就业、自主择业和获得就业帮助的权利。
明文权利的行使记录
-/
def check_b44000a27e24_6 : Rule :=
  ⟨"劳动者", "本分句依上下文确定的适用主体", "", "平等就业、自主择业和获得就业帮助", .right⟩
theorem rule_b44000a27e24_6 (e : Evidence) :
    review check_b44000a27e24_6 e = outcome check_b44000a27e24_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b44000a27e24_6.context = .yes ∧ e.party check_b44000a27e24_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b44000a27e24_6.action = .yes ∧ qualification check_b44000a27e24_6 e = .yes :=
  review_iff check_b44000a27e24_6 e
example : tests check_b44000a27e24_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四条（节选）　海上遇险人员有获得无偿救助的权利。
明文权利的行使记录
-/
def check_b778c354ebb3_4 : Rule :=
  ⟨"本条适用范围与共同条件", "海上遇险人员", "", "获得无偿救助", .right⟩
theorem rule_b778c354ebb3_4 (e : Evidence) :
    review check_b778c354ebb3_4 e = outcome check_b778c354ebb3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_b778c354ebb3_4.context = .yes ∧ e.party check_b778c354ebb3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b778c354ebb3_4.action = .yes ∧ qualification check_b778c354ebb3_4 e = .yes :=
  review_iff check_b778c354ebb3_4 e
example : tests check_b778c354ebb3_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第四十八条（节选）　任何单位和个人都有保护电力设施和电能的义务，
明文义务的履行记录
-/
def check_eb386d22c9e8_48 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "保护电力设施和电能", .duty⟩
theorem rule_eb386d22c9e8_48 (e : Evidence) :
    review check_eb386d22c9e8_48 e = outcome check_eb386d22c9e8_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb386d22c9e8_48.context = .yes ∧ e.party check_eb386d22c9e8_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb386d22c9e8_48.action = .yes ∧ qualification check_eb386d22c9e8_48 e = .yes :=
  review_iff check_eb386d22c9e8_48 e
example : tests check_eb386d22c9e8_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第十四条（节选）　科技工作者和科普工作者享有依法创办或者参加科普组织以及从科普有偿服务活动中获得合法报酬的权利。
明文权利的行使记录
-/
def check_26cb8dfb4534_14 : Rule :=
  ⟨"科技工作者和科普工作者", "本分句依上下文确定的适用主体", "", "依法创办或者参加科普组织以及从科普有偿服务活动中获得合法报酬", .right⟩
theorem rule_26cb8dfb4534_14 (e : Evidence) :
    review check_26cb8dfb4534_14 e = outcome check_26cb8dfb4534_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_26cb8dfb4534_14.context = .yes ∧ e.party check_26cb8dfb4534_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26cb8dfb4534_14.action = .yes ∧ qualification check_26cb8dfb4534_14 e = .yes :=
  review_iff check_26cb8dfb4534_14 e
example : tests check_26cb8dfb4534_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十三条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_e3e16226b9ab_23 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_e3e16226b9ab_23 (e : Evidence) :
    review check_e3e16226b9ab_23 e = outcome check_e3e16226b9ab_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3e16226b9ab_23.context = .yes ∧ e.party check_e3e16226b9ab_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3e16226b9ab_23.action = .yes ∧ qualification check_e3e16226b9ab_23 e = .yes :=
  review_iff check_e3e16226b9ab_23 e
example : tests check_e3e16226b9ab_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十四条（节选）　由兄、姐扶养的弟、妹成年后，有负担能力的，对年老无赡养人的兄、姐有扶养的义务。
明文义务的履行记录
-/
def check_e3e16226b9ab_24 : Rule :=
  ⟨"由兄、姐扶养的弟、妹成年后，有负担能力的，对年老无赡养人的兄、姐", "本分句依上下文确定的适用主体", "", "扶养", .duty⟩
theorem rule_e3e16226b9ab_24 (e : Evidence) :
    review check_e3e16226b9ab_24 e = outcome check_e3e16226b9ab_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3e16226b9ab_24.context = .yes ∧ e.party check_e3e16226b9ab_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3e16226b9ab_24.action = .yes ∧ qualification check_e3e16226b9ab_24 e = .yes :=
  review_iff check_e3e16226b9ab_24 e
example : tests check_e3e16226b9ab_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
