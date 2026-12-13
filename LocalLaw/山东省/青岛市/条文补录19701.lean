import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第七条（节选）　对检举、制止违反本条例行为的有功人员,应当给予表彰或者奖励。
分句前提与独立义务核查
-/
def check_f40cfcc2e551_7 : Rule :=
  ⟨"对检举、制止违反本条例行为的有功人员,", "本分句依上下文确定的适用主体", "", "给予表彰或者奖励", .duty⟩
theorem rule_f40cfcc2e551_7 (e : Evidence) :
    review check_f40cfcc2e551_7 e = outcome check_f40cfcc2e551_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f40cfcc2e551_7.context = .yes ∧ e.party check_f40cfcc2e551_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f40cfcc2e551_7.action = .yes ∧ qualification check_f40cfcc2e551_7 e = .yes :=
  review_iff check_f40cfcc2e551_7 e
example : tests check_f40cfcc2e551_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十八条（节选）　森林火灾信息应当经市森林防火指挥机构办公室核实后方可发布。
分句前提与独立义务核查
-/
def check_2dab0be2905e_28 : Rule :=
  ⟨"本条适用范围与共同条件", "森林火灾信息", "", "经市森林防火指挥机构办公室核实后方可发布", .duty⟩
theorem rule_2dab0be2905e_28 (e : Evidence) :
    review check_2dab0be2905e_28 e = outcome check_2dab0be2905e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2dab0be2905e_28.context = .yes ∧ e.party check_2dab0be2905e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2dab0be2905e_28.action = .yes ∧ qualification check_2dab0be2905e_28 e = .yes :=
  review_iff check_2dab0be2905e_28 e
example : tests check_2dab0be2905e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第十条（节选）　市、区（市）人民政府以及民政、公安、城市管理、园林和林业、市场监管等部门，应当建立禁止焚烧、抛撒丧葬祭奠物品执法联动响应和协作机制，并根据工作需要组织开展联合执法。
分句前提与独立义务核查
-/
def check_c6e3c9b6baa3_10 : Rule :=
  ⟨"市、区（市）人民政府以及民政、公安、城市管理、园林和林业、市场监管等部门，", "本分句依上下文确定的适用主体", "", "建立禁止焚烧、抛撒丧葬祭奠物品执法联动响应和协作机制", .duty⟩
theorem rule_c6e3c9b6baa3_10 (e : Evidence) :
    review check_c6e3c9b6baa3_10 e = outcome check_c6e3c9b6baa3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6e3c9b6baa3_10.context = .yes ∧ e.party check_c6e3c9b6baa3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6e3c9b6baa3_10.action = .yes ∧ qualification check_c6e3c9b6baa3_10 e = .yes :=
  review_iff check_c6e3c9b6baa3_10 e
example : tests check_c6e3c9b6baa3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
