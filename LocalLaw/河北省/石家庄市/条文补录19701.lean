import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第三十七条（节选）　犬只留检场所应当建立犬只领养制度。
分句前提与独立义务核查
-/
def check_f99258281e6d_37 : Rule :=
  ⟨"本条适用范围与共同条件", "犬只留检场所", "", "建立犬只领养制度", .duty⟩
theorem rule_f99258281e6d_37 (e : Evidence) :
    review check_f99258281e6d_37 e = outcome check_f99258281e6d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f99258281e6d_37.context = .yes ∧ e.party check_f99258281e6d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f99258281e6d_37.action = .yes ∧ qualification check_f99258281e6d_37 e = .yes :=
  review_iff check_f99258281e6d_37 e
example : tests check_f99258281e6d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第四十三条（节选）　居民装修房屋产生的建筑垃圾，应当堆放到指定地点，由取得建筑垃圾核准的企业运至规定的场所处置。
分句前提与独立义务核查
-/
def check_8483990dde02_43 : Rule :=
  ⟨"居民装修房屋产生的建筑垃圾，", "本分句依上下文确定的适用主体", "", "堆放到指定地点", .duty⟩
theorem rule_8483990dde02_43 (e : Evidence) :
    review check_8483990dde02_43 e = outcome check_8483990dde02_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_8483990dde02_43.context = .yes ∧ e.party check_8483990dde02_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8483990dde02_43.action = .yes ∧ qualification check_8483990dde02_43 e = .yes :=
  review_iff check_8483990dde02_43 e
example : tests check_8483990dde02_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第四十条（节选）　市公安机关应当会同市轨道交通管理机构依法依规制定禁止、限制携带物品目录。
分句前提与独立义务核查
-/
def check_a4c2352d23d0_40 : Rule :=
  ⟨"本条适用范围与共同条件", "市公安机关", "", "会同市轨道交通管理机构依法依规制定禁止、限制携带物品目录", .duty⟩
theorem rule_a4c2352d23d0_40 (e : Evidence) :
    review check_a4c2352d23d0_40 e = outcome check_a4c2352d23d0_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4c2352d23d0_40.context = .yes ∧ e.party check_a4c2352d23d0_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4c2352d23d0_40.action = .yes ∧ qualification check_a4c2352d23d0_40 e = .yes :=
  review_iff check_a4c2352d23d0_40 e
example : tests check_a4c2352d23d0_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
