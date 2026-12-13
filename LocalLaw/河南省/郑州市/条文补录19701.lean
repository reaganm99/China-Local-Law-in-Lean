import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第十条（节选）　公民有权制止在禁止吸烟的公共场所的吸烟者吸烟。
分句前提与独立行权核查
-/
def check_c7120acc21f7_10 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "制止在禁止吸烟的公共场所的吸烟者吸烟", .right⟩
theorem rule_c7120acc21f7_10 (e : Evidence) :
    review check_c7120acc21f7_10 e = outcome check_c7120acc21f7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7120acc21f7_10.context = .yes ∧ e.party check_c7120acc21f7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7120acc21f7_10.action = .yes ∧ qualification check_c7120acc21f7_10 e = .yes :=
  review_iff check_c7120acc21f7_10 e
example : tests check_c7120acc21f7_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第三十条（节选）　对违反本条例的同一行为，不得重复罚款和没收非法所得。
分句前提与独立禁止事项核查
-/
def check_af0f8ff53a8a_30 : Rule :=
  ⟨"对违反本条例的同一行为，", "本分句依上下文确定的适用主体", "", "重复罚款和没收非法所得", .ban⟩
theorem rule_af0f8ff53a8a_30 (e : Evidence) :
    review check_af0f8ff53a8a_30 e = outcome check_af0f8ff53a8a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_af0f8ff53a8a_30.context = .yes ∧ e.party check_af0f8ff53a8a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af0f8ff53a8a_30.action = .yes ∧ qualification check_af0f8ff53a8a_30 e = .yes :=
  review_iff check_af0f8ff53a8a_30 e
example : tests check_af0f8ff53a8a_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第二十二条（节选）　所有权有争议的土地，不能依法证明属农民集体所有的，属国有土地。
分句前提与独立行权核查
-/
def check_3a24525bf72e_22 : Rule :=
  ⟨"所", "本分句依上下文确定的适用主体", "", "有争议的土地", .right⟩
theorem rule_3a24525bf72e_22 (e : Evidence) :
    review check_3a24525bf72e_22 e = outcome check_3a24525bf72e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a24525bf72e_22.context = .yes ∧ e.party check_3a24525bf72e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a24525bf72e_22.action = .yes ∧ qualification check_3a24525bf72e_22 e = .yes :=
  review_iff check_3a24525bf72e_22 e
example : tests check_3a24525bf72e_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第五条（节选）　禁止巡游出租汽车以外的其他车辆喷涂巡游出租汽车专用车身配色和图案标识、安装营运标识和设施，假冒巡游出租汽车。
分句前提与独立禁止事项核查
-/
def check_655318b15074_5 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "巡游出租汽车以外的其他车辆喷涂巡游出租汽车专用车身配色和图案标识、安装营运标识和设施", .ban⟩
theorem rule_655318b15074_5 (e : Evidence) :
    review check_655318b15074_5 e = outcome check_655318b15074_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_655318b15074_5.context = .yes ∧ e.party check_655318b15074_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655318b15074_5.action = .yes ∧ qualification check_655318b15074_5 e = .yes :=
  review_iff check_655318b15074_5 e
example : tests check_655318b15074_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
