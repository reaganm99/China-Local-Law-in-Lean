import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第八条（节选）　专项资金、专项经费应当专款专用，并接受审计和财政部门监督。
并列行为核对
-/
def check_8db0bf5a8a17_8 : Rule := ⟨"专项资金、专项经费", "专款专用", .none, "接受审计和财政部门监督"⟩
theorem rule_8db0bf5a8a17_8 (e : Evidence) :
    review check_8db0bf5a8a17_8 e = .met ↔ fulfilled check_8db0bf5a8a17_8 e :=
  met_iff check_8db0bf5a8a17_8 e
example : tests check_8db0bf5a8a17_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第九条（节选）　县级以上人民政府及其有关部门在制定涉及中小企业生产经营活动的规章、行政规范性文件过程中，应当进行公平竞争审查并充分听取中小企业及其行业组织的意见，
并列行为核对
-/
def check_4c7f832d92d2_9 : Rule := ⟨"县级以上人民政府及其有关部门在制定涉及中小企业生产经营活动的规章、行政规范性文件过程中，", "进行公平竞争审查", .none, "充分听取中小企业及其行业组织的意见"⟩
theorem rule_4c7f832d92d2_9 (e : Evidence) :
    review check_4c7f832d92d2_9 e = .met ↔ fulfilled check_4c7f832d92d2_9 e :=
  met_iff check_4c7f832d92d2_9 e
example : tests check_4c7f832d92d2_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第十七条（节选）　产品质量检验机构及其工作人员，应当依据法定程序进行检验，并对其出具的检验报告负责，
并列行为核对
-/
def check_a038fca6cae9_17 : Rule := ⟨"产品质量检验机构及其工作人员，", "依据法定程序进行检验", .none, "对其出具的检验报告负责"⟩
theorem rule_a038fca6cae9_17 (e : Evidence) :
    review check_a038fca6cae9_17 e = .met ↔ fulfilled check_a038fca6cae9_17 e :=
  met_iff check_a038fca6cae9_17 e
example : tests check_a038fca6cae9_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第十九条（节选）　提请省人民代表大会及其常务委员会审议的地方性法规案，应当同时附有地方性法规案说明，并提供条文注释和必要的参阅资料。
并列行为核对
-/
def check_97c3cc85b930_19 : Rule := ⟨"提请省人民代表大会及其常务委员会审议的地方性法规案，", "同时附有地方性法规案说明", .none, "提供条文注释和必要的参阅资料"⟩
theorem rule_97c3cc85b930_19 (e : Evidence) :
    review check_97c3cc85b930_19 e = .met ↔ fulfilled check_97c3cc85b930_19 e :=
  met_iff check_97c3cc85b930_19 e
example : tests check_97c3cc85b930_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第十七条（节选）　省人大常委会对通过任命的地方国家机关工作人员，应当颁发任命书，并组织宪法宣誓；
并列行为核对
-/
def check_07c036b9f43e_17 : Rule := ⟨"省人大常委会对通过任命的地方国家机关工作人员，", "颁发任命书", .none, "组织宪法宣誓"⟩
theorem rule_07c036b9f43e_17 (e : Evidence) :
    review check_07c036b9f43e_17 e = .met ↔ fulfilled check_07c036b9f43e_17 e :=
  met_iff check_07c036b9f43e_17 e
example : tests check_07c036b9f43e_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第六条（节选）　省人大常委会开展经济工作监督的情况，应当向省人民代表大会报告并向社会公布。
并列公开核对
-/
def check_45e8c844b237_6 : Rule := ⟨"省人大常委会开展经济工作监督的情况，", "向省人民代表大会报告", .audience "向社会", "公布"⟩
theorem rule_45e8c844b237_6 (e : Evidence) :
    review check_45e8c844b237_6 e = .met ↔ fulfilled check_45e8c844b237_6 e :=
  met_iff check_45e8c844b237_6 e
example : tests check_45e8c844b237_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第十一条（节选）　省人大财经委应当对年度计划草案进行初步审查，并向省人民代表大会提出审查报告。
并列行为核对
-/
def check_45e8c844b237_11 : Rule := ⟨"省人大财经委", "对年度计划草案进行初步审查", .none, "向省人民代表大会提出审查报告"⟩
theorem rule_45e8c844b237_11 (e : Evidence) :
    review check_45e8c844b237_11 e = .met ↔ fulfilled check_45e8c844b237_11 e :=
  met_iff check_45e8c844b237_11 e
example : tests check_45e8c844b237_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第二十二条（节选）　省人大常委会审议重大经济事项监督议案时提出的意见，省人民政府及其有关部门应当按照省人大常委会的要求办理并报告办理结果。
并列行为核对
-/
def check_45e8c844b237_22 : Rule := ⟨"省人大常委会审议重大经济事项监督议案时提出的意见，省人民政府及其有关部门", "按照省人大常委会的要求办理", .none, "报告办理结果"⟩
theorem rule_45e8c844b237_22 (e : Evidence) :
    review check_45e8c844b237_22 e = .met ↔ fulfilled check_45e8c844b237_22 e :=
  met_iff check_45e8c844b237_22 e
example : tests check_45e8c844b237_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第三条（节选）　省人大常委会举行会议时，应当根据会议议题，邀请有关的省人大代表列席会议，并在会前将会议议题及相关材料印发列席会议的代表。
并列行为核对
-/
def check_801d57c97d13_3 : Rule := ⟨"省人大常委会举行会议时，", "根据会议议题，邀请有关的省人大代表列席会议", .none, "在会前将会议议题及相关材料印发列席会议的代表"⟩
theorem rule_801d57c97d13_3 (e : Evidence) :
    review check_801d57c97d13_3 e = .met ↔ fulfilled check_801d57c97d13_3 e :=
  met_iff check_801d57c97d13_3 e
example : tests check_801d57c97d13_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十一条（节选）　提出地方性法规案应当提供法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_b8a7c30951b7_31 : Rule := ⟨"提出地方性法规案", "提供法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_b8a7c30951b7_31 (e : Evidence) :
    review check_b8a7c30951b7_31 e = .met ↔ fulfilled check_b8a7c30951b7_31 e :=
  met_iff check_b8a7c30951b7_31 e
example : tests check_b8a7c30951b7_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十二条（节选）　在每届省人民代表大会第一次会议上提出的工作报告，应当对上届工作进行总结，并对今后的工作提出建议。
并列行为核对
-/
def check_b8a7c30951b7_42 : Rule := ⟨"在每届省人民代表大会第一次会议上提出的工作报告，", "对上届工作进行总结", .none, "对今后的工作提出建议"⟩
theorem rule_b8a7c30951b7_42 (e : Evidence) :
    review check_b8a7c30951b7_42 e = .met ↔ fulfilled check_b8a7c30951b7_42 e :=
  met_iff check_b8a7c30951b7_42 e
example : tests check_b8a7c30951b7_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第二十四条（节选）　企业工会应当督促和协助企业依法建立劳动争议调解组织，并参与企业劳动争议调解。
并列行为核对
-/
def check_7f8c9d6542a0_24 : Rule := ⟨"企业工会", "督促和协助企业依法建立劳动争议调解组织", .none, "参与企业劳动争议调解"⟩
theorem rule_7f8c9d6542a0_24 (e : Evidence) :
    review check_7f8c9d6542a0_24 e = .met ↔ fulfilled check_7f8c9d6542a0_24 e :=
  met_iff check_7f8c9d6542a0_24 e
example : tests check_7f8c9d6542a0_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第三十二条（节选）　民族自治地方有关部门和单位，应当妥善安置退休后的科技人员，并支持他们开展多种形式的科技活动，
并列行为核对
-/
def check_7a5747c9611a_32 : Rule := ⟨"民族自治地方有关部门和单位，", "妥善安置退休后的科技人员", .none, "支持他们开展多种形式的科技活动"⟩
theorem rule_7a5747c9611a_32 (e : Evidence) :
    review check_7a5747c9611a_32 e = .met ↔ fulfilled check_7a5747c9611a_32 e :=
  met_iff check_7a5747c9611a_32 e
example : tests check_7a5747c9611a_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二十三条（节选）　其使用的单位和个人，应当到农业机械安全监理机构登记，领取牌证，并接受其定期检验。
并列行为核对
-/
def check_98bcad48424e_23 : Rule := ⟨"其使用的单位和个人，", "到农业机械安全监理机构登记，领取牌证", .none, "接受其定期检验"⟩
theorem rule_98bcad48424e_23 (e : Evidence) :
    review check_98bcad48424e_23 e = .met ↔ fulfilled check_98bcad48424e_23 e :=
  met_iff check_98bcad48424e_23 e
example : tests check_98bcad48424e_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二十四条（节选）　驾驶、操作牌证管理的农业动力机械的人员，必须经农业机械安全监理机构考核合格，领取驾驶、操作证，并接受其定期审验。
并列行为核对
-/
def check_98bcad48424e_24 : Rule := ⟨"驾驶、操作牌证管理的农业动力机械的人员，", "经农业机械安全监理机构考核合格，领取驾驶、操作证", .none, "接受其定期审验"⟩
theorem rule_98bcad48424e_24 (e : Evidence) :
    review check_98bcad48424e_24 e = .met ↔ fulfilled check_98bcad48424e_24 e :=
  met_iff check_98bcad48424e_24 e
example : tests check_98bcad48424e_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第十六条（节选）　编制历史文化名城、名镇、名村、名街保护规划和保护详细规划，应当召开听证会、专家论证会并向社会公开征求意见。
并列公开核对
-/
def check_de6d0d43c97f_16 : Rule := ⟨"编制历史文化名城、名镇、名村、名街保护规划和保护详细规划，", "召开听证会、专家论证会", .audience "向社会", "公开征求意见"⟩
theorem rule_de6d0d43c97f_16 (e : Evidence) :
    review check_de6d0d43c97f_16 e = .met ↔ fulfilled check_de6d0d43c97f_16 e :=
  met_iff check_de6d0d43c97f_16 e
example : tests check_de6d0d43c97f_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第三十四条（节选）　施工单位应当按照规划（建设）行政主管部门核发的建设工程规划许可证的要求进行施工，并保护文物古迹及其周围的林木、植被、水体、地貌，
并列行为核对
-/
def check_de6d0d43c97f_34 : Rule := ⟨"施工单位", "按照规划（建设）行政主管部门核发的建设工程规划许可证的要求进行施工", .none, "保护文物古迹及其周围的林木、植被、水体、地貌"⟩
theorem rule_de6d0d43c97f_34 (e : Evidence) :
    review check_de6d0d43c97f_34 e = .met ↔ fulfilled check_de6d0d43c97f_34 e :=
  met_iff check_de6d0d43c97f_34 e
example : tests check_de6d0d43c97f_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六条（节选）　代表候选人中妇女的比例应当占30%以上，并逐步提高妇女代表的比例。
并列行为核对
-/
def check_dbd3652ddcc7_6 : Rule := ⟨"代表候选人中妇女的比例", "占30%以上", .none, "逐步提高妇女代表的比例"⟩
theorem rule_dbd3652ddcc7_6 (e : Evidence) :
    review check_dbd3652ddcc7_6 e = .met ↔ fulfilled check_dbd3652ddcc7_6 e :=
  met_iff check_dbd3652ddcc7_6 e
example : tests check_dbd3652ddcc7_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第五十四条（节选）　受理罢免代表要求的机关应当将罢免代表的要求通知被提出罢免的代表，并将罢免代表的要求和被提出罢免的代表的申辩意见印发原选区选民。
并列行为核对
-/
def check_dbd3652ddcc7_54 : Rule := ⟨"受理罢免代表要求的机关", "将罢免代表的要求通知被提出罢免的代表", .none, "将罢免代表的要求和被提出罢免的代表的申辩意见印发原选区选民"⟩
theorem rule_dbd3652ddcc7_54 (e : Evidence) :
    review check_dbd3652ddcc7_54 e = .met ↔ fulfilled check_dbd3652ddcc7_54 e :=
  met_iff check_dbd3652ddcc7_54 e
example : tests check_dbd3652ddcc7_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二十八条（节选）　县级以上各级人民政府、人民法院、人民检察院、有关机关和组织，应当加强对代表建议、批评和意见办理工作的督促、检查，并纳入工作绩效考核。
并列行为核对
-/
def check_e934690c6559_28 : Rule := ⟨"县级以上各级人民政府、人民法院、人民检察院、有关机关和组织，", "加强对代表建议、批评和意见办理工作的督促、检查", .none, "纳入工作绩效考核"⟩
theorem rule_e934690c6559_28 (e : Evidence) :
    review check_e934690c6559_28 e = .met ↔ fulfilled check_e934690c6559_28 e :=
  met_iff check_e934690c6559_28 e
example : tests check_e934690c6559_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第十条（节选）　编制发展规划草案应当听取有关机关和单位的意见，并采取多种形式广泛征集社会公众的意见。
并列行为核对
-/
def check_d41f376829e3_10 : Rule := ⟨"编制发展规划草案", "听取有关机关和单位的意见", .none, "采取多种形式广泛征集社会公众的意见"⟩
theorem rule_d41f376829e3_10 (e : Evidence) :
    review check_d41f376829e3_10 e = .met ↔ fulfilled check_d41f376829e3_10 e :=
  met_iff check_d41f376829e3_10 e
example : tests check_d41f376829e3_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第二十八条（节选）　发展规划确定的约束性指标完成情况，应当作为县级以上人民政府绩效评价和综合考核的重要内容，并依法公开，
并列依据核对
-/
def check_d41f376829e3_28 : Rule := ⟨"发展规划确定的约束性指标完成情况，", "作为县级以上人民政府绩效评价和综合考核的重要内容", .legalBasis "依法", "公开"⟩
theorem rule_d41f376829e3_28 (e : Evidence) :
    review check_d41f376829e3_28 e = .met ↔ fulfilled check_d41f376829e3_28 e :=
  met_iff check_d41f376829e3_28 e
example : tests check_d41f376829e3_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第四十五条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
并列行为核对
-/
def check_82e591382a37_45 : Rule := ⟨"制定机关", "按照处理意见办理", .none, "反馈相关情况"⟩
theorem rule_82e591382a37_45 (e : Evidence) :
    review check_82e591382a37_45 e = .met ↔ fulfilled check_82e591382a37_45 e :=
  met_iff check_82e591382a37_45 e
example : tests check_82e591382a37_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第四十六条（节选）　规范性文件备案审查工作结束后，备案审查工作机构、相关专工委应当做好相关资料的整理工作，并移交人民代表大会常务委员会办公厅（室）存档。
并列行为核对
-/
def check_82e591382a37_46 : Rule := ⟨"规范性文件备案审查工作结束后，备案审查工作机构、相关专工委", "做好相关资料的整理工作", .none, "移交人民代表大会常务委员会办公厅（室）存档"⟩
theorem rule_82e591382a37_46 (e : Evidence) :
    review check_82e591382a37_46 e = .met ↔ fulfilled check_82e591382a37_46 e :=
  met_iff check_82e591382a37_46 e
example : tests check_82e591382a37_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第十三条（节选）　建设产生、贮存、利用、处置固体废物的项目，应当依法进行生态环境影响评价，并遵守国家有关建设项目环境保护管理的规定。
并列行为核对
-/
def check_88f520676101_13 : Rule := ⟨"建设产生、贮存、利用、处置固体废物的项目，", "依法进行生态环境影响评价", .none, "遵守国家有关建设项目环境保护管理的规定"⟩
theorem rule_88f520676101_13 (e : Evidence) :
    review check_88f520676101_13 e = .met ↔ fulfilled check_88f520676101_13 e :=
  met_iff check_88f520676101_13 e
example : tests check_88f520676101_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第八条（节选）　县（市、区）人民政府应当根据土壤污染防治规划制定本行政区域的土壤污染防治实施方案，并组织实施；
并列行为核对
-/
def check_ab2f3d2a2ddd_8 : Rule := ⟨"县（市、区）人民政府", "根据土壤污染防治规划制定本行政区域的土壤污染防治实施方案", .none, "组织实施"⟩
theorem rule_ab2f3d2a2ddd_8 (e : Evidence) :
    review check_ab2f3d2a2ddd_8 e = .met ↔ fulfilled check_ab2f3d2a2ddd_8 e :=
  met_iff check_ab2f3d2a2ddd_8 e
example : tests check_ab2f3d2a2ddd_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第七条（节选）　勘查地热水资源，应当到地质矿产行政主管部门申请取得勘查许可证，并报水行政主管部门备案。
并列行为核对
-/
def check_edc736bcaab6_7 : Rule := ⟨"勘查地热水资源，", "到地质矿产行政主管部门申请取得勘查许可证", .none, "报水行政主管部门备案"⟩
theorem rule_edc736bcaab6_7 (e : Evidence) :
    review check_edc736bcaab6_7 e = .met ↔ fulfilled check_edc736bcaab6_7 e :=
  met_iff check_edc736bcaab6_7 e
example : tests check_edc736bcaab6_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第十五条（节选）　开采固体矿产和油气资源，采矿权人应当按照国家有关规定，对矿山地质环境进行动态监测，并将监测资料定期报采矿许可证发证机关。
并列行为核对
-/
def check_e38c14fe24de_15 : Rule := ⟨"开采固体矿产和油气资源，采矿权人", "按照国家有关规定，对矿山地质环境进行动态监测", .none, "将监测资料定期报采矿许可证发证机关"⟩
theorem rule_e38c14fe24de_15 (e : Evidence) :
    review check_e38c14fe24de_15 e = .met ↔ fulfilled check_e38c14fe24de_15 e :=
  met_iff check_e38c14fe24de_15 e
example : tests check_e38c14fe24de_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第二十八条（节选）　抵押房地产，抵押人、抵押权人应当签订书面合同，并按照有关规定办理抵押登记。
并列行为核对
-/
def check_0b2ce50a859b_28 : Rule := ⟨"抵押房地产，抵押人、抵押权人", "签订书面合同", .none, "按照有关规定办理抵押登记"⟩
theorem rule_0b2ce50a859b_28 (e : Evidence) :
    review check_0b2ce50a859b_28 e = .met ↔ fulfilled check_0b2ce50a859b_28 e :=
  met_iff check_0b2ce50a859b_28 e
example : tests check_0b2ce50a859b_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二十八条（节选）　省人民政府行政监察部门及其改善投资环境投诉中心应当受理、调查和处理外来投资企业的投诉，并将处理结果告知投诉者和相关行政部门。
并列行为核对
-/
def check_29ddc9b31494_28 : Rule := ⟨"省人民政府行政监察部门及其改善投资环境投诉中心", "受理、调查和处理外来投资企业的投诉", .none, "将处理结果告知投诉者和相关行政部门"⟩
theorem rule_29ddc9b31494_28 (e : Evidence) :
    review check_29ddc9b31494_28 e = .met ↔ fulfilled check_29ddc9b31494_28 e :=
  met_iff check_29ddc9b31494_28 e
example : tests check_29ddc9b31494_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第五条（节选）　州（市）人民政府应当严格落实大气污染防治目标责任制和考核评价制度，将大气污染防治目标任务分解纳入县（市、区）人民政府及其负责人年度考核评价内容，并向社会公开考核结果。
并列公开核对
-/
def check_7174976d2d29_5 : Rule := ⟨"州（市）人民政府", "严格落实大气污染防治目标责任制和考核评价制度，将大气污染防治目标任务分解纳入县（市、区）人民政府及其负责人年度考核评价内容", .audience "向社会", "公开考核结果"⟩
theorem rule_7174976d2d29_5 (e : Evidence) :
    review check_7174976d2d29_5 e = .met ↔ fulfilled check_7174976d2d29_5 e :=
  met_iff check_7174976d2d29_5 e
example : tests check_7174976d2d29_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第二十九条（节选）　设置规划应当结合城市改造和新农村建设，并符合土地利用总体规划和城乡规划，
并列行为核对
-/
def check_f8a63c1ff232_29 : Rule := ⟨"设置规划", "结合城市改造和新农村建设", .none, "符合土地利用总体规划和城乡规划"⟩
theorem rule_f8a63c1ff232_29 (e : Evidence) :
    review check_f8a63c1ff232_29 e = .met ↔ fulfilled check_f8a63c1ff232_29 e :=
  met_iff check_f8a63c1ff232_29 e
example : tests check_f8a63c1ff232_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十三条（节选）　工会针对上述问题提出的书面意见，企业、事业单位、社会组织应当研究处理，并给予书面答复。
并列行为核对
-/
def check_422f3b11db0d_23 : Rule := ⟨"工会针对上述问题提出的书面意见，企业、事业单位、社会组织", "研究处理", .none, "给予书面答复"⟩
theorem rule_422f3b11db0d_23 (e : Evidence) :
    review check_422f3b11db0d_23 e = .met ↔ fulfilled check_422f3b11db0d_23 e :=
  met_iff check_422f3b11db0d_23 e
example : tests check_422f3b11db0d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第三十一条（节选）　上级教育等行政部门应当增加对民族自治地方教育的投入，帮助民族自治地方普及九年义务教育，扫除青壮年文盲，并巩固普及义务教育和扫除文盲的成果；
并列行为核对
-/
def check_f6470282491c_31 : Rule := ⟨"上级教育等行政部门", "增加对民族自治地方教育的投入，帮助民族自治地方普及九年义务教育，扫除青壮年文盲", .none, "巩固普及义务教育和扫除文盲的成果"⟩
theorem rule_f6470282491c_31 (e : Evidence) :
    review check_f6470282491c_31 e = .met ↔ fulfilled check_f6470282491c_31 e :=
  met_iff check_f6470282491c_31 e
example : tests check_f6470282491c_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第二十条（节选）　新建、改建、扩建的工程项目向水体排放污染物的，建设单位应当在水资源论证报告书中充分论证，并提出相应的环境保护措施，
并列行为核对
-/
def check_69744c08ff10_20 : Rule := ⟨"新建、改建、扩建的工程项目向水体排放污染物的，建设单位", "在水资源论证报告书中充分论证", .none, "提出相应的环境保护措施"⟩
theorem rule_69744c08ff10_20 (e : Evidence) :
    review check_69744c08ff10_20 e = .met ↔ fulfilled check_69744c08ff10_20 e :=
  met_iff check_69744c08ff10_20 e
example : tests check_69744c08ff10_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第六条（节选）　从事建筑经营活动，必须向住房城乡建设行政主管部门申请办理资质审查手续，并取得相应的资质证书。
并列行为核对
-/
def check_5ef6de54a6c4_6 : Rule := ⟨"从事建筑经营活动，", "向住房城乡建设行政主管部门申请办理资质审查手续", .none, "取得相应的资质证书"⟩
theorem rule_5ef6de54a6c4_6 (e : Evidence) :
    review check_5ef6de54a6c4_6 e = .met ↔ fulfilled check_5ef6de54a6c4_6 e :=
  met_iff check_5ef6de54a6c4_6 e
example : tests check_5ef6de54a6c4_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二十六条（节选）　建设工程勘察、设计单位应当就审查合格的施工图文件在施工前向施工单位作出详细说明，及时解决施工中出现的勘察、设计问题，并参加主要阶段的验收。
并列行为核对
-/
def check_15849bb47fa9_26 : Rule := ⟨"建设工程勘察、设计单位", "就审查合格的施工图文件在施工前向施工单位作出详细说明，及时解决施工中出现的勘察、设计问题", .none, "参加主要阶段的验收"⟩
theorem rule_15849bb47fa9_26 (e : Evidence) :
    review check_15849bb47fa9_26 e = .met ↔ fulfilled check_15849bb47fa9_26 e :=
  met_iff check_15849bb47fa9_26 e
example : tests check_15849bb47fa9_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十六条（节选）　抗震防灾规划应当由取得城乡规划编制相应资质的单位编制，并按照有关规定报批。
并列行为核对
-/
def check_6f45621a6835_16 : Rule := ⟨"抗震防灾规划", "由取得城乡规划编制相应资质的单位编制", .none, "按照有关规定报批"⟩
theorem rule_6f45621a6835_16 (e : Evidence) :
    review check_6f45621a6835_16 e = .met ↔ fulfilled check_6f45621a6835_16 e :=
  met_iff check_6f45621a6835_16 e
example : tests check_6f45621a6835_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第四十一条（节选）　玉溪市、有关县级人民政府自然资源主管部门应当会同生态环境、水行政、气象、农业农村、林草、湖泊管理等部门定期组织抚仙湖流域土地、矿产、水流、森林、湿地、气候等自然资源状况调查，建立自然资源基础数据库，开展资源环境承载能力评价，并向社会公布。
并列公开核对
-/
def check_825220ef7a38_41 : Rule := ⟨"玉溪市、有关县级人民政府自然资源主管部门", "会同生态环境、水行政、气象、农业农村、林草、湖泊管理等部门定期组织抚仙湖流域土地、矿产、水流、森林、湿地、气候等自然资源状况调查，建立自然资源基础数据库，开展资源环境承载能力评价", .audience "向社会", "公布"⟩
theorem rule_825220ef7a38_41 (e : Evidence) :
    review check_825220ef7a38_41 e = .met ↔ fulfilled check_825220ef7a38_41 e :=
  met_iff check_825220ef7a38_41 e
example : tests check_825220ef7a38_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十四条（节选）　销售微功率（短距离）无线电发射设备、公众移动通信终端以外的无线电发射设备，销售商应当如实填写由省无线电管理机构制作的《无线电发射设备销售、使用登记卡》，并在每季度末将登记卡送当地无线电管理机构备案。
并列行为核对
-/
def check_7de1530649c5_24 : Rule := ⟨"销售微功率（短距离）无线电发射设备、公众移动通信终端以外的无线电发射设备，销售商", "如实填写由省无线电管理机构制作的《无线电发射设备销售、使用登记卡》", .none, "在每季度末将登记卡送当地无线电管理机构备案"⟩
theorem rule_7de1530649c5_24 (e : Evidence) :
    review check_7de1530649c5_24 e = .met ↔ fulfilled check_7de1530649c5_24 e :=
  met_iff check_7de1530649c5_24 e
example : tests check_7de1530649c5_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第十六条（节选）　机场、电力、航运、公路、铁路等涉及电磁环境保护和电磁辐射的重大建设项目，其选址方案的论证、审批，应当征求当地无线电管理机构的意见，并将电磁兼容性分析评估报告作为环境评价报告的重要依据。
并列行为核对
-/
def check_aeea00442006_16 : Rule := ⟨"机场、电力、航运、公路、铁路等涉及电磁环境保护和电磁辐射的重大建设项目，其选址方案的论证、审批，", "征求当地无线电管理机构的意见", .none, "将电磁兼容性分析评估报告作为环境评价报告的重要依据"⟩
theorem rule_aeea00442006_16 (e : Evidence) :
    review check_aeea00442006_16 e = .met ↔ fulfilled check_aeea00442006_16 e :=
  met_iff check_aeea00442006_16 e
example : tests check_aeea00442006_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第四十一条（节选）　玉溪市人民政府、江川区人民政府自然资源主管部门应当会同生态环境、水行政、农业农村、林草、湖泊管理等部门定期组织星云湖流域土地、矿产、水流、森林、湿地等自然资源状况调查，建立自然资源基础数据库，开展资源环境承载能力评价，并向社会公布。
并列公开核对
-/
def check_ca9129c41251_41 : Rule := ⟨"玉溪市人民政府、江川区人民政府自然资源主管部门", "会同生态环境、水行政、农业农村、林草、湖泊管理等部门定期组织星云湖流域土地、矿产、水流、森林、湿地等自然资源状况调查，建立自然资源基础数据库，开展资源环境承载能力评价", .audience "向社会", "公布"⟩
theorem rule_ca9129c41251_41 (e : Evidence) :
    review check_ca9129c41251_41 e = .met ↔ fulfilled check_ca9129c41251_41 e :=
  met_iff check_ca9129c41251_41 e
example : tests check_ca9129c41251_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第十四条（节选）　市政公用设施管理单位和个人设置市政公用设施应当保证市民生活的安全与便利，并保持市政公用设施整洁、完好、安全，
并列行为核对
-/
def check_1b5e79f708cb_14 : Rule := ⟨"市政公用设施管理单位和个人设置市政公用设施", "保证市民生活的安全与便利", .none, "保持市政公用设施整洁、完好、安全"⟩
theorem rule_1b5e79f708cb_14 (e : Evidence) :
    review check_1b5e79f708cb_14 e = .met ↔ fulfilled check_1b5e79f708cb_14 e :=
  met_iff check_1b5e79f708cb_14 e
example : tests check_1b5e79f708cb_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第二十九条（节选）　产生建筑垃圾、工程渣土和运输砂石料的单位和个人，应当向县（市、区）城市管理综合行政执法部门申报产生量和处置方案，并按照规定处置。
并列行为核对
-/
def check_1b5e79f708cb_29 : Rule := ⟨"产生建筑垃圾、工程渣土和运输砂石料的单位和个人，", "向县（市、区）城市管理综合行政执法部门申报产生量和处置方案", .none, "按照规定处置"⟩
theorem rule_1b5e79f708cb_29 (e : Evidence) :
    review check_1b5e79f708cb_29 e = .met ↔ fulfilled check_1b5e79f708cb_29 e :=
  met_iff check_1b5e79f708cb_29 e
example : tests check_1b5e79f708cb_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第三十条（节选）　国家机关和事业单位机构编制的设置、调整和撤销，应当由县级以上机构编制管理机关提出方案，并按照管理权限和程序审核批准。
并列行为核对
-/
def check_9e3bf129cc3b_30 : Rule := ⟨"国家机关和事业单位机构编制的设置、调整和撤销，", "由县级以上机构编制管理机关提出方案", .none, "按照管理权限和程序审核批准"⟩
theorem rule_9e3bf129cc3b_30 (e : Evidence) :
    review check_9e3bf129cc3b_30 e = .met ↔ fulfilled check_9e3bf129cc3b_30 e :=
  met_iff check_9e3bf129cc3b_30 e
example : tests check_9e3bf129cc3b_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第三十五条（节选）　村民委员会成员要求辞职的，应当提出书面申请，经村民委员会和村务监督委员会讨论通过，并向村民公布。
并列行为核对
-/
def check_b17795a7fa49_35 : Rule := ⟨"村民委员会成员要求辞职的，", "提出书面申请，经村民委员会和村务监督委员会讨论通过", .none, "向村民公布"⟩
theorem rule_b17795a7fa49_35 (e : Evidence) :
    review check_b17795a7fa49_35 e = .met ↔ fulfilled check_b17795a7fa49_35 e :=
  met_iff check_b17795a7fa49_35 e
example : tests check_b17795a7fa49_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第四十二条（节选）　玉溪市、通海县人民政府自然资源主管部门应当会同生态环境、农业农村、水行政、林草、湖泊管理等部门定期组织杞麓湖流域土地、矿产、水流、森林、湿地等自然资源状况调查，建立自然资源基础数据库，开展资源环境承载能力评价，并向社会公布。
并列公开核对
-/
def check_3987c82b6028_42 : Rule := ⟨"玉溪市、通海县人民政府自然资源主管部门", "会同生态环境、农业农村、水行政、林草、湖泊管理等部门定期组织杞麓湖流域土地、矿产、水流、森林、湿地等自然资源状况调查，建立自然资源基础数据库，开展资源环境承载能力评价", .audience "向社会", "公布"⟩
theorem rule_3987c82b6028_42 (e : Evidence) :
    review check_3987c82b6028_42 e = .met ↔ fulfilled check_3987c82b6028_42 e :=
  met_iff check_3987c82b6028_42 e
example : tests check_3987c82b6028_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第二十六条（节选）　民航无线电专用频率受到干扰时，机场管理机构、民航云南安全监管机构和民航云南空管机构应当采取措施，及时消除，并立即报告当地无线电管理机构。
并列时效核对
-/
def check_bbc689f75d0d_26 : Rule := ⟨"民航无线电专用频率受到干扰时，机场管理机构、民航云南安全监管机构和民航云南空管机构", "采取措施，及时消除", .timing "立即", "报告当地无线电管理机构"⟩
theorem rule_bbc689f75d0d_26 (e : Evidence) :
    review check_bbc689f75d0d_26 e = .met ↔ fulfilled check_bbc689f75d0d_26 e :=
  met_iff check_bbc689f75d0d_26 e
example : tests check_bbc689f75d0d_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第十五条（节选）　广播、电视、报纸、电信、互联网、公共场所电子屏幕等传播媒体向社会传播气象预报和灾害性天气警报，必须使用气象主管部门所属气象台（站）提供的适时气象信息，并标明气象台（站）的名称和发布时间，
并列行为核对
-/
def check_c062fce615cc_15 : Rule := ⟨"广播、电视、报纸、电信、互联网、公共场所电子屏幕等传播媒体向社会传播气象预报和灾害性天气警报，", "使用气象主管部门所属气象台（站）提供的适时气象信息", .none, "标明气象台（站）的名称和发布时间"⟩
theorem rule_c062fce615cc_15 (e : Evidence) :
    review check_c062fce615cc_15 e = .met ↔ fulfilled check_c062fce615cc_15 e :=
  met_iff check_c062fce615cc_15 e
example : tests check_c062fce615cc_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第三十八条（节选）　气象灾害应急处置工作结束后，县级以上人民政府应当组织气象、民政等有关部门对气象灾害造成的损失进行调查、核实、评估，组织受灾地区尽快恢复生产、生活、工作和社会秩序，制定恢复重建计划，并向上一级人民政府报告。
并列行为核对
-/
def check_f9edccf1ee61_38 : Rule := ⟨"气象灾害应急处置工作结束后，县级以上人民政府", "组织气象、民政等有关部门对气象灾害造成的损失进行调查、核实、评估，组织受灾地区尽快恢复生产、生活、工作和社会秩序，制定恢复重建计划", .none, "向上一级人民政府报告"⟩
theorem rule_f9edccf1ee61_38 (e : Evidence) :
    review check_f9edccf1ee61_38 e = .met ↔ fulfilled check_f9edccf1ee61_38 e :=
  met_iff check_f9edccf1ee61_38 e
example : tests check_f9edccf1ee61_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第十一条（节选）　有关基础设施建设、城乡建设、公共服务设施建设、开发区建设、自然资源开发和土地整治等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中编制水土保持篇章，提出水土流失预防和治理的对策和措施，并在规划报请审批前征求同级人民政府水行政主管部门的意见。
并列行为核对
-/
def check_abd02babb14d_11 : Rule := ⟨"有关基础设施建设、城乡建设、公共服务设施建设、开发区建设、自然资源开发和土地整治等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关", "在规划中编制水土保持篇章，提出水土流失预防和治理的对策和措施", .none, "在规划报请审批前征求同级人民政府水行政主管部门的意见"⟩
theorem rule_abd02babb14d_11 (e : Evidence) :
    review check_abd02babb14d_11 e = .met ↔ fulfilled check_abd02babb14d_11 e :=
  met_iff check_abd02babb14d_11 e
example : tests check_abd02babb14d_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第二十条（节选）　经营者向消费者提供洗浴服务，应当使用符合卫生标准的洗浴设施和用品，并保证消费者的人身、财产安全。
并列行为核对
-/
def check_213c6e873c81_20 : Rule := ⟨"经营者向消费者提供洗浴服务，", "使用符合卫生标准的洗浴设施和用品", .none, "保证消费者的人身、财产安全"⟩
theorem rule_213c6e873c81_20 (e : Evidence) :
    review check_213c6e873c81_20 e = .met ↔ fulfilled check_213c6e873c81_20 e :=
  met_iff check_213c6e873c81_20 e
example : tests check_213c6e873c81_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第四十八条（节选）　昆明市人民政府、有关县级人民政府自然资源主管部门应当会同生态环境、水行政、农业农村、林草、滇池管理等部门定期组织滇池流域土地、矿产、水流、森林、湿地等自然资源状况调查，建立自然资源基础数据库，开展资源环境承载能力评价，并向社会公布。
并列公开核对
-/
def check_d6c95ee6fdca_48 : Rule := ⟨"昆明市人民政府、有关县级人民政府自然资源主管部门", "会同生态环境、水行政、农业农村、林草、滇池管理等部门定期组织滇池流域土地、矿产、水流、森林、湿地等自然资源状况调查，建立自然资源基础数据库，开展资源环境承载能力评价", .audience "向社会", "公布"⟩
theorem rule_d6c95ee6fdca_48 (e : Evidence) :
    review check_d6c95ee6fdca_48 e = .met ↔ fulfilled check_d6c95ee6fdca_48 e :=
  met_iff check_d6c95ee6fdca_48 e
example : tests check_d6c95ee6fdca_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第十五条（节选）　在保护范围内发掘化石标本的单位，应当向澄江化石地管理机构提交审批机关批准文件及发掘方案、发掘区自然生态条件恢复方案等相关资料，征得澄江化石地管理机构同意并接受其监督。
并列行为核对
-/
def check_f3783eef4937_15 : Rule := ⟨"在保护范围内发掘化石标本的单位，", "向澄江化石地管理机构提交审批机关批准文件及发掘方案、发掘区自然生态条件恢复方案等相关资料，征得澄江化石地管理机构同意", .none, "接受其监督"⟩
theorem rule_f3783eef4937_15 (e : Evidence) :
    review check_f3783eef4937_15 e = .met ↔ fulfilled check_f3783eef4937_15 e :=
  met_iff check_f3783eef4937_15 e
example : tests check_f3783eef4937_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第二十一条（节选）　管道燃气经营企业应当编制年度市政燃气管网建设、更新、改造计划并组织实施，
并列行为核对
-/
def check_945afbc0a546_21 : Rule := ⟨"管道燃气经营企业", "编制年度市政燃气管网建设、更新、改造计划", .none, "组织实施"⟩
theorem rule_945afbc0a546_21 (e : Evidence) :
    review check_945afbc0a546_21 e = .met ↔ fulfilled check_945afbc0a546_21 e :=
  met_iff check_945afbc0a546_21 e
example : tests check_945afbc0a546_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第二十三条（节选）　瓶装燃气供应站应当由取得本区域内经营许可的瓶装燃气经营企业设立，并符合燃气发展规划，
并列行为核对
-/
def check_945afbc0a546_23 : Rule := ⟨"瓶装燃气供应站", "由取得本区域内经营许可的瓶装燃气经营企业设立", .none, "符合燃气发展规划"⟩
theorem rule_945afbc0a546_23 (e : Evidence) :
    review check_945afbc0a546_23 e = .met ↔ fulfilled check_945afbc0a546_23 e :=
  met_iff check_945afbc0a546_23 e
example : tests check_945afbc0a546_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第二十三条（节选）　公共照明设施应当保持完好，并按照规定时间开启和关闭。
并列行为核对
-/
def check_b9e686adc1df_23 : Rule := ⟨"公共照明设施", "保持完好", .none, "按照规定时间开启和关闭"⟩
theorem rule_b9e686adc1df_23 (e : Evidence) :
    review check_b9e686adc1df_23 e = .met ↔ fulfilled check_b9e686adc1df_23 e :=
  met_iff check_b9e686adc1df_23 e
example : tests check_b9e686adc1df_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第二十条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织，应当建立健全并推广信用承诺践诺制度，
并列行为核对
-/
def check_646339c1cae0_20 : Rule := ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织，", "建立健全", .none, "推广信用承诺践诺制度"⟩
theorem rule_646339c1cae0_20 (e : Evidence) :
    review check_646339c1cae0_20 e = .met ↔ fulfilled check_646339c1cae0_20 e :=
  met_iff check_646339c1cae0_20 e
example : tests check_646339c1cae0_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第二十四条（节选）　实施失信惩戒措施，应当遵循合法、关联、比例原则，与信用主体失信行为的性质、情节和社会危害程度相当，并告知实施惩戒的事实、依据、理由、当事人依法享有的权利、救济途径和程序。
并列行为核对
-/
def check_646339c1cae0_24 : Rule := ⟨"实施失信惩戒措施，", "遵循合法、关联、比例原则，与信用主体失信行为的性质、情节和社会危害程度相当", .none, "告知实施惩戒的事实、依据、理由、当事人依法享有的权利、救济途径和程序"⟩
theorem rule_646339c1cae0_24 (e : Evidence) :
    review check_646339c1cae0_24 e = .met ↔ fulfilled check_646339c1cae0_24 e :=
  met_iff check_646339c1cae0_24 e
example : tests check_646339c1cae0_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第五十二条（节选）　对存在政务失信记录的各级人民政府及其有关部门，上级人民政府应当依法要求其限期整改，予以公开通报批评，并对造成政务失信行为的主要负责人和直接责任人依法追究责任。
并列行为核对
-/
def check_646339c1cae0_52 : Rule := ⟨"对存在政务失信记录的各级人民政府及其有关部门，上级人民政府", "依法要求其限期整改，予以公开通报批评", .none, "对造成政务失信行为的主要负责人和直接责任人依法追究责任"⟩
theorem rule_646339c1cae0_52 (e : Evidence) :
    review check_646339c1cae0_52 e = .met ↔ fulfilled check_646339c1cae0_52 e :=
  met_iff check_646339c1cae0_52 e
example : tests check_646339c1cae0_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十八条（节选）　各级人民政府的劳动、人事部门应当采取措施，并组织指导有关方面做好城镇待业人员的职业培训，
并列行为核对
-/
def check_7782c8f83ee5_18 : Rule := ⟨"各级人民政府的劳动、人事部门", "采取措施", .none, "组织指导有关方面做好城镇待业人员的职业培训"⟩
theorem rule_7782c8f83ee5_18 (e : Evidence) :
    review check_7782c8f83ee5_18 e = .met ↔ fulfilled check_7782c8f83ee5_18 e :=
  met_iff check_7782c8f83ee5_18 e
example : tests check_7782c8f83ee5_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第三十条（节选）　县级以上人民政府编制和修订本级国民经济和社会发展规划应当体现促进科学技术进步的要求，并将高新技术产业发展、创新体系建设、科学技术基础设施建设、重大科学技术项目、科学技术成果推广应用等作为重要内容。
并列行为核对
-/
def check_44be6c3b5df0_30 : Rule := ⟨"县级以上人民政府编制和修订本级国民经济和社会发展规划", "体现促进科学技术进步的要求", .none, "将高新技术产业发展、创新体系建设、科学技术基础设施建设、重大科学技术项目、科学技术成果推广应用等作为重要内容"⟩
theorem rule_44be6c3b5df0_30 (e : Evidence) :
    review check_44be6c3b5df0_30 e = .met ↔ fulfilled check_44be6c3b5df0_30 e :=
  met_iff check_44be6c3b5df0_30 e
example : tests check_44be6c3b5df0_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第四十四条（节选）　直接从程海取水的单位和个人，应当依法办理取水许可证，缴纳水资源费，并在取水口安置拦鱼设施。
并列行为核对
-/
def check_aa0082819e1f_44 : Rule := ⟨"直接从程海取水的单位和个人，", "依法办理取水许可证，缴纳水资源费", .none, "在取水口安置拦鱼设施"⟩
theorem rule_aa0082819e1f_44 (e : Evidence) :
    review check_aa0082819e1f_44 e = .met ↔ fulfilled check_aa0082819e1f_44 e :=
  met_iff check_aa0082819e1f_44 e
example : tests check_aa0082819e1f_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第三十条（节选）　县级以上红十字会应当聘请依法设立的独立第三方机构，对捐赠财产的收入和使用情况进行审计，将审计结果向本级红十字会理事会和监事会报告，并向社会公布。
并列公开核对
-/
def check_73c3d006b287_30 : Rule := ⟨"县级以上红十字会", "聘请依法设立的独立第三方机构，对捐赠财产的收入和使用情况进行审计，将审计结果向本级红十字会理事会和监事会报告", .audience "向社会", "公布"⟩
theorem rule_73c3d006b287_30 (e : Evidence) :
    review check_73c3d006b287_30 e = .met ↔ fulfilled check_73c3d006b287_30 e :=
  met_iff check_73c3d006b287_30 e
example : tests check_73c3d006b287_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第二十一条（节选）　对工作中存在的事故隐患及时整改，发生生产安全事故时应当采取应急救援处理措施，并按规定及时报告。
并列行为核对
-/
def check_64f566872831_21 : Rule := ⟨"对工作中存在的事故隐患及时整改，发生生产安全事故时", "采取应急救援处理措施", .none, "按规定及时报告"⟩
theorem rule_64f566872831_21 (e : Evidence) :
    review check_64f566872831_21 e = .met ↔ fulfilled check_64f566872831_21 e :=
  met_iff check_64f566872831_21 e
example : tests check_64f566872831_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十八条（节选）　转让注册登记的花卉新品种，当事人应当订立书面合同，并向登记机关办理变更登记手续，
并列行为核对
-/
def check_a9c82b6ba4c4_28 : Rule := ⟨"转让注册登记的花卉新品种，当事人", "订立书面合同", .none, "向登记机关办理变更登记手续"⟩
theorem rule_a9c82b6ba4c4_28 (e : Evidence) :
    review check_a9c82b6ba4c4_28 e = .met ↔ fulfilled check_a9c82b6ba4c4_28 e :=
  met_iff check_a9c82b6ba4c4_28 e
example : tests check_a9c82b6ba4c4_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第八条（节选）　行政事业性收费立项，必须以法律、法规和省人民政府规章为依据，并对社会某一方面有管理或服务的需要和事实。
并列行为核对
-/
def check_fc47210bdaa4_8 : Rule := ⟨"行政事业性收费立项，", "以法律、法规和省人民政府规章为依据", .none, "对社会某一方面有管理或服务的需要和事实"⟩
theorem rule_fc47210bdaa4_8 (e : Evidence) :
    review check_fc47210bdaa4_8 e = .met ↔ fulfilled check_fc47210bdaa4_8 e :=
  met_iff check_fc47210bdaa4_8 e
example : tests check_fc47210bdaa4_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第十九条（节选）　赤水河流域水资源的保护利用应当符合水功能区划、生态流量管控指标的要求，优先满足城乡居民生活用水，保障基本生态用水，并统筹农业、工业用水等方面的需要。
并列行为核对
-/
def check_b8ffb56a6d1d_19 : Rule := ⟨"赤水河流域水资源的保护利用", "符合水功能区划、生态流量管控指标的要求，优先满足城乡居民生活用水，保障基本生态用水", .none, "统筹农业、工业用水等方面的需要"⟩
theorem rule_b8ffb56a6d1d_19 (e : Evidence) :
    review check_b8ffb56a6d1d_19 e = .met ↔ fulfilled check_b8ffb56a6d1d_19 e :=
  met_iff check_b8ffb56a6d1d_19 e
example : tests check_b8ffb56a6d1d_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第二十三条（节选）　因生态保护、基础设施建设等公共利益的需要，确需征收、征用林地、林木的，应当依法办理审批手续，并给予公平、合理的补偿。
并列行为核对
-/
def check_b8ffb56a6d1d_23 : Rule := ⟨"因生态保护、基础设施建设等公共利益的需要，确需征收、征用林地、林木的，", "依法办理审批手续", .none, "给予公平、合理的补偿"⟩
theorem rule_b8ffb56a6d1d_23 (e : Evidence) :
    review check_b8ffb56a6d1d_23 e = .met ↔ fulfilled check_b8ffb56a6d1d_23 e :=
  met_iff check_b8ffb56a6d1d_23 e
example : tests check_b8ffb56a6d1d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第二十四条（节选）　在边境地区从事互市贸易、旅游的我方人员和毗邻国家人员，应当在批准的范围内活动，并遵守国家和地方的有关规定。
并列行为核对
-/
def check_7c834a18e29e_24 : Rule := ⟨"在边境地区从事互市贸易、旅游的我方人员和毗邻国家人员，", "在批准的范围内活动", .none, "遵守国家和地方的有关规定"⟩
theorem rule_7c834a18e29e_24 (e : Evidence) :
    review check_7c834a18e29e_24 e = .met ↔ fulfilled check_7c834a18e29e_24 e :=
  met_iff check_7c834a18e29e_24 e
example : tests check_7c834a18e29e_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第二十三条（节选）　运输危险货物的罐体应当取得质监部门核发的合格证件，并在罐体检验合格的有效期内承运危险货物。
并列行为核对
-/
def check_6110da471c08_23 : Rule := ⟨"运输危险货物的罐体", "取得质监部门核发的合格证件", .none, "在罐体检验合格的有效期内承运危险货物"⟩
theorem rule_6110da471c08_23 (e : Evidence) :
    review check_6110da471c08_23 e = .met ↔ fulfilled check_6110da471c08_23 e :=
  met_iff check_6110da471c08_23 e
example : tests check_6110da471c08_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第二十六条（节选）　从事国际道路运输的车辆应当按照规定的口岸通过，并按照批准的路线运行。
并列行为核对
-/
def check_6110da471c08_26 : Rule := ⟨"从事国际道路运输的车辆", "按照规定的口岸通过", .none, "按照批准的路线运行"⟩
theorem rule_6110da471c08_26 (e : Evidence) :
    review check_6110da471c08_26 e = .met ↔ fulfilled check_6110da471c08_26 e :=
  met_iff check_6110da471c08_26 e
example : tests check_6110da471c08_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第二十二条（节选）　邮政专用车辆应当使用统一的邮政专用标志并严格按照规定用途和条件使用，
并列行为核对
-/
def check_5332dcce0624_22 : Rule := ⟨"邮政专用车辆", "使用统一的邮政专用标志", .none, "严格按照规定用途和条件使用"⟩
theorem rule_5332dcce0624_22 (e : Evidence) :
    review check_5332dcce0624_22 e = .met ↔ fulfilled check_5332dcce0624_22 e :=
  met_iff check_5332dcce0624_22 e
example : tests check_5332dcce0624_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第二十八条（节选）　经营快递业务，应当按照国家有关规定取得省邮政管理机构颁发的快递业务经营许可证，并在工商行政管理部门登记。
并列行为核对
-/
def check_5332dcce0624_28 : Rule := ⟨"经营快递业务，", "按照国家有关规定取得省邮政管理机构颁发的快递业务经营许可证", .none, "在工商行政管理部门登记"⟩
theorem rule_5332dcce0624_28 (e : Evidence) :
    review check_5332dcce0624_28 e = .met ↔ fulfilled check_5332dcce0624_28 e :=
  met_iff check_5332dcce0624_28 e
example : tests check_5332dcce0624_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第十二条（节选）　铁路线路两侧应当依法划定并公告铁路线路安全保护区。
并列行为核对
-/
def check_89d26a5e34bd_12 : Rule := ⟨"铁路线路两侧", "依法划定", .none, "公告铁路线路安全保护区"⟩
theorem rule_89d26a5e34bd_12 (e : Evidence) :
    review check_89d26a5e34bd_12 e = .met ↔ fulfilled check_89d26a5e34bd_12 e :=
  met_iff check_89d26a5e34bd_12 e
example : tests check_89d26a5e34bd_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第二十三条（节选）　建设工程必须按照抗震设防要求和抗震设计规范进行设计，并按照抗震设计进行施工、监理和验收。
并列行为核对
-/
def check_d4cbab675a47_23 : Rule := ⟨"建设工程", "按照抗震设防要求和抗震设计规范进行设计", .none, "按照抗震设计进行施工、监理和验收"⟩
theorem rule_d4cbab675a47_23 (e : Evidence) :
    review check_d4cbab675a47_23 e = .met ↔ fulfilled check_d4cbab675a47_23 e :=
  met_iff check_d4cbab675a47_23 e
example : tests check_d4cbab675a47_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第三十七条（节选）　阳宗海流域内的住宿、餐饮及其他经营者应当配套建设污水处理和垃圾收集设施，并保证正常运行，
并列行为核对
-/
def check_a6c1c93fcfac_37 : Rule := ⟨"阳宗海流域内的住宿、餐饮及其他经营者", "配套建设污水处理和垃圾收集设施", .none, "保证正常运行"⟩
theorem rule_a6c1c93fcfac_37 (e : Evidence) :
    review check_a6c1c93fcfac_37 e = .met ↔ fulfilled check_a6c1c93fcfac_37 e :=
  met_iff check_a6c1c93fcfac_37 e
example : tests check_a6c1c93fcfac_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第二十八条（节选）　民族传统文化生态保护区应当以保护划定区域内的非物质文化遗产为核心，科学合理制定专项保护规划，并纳入当地城乡建设规划。
并列行为核对
-/
def check_f5ea3bef7e3b_28 : Rule := ⟨"民族传统文化生态保护区", "以保护划定区域内的非物质文化遗产为核心，科学合理制定专项保护规划", .none, "纳入当地城乡建设规划"⟩
theorem rule_f5ea3bef7e3b_28 (e : Evidence) :
    review check_f5ea3bef7e3b_28 e = .met ↔ fulfilled check_f5ea3bef7e3b_28 e :=
  met_iff check_f5ea3bef7e3b_28 e
example : tests check_f5ea3bef7e3b_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第六条（节选）　乡（镇）人民代表大会闭会期间，人大主席团应当组织人民代表大会代表（以下简称人大代表）采取听取和讨论人民政府专项工作报告、执法检查、视察、专题调研等方式，对本级预算、预算执行、预算调整和决算进行监督，并向本级人民代表大会报告。
并列行为核对
-/
def check_e7cdf2e70fbc_6 : Rule := ⟨"乡（镇）人民代表大会闭会期间，人大主席团", "组织人民代表大会代表（以下简称人大代表）采取听取和讨论人民政府专项工作报告、执法检查、视察、专题调研等方式，对本级预算、预算执行、预算调整和决算进行监督", .none, "向本级人民代表大会报告"⟩
theorem rule_e7cdf2e70fbc_6 (e : Evidence) :
    review check_e7cdf2e70fbc_6 e = .met ↔ fulfilled check_e7cdf2e70fbc_6 e :=
  met_iff check_e7cdf2e70fbc_6 e
example : tests check_e7cdf2e70fbc_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二十四条（节选）　县级以上人民代表大会会议期间，人大财经委、县（市、区）人大常委会应当根据代表的审查意见，对预算草案、预算执行情况的报告作进一步审查，并向大会主席团作审查结果报告。
并列行为核对
-/
def check_e7cdf2e70fbc_24 : Rule := ⟨"县级以上人民代表大会会议期间，人大财经委、县（市、区）人大常委会", "根据代表的审查意见，对预算草案、预算执行情况的报告作进一步审查", .none, "向大会主席团作审查结果报告"⟩
theorem rule_e7cdf2e70fbc_24 (e : Evidence) :
    review check_e7cdf2e70fbc_24 e = .met ↔ fulfilled check_e7cdf2e70fbc_24 e :=
  met_iff check_e7cdf2e70fbc_24 e
example : tests check_e7cdf2e70fbc_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
