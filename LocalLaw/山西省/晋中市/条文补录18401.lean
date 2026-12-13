import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二十二条（节选）　在中小学校、幼儿园周边进行规划和建设时，应当符合国家规定的间距、消防、安全和环保等要求，
首项明确行为的履行义务
-/
def check_0515e26b9ec8_22 : Rule :=
  ⟨"在中小学校、幼儿园周边进行规划和建设时，", "本分句依上下文确定的适用主体", "", "符合国家规定的间距、消防、安全和环保等要求", .duty⟩
theorem rule_0515e26b9ec8_22 (e : Evidence) :
    review check_0515e26b9ec8_22 e = outcome check_0515e26b9ec8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0515e26b9ec8_22.context = .yes ∧ e.party check_0515e26b9ec8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0515e26b9ec8_22.action = .yes ∧ qualification check_0515e26b9ec8_22 e = .yes :=
  review_iff check_0515e26b9ec8_22 e
example : tests check_0515e26b9ec8_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第十四条（节选）　监理方应当对施工质量进行监督，
首项明确行为的履行义务
-/
def check_866070201625_14 : Rule :=
  ⟨"监理方", "本分句依上下文确定的适用主体", "", "对施工质量进行监督", .duty⟩
theorem rule_866070201625_14 (e : Evidence) :
    review check_866070201625_14 e = outcome check_866070201625_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_866070201625_14.context = .yes ∧ e.party check_866070201625_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_866070201625_14.action = .yes ∧ qualification check_866070201625_14 e = .yes :=
  review_iff check_866070201625_14 e
example : tests check_866070201625_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第十一条（节选）　公民应当遵守公共环境管理规范，
首项明确行为的履行义务
-/
def check_57b87593fd10_11 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "遵守公共环境管理规范", .duty⟩
theorem rule_57b87593fd10_11 (e : Evidence) :
    review check_57b87593fd10_11 e = outcome check_57b87593fd10_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_57b87593fd10_11.context = .yes ∧ e.party check_57b87593fd10_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57b87593fd10_11.action = .yes ∧ qualification check_57b87593fd10_11 e = .yes :=
  review_iff check_57b87593fd10_11 e
example : tests check_57b87593fd10_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
