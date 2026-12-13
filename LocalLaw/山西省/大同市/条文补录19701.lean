import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第六条（节选）　职工与企业双方可以就上述部分内容专项签订集体合同。
分句前提与独立选择许可核查
-/
def check_2c095083ca06_6 : Rule :=
  ⟨"职工与企业双方", "本分句依上下文确定的适用主体", "", "就上述部分内容专项签订集体合同", .choice⟩
theorem rule_2c095083ca06_6 (e : Evidence) :
    review check_2c095083ca06_6 e = outcome check_2c095083ca06_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c095083ca06_6.context = .yes ∧ e.party check_2c095083ca06_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c095083ca06_6.action = .yes ∧ qualification check_2c095083ca06_6 e = .yes :=
  review_iff check_2c095083ca06_6 e
example : tests check_2c095083ca06_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第十五条（节选）　不得占用城市道路两侧的公共区域从事车辆清洗、维修、装饰等，作业过程中所产生的污水、污泥、油污等，应当按照相关规定处理，保持场所及周边环境整洁。
分句前提与独立禁止事项核查
-/
def check_c4f271ab3711_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "占用城市道路两侧的公共区域从事车辆清洗、维修、装饰等", .ban⟩
theorem rule_c4f271ab3711_15 (e : Evidence) :
    review check_c4f271ab3711_15 e = outcome check_c4f271ab3711_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4f271ab3711_15.context = .yes ∧ e.party check_c4f271ab3711_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4f271ab3711_15.action = .yes ∧ qualification check_c4f271ab3711_15 e = .yes :=
  review_iff check_c4f271ab3711_15 e
example : tests check_c4f271ab3711_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第二十二条（节选）　公安机关交通管理部门根据道路通行情况，可以在一定时间一定路段对电动车采取限制通行、禁止通行等交通管理措施。
分句前提与独立选择许可核查
-/
def check_e5991f501558_22 : Rule :=
  ⟨"公安机关交通管理部门根据道路通行情况，", "本分句依上下文确定的适用主体", "", "在一定时间一定路段对电动车采取限制通行、禁止通行等交通管理措施", .choice⟩
theorem rule_e5991f501558_22 (e : Evidence) :
    review check_e5991f501558_22 e = outcome check_e5991f501558_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5991f501558_22.context = .yes ∧ e.party check_e5991f501558_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5991f501558_22.action = .yes ∧ qualification check_e5991f501558_22 e = .yes :=
  review_iff check_e5991f501558_22 e
example : tests check_e5991f501558_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
