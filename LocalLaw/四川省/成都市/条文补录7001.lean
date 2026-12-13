import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第十一条（节选）　执法检查方案经主任会议审议通过后，市人大常委会办公厅应当在开始检查之日起一个月前书面通知接受执法检查的机关或者部门。
事项发生阶段核对
-/
def check_f1fee392650e_11 : Rule :=
  ⟨"执法检查方案经主任会议审议通过", .after, "市人大常委会办公厅", .duty, "在开始检查之日起一个月前书面通知接受执法检查的机关或者部门"⟩
theorem rule_f1fee392650e_11 (e : Evidence) :
    (review check_f1fee392650e_11 e = .missing ∨ review check_f1fee392650e_11 e = .prohibited) ↔
    conflict check_f1fee392650e_11 e := conflict_iff check_f1fee392650e_11 e
example : tests check_f1fee392650e_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第二十条（节选）　受房屋权利人委托，住房租赁企业、住房租赁经纪机构的从业人员，需要进出物业服务区域的，物业服务人应当配合。
条件与规范方向核对
-/
def check_5fd4f1b8ea7f_20 : Rule :=
  ⟨"受房屋权利人委托，住房租赁企业、住房租赁经纪机构的从业人员，需要进出物业服务区域", .condition, "物业服务人", .duty, "配合"⟩
theorem rule_5fd4f1b8ea7f_20 (e : Evidence) :
    (review check_5fd4f1b8ea7f_20 e = .missing ∨ review check_5fd4f1b8ea7f_20 e = .prohibited) ↔
    conflict check_5fd4f1b8ea7f_20 e := conflict_iff check_5fd4f1b8ea7f_20 e
example : tests check_5fd4f1b8ea7f_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十二条（节选）　本市已公布的优秀近现代建筑和工业遗产，符合历史建筑认定条件的，可以认定为历史建筑。
条件与规范方向核对
-/
def check_25e98c4a04dc_12 : Rule :=
  ⟨"本市已公布的优秀近现代建筑和工业遗产，符合历史建筑认定条件", .condition, "", .option, "认定为历史建筑"⟩
theorem rule_25e98c4a04dc_12 (e : Evidence) :
    (review check_25e98c4a04dc_12 e = .missing ∨ review check_25e98c4a04dc_12 e = .prohibited) ↔
    conflict check_25e98c4a04dc_12 e := conflict_iff check_25e98c4a04dc_12 e
example : tests check_25e98c4a04dc_12 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三十一条（节选）　按照规划许可依法建成的地下建筑物、构筑物，通过规划核实后，其权属范围应当以地下建筑物、构筑物外围所及的范围确定。
事项发生阶段核对
-/
def check_0b453f2f8185_31 : Rule :=
  ⟨"按照规划许可依法建成的地下建筑物、构筑物，通过规划核实", .after, "其权属范围", .duty, "以地下建筑物、构筑物外围所及的范围确定"⟩
theorem rule_0b453f2f8185_31 (e : Evidence) :
    (review check_0b453f2f8185_31 e = .missing ∨ review check_0b453f2f8185_31 e = .prohibited) ↔
    conflict check_0b453f2f8185_31 e := conflict_iff check_0b453f2f8185_31 e
example : tests check_0b453f2f8185_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第十三条（节选）　因地名更名，公民、法人或者其他组织需要更换相关证照的，相关部门应当免收费用。
条件与规范方向核对
-/
def check_9d4a7a2729ee_13 : Rule :=
  ⟨"因地名更名，公民、法人或者其他组织需要更换相关证照", .condition, "相关部门", .duty, "免收费用"⟩
theorem rule_9d4a7a2729ee_13 (e : Evidence) :
    (review check_9d4a7a2729ee_13 e = .missing ∨ review check_9d4a7a2729ee_13 e = .prohibited) ↔
    conflict check_9d4a7a2729ee_13 e := conflict_iff check_9d4a7a2729ee_13 e
example : tests check_9d4a7a2729ee_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第四十二条（节选）　常务委员会分组会议或者联组会议审议法规案时，提案人应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_13842227fe27_42 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_13842227fe27_42 (e : Evidence) :
    (review check_13842227fe27_42 e = .missing ∨ review check_13842227fe27_42 e = .prohibited) ↔
    conflict check_13842227fe27_42 e := conflict_iff check_13842227fe27_42 e
example : tests check_13842227fe27_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第二十五条（节选）　城市公共汽车客运车辆在运营途中发生故障不能继续运营时，驾驶员、乘务员应当向乘客说明原因，安排改乘同线路后序车辆或者采取其他有效措施疏运乘客，并及时报告运营企业。
事项发生阶段核对
-/
def check_dcffcea8d02f_25 : Rule :=
  ⟨"城市公共汽车客运车辆在运营途中发生故障不能继续运营", .during, "驾驶员、乘务员", .duty, "向乘客说明原因，安排改乘同线路后序车辆或者采取其他有效措施疏运乘客，并及时报告运营企业"⟩
theorem rule_dcffcea8d02f_25 (e : Evidence) :
    (review check_dcffcea8d02f_25 e = .missing ∨ review check_dcffcea8d02f_25 e = .prohibited) ↔
    conflict check_dcffcea8d02f_25 e := conflict_iff check_dcffcea8d02f_25 e
example : tests check_dcffcea8d02f_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第十条（节选）　城市道路、桥梁、下穿隧道等市政工程设施新建、改建、扩建时，沿线的市政管线、道路照明、标志标牌、园林绿化、交通安全等其他公共设施应当科学统一规划、同步设计、同步建设、同步验收。
事项发生阶段核对
-/
def check_9d62371b0773_10 : Rule :=
  ⟨"城市道路、桥梁、下穿隧道等市政工程设施新建、改建、扩建", .during, "沿线的市政管线、道路照明、标志标牌、园林绿化、交通安全等其他公共设施", .duty, "科学统一规划、同步设计、同步建设、同步验收"⟩
theorem rule_9d62371b0773_10 (e : Evidence) :
    (review check_9d62371b0773_10 e = .missing ∨ review check_9d62371b0773_10 e = .prohibited) ↔
    conflict check_9d62371b0773_10 e := conflict_iff check_9d62371b0773_10 e
example : tests check_9d62371b0773_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第三十九条（节选）　建筑垃圾运输车辆进入消纳场地后，消纳场地经营者应当核实凭证记载事项，并将第一联交回建设单位或者施工单位，将第二联于每月月底前报区（市）县城市管理行政主管部门备案。
事项发生阶段核对
-/
def check_56daf865b7ca_39 : Rule :=
  ⟨"建筑垃圾运输车辆进入消纳场地", .after, "消纳场地经营者", .duty, "核实凭证记载事项，并将第一联交回建设单位或者施工单位，将第二联于每月月底前报区（市）县城市管理行政主管部门备案"⟩
theorem rule_56daf865b7ca_39 (e : Evidence) :
    (review check_56daf865b7ca_39 e = .missing ∨ review check_56daf865b7ca_39 e = .prohibited) ↔
    conflict check_56daf865b7ca_39 e := conflict_iff check_56daf865b7ca_39 e
example : tests check_56daf865b7ca_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第三十一条（节选）　需要变更招牌的设置位置、规格、形式的，应当按本条例第二十八条第二款、第二十九条和第三十条的规定办理变更手续。
条件与规范方向核对
-/
def check_1d3a7abe210d_31 : Rule :=
  ⟨"需要变更招牌的设置位置、规格、形式", .condition, "", .duty, "按本条例第二十八条第二款、第二十九条和第三十条的规定办理变更手续"⟩
theorem rule_1d3a7abe210d_31 (e : Evidence) :
    (review check_1d3a7abe210d_31 e = .missing ∨ review check_1d3a7abe210d_31 e = .prohibited) ↔
    conflict check_1d3a7abe210d_31 e := conflict_iff check_1d3a7abe210d_31 e
example : tests check_1d3a7abe210d_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
