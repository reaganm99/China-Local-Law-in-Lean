import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第二十二条（节选）　农村公路养护应当坚持预防为主、防治结合的原则，
首项明确行为的履行义务
-/
def check_ac3e881e7463_22 : Rule :=
  ⟨"农村公路养护", "本分句依上下文确定的适用主体", "", "坚持预防为主、防治结合的原则", .duty⟩
theorem rule_ac3e881e7463_22 (e : Evidence) :
    review check_ac3e881e7463_22 e = outcome check_ac3e881e7463_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac3e881e7463_22.context = .yes ∧ e.party check_ac3e881e7463_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac3e881e7463_22.action = .yes ∧ qualification check_ac3e881e7463_22 e = .yes :=
  review_iff check_ac3e881e7463_22 e
example : tests check_ac3e881e7463_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第二十三条（节选）　网络预约出租汽车运输证应当由网约车平台公司提出申请，
首项明确行为的履行义务
-/
def check_339beb2e424b_23 : Rule :=
  ⟨"网络预约出租汽车运输证", "本分句依上下文确定的适用主体", "", "由网约车平台公司提出申请", .duty⟩
theorem rule_339beb2e424b_23 (e : Evidence) :
    review check_339beb2e424b_23 e = outcome check_339beb2e424b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_339beb2e424b_23.context = .yes ∧ e.party check_339beb2e424b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_339beb2e424b_23.action = .yes ∧ qualification check_339beb2e424b_23 e = .yes :=
  review_iff check_339beb2e424b_23 e
example : tests check_339beb2e424b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第二十四条（节选）　学校、幼儿园、养老服务机构等单位应当指定专人负责健康服务工作，
首项明确行为的履行义务
-/
def check_7a147b275d23_24 : Rule :=
  ⟨"本条适用范围与共同条件", "学校、幼儿园、养老服务机构等单位", "", "指定专人负责健康服务工作", .duty⟩
theorem rule_7a147b275d23_24 (e : Evidence) :
    review check_7a147b275d23_24 e = outcome check_7a147b275d23_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a147b275d23_24.context = .yes ∧ e.party check_7a147b275d23_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a147b275d23_24.action = .yes ∧ qualification check_7a147b275d23_24 e = .yes :=
  review_iff check_7a147b275d23_24 e
example : tests check_7a147b275d23_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第二十八条（节选）　市、县级防灾减灾救灾委员会应当结合本地区自然灾害特点建立防灾减灾救灾专家库，
首项明确行为的履行义务
-/
def check_bd806be771ec_28 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县级防灾减灾救灾委员会", "", "结合本地区自然灾害特点建立防灾减灾救灾专家库", .duty⟩
theorem rule_bd806be771ec_28 (e : Evidence) :
    review check_bd806be771ec_28 e = outcome check_bd806be771ec_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd806be771ec_28.context = .yes ∧ e.party check_bd806be771ec_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd806be771ec_28.action = .yes ∧ qualification check_bd806be771ec_28 e = .yes :=
  review_iff check_bd806be771ec_28 e
example : tests check_bd806be771ec_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
