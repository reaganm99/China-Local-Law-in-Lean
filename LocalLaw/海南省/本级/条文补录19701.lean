import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第十六条（节选）　村民代表会议或者村民大会决议、村规民约和股份制章程等不得违反法律法规，对涉及土地承包经营、集体经营组织收益分配、股权分配、土地征收或者征用补偿费使用、分配以及宅基地使用等方面的内容，应当坚持男女平等原则，不得以妇女未婚、结婚、离婚、丧偶等为由，侵害其合法权益。
分句前提与独立禁止事项核查
-/
def check_ca28d14acef3_16 : Rule :=
  ⟨"村民代表会议或者村民大会决议、村规民约和股份制章程等", "本分句依上下文确定的适用主体", "", "违反法律法规", .ban⟩
theorem rule_ca28d14acef3_16 (e : Evidence) :
    review check_ca28d14acef3_16 e = outcome check_ca28d14acef3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca28d14acef3_16.context = .yes ∧ e.party check_ca28d14acef3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca28d14acef3_16.action = .yes ∧ qualification check_ca28d14acef3_16 e = .yes :=
  review_iff check_ca28d14acef3_16 e
example : tests check_ca28d14acef3_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十五条（节选）　被批准服现役的应征公民，不得拒服兵役，接兵部队不得拒收。
分句前提与独立禁止事项核查
-/
def check_01ae8465a5f7_35 : Rule :=
  ⟨"被批准服现役的应征公民，", "本分句依上下文确定的适用主体", "", "拒服兵役", .ban⟩
theorem rule_01ae8465a5f7_35 (e : Evidence) :
    review check_01ae8465a5f7_35 e = outcome check_01ae8465a5f7_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_01ae8465a5f7_35.context = .yes ∧ e.party check_01ae8465a5f7_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01ae8465a5f7_35.action = .yes ∧ qualification check_01ae8465a5f7_35 e = .yes :=
  review_iff check_01ae8465a5f7_35 e
example : tests check_01ae8465a5f7_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第二十五条（节选）　举办国际会议、国际赛事以及其他大型活动，可以不经批准临时设置、使用无线电台（站），主办（承办）单位或者其业务主管部门应当及时向省人民政府无线电主管部门报告，并在临时无线电频率使用许可规定的使用期限内关闭。
分句前提与独立选择许可核查
-/
def check_f42452526143_25 : Rule :=
  ⟨"举办国际会议、国际赛事以及其他大型活动，", "本分句依上下文确定的适用主体", "", "不经批准临时设置、使用无线电台（站）", .choice⟩
theorem rule_f42452526143_25 (e : Evidence) :
    review check_f42452526143_25 e = outcome check_f42452526143_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42452526143_25.context = .yes ∧ e.party check_f42452526143_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42452526143_25.action = .yes ∧ qualification check_f42452526143_25 e = .yes :=
  review_iff check_f42452526143_25 e
example : tests check_f42452526143_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第四十三条（节选）　省人民政府根据水环境保护的需要，可以规定在饮用水水源保护区内，采取禁止或者限制使用含磷洗涤剂、化肥、农药以及限制种植养殖等措施。
分句前提与独立选择许可核查
-/
def check_92329498e39f_43 : Rule :=
  ⟨"省人民政府根据水环境保护的需要，", "本分句依上下文确定的适用主体", "", "规定在饮用水水源保护区内", .choice⟩
theorem rule_92329498e39f_43 (e : Evidence) :
    review check_92329498e39f_43 e = outcome check_92329498e39f_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_92329498e39f_43.context = .yes ∧ e.party check_92329498e39f_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92329498e39f_43.action = .yes ∧ qualification check_92329498e39f_43 e = .yes :=
  review_iff check_92329498e39f_43 e
example : tests check_92329498e39f_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
