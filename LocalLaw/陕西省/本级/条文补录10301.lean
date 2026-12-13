import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第十七条（节选）　乡镇人民代表大会主席、乡长、镇长的候选人数可以多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。
选项和选项分句分别核对
-/
def check_3a51a5bc3d4f_17 : Rule :=
  ⟨⟨"乡镇人民代表大会主席、乡长、镇长的候选人数", .option, "多一人，进行差额选举"⟩, ⟨"如果提名的候选人只有一人，也", .option, "等额选举"⟩⟩
theorem rule_3a51a5bc3d4f_17 (a b : Evidence) :
    verified check_3a51a5bc3d4f_17.first a (review check_3a51a5bc3d4f_17 a b).1 ∧
    verified check_3a51a5bc3d4f_17.second b (review check_3a51a5bc3d4f_17 a b).2 :=
  verified_pair check_3a51a5bc3d4f_17 a b
example : tests check_3a51a5bc3d4f_17 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十五条（节选）　质询案应当以书面形式提出，必须写明质询的对象、质询的问题和内容。
义务和义务分句分别核对
-/
def check_39dd36ea59f5_45 : Rule :=
  ⟨⟨"质询案", .duty, "以书面形式提出"⟩, ⟨"", .duty, "写明质询的对象、质询的问题和内容"⟩⟩
theorem rule_39dd36ea59f5_45 (a b : Evidence) :
    verified check_39dd36ea59f5_45.first a (review check_39dd36ea59f5_45 a b).1 ∧
    verified check_39dd36ea59f5_45.second b (review check_39dd36ea59f5_45 a b).2 :=
  verified_pair check_39dd36ea59f5_45 a b
example : tests check_39dd36ea59f5_45 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第十二条（节选）　县级以上人民政府向本级人民代表大会常务委员会报告国有资产管理情况，应当由政府负责人报告，也可以委托有关部门主要负责人报告。
义务和选项分句分别核对
-/
def check_b507347d699a_12 : Rule :=
  ⟨⟨"县级以上人民政府向本级人民代表大会常务委员会报告国有资产管理情况，", .duty, "由政府负责人报告"⟩, ⟨"也", .option, "委托有关部门主要负责人报告"⟩⟩
theorem rule_b507347d699a_12 (a b : Evidence) :
    verified check_b507347d699a_12.first a (review check_b507347d699a_12 a b).1 ∧
    verified check_b507347d699a_12.second b (review check_b507347d699a_12 a b).2 :=
  verified_pair check_b507347d699a_12 a b
example : tests check_b507347d699a_12 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第十条（节选）　市政公用设施建设、维护资金应当专款专用，任何单位和个人不得挪作他用。
义务和禁令分句分别核对
-/
def check_791e915abcf8_10 : Rule :=
  ⟨⟨"市政公用设施建设、维护资金", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "挪作他用"⟩⟩
theorem rule_791e915abcf8_10 (a b : Evidence) :
    verified check_791e915abcf8_10.first a (review check_791e915abcf8_10 a b).1 ∧
    verified check_791e915abcf8_10.second b (review check_791e915abcf8_10 a b).2 :=
  verified_pair check_791e915abcf8_10 a b
example : tests check_791e915abcf8_10 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第三十四条（节选）　供水、供热、燃气的用户应当爱护设施，正确使用，发现故障或漏气、漏水现象，应当及时通知设施管理机构。
义务和义务分句分别核对
-/
def check_791e915abcf8_34 : Rule :=
  ⟨⟨"供水、供热、燃气的用户", .duty, "爱护设施，正确使用，发现故障或漏气、漏水现象"⟩, ⟨"", .duty, "及时通知设施管理机构"⟩⟩
theorem rule_791e915abcf8_34 (a b : Evidence) :
    verified check_791e915abcf8_34.first a (review check_791e915abcf8_34 a b).1 ∧
    verified check_791e915abcf8_34.second b (review check_791e915abcf8_34 a b).2 :=
  verified_pair check_791e915abcf8_34 a b
example : tests check_791e915abcf8_34 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第四十二条（节选）　县级以上人民政府应当加强对城市管理综合执法工作的监督，上级城市管理综合执法主管部门应当加强对下级城市管理综合执法主管部门的监督。
义务和义务分句分别核对
-/
def check_472d861e4bd9_42 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "加强对城市管理综合执法工作的监督"⟩, ⟨"上级城市管理综合执法主管部门", .duty, "加强对下级城市管理综合执法主管部门的监督"⟩⟩
theorem rule_472d861e4bd9_42 (a b : Evidence) :
    verified check_472d861e4bd9_42.first a (review check_472d861e4bd9_42 a b).1 ∧
    verified check_472d861e4bd9_42.second b (review check_472d861e4bd9_42 a b).2 :=
  verified_pair check_472d861e4bd9_42 a b
example : tests check_472d861e4bd9_42 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第十六条（节选）　农民专业合作社成员不得以对该社或者其他成员的债权，充抵出资；不得以缴纳的出资，抵销对该社或者其他成员的债务。
禁令和禁令分句分别核对
-/
def check_b9076149f48b_16 : Rule :=
  ⟨⟨"农民专业合作社成员", .ban, "以对该社或者其他成员的债权，充抵出资"⟩, ⟨"", .ban, "以缴纳的出资，抵销对该社或者其他成员的债务"⟩⟩
theorem rule_b9076149f48b_16 (a b : Evidence) :
    verified check_b9076149f48b_16.first a (review check_b9076149f48b_16 a b).1 ∧
    verified check_b9076149f48b_16.second b (review check_b9076149f48b_16 a b).2 :=
  verified_pair check_b9076149f48b_16 a b
example : tests check_b9076149f48b_16 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第二十七条（节选）　对符合法律援助条件的受害人，法律援助机构应当提供法律援助，司法鉴定机构应当按照有关规定减收或者免收司法鉴定费用。
义务和义务分句分别核对
-/
def check_9820746e7b81_27 : Rule :=
  ⟨⟨"对符合法律援助条件的受害人，法律援助机构", .duty, "提供法律援助"⟩, ⟨"司法鉴定机构", .duty, "按照有关规定减收或者免收司法鉴定费用"⟩⟩
theorem rule_9820746e7b81_27 (a b : Evidence) :
    verified check_9820746e7b81_27.first a (review check_9820746e7b81_27 a b).1 ∧
    verified check_9820746e7b81_27.second b (review check_9820746e7b81_27 a b).2 :=
  verified_pair check_9820746e7b81_27 a b
example : tests check_9820746e7b81_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第六十三条（节选）　常务委员会认为必要时，可以对人民政府、监察委员会、人民法院、人民检察院对审议意见研究处理情况、执法检查报告研究处理情况或者执行决议情况组织开展跟踪监督，并可以根据需要开展满意度测评。
选项和选项分句分别核对
-/
def check_221747cf4789_63 : Rule :=
  ⟨⟨"常务委员会认为必要时，", .option, "对人民政府、监察委员会、人民法院、人民检察院对审议意见研究处理情况、执法检查报告研究处理情况或者执行决议情况组织开展跟踪监督"⟩, ⟨"并", .option, "根据需要开展满意度测评"⟩⟩
theorem rule_221747cf4789_63 (a b : Evidence) :
    verified check_221747cf4789_63.first a (review check_221747cf4789_63 a b).1 ∧
    verified check_221747cf4789_63.second b (review check_221747cf4789_63 a b).2 :=
  verified_pair check_221747cf4789_63 a b
example : tests check_221747cf4789_63 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四条（节选）　任何组织和个人不得以户籍、就业期限、就业形式或者其他理由，也不得以解除劳动合同、降低工资、不缴纳社会保险费或者其他手段，阻挠、限制劳动者依法参加和组织工会。
禁令和禁令分句分别核对
-/
def check_1e5dcf0eaa52_4 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "以户籍、就业期限、就业形式或者其他理由"⟩, ⟨"也", .ban, "以解除劳动合同、降低工资、不缴纳社会保险费或者其他手段，阻挠、限制劳动者依法参加和组织工会"⟩⟩
theorem rule_1e5dcf0eaa52_4 (a b : Evidence) :
    verified check_1e5dcf0eaa52_4.first a (review check_1e5dcf0eaa52_4 a b).1 ∧
    verified check_1e5dcf0eaa52_4.second b (review check_1e5dcf0eaa52_4 a b).2 :=
  verified_pair check_1e5dcf0eaa52_4 a b
example : tests check_1e5dcf0eaa52_4 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四十九条（节选）　（七）接送幼儿、中小学生的机动车应当在幼儿园、学校门口靠道路右侧单排临时停车，不得影响道路通行。
义务和禁令分句分别核对
-/
def check_d4eb0b0ee6bd_49 : Rule :=
  ⟨⟨"（七）接送幼儿、中小学生的机动车", .duty, "在幼儿园、学校门口靠道路右侧单排临时停车"⟩, ⟨"", .ban, "影响道路通行"⟩⟩
theorem rule_d4eb0b0ee6bd_49 (a b : Evidence) :
    verified check_d4eb0b0ee6bd_49.first a (review check_d4eb0b0ee6bd_49 a b).1 ∧
    verified check_d4eb0b0ee6bd_49.second b (review check_d4eb0b0ee6bd_49 a b).2 :=
  verified_pair check_d4eb0b0ee6bd_49 a b
example : tests check_d4eb0b0ee6bd_49 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第十五条（节选）　交通运输主管部门应当根据水位变化、气象条件等情况及时发布航道通行信息，并且可以根据实际情况要求过往船舶减载或者停航。
义务和选项分句分别核对
-/
def check_6a6d80b280cc_15 : Rule :=
  ⟨⟨"交通运输主管部门", .duty, "根据水位变化、气象条件等情况及时发布航道通行信息"⟩, ⟨"并且", .option, "根据实际情况要求过往船舶减载或者停航"⟩⟩
theorem rule_6a6d80b280cc_15 (a b : Evidence) :
    verified check_6a6d80b280cc_15.first a (review check_6a6d80b280cc_15 a b).1 ∧
    verified check_6a6d80b280cc_15.second b (review check_6a6d80b280cc_15 a b).2 :=
  verified_pair check_6a6d80b280cc_15 a b
example : tests check_6a6d80b280cc_15 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第二十五条（节选）　船舶和浮动设施到报废期限的，应当予以报废，其所有人应当办理营运注销手续。
义务和义务分句分别核对
-/
def check_6a6d80b280cc_25 : Rule :=
  ⟨⟨"船舶和浮动设施到报废期限的，", .duty, "予以报废"⟩, ⟨"其所有人", .duty, "办理营运注销手续"⟩⟩
theorem rule_6a6d80b280cc_25 (a b : Evidence) :
    verified check_6a6d80b280cc_25.first a (review check_6a6d80b280cc_25 a b).1 ∧
    verified check_6a6d80b280cc_25.second b (review check_6a6d80b280cc_25 a b).2 :=
  verified_pair check_6a6d80b280cc_25 a b
example : tests check_6a6d80b280cc_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第四十四条（节选）　从事摄影、摄像、冲印、光盘刻录的经营者，按照与消费者的约定提供服务后，应当将相关胶卷、底片、磁带、存储设备及其存储的数据资料交付消费者，并不得另行收取费用。
义务和禁令分句分别核对
-/
def check_79513a30ca8f_44 : Rule :=
  ⟨⟨"从事摄影、摄像、冲印、光盘刻录的经营者，按照与消费者的约定提供服务后，", .duty, "将相关胶卷、底片、磁带、存储设备及其存储的数据资料交付消费者"⟩, ⟨"并", .ban, "另行收取费用"⟩⟩
theorem rule_79513a30ca8f_44 (a b : Evidence) :
    verified check_79513a30ca8f_44.first a (review check_79513a30ca8f_44 a b).1 ∧
    verified check_79513a30ca8f_44.second b (review check_79513a30ca8f_44 a b).2 :=
  verified_pair check_79513a30ca8f_44 a b
example : tests check_79513a30ca8f_44 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第五十九条（节选）　消费者权益保护委员会可以就有关消费者合法权益保护的问题，向有关单位查询，被查询单位应当及时予以答复。
选项和义务分句分别核对
-/
def check_79513a30ca8f_59 : Rule :=
  ⟨⟨"消费者权益保护委员会", .option, "就有关消费者合法权益保护的问题，向有关单位查询"⟩, ⟨"被查询单位", .duty, "及时予以答复"⟩⟩
theorem rule_79513a30ca8f_59 (a b : Evidence) :
    verified check_79513a30ca8f_59.first a (review check_79513a30ca8f_59 a b).1 ∧
    verified check_79513a30ca8f_59.second b (review check_79513a30ca8f_59 a b).2 :=
  verified_pair check_79513a30ca8f_59 a b
example : tests check_79513a30ca8f_59 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十一条（节选）　建设工程抗震设防要求管理应当纳入基本建设管理程序，有关主管部门应当把抗震设防要求作为建设工程项目选址、可行性论证或者申请报告、设计的依据和必备内容。
义务和义务分句分别核对
-/
def check_0e4ea36d8450_41 : Rule :=
  ⟨⟨"建设工程抗震设防要求管理", .duty, "纳入基本建设管理程序"⟩, ⟨"有关主管部门", .duty, "把抗震设防要求作为建设工程项目选址、可行性论证或者申请报告、设计的依据和必备内容"⟩⟩
theorem rule_0e4ea36d8450_41 (a b : Evidence) :
    verified check_0e4ea36d8450_41.first a (review check_0e4ea36d8450_41 a b).1 ∧
    verified check_0e4ea36d8450_41.second b (review check_0e4ea36d8450_41 a b).2 :=
  verified_pair check_0e4ea36d8450_41 a b
example : tests check_0e4ea36d8450_41 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第五十条（节选）　县级以上人民代表大会常务委员会对审计查出突出问题整改工作应当跟踪督办，可以对审计查出突出问题的责任部门开展专题询问、特定问题调查、质询等监督工作。
义务和选项分句分别核对
-/
def check_6fa6cdae210a_50 : Rule :=
  ⟨⟨"县级以上人民代表大会常务委员会对审计查出突出问题整改工作", .duty, "跟踪督办"⟩, ⟨"", .option, "对审计查出突出问题的责任部门开展专题询问、特定问题调查、质询等监督工作"⟩⟩
theorem rule_6fa6cdae210a_50 (a b : Evidence) :
    verified check_6fa6cdae210a_50.first a (review check_6fa6cdae210a_50 a b).1 ∧
    verified check_6fa6cdae210a_50.second b (review check_6fa6cdae210a_50 a b).2 :=
  verified_pair check_6fa6cdae210a_50 a b
example : tests check_6fa6cdae210a_50 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
