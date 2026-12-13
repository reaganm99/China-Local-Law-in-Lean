import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第四十八条（节选）　市专利管理部门根据本条例第十一条采取措施制止侵权行为，侵权人拒不履行行政处理决定的，市专利管理部门可以对涉及的产品以及设备、模具等生产工具予以没收。
条件与规范方向核对
-/
def check_a8bf81800eda_48 : Rule :=
  ⟨"市专利管理部门根据本条例第十一条采取措施制止侵权行为，侵权人拒不履行行政处理决定", .condition, "市专利管理部门", .option, "对涉及的产品以及设备、模具等生产工具予以没收"⟩
theorem rule_a8bf81800eda_48 (e : Evidence) :
    (review check_a8bf81800eda_48 e = .missing ∨ review check_a8bf81800eda_48 e = .prohibited) ↔
    conflict check_a8bf81800eda_48 e := conflict_iff check_a8bf81800eda_48 e
example : tests check_a8bf81800eda_48 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第十二条（节选）　市人大常委会讨论、决定有关重大事项时，应当由提案人、提请机关的主要负责人或者由其委托的相关负责人向市人大常委会会议作说明或者报告，并听取意见，回答询问。
事项发生阶段核对
-/
def check_e3ac9ceea7c0_12 : Rule :=
  ⟨"市人大常委会讨论、决定有关重大事项", .during, "", .duty, "由提案人、提请机关的主要负责人或者由其委托的相关负责人向市人大常委会会议作说明或者报告，并听取意见，回答询问"⟩
theorem rule_e3ac9ceea7c0_12 (e : Evidence) :
    (review check_e3ac9ceea7c0_12 e = .missing ∨ review check_e3ac9ceea7c0_12 e = .prohibited) ↔
    conflict check_e3ac9ceea7c0_12 e := conflict_iff check_e3ac9ceea7c0_12 e
example : tests check_e3ac9ceea7c0_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第六十一条（节选）　市人民代表大会代表在市人民代表大会全体会议上发言的，每人可以发言两次，第一次不超过十五分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_0c0e9e376f6f_61 : Rule :=
  ⟨"市人民代表大会代表在市人民代表大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十五分钟，第二次不超过五分钟"⟩
theorem rule_0c0e9e376f6f_61 (e : Evidence) :
    (review check_0c0e9e376f6f_61 e = .missing ∨ review check_0c0e9e376f6f_61 e = .prohibited) ↔
    conflict check_0c0e9e376f6f_61 e := conflict_iff check_0c0e9e376f6f_61 e
example : tests check_0c0e9e376f6f_61 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第六十二条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_0c0e9e376f6f_62 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过五分钟"⟩
theorem rule_0c0e9e376f6f_62 (e : Evidence) :
    (review check_0c0e9e376f6f_62 e = .missing ∨ review check_0c0e9e376f6f_62 e = .prohibited) ↔
    conflict check_0c0e9e376f6f_62 e := conflict_iff check_0c0e9e376f6f_62 e
example : tests check_0c0e9e376f6f_62 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第四十四条（节选）　违反本条例第三十九条第二款规定，农业机械所有人将农业机械提供给未依法取得相应操作证件的人员操作或者将明知存在安全事故隐患的农业机械出租、出借给他人使用，导致发生农业机械安全事故的，应当依法承担相应法律责任。
条件与规范方向核对
-/
def check_7a1870422274_44 : Rule :=
  ⟨"违反本条例第三十九条第二款规定，农业机械所有人将农业机械提供给未依法取得相应操作证件的人员操作或者将明知存在安全事故隐患的农业机械出租、出借给他人使用，导致发生农业机械安全事故", .condition, "", .duty, "依法承担相应法律责任"⟩
theorem rule_7a1870422274_44 (e : Evidence) :
    (review check_7a1870422274_44 e = .missing ∨ review check_7a1870422274_44 e = .prohibited) ↔
    conflict check_7a1870422274_44 e := conflict_iff check_7a1870422274_44 e
example : tests check_7a1870422274_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三十二条（节选）　违反本条例规定，侵犯乡联社、村合作社合法权益，造成集体资产损害的，应当依法赔偿或者承担其它民事责任。
条件与规范方向核对
-/
def check_e89f1cef2b5d_32 : Rule :=
  ⟨"违反本条例规定，侵犯乡联社、村合作社合法权益，造成集体资产损害", .condition, "", .duty, "依法赔偿或者承担其它民事责任"⟩
theorem rule_e89f1cef2b5d_32 (e : Evidence) :
    (review check_e89f1cef2b5d_32 e = .missing ∨ review check_e89f1cef2b5d_32 e = .prohibited) ↔
    conflict check_e89f1cef2b5d_32 e := conflict_iff check_e89f1cef2b5d_32 e
example : tests check_e89f1cef2b5d_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第五十二条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，搁置审议已满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；
条件与规范方向核对
-/
def check_8d2ac0144783_52 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，搁置审议已满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议", .condition, "主任会议", .option, "决定终止审议，并向常务委员会报告"⟩
theorem rule_8d2ac0144783_52 (e : Evidence) :
    (review check_8d2ac0144783_52 e = .missing ∨ review check_8d2ac0144783_52 e = .prohibited) ↔
    conflict check_8d2ac0144783_52 e := conflict_iff check_8d2ac0144783_52 e
example : tests check_8d2ac0144783_52 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第二十六条（节选）　经营者违反本条例规定，损害消费者权益的，消费者有权要求经营者依法承担民事责任。
条件与规范方向核对
-/
def check_490acade2619_26 : Rule :=
  ⟨"经营者违反本条例规定，损害消费者权益", .condition, "消费者", .right, "要求经营者依法承担民事责任"⟩
theorem rule_490acade2619_26 (e : Evidence) :
    (review check_490acade2619_26 e = .missing ∨ review check_490acade2619_26 e = .prohibited) ↔
    conflict check_490acade2619_26 e := conflict_iff check_490acade2619_26 e
example : tests check_490acade2619_26 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第二十一条（节选）　违反本条例第十五条第一款规定，未采取避让保护措施的，避让保护措施未经批准或者不按批准的避让保护措施施工的，城市管理综合执法部门有权责令停止施工。
条件与规范方向核对
-/
def check_f821c3e47422_21 : Rule :=
  ⟨"违反本条例第十五条第一款规定，未采取避让保护措施的，避让保护措施未经批准或者不按批准的避让保护措施施工", .condition, "城市管理综合执法部门", .right, "责令停止施工"⟩
theorem rule_f821c3e47422_21 (e : Evidence) :
    (review check_f821c3e47422_21 e = .missing ∨ review check_f821c3e47422_21 e = .prohibited) ↔
    conflict check_f821c3e47422_21 e := conflict_iff check_f821c3e47422_21 e
example : tests check_f821c3e47422_21 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第十一条（节选）　企业、事业单位、社会组织开业或者成立六个月尚未组建工会，职工有建会意愿的，上级工会应当派员帮助和指导职工组建工会。
条件与规范方向核对
-/
def check_b6dee3f2f244_11 : Rule :=
  ⟨"企业、事业单位、社会组织开业或者成立六个月尚未组建工会，职工有建会意愿", .condition, "上级工会", .duty, "派员帮助和指导职工组建工会"⟩
theorem rule_b6dee3f2f244_11 (e : Evidence) :
    (review check_b6dee3f2f244_11 e = .missing ∨ review check_b6dee3f2f244_11 e = .prohibited) ↔
    conflict check_b6dee3f2f244_11 e := conflict_iff check_b6dee3f2f244_11 e
example : tests check_b6dee3f2f244_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第十九条（节选）　年老的归侨探亲时，其享受的探亲待遇可以适当照顾。
事项发生阶段核对
-/
def check_5a30ec14cc75_19 : Rule :=
  ⟨"年老的归侨探亲", .during, "其享受的探亲待遇", .option, "适当照顾"⟩
theorem rule_5a30ec14cc75_19 (e : Evidence) :
    (review check_5a30ec14cc75_19 e = .missing ∨ review check_5a30ec14cc75_19 e = .prohibited) ↔
    conflict check_5a30ec14cc75_19 e := conflict_iff check_5a30ec14cc75_19 e
example : tests check_5a30ec14cc75_19 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第十一条（节选）　两个以上文物保护单位的保护范围、建设控制地带相互重合的，规划和自然资源部门审批该区域内的建设工程项目时，应当按照其中较为严格的建设控制标准执行。
事项发生阶段核对
-/
def check_d7fd767c9e16_11 : Rule :=
  ⟨"两个以上文物保护单位的保护范围、建设控制地带相互重合的，规划和自然资源部门审批该区域内的建设工程项目", .during, "", .duty, "按照其中较为严格的建设控制标准执行"⟩
theorem rule_d7fd767c9e16_11 (e : Evidence) :
    (review check_d7fd767c9e16_11 e = .missing ∨ review check_d7fd767c9e16_11 e = .prohibited) ↔
    conflict check_d7fd767c9e16_11 e := conflict_iff check_d7fd767c9e16_11 e
example : tests check_d7fd767c9e16_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十一条（节选）　国家尚未制定预警级别划分标准的，市人民政府可以先行制定，报国务院或者国务院确定的部门备案。
条件与规范方向核对
-/
def check_c747a087ce4a_41 : Rule :=
  ⟨"国家尚未制定预警级别划分标准", .condition, "市人民政府", .option, "先行制定，报国务院或者国务院确定的部门备案"⟩
theorem rule_c747a087ce4a_41 (e : Evidence) :
    (review check_c747a087ce4a_41 e = .missing ∨ review check_c747a087ce4a_41 e = .prohibited) ↔
    conflict check_c747a087ce4a_41 e := conflict_iff check_c747a087ce4a_41 e
example : tests check_c747a087ce4a_41 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第三十三条（节选）　当河道水情接近设计洪水位、历史最高洪水位，水库水位接近设计洪水位以及防洪工程设施发生重大险情时，市或者区防汛指挥机构可以宣布进入紧急防汛期。
事项发生阶段核对
-/
def check_48a8b1488034_33 : Rule :=
  ⟨"当河道水情接近设计洪水位、历史最高洪水位，水库水位接近设计洪水位以及防洪工程设施发生重大险情", .during, "市或者区防汛指挥机构", .option, "宣布进入紧急防汛期"⟩
theorem rule_48a8b1488034_33 (e : Evidence) :
    (review check_48a8b1488034_33 e = .missing ∨ review check_48a8b1488034_33 e = .prohibited) ↔
    conflict check_48a8b1488034_33 e := conflict_iff check_48a8b1488034_33 e
example : tests check_48a8b1488034_33 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第二十二条（节选）　在河湖管理范围、保护范围内，经批准的建设项目占用水利设施和水域，或者对原有河湖工程设施和水域有不利影响的，建设主体应当采取相应的补救措施，依法承担经济补偿责任。
条件与规范方向核对
-/
def check_67ba9cb96090_22 : Rule :=
  ⟨"在河湖管理范围、保护范围内，经批准的建设项目占用水利设施和水域，或者对原有河湖工程设施和水域有不利影响", .condition, "建设主体", .duty, "采取相应的补救措施，依法承担经济补偿责任"⟩
theorem rule_67ba9cb96090_22 (e : Evidence) :
    (review check_67ba9cb96090_22 e = .missing ∨ review check_67ba9cb96090_22 e = .prohibited) ↔
    conflict check_67ba9cb96090_22 e := conflict_iff check_67ba9cb96090_22 e
example : tests check_67ba9cb96090_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第四十八条（节选）　违反本条例第二十九条第二款规定，建设单位未按时汇交测绘成果副本，致使其他施工单位因无法查阅有关测绘成果资料造成施工破坏地下管线、设施等隐蔽工程的，建设单位应当依法承担相应责任。
条件与规范方向核对
-/
def check_c48ba73bd3a9_48 : Rule :=
  ⟨"违反本条例第二十九条第二款规定，建设单位未按时汇交测绘成果副本，致使其他施工单位因无法查阅有关测绘成果资料造成施工破坏地下管线、设施等隐蔽工程", .condition, "建设单位", .duty, "依法承担相应责任"⟩
theorem rule_c48ba73bd3a9_48 (e : Evidence) :
    (review check_c48ba73bd3a9_48 e = .missing ∨ review check_c48ba73bd3a9_48 e = .prohibited) ↔
    conflict check_c48ba73bd3a9_48 e := conflict_iff check_c48ba73bd3a9_48 e
example : tests check_c48ba73bd3a9_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第二十三条（节选）　违反本条例规定，造成饮用水污染，给他人造成损害的，应当依法承担民事责任。
条件与规范方向核对
-/
def check_9760137ced04_23 : Rule :=
  ⟨"违反本条例规定，造成饮用水污染，给他人造成损害", .condition, "", .duty, "依法承担民事责任"⟩
theorem rule_9760137ced04_23 (e : Evidence) :
    (review check_9760137ced04_23 e = .missing ∨ review check_9760137ced04_23 e = .prohibited) ↔
    conflict check_9760137ced04_23 e := conflict_iff check_9760137ced04_23 e
example : tests check_9760137ced04_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三十七条（节选）　单位或者个人通过认养公共绿地履行植树义务的，可以在区绿化委员会指导下与公共绿地管护单位签订协议，按照要求对公共绿地实施养护，并根据协议对公共绿地享有一定期限的冠名权。
条件与规范方向核对
-/
def check_0073d439641f_37 : Rule :=
  ⟨"单位或者个人通过认养公共绿地履行植树义务", .condition, "", .option, "在区绿化委员会指导下与公共绿地管护单位签订协议，按照要求对公共绿地实施养护，并根据协议对公共绿地享有一定期限的冠名权"⟩
theorem rule_0073d439641f_37 (e : Evidence) :
    (review check_0073d439641f_37 e = .missing ∨ review check_0073d439641f_37 e = .prohibited) ↔
    conflict check_0073d439641f_37 e := conflict_iff check_0073d439641f_37 e
example : tests check_0073d439641f_37 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十五条（节选）　在其他行政区域已经或者正在开展道路测试、示范应用，申请在本市开展类似创新应用活动的，市经济和信息化部门可以结合异地道路测试、示范应用条件和结果简化确认程序。
条件与规范方向核对
-/
def check_ef82b6b0f7fb_25 : Rule :=
  ⟨"在其他行政区域已经或者正在开展道路测试、示范应用，申请在本市开展类似创新应用活动", .condition, "市经济和信息化部门", .option, "结合异地道路测试、示范应用条件和结果简化确认程序"⟩
theorem rule_ef82b6b0f7fb_25 (e : Evidence) :
    (review check_ef82b6b0f7fb_25 e = .missing ∨ review check_ef82b6b0f7fb_25 e = .prohibited) ↔
    conflict check_ef82b6b0f7fb_25 e := conflict_iff check_ef82b6b0f7fb_25 e
example : tests check_ef82b6b0f7fb_25 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第三十五条（节选）　集体协商过程中的临时提议，取得对方同意后，可以列入协商程序。
事项发生阶段核对
-/
def check_6c4a53bd9021_35 : Rule :=
  ⟨"集体协商过程中的临时提议，取得对方同意", .after, "", .option, "列入协商程序"⟩
theorem rule_6c4a53bd9021_35 (e : Evidence) :
    (review check_6c4a53bd9021_35 e = .missing ∨ review check_6c4a53bd9021_35 e = .prohibited) ↔
    conflict check_6c4a53bd9021_35 e := conflict_iff check_6c4a53bd9021_35 e
example : tests check_6c4a53bd9021_35 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

end LocalLaw.Supplement
