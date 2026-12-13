import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第八条（节选）　特殊情况可以临时提请并经市人民代表大会常务委员会主任会议讨论通过；（三）列入市人民代表大会常务委员会年度工作建议安排的重大事项议题如有变动，提请机关的办事机构应当至少在市人民代表大会常务委员会审议该议题的30日前向市人大常委会办事机构报告，并说明理由。
选项和义务分句分别核对
-/
def check_b0c5f2f61d67_8 : Rule :=
  ⟨⟨"特殊情况", .option, "临时提请并经市人民代表大会常务委员会主任会议讨论通过"⟩, ⟨"（三）列入市人民代表大会常务委员会年度工作建议安排的重大事项议题如有变动，提请机关的办事机构", .duty, "至少在市人民代表大会常务委员会审议该议题的30日前向市人大常委会办事机构报告，并说明理由"⟩⟩
theorem rule_b0c5f2f61d67_8 (a b : Evidence) :
    verified check_b0c5f2f61d67_8.first a (review check_b0c5f2f61d67_8 a b).1 ∧
    verified check_b0c5f2f61d67_8.second b (review check_b0c5f2f61d67_8 a b).2 :=
  verified_pair check_b0c5f2f61d67_8 a b
example : tests check_b0c5f2f61d67_8 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第十四条（节选）　市人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构在调研论证过程中应当就重大事项广泛听取人大代表和社会各方面的意见，必要时可以举行听证会或者公开征求市民意见，并向市人民代表大会常务委员会主任会议提出审议报告或者调研报告。
义务和选项分句分别核对
-/
def check_b0c5f2f61d67_14 : Rule :=
  ⟨⟨"市人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构在调研论证过程中", .duty, "就重大事项广泛听取人大代表和社会各方面的意见"⟩, ⟨"必要时", .option, "举行听证会或者公开征求市民意见，并向市人民代表大会常务委员会主任会议提出审议报告或者调研报告"⟩⟩
theorem rule_b0c5f2f61d67_14 (a b : Evidence) :
    verified check_b0c5f2f61d67_14.first a (review check_b0c5f2f61d67_14 a b).1 ∧
    verified check_b0c5f2f61d67_14.second b (review check_b0c5f2f61d67_14 a b).2 :=
  verified_pair check_b0c5f2f61d67_14 a b
example : tests check_b0c5f2f61d67_14 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第八条（节选）　对依法应当由市场主体自主决策的各类事项，任何单位和个人不得干预。
义务和禁令分句分别核对
-/
def check_0935029951d5_8 : Rule :=
  ⟨⟨"对依法", .duty, "由市场主体自主决策的各类事项"⟩, ⟨"任何单位和个人", .ban, "干预"⟩⟩
theorem rule_0935029951d5_8 (a b : Evidence) :
    verified check_0935029951d5_8.first a (review check_0935029951d5_8 a b).1 ∧
    verified check_0935029951d5_8.second b (review check_0935029951d5_8 a b).2 :=
  verified_pair check_0935029951d5_8 a b
example : tests check_0935029951d5_8 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第三十二条（节选）　城镇绿化行政主管部门应当对古树名木进行普查、鉴定、定级、登记编号，并应当建立档案和标志，划定保护范围，加强养护管理。
义务和义务分句分别核对
-/
def check_b6151985deb4_32 : Rule :=
  ⟨⟨"城镇绿化行政主管部门", .duty, "对古树名木进行普查、鉴定、定级、登记编号"⟩, ⟨"并", .duty, "建立档案和标志，划定保护范围，加强养护管理"⟩⟩
theorem rule_b6151985deb4_32 (a b : Evidence) :
    verified check_b6151985deb4_32.first a (review check_b6151985deb4_32 a b).1 ∧
    verified check_b6151985deb4_32.second b (review check_b6151985deb4_32 a b).2 :=
  verified_pair check_b6151985deb4_32 a b
example : tests check_b6151985deb4_32 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
