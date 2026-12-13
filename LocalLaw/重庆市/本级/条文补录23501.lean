import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第十八条（节选）　具备相应资格的，可以按规定驾驶警用汽车、摩托车、船艇、航空器等交通工具，操控警用机器人、无人机等智能设备。
同一事项的主体范围与选择办理
-/
def check_bbf1aaed97cc_18 : Rule :=
  ⟨"具备相应资格的", "依原条核实的行为主体或事项", "", "按规定驾驶警用汽车、摩托车、船艇、航空器等交通工具，操控警用机器人、无人机等智能设备", .choice⟩
theorem rule_bbf1aaed97cc_18 (e : Evidence) :
    review check_bbf1aaed97cc_18 e = outcome check_bbf1aaed97cc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbf1aaed97cc_18.context = .yes ∧ e.party check_bbf1aaed97cc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbf1aaed97cc_18.action = .yes ∧ qualification check_bbf1aaed97cc_18 e = .yes :=
  review_iff check_bbf1aaed97cc_18 e
example : tests check_bbf1aaed97cc_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十四条（节选）　市人民政府提出的法规案，应当经市人民政府常务会议或者全体会议讨论通过，并由市长签署。
同一事项的主体范围与履行义务
-/
def check_6e1533977beb_24 : Rule :=
  ⟨"市人民政府提出的法规案", "依原条核实的行为主体或事项", "", "经市人民政府常务会议或者全体会议讨论通过，并由市长签署", .duty⟩
theorem rule_6e1533977beb_24 (e : Evidence) :
    review check_6e1533977beb_24 e = outcome check_6e1533977beb_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e1533977beb_24.context = .yes ∧ e.party check_6e1533977beb_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e1533977beb_24.action = .yes ∧ qualification check_6e1533977beb_24 e = .yes :=
  review_iff check_6e1533977beb_24 e
example : tests check_6e1533977beb_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二十九条（节选）　埋设在城市道路下的管线发生故障需要紧急抢修的，管线权属、管理单位在采取必要的安全防护措施后，可以先行破路抢修，并同时通知城市管理主管部门和公安机关交通管理部门，在二十四小时内按照规定补办批准手续。
同一事项的主体范围与选择办理
-/
def check_7b5d1b11c9b6_29 : Rule :=
  ⟨"埋设在城市道路下的管线发生故障需要紧急抢修的，管线权属、管理单位在采取必要的安全防护措施后", "依原条核实的行为主体或事项", "", "先行破路抢修，并同时通知城市管理主管部门和公安机关交通管理部门，在二十四小时内按照规定补办批准手续", .choice⟩
theorem rule_7b5d1b11c9b6_29 (e : Evidence) :
    review check_7b5d1b11c9b6_29 e = outcome check_7b5d1b11c9b6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b5d1b11c9b6_29.context = .yes ∧ e.party check_7b5d1b11c9b6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b5d1b11c9b6_29.action = .yes ∧ qualification check_7b5d1b11c9b6_29 e = .yes :=
  review_iff check_7b5d1b11c9b6_29 e
example : tests check_7b5d1b11c9b6_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第十一条（节选）　单位和个人依法取得所有权或使用权的林地的四至界线，由区县（自治县、市）林业主管部门会同土地主管部门负责树立或确定界桩、界标。
同一事项的主体范围与行使权利
-/
def check_2e959ad86fb5_11 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "单位和个人依法取得所", "", "或使用权的林地的四至界线，由区县（自治县、市）林业主管部门会同土地主管部门负责树立或确定界桩、界标", .right⟩
theorem rule_2e959ad86fb5_11 (e : Evidence) :
    review check_2e959ad86fb5_11 e = outcome check_2e959ad86fb5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e959ad86fb5_11.context = .yes ∧ e.party check_2e959ad86fb5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e959ad86fb5_11.action = .yes ∧ qualification check_2e959ad86fb5_11 e = .yes :=
  review_iff check_2e959ad86fb5_11 e
example : tests check_2e959ad86fb5_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第五十九条（节选）　跨越或者与水体并行的路桥两侧应当建设防撞栏、桥面径流收集系统等事故应急防护工程设施。
同一事项的主体范围与履行义务
-/
def check_a2ce1adef102_59 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "跨越或者与水体并行的路桥两侧", "", "建设防撞栏、桥面径流收集系统等事故应急防护工程设施", .duty⟩
theorem rule_a2ce1adef102_59 (e : Evidence) :
    review check_a2ce1adef102_59 e = outcome check_a2ce1adef102_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2ce1adef102_59.context = .yes ∧ e.party check_a2ce1adef102_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2ce1adef102_59.action = .yes ∧ qualification check_a2ce1adef102_59 e = .yes :=
  review_iff check_a2ce1adef102_59 e
example : tests check_a2ce1adef102_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第六条（节选）　任何单位和个人都有保护消防设施、预防火灾、报告火警的义务，有权举报、劝阻、制止消防违法行为。
同一事项的主体范围与行使权利
-/
def check_e044c29a15fc_6 : Rule :=
  ⟨"任何单位和个人都有保护消防设施、预防火灾、报告火警的义务", "依原条核实的行为主体或事项", "", "举报、劝阻、制止消防违法行为", .right⟩
theorem rule_e044c29a15fc_6 (e : Evidence) :
    review check_e044c29a15fc_6 e = outcome check_e044c29a15fc_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e044c29a15fc_6.context = .yes ∧ e.party check_e044c29a15fc_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e044c29a15fc_6.action = .yes ∧ qualification check_e044c29a15fc_6 e = .yes :=
  review_iff check_e044c29a15fc_6 e
example : tests check_e044c29a15fc_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第十条（节选）　（三）不得妨碍行人、车辆、航空器安全通行；
同一事项的主体范围与禁止行为
-/
def check_2ec2ddb23cfc_10 : Rule :=
  ⟨"（三）", "依原条核实的行为主体或事项", "", "妨碍行人、车辆、航空器安全通行", .ban⟩
theorem rule_2ec2ddb23cfc_10 (e : Evidence) :
    review check_2ec2ddb23cfc_10 e = outcome check_2ec2ddb23cfc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec2ddb23cfc_10.context = .yes ∧ e.party check_2ec2ddb23cfc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec2ddb23cfc_10.action = .yes ∧ qualification check_2ec2ddb23cfc_10 e = .yes :=
  review_iff check_2ec2ddb23cfc_10 e
example : tests check_2ec2ddb23cfc_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第四条（节选）　见义勇为人员的认定、奖励和保护，应当公开、公平、公正、及时，坚持党委领导、政府主导、社会协同、公众参与，精神鼓励与物质奖励相结合，抚恤优待与社会保障相结合的原则。
同一事项的主体范围与履行义务
-/
def check_96d0ed89e8f3_4 : Rule :=
  ⟨"见义勇为人员的认定、奖励和保护", "依原条核实的行为主体或事项", "", "公开、公平、公正、及时，坚持党委领导、政府主导、社会协同、公众参与，精神鼓励与物质奖励相结合，抚恤优待与社会保障相结合的原则", .duty⟩
theorem rule_96d0ed89e8f3_4 (e : Evidence) :
    review check_96d0ed89e8f3_4 e = outcome check_96d0ed89e8f3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_96d0ed89e8f3_4.context = .yes ∧ e.party check_96d0ed89e8f3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96d0ed89e8f3_4.action = .yes ∧ qualification check_96d0ed89e8f3_4 e = .yes :=
  review_iff check_96d0ed89e8f3_4 e
example : tests check_96d0ed89e8f3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
