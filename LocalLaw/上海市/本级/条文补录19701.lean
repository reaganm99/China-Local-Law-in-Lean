import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第十条（节选）　对获准购置、建设的大型科学仪器设施的申请单位，相关行政管理部门应当结合其所作的共享服务的承诺，在项目合同或者项目批准文件中，明确该大型科学仪器设施在满足申请单位科学研究和技术开发活动需要的同时，向社会提供共享服务的相关要求。
分句前提与独立义务核查
-/
def check_3530722c2e52_10 : Rule :=
  ⟨"对获准购置、建设的大型科学仪器设施的申请单位", "相关行政管理部门", "", "结合其所作的共享服务的承诺", .duty⟩
theorem rule_3530722c2e52_10 (e : Evidence) :
    review check_3530722c2e52_10 e = outcome check_3530722c2e52_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3530722c2e52_10.context = .yes ∧ e.party check_3530722c2e52_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3530722c2e52_10.action = .yes ∧ qualification check_3530722c2e52_10 e = .yes :=
  review_iff check_3530722c2e52_10 e
example : tests check_3530722c2e52_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第十条（节选）　任何个人可以要求吸烟者停止在禁止吸烟场所内吸烟；
分句前提与独立选择许可核查
-/
def check_e3130a318148_10 : Rule :=
  ⟨"本条适用范围与共同条件", "任何个人", "", "要求吸烟者停止在禁止吸烟场所内吸烟", .choice⟩
theorem rule_e3130a318148_10 (e : Evidence) :
    review check_e3130a318148_10 e = outcome check_e3130a318148_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3130a318148_10.context = .yes ∧ e.party check_e3130a318148_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3130a318148_10.action = .yes ∧ qualification check_e3130a318148_10 e = .yes :=
  review_iff check_e3130a318148_10 e
example : tests check_e3130a318148_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十六条（节选）　执法检查问题清单所列问题应当具体明确，有针对性。
分句前提与独立义务核查
-/
def check_c63def2813fc_46 : Rule :=
  ⟨"执法检查问题清单所列问题", "本分句依上下文确定的适用主体", "", "具体明确", .duty⟩
theorem rule_c63def2813fc_46 (e : Evidence) :
    review check_c63def2813fc_46 e = outcome check_c63def2813fc_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_c63def2813fc_46.context = .yes ∧ e.party check_c63def2813fc_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c63def2813fc_46.action = .yes ∧ qualification check_c63def2813fc_46 e = .yes :=
  review_iff check_c63def2813fc_46 e
example : tests check_c63def2813fc_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第四十二条（节选）　依法必须实行监理的建设工程，监理收费标准应当执行国家和本市的相关规定。
分句前提与独立义务核查
-/
def check_d7062fcb715b_42 : Rule :=
  ⟨"依法", "本分句依上下文确定的适用主体", "", "实行监理的建设工程", .duty⟩
theorem rule_d7062fcb715b_42 (e : Evidence) :
    review check_d7062fcb715b_42 e = outcome check_d7062fcb715b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7062fcb715b_42.context = .yes ∧ e.party check_d7062fcb715b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7062fcb715b_42.action = .yes ∧ qualification check_d7062fcb715b_42 e = .yes :=
  review_iff check_d7062fcb715b_42 e
example : tests check_d7062fcb715b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第十条（节选）　从事道路运输经营依法应当具备的经营许可证件、车辆营运证、上岗资格证、营运标志、机动车维修范围标志牌、机动车维修合格证等证件、标志牌，由市运输管理处统一监制，任何单位和个人不得伪造、涂改、转让或者出租。
分句前提与独立义务核查
-/
def check_2306ce51d710_10 : Rule :=
  ⟨"从事道路运输经营依法", "本分句依上下文确定的适用主体", "", "具备的经营许可证件、车辆营运证、上岗资格证、营运标志、机动车维修范围标志牌、机动车维修合格证等证件、标志牌", .duty⟩
theorem rule_2306ce51d710_10 (e : Evidence) :
    review check_2306ce51d710_10 e = outcome check_2306ce51d710_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2306ce51d710_10.context = .yes ∧ e.party check_2306ce51d710_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2306ce51d710_10.action = .yes ∧ qualification check_2306ce51d710_10 e = .yes :=
  review_iff check_2306ce51d710_10 e
example : tests check_2306ce51d710_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
