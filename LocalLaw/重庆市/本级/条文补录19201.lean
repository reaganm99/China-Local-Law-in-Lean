import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第四十二条（节选）　用电人享有优质用电、持续用电、明白消费的权利，
明文权利的行使记录
-/
def check_9b38fdc929af_42 : Rule :=
  ⟨"用电人", "本分句依上下文确定的适用主体", "", "优质用电、持续用电、明白消费", .right⟩
theorem rule_9b38fdc929af_42 (e : Evidence) :
    review check_9b38fdc929af_42 e = outcome check_9b38fdc929af_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b38fdc929af_42.context = .yes ∧ e.party check_9b38fdc929af_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b38fdc929af_42.action = .yes ∧ qualification check_9b38fdc929af_42 e = .yes :=
  review_iff check_9b38fdc929af_42 e
example : tests check_9b38fdc929af_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第三条（节选）　任何单位和个人都有依法使用公路的权利，
明文权利的行使记录
-/
def check_bd6e978d743a_3 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "依法使用公路", .right⟩
theorem rule_bd6e978d743a_3 (e : Evidence) :
    review check_bd6e978d743a_3 e = outcome check_bd6e978d743a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd6e978d743a_3.context = .yes ∧ e.party check_bd6e978d743a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd6e978d743a_3.action = .yes ∧ qualification check_bd6e978d743a_3 e = .yes :=
  review_iff check_bd6e978d743a_3 e
example : tests check_bd6e978d743a_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第三条（节选）　单位及其职工有依法缴纳失业保险费的义务；
明文义务的履行记录
-/
def check_e06597f54209_3 : Rule :=
  ⟨"单位及其职工", "本分句依上下文确定的适用主体", "", "依法缴纳失业保险费", .duty⟩
theorem rule_e06597f54209_3 (e : Evidence) :
    review check_e06597f54209_3 e = outcome check_e06597f54209_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e06597f54209_3.context = .yes ∧ e.party check_e06597f54209_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e06597f54209_3.action = .yes ∧ qualification check_e06597f54209_3 e = .yes :=
  review_iff check_e06597f54209_3 e
example : tests check_e06597f54209_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四条（节选）　移民迁建单位和移民依法享有获得补偿的权利，
明文权利的行使记录
-/
def check_540e00300e52_4 : Rule :=
  ⟨"移民迁建单位和移民", "本分句依上下文确定的适用主体", "", "获得补偿", .right⟩
theorem rule_540e00300e52_4 (e : Evidence) :
    review check_540e00300e52_4 e = outcome check_540e00300e52_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_540e00300e52_4.context = .yes ∧ e.party check_540e00300e52_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_540e00300e52_4.action = .yes ∧ qualification check_540e00300e52_4 e = .yes :=
  review_iff check_540e00300e52_4 e
example : tests check_540e00300e52_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第十五条（节选）　依法享有林地使用权的单位和个人，有保护管理和合理利用林地资源的义务。
明文义务的履行记录
-/
def check_2e959ad86fb5_15 : Rule :=
  ⟨"依法享有林地使用权的单位和个人，", "本分句依上下文确定的适用主体", "", "保护管理和合理利用林地资源", .duty⟩
theorem rule_2e959ad86fb5_15 (e : Evidence) :
    review check_2e959ad86fb5_15 e = outcome check_2e959ad86fb5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e959ad86fb5_15.context = .yes ∧ e.party check_2e959ad86fb5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e959ad86fb5_15.action = .yes ∧ qualification check_2e959ad86fb5_15 e = .yes :=
  review_iff check_2e959ad86fb5_15 e
example : tests check_2e959ad86fb5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第七条（节选）　职工依法享有平等就业和选择职业、取得劳动报酬、休息休假、获得安全卫生保护的权利；
明文权利的行使记录
-/
def check_a8a6f7291199_7 : Rule :=
  ⟨"职工", "本分句依上下文确定的适用主体", "", "平等就业和选择职业、取得劳动报酬、休息休假、获得安全卫生保护", .right⟩
theorem rule_a8a6f7291199_7 (e : Evidence) :
    review check_a8a6f7291199_7 e = outcome check_a8a6f7291199_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8a6f7291199_7.context = .yes ∧ e.party check_a8a6f7291199_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8a6f7291199_7.action = .yes ∧ qualification check_a8a6f7291199_7 e = .yes :=
  review_iff check_a8a6f7291199_7 e
example : tests check_a8a6f7291199_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第三十二条（节选）　职工享有依法参加和组织工会的权利;
明文权利的行使记录
-/
def check_a8a6f7291199_32 : Rule :=
  ⟨"职工", "本分句依上下文确定的适用主体", "", "依法参加和组织工会", .right⟩
theorem rule_a8a6f7291199_32 (e : Evidence) :
    review check_a8a6f7291199_32 e = outcome check_a8a6f7291199_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8a6f7291199_32.context = .yes ∧ e.party check_a8a6f7291199_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8a6f7291199_32.action = .yes ∧ qualification check_a8a6f7291199_32 e = .yes :=
  review_iff check_a8a6f7291199_32 e
example : tests check_a8a6f7291199_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第三十七条（节选）　职工有接受职业教育和职业技能培训的权利。
明文权利的行使记录
-/
def check_a8a6f7291199_37 : Rule :=
  ⟨"职工", "本分句依上下文确定的适用主体", "", "接受职业教育和职业技能培训", .right⟩
theorem rule_a8a6f7291199_37 (e : Evidence) :
    review check_a8a6f7291199_37 e = outcome check_a8a6f7291199_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8a6f7291199_37.context = .yes ∧ e.party check_a8a6f7291199_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8a6f7291199_37.action = .yes ∧ qualification check_a8a6f7291199_37 e = .yes :=
  review_iff check_a8a6f7291199_37 e
example : tests check_a8a6f7291199_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
