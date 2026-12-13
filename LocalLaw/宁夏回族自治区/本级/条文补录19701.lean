import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十八条（节选）　县级以上人民政府根据大气环境质量状况，可以划定限制或者禁止高排放非道路移动机械通行的时间段和区域。
分句前提与独立选择许可核查
-/
def check_693667c12bda_18 : Rule :=
  ⟨"县级以上人民政府根据大气环境质量状况，", "本分句依上下文确定的适用主体", "", "划定限制或者禁止高排放非道路移动机械通行的时间段和区域", .choice⟩
theorem rule_693667c12bda_18 (e : Evidence) :
    review check_693667c12bda_18 e = outcome check_693667c12bda_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_18.context = .yes ∧ e.party check_693667c12bda_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_18.action = .yes ∧ qualification check_693667c12bda_18 e = .yes :=
  review_iff check_693667c12bda_18 e
example : tests check_693667c12bda_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十条（节选）　各选区的选民可以编成若干选民小组，由选民推举正、副组长各一人，组织本小组的选民参加选举活动。
分句前提与独立选择许可核查
-/
def check_da67b11b6fa3_30 : Rule :=
  ⟨"各选区的选民", "本分句依上下文确定的适用主体", "", "编成若干选民小组", .choice⟩
theorem rule_da67b11b6fa3_30 (e : Evidence) :
    review check_da67b11b6fa3_30 e = outcome check_da67b11b6fa3_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_30.context = .yes ∧ e.party check_da67b11b6fa3_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_30.action = .yes ∧ qualification check_da67b11b6fa3_30 e = .yes :=
  review_iff check_da67b11b6fa3_30 e
example : tests check_da67b11b6fa3_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十六条（节选）　侨汇是归侨、侨眷的合法收入，其所有权受法律保护，任何组织或者个人不得侵占、冒领、克扣、摊派、延迟支付、强行借贷或者非法冻结、没收。
分句前提与独立行权核查
-/
def check_a65552261a7d_26 : Rule :=
  ⟨"侨汇是归侨、侨眷的合法收入，其所", "本分句依上下文确定的适用主体", "", "受法律保护", .right⟩
theorem rule_a65552261a7d_26 (e : Evidence) :
    review check_a65552261a7d_26 e = outcome check_a65552261a7d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65552261a7d_26.context = .yes ∧ e.party check_a65552261a7d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65552261a7d_26.action = .yes ∧ qualification check_a65552261a7d_26 e = .yes :=
  review_iff check_a65552261a7d_26 e
example : tests check_a65552261a7d_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第三十一条（节选）　县级以上地方人民政府标准化行政主管部门，对违法事实确凿并有法定依据，对公民处以50元以下、对法人或其他组织处以1000元以下罚款或警告的行政处罚，可以当场作出行政处罚决定。
分句前提与独立选择许可核查
-/
def check_f50ca03f939c_31 : Rule :=
  ⟨"县级以上地方人民政府标准化行政主管部门，对违法事实确凿并有法定依据，对公民处以50元以下、对法人或其他组织处以1000元以下罚款或警告的行政处罚，", "本分句依上下文确定的适用主体", "", "当场作出行政处罚决定", .choice⟩
theorem rule_f50ca03f939c_31 (e : Evidence) :
    review check_f50ca03f939c_31 e = outcome check_f50ca03f939c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f50ca03f939c_31.context = .yes ∧ e.party check_f50ca03f939c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f50ca03f939c_31.action = .yes ∧ qualification check_f50ca03f939c_31 e = .yes :=
  review_iff check_f50ca03f939c_31 e
example : tests check_f50ca03f939c_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十七条（节选）　建设工程勘察、设计单位编制的勘察、设计文件的著作权由建设工程勘察、设计单位所有，受法律保护，任何单位和个人不得剽窃、抄袭，未经原建设工程勘察、设计单位同意，不得擅自出售、转让、重复使用。
分句前提与独立禁止事项核查
-/
def check_6ee58cbdb214_27 : Rule :=
  ⟨"建设工程勘察、设计单位编制的勘察、设计文件的著作权由建设工程勘察、设计单位所有，受法律保护", "任何单位和个人", "", "剽窃、抄袭", .ban⟩
theorem rule_6ee58cbdb214_27 (e : Evidence) :
    review check_6ee58cbdb214_27 e = outcome check_6ee58cbdb214_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_27.context = .yes ∧ e.party check_6ee58cbdb214_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_27.action = .yes ∧ qualification check_6ee58cbdb214_27 e = .yes :=
  review_iff check_6ee58cbdb214_27 e
example : tests check_6ee58cbdb214_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第七十七条（节选）　自治区建立健全容错纠错机制，对在社会救助工作中履职尽责但因客观原因出现失误偏差及时纠正的人员，可以按照国家有关规定免予问责。
分句前提与独立选择许可核查
-/
def check_719fa6e5c2d3_77 : Rule :=
  ⟨"自治区建立健全容错纠错机制，对在社会救助工作中履职尽责但因客观原因出现失误偏差及时纠正的人员，", "本分句依上下文确定的适用主体", "", "按照国家有关规定免予问责", .choice⟩
theorem rule_719fa6e5c2d3_77 (e : Evidence) :
    review check_719fa6e5c2d3_77 e = outcome check_719fa6e5c2d3_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_719fa6e5c2d3_77.context = .yes ∧ e.party check_719fa6e5c2d3_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_719fa6e5c2d3_77.action = .yes ∧ qualification check_719fa6e5c2d3_77 e = .yes :=
  review_iff check_719fa6e5c2d3_77 e
example : tests check_719fa6e5c2d3_77 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
