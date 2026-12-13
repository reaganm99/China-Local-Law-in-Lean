import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第六十条（节选）　本条例施行后，本省出台的相关政策措施有利于促进自贸试验区发展的，可以直接适用。
条件与规范方向核对
-/
def check_47349151b751_60 : Rule :=
  ⟨"本条例施行后，本省出台的相关政策措施有利于促进自贸试验区发展", .condition, "", .option, "直接适用"⟩
theorem rule_47349151b751_60 (e : Evidence) :
    (review check_47349151b751_60 e = .missing ∨ review check_47349151b751_60 e = .prohibited) ↔
    conflict check_47349151b751_60 e := conflict_iff check_47349151b751_60 e
example : tests check_47349151b751_60 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三十八条（节选）　拟任省人民政府组成人员，省监察委员会副主任，省高级人民法院副院长、济源中级人民法院院长、郑州铁路运输中级法院院长，省人民检察院副检察长、省人民检察院分院检察长职务的，应当在常委会会议上作任职前发言。
条件与规范方向核对
-/
def check_a3d9d05d8c08_38 : Rule :=
  ⟨"拟任省人民政府组成人员，省监察委员会副主任，省高级人民法院副院长、济源中级人民法院院长、郑州铁路运输中级法院院长，省人民检察院副检察长、省人民检察院分院检察长职务", .condition, "", .duty, "在常委会会议上作任职前发言"⟩
theorem rule_a3d9d05d8c08_38 (e : Evidence) :
    (review check_a3d9d05d8c08_38 e = .missing ∨ review check_a3d9d05d8c08_38 e = .prohibited) ↔
    conflict check_a3d9d05d8c08_38 e := conflict_iff check_a3d9d05d8c08_38 e
example : tests check_a3d9d05d8c08_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第五十一条（节选）　如票数相等不能确定当选人时，应当就票数相等的候选人再次投票，得票多的当选。
事项发生阶段核对
-/
def check_f58f26040028_51 : Rule :=
  ⟨"如票数相等不能确定当选人", .during, "", .duty, "就票数相等的候选人再次投票，得票多的当选"⟩
theorem rule_f58f26040028_51 (e : Evidence) :
    (review check_f58f26040028_51 e = .missing ∨ review check_f58f26040028_51 e = .prohibited) ↔
    conflict check_f58f26040028_51 e := conflict_iff check_f58f26040028_51 e
example : tests check_f58f26040028_51 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六十九条（节选）　代表在大会全体会议上发言的，每人就同一议题可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_f58f26040028_69 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人就同一议题", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_f58f26040028_69 (e : Evidence) :
    (review check_f58f26040028_69 e = .missing ∨ review check_f58f26040028_69 e = .prohibited) ↔
    conflict check_f58f26040028_69 e := conflict_iff check_f58f26040028_69 e
example : tests check_f58f26040028_69 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第七十条（节选）　主席团成员或者列席主席团会议的代表在主席团会议上发言的，每人就同一议题可以发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_f58f26040028_70 : Rule :=
  ⟨"主席团成员或者列席主席团会议的代表在主席团会议上发言", .condition, "每人就同一议题", .option, "发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_f58f26040028_70 (e : Evidence) :
    (review check_f58f26040028_70 e = .missing ∨ review check_f58f26040028_70 e = .prohibited) ↔
    conflict check_f58f26040028_70 e := conflict_iff check_f58f26040028_70 e
example : tests check_f58f26040028_70 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第二十六条（节选）　工资集体协商期间遇不可抗力导致协商无法继续进行的，协商可以中止，待不可抗力情形消除后继续协商。
条件与规范方向核对
-/
def check_1cd99d1303c2_26 : Rule :=
  ⟨"工资集体协商期间遇不可抗力导致协商无法继续进行", .condition, "协商", .option, "中止，待不可抗力情形消除后继续协商"⟩
theorem rule_1cd99d1303c2_26 (e : Evidence) :
    (review check_1cd99d1303c2_26 e = .missing ∨ review check_1cd99d1303c2_26 e = .prohibited) ↔
    conflict check_1cd99d1303c2_26 e := conflict_iff check_1cd99d1303c2_26 e
example : tests check_1cd99d1303c2_26 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二十四条（节选）　鼓励企业转移转化先进技术成果，对省内企业购买先进技术成果并在省内实施转化的，可以按照其上年度技术合同成交额给予一定奖励或者补助。
条件与规范方向核对
-/
def check_42ea0b1b1720_24 : Rule :=
  ⟨"鼓励企业转移转化先进技术成果，对省内企业购买先进技术成果并在省内实施转化", .condition, "", .option, "按照其上年度技术合同成交额给予一定奖励或者补助"⟩
theorem rule_42ea0b1b1720_24 (e : Evidence) :
    (review check_42ea0b1b1720_24 e = .missing ∨ review check_42ea0b1b1720_24 e = .prohibited) ↔
    conflict check_42ea0b1b1720_24 e := conflict_iff check_42ea0b1b1720_24 e
example : tests check_42ea0b1b1720_24 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第二十九条（节选）　入驻已经完成区域环境影响评价产业集聚区的高新技术产业发展项目和高新技术企业，符合总体规划要求的，其环境影响评价工作应当简化。
条件与规范方向核对
-/
def check_5e5278600723_29 : Rule :=
  ⟨"入驻已经完成区域环境影响评价产业集聚区的高新技术产业发展项目和高新技术企业，符合总体规划要求", .condition, "其环境影响评价工作", .duty, "简化"⟩
theorem rule_5e5278600723_29 (e : Evidence) :
    (review check_5e5278600723_29 e = .missing ∨ review check_5e5278600723_29 e = .prohibited) ↔
    conflict check_5e5278600723_29 e := conflict_iff check_5e5278600723_29 e
example : tests check_5e5278600723_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第二十六条（节选）　案件处理完毕后，承办人应当写出土地违法案件结案报告，经本级土地管理部门负责人批准结案。
事项发生阶段核对
-/
def check_da4667a964d0_26 : Rule :=
  ⟨"案件处理完毕", .after, "承办人", .duty, "写出土地违法案件结案报告，经本级土地管理部门负责人批准结案"⟩
theorem rule_da4667a964d0_26 (e : Evidence) :
    (review check_da4667a964d0_26 e = .missing ∨ review check_da4667a964d0_26 e = .prohibited) ↔
    conflict check_da4667a964d0_26 e := conflict_iff check_da4667a964d0_26 e
example : tests check_da4667a964d0_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第二十四条（节选）　配套的地质灾害治理工程未经验收或者经验收不合格的，主体工程不得投入生产或者使用。
条件与规范方向核对
-/
def check_c9dd69faef50_24 : Rule :=
  ⟨"配套的地质灾害治理工程未经验收或者经验收不合格", .condition, "主体工程", .ban, "投入生产或者使用"⟩
theorem rule_c9dd69faef50_24 (e : Evidence) :
    (review check_c9dd69faef50_24 e = .missing ∨ review check_c9dd69faef50_24 e = .prohibited) ↔
    conflict check_c9dd69faef50_24 e := conflict_iff check_c9dd69faef50_24 e
example : tests check_c9dd69faef50_24 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第五十一条（节选）　本条前两款用地涉及占用农用地的，应当依法办理农用地转用审批手续。
条件与规范方向核对
-/
def check_c587b7d92cc5_51 : Rule :=
  ⟨"本条前两款用地涉及占用农用地", .condition, "", .duty, "依法办理农用地转用审批手续"⟩
theorem rule_c587b7d92cc5_51 (e : Evidence) :
    (review check_c587b7d92cc5_51 e = .missing ∨ review check_c587b7d92cc5_51 e = .prohibited) ↔
    conflict check_c587b7d92cc5_51 e := conflict_iff check_c587b7d92cc5_51 e
example : tests check_c587b7d92cc5_51 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第三十条（节选）　夫妻离婚后，任何人不得以任何理由和形式侵犯女方的子女探视权、人身权利和财产权益。
事项发生阶段核对
-/
def check_cdbfca7e26ee_30 : Rule :=
  ⟨"夫妻离婚", .after, "任何人", .ban, "以任何理由和形式侵犯女方的子女探视权、人身权利和财产权益"⟩
theorem rule_cdbfca7e26ee_30 (e : Evidence) :
    (review check_cdbfca7e26ee_30 e = .missing ∨ review check_cdbfca7e26ee_30 e = .prohibited) ↔
    conflict check_cdbfca7e26ee_30 e := conflict_iff check_cdbfca7e26ee_30 e
example : tests check_cdbfca7e26ee_30 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .prohibited] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第五十三条（节选）　违反本办法第十三条第二款规定，未经核准擅自组织邀请招标的，有关行政监督部门应当责令其改正。
条件与规范方向核对
-/
def check_25a91bd07b24_53 : Rule :=
  ⟨"违反本办法第十三条第二款规定，未经核准擅自组织邀请招标", .condition, "有关行政监督部门", .duty, "责令其改正"⟩
theorem rule_25a91bd07b24_53 (e : Evidence) :
    (review check_25a91bd07b24_53 e = .missing ∨ review check_25a91bd07b24_53 e = .prohibited) ↔
    conflict check_25a91bd07b24_53 e := conflict_iff check_25a91bd07b24_53 e
example : tests check_25a91bd07b24_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第五十四条（节选）　招标人在发布招标公告、发出投标邀请书或者发放招标文件后终止招标，给潜在投标人或者投标人造成损失的，应当赔偿损失；
条件与规范方向核对
-/
def check_25a91bd07b24_54 : Rule :=
  ⟨"招标人在发布招标公告、发出投标邀请书或者发放招标文件后终止招标，给潜在投标人或者投标人造成损失", .condition, "", .duty, "赔偿损失"⟩
theorem rule_25a91bd07b24_54 (e : Evidence) :
    (review check_25a91bd07b24_54 e = .missing ∨ review check_25a91bd07b24_54 e = .prohibited) ↔
    conflict check_25a91bd07b24_54 e := conflict_iff check_25a91bd07b24_54 e
example : tests check_25a91bd07b24_54 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第四十四条（节选）　残疾人合法权益受到侵害的，被侵害人或其代理人有权要求主管部门处理或依法向人民法院提起诉讼。
条件与规范方向核对
-/
def check_69a281abd2c7_44 : Rule :=
  ⟨"残疾人合法权益受到侵害", .condition, "被侵害人或其代理人", .right, "要求主管部门处理或依法向人民法院提起诉讼"⟩
theorem rule_69a281abd2c7_44 (e : Evidence) :
    (review check_69a281abd2c7_44 e = .missing ∨ review check_69a281abd2c7_44 e = .prohibited) ↔
    conflict check_69a281abd2c7_44 e := conflict_iff check_69a281abd2c7_44 e
example : tests check_69a281abd2c7_44 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二十五条（节选）　水土保持设施未经验收或者验收不合格的，生产建设项目不得投入使用。
条件与规范方向核对
-/
def check_2b68b592b27e_25 : Rule :=
  ⟨"水土保持设施未经验收或者验收不合格", .condition, "生产建设项目", .ban, "投入使用"⟩
theorem rule_2b68b592b27e_25 (e : Evidence) :
    (review check_2b68b592b27e_25 e = .missing ∨ review check_2b68b592b27e_25 e = .prohibited) ↔
    conflict check_2b68b592b27e_25 e := conflict_iff check_2b68b592b27e_25 e
example : tests check_2b68b592b27e_25 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第二十七条（节选）　当河道水情接近保证水位或者保证流量，水库水位接近设计洪水位，或者防洪工程发现重大险情时，有关县级以上防汛指挥机构可以宣布进入紧急防汛期，并报告上一级防汛指挥机构。
事项发生阶段核对
-/
def check_2c856d295ec0_27 : Rule :=
  ⟨"当河道水情接近保证水位或者保证流量，水库水位接近设计洪水位，或者防洪工程发现重大险情", .during, "有关县级以上防汛指挥机构", .option, "宣布进入紧急防汛期，并报告上一级防汛指挥机构"⟩
theorem rule_2c856d295ec0_27 (e : Evidence) :
    (review check_2c856d295ec0_27 e = .missing ∨ review check_2c856d295ec0_27 e = .prohibited) ↔
    conflict check_2c856d295ec0_27 e := conflict_iff check_2c856d295ec0_27 e
example : tests check_2c856d295ec0_27 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第五十三条（节选）　有线电视台、有线广播电视站违反本条例规定给用户造成损失的，应当依法赔偿损失。
条件与规范方向核对
-/
def check_ea0cb3dc4372_53 : Rule :=
  ⟨"有线电视台、有线广播电视站违反本条例规定给用户造成损失", .condition, "", .duty, "依法赔偿损失"⟩
theorem rule_ea0cb3dc4372_53 (e : Evidence) :
    (review check_ea0cb3dc4372_53 e = .missing ∨ review check_ea0cb3dc4372_53 e = .prohibited) ↔
    conflict check_ea0cb3dc4372_53 e := conflict_iff check_ea0cb3dc4372_53 e
example : tests check_ea0cb3dc4372_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第十八条（节选）　本条例所称数据资源，是指以电子化形式记录、保存的，可以通过云计算、大数据、人工智能等技术分析处理，并可供社会化再利用的各类信息资源的集合，包括公共数据资源和非公共数据资源。
条件与规范方向核对
-/
def check_377cd21f679c_18 : Rule :=
  ⟨"本条例所称数据资源，是指以电子化形式记录、保存", .condition, "", .option, "通过云计算、大数据、人工智能等技术分析处理，并可供社会化再利用的各类信息资源的集合，包括公共数据资源和非公共数据资源"⟩
theorem rule_377cd21f679c_18 (e : Evidence) :
    (review check_377cd21f679c_18 e = .missing ∨ review check_377cd21f679c_18 e = .prohibited) ↔
    conflict check_377cd21f679c_18 e := conflict_iff check_377cd21f679c_18 e
example : tests check_377cd21f679c_18 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第十一条（节选）　商品质量不合格使消费者合法权益受到损害，消费者要求销售者赔偿的，销售者应当先行赔偿；
条件与规范方向核对
-/
def check_c45a9b0f604d_11 : Rule :=
  ⟨"商品质量不合格使消费者合法权益受到损害，消费者要求销售者赔偿", .condition, "销售者", .duty, "先行赔偿"⟩
theorem rule_c45a9b0f604d_11 (e : Evidence) :
    (review check_c45a9b0f604d_11 e = .missing ∨ review check_c45a9b0f604d_11 e = .prohibited) ↔
    conflict check_c45a9b0f604d_11 e := conflict_iff check_c45a9b0f604d_11 e
example : tests check_c45a9b0f604d_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第四十条（节选）　运输用于继续饲养或者屠宰的畜禽到达目的地后，货主或者承运人应当在三日内向启运地县级动物卫生监督机构报告；
事项发生阶段核对
-/
def check_f4d2cdaac189_40 : Rule :=
  ⟨"运输用于继续饲养或者屠宰的畜禽到达目的地", .after, "货主或者承运人", .duty, "在三日内向启运地县级动物卫生监督机构报告"⟩
theorem rule_f4d2cdaac189_40 (e : Evidence) :
    (review check_f4d2cdaac189_40 e = .missing ∨ review check_f4d2cdaac189_40 e = .prohibited) ↔
    conflict check_f4d2cdaac189_40 e := conflict_iff check_f4d2cdaac189_40 e
example : tests check_f4d2cdaac189_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第四十四条（节选）　社会信用信息公示期限届满未转为档案保存的，信用主体有权要求转为档案保存。
条件与规范方向核对
-/
def check_d26d6050f7b1_44 : Rule :=
  ⟨"社会信用信息公示期限届满未转为档案保存", .condition, "信用主体", .right, "要求转为档案保存"⟩
theorem rule_d26d6050f7b1_44 (e : Evidence) :
    (review check_d26d6050f7b1_44 e = .missing ∨ review check_d26d6050f7b1_44 e = .prohibited) ↔
    conflict check_d26d6050f7b1_44 e := conflict_iff check_d26d6050f7b1_44 e
example : tests check_d26d6050f7b1_44 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第十四条（节选）　机关、团体、企业事业单位主管负责人，发现本单位有赌博活动不制止、不报告的，视情节轻重可以由有关部门给予行政处分。
条件与规范方向核对
-/
def check_0c0869e07a9b_14 : Rule :=
  ⟨"机关、团体、企业事业单位主管负责人，发现本单位有赌博活动不制止、不报告", .condition, "视情节轻重", .option, "由有关部门给予行政处分"⟩
theorem rule_0c0869e07a9b_14 (e : Evidence) :
    (review check_0c0869e07a9b_14 e = .missing ∨ review check_0c0869e07a9b_14 e = .prohibited) ↔
    conflict check_0c0869e07a9b_14 e := conflict_iff check_0c0869e07a9b_14 e
example : tests check_0c0869e07a9b_14 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十九条（节选）　有独立生活能力的成年子女或者其他亲属要求老年人经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_74d5716a033c_19 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属要求老年人经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_74d5716a033c_19 (e : Evidence) :
    (review check_74d5716a033c_19 e = .missing ∨ review check_74d5716a033c_19 e = .prohibited) ↔
    conflict check_74d5716a033c_19 e := conflict_iff check_74d5716a033c_19 e
example : tests check_74d5716a033c_19 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第四十三条（节选）　县级以上人民代表大会常务委员会审议审计工作报告时，人民政府审计机关和问题突出的被审计单位及其主管部门负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_cf2a0aa1c7dd_43 : Rule :=
  ⟨"县级以上人民代表大会常务委员会审议审计工作报告", .during, "人民政府审计机关和问题突出的被审计单位及其主管部门负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_cf2a0aa1c7dd_43 (e : Evidence) :
    (review check_cf2a0aa1c7dd_43 e = .missing ∨ review check_cf2a0aa1c7dd_43 e = .prohibited) ↔
    conflict check_cf2a0aa1c7dd_43 e := conflict_iff check_cf2a0aa1c7dd_43 e
example : tests check_cf2a0aa1c7dd_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第四十七条（节选）　县级以上人民代表大会常务委员会在听取和审议人民政府关于审计查出问题整改情况的报告前，本级人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构应当组织开展对审计查出突出问题整改情况的跟踪调研，并提出跟踪调研报告，印发本级人民代表大会常务委员会会议参阅。
事项发生阶段核对
-/
def check_cf2a0aa1c7dd_47 : Rule :=
  ⟨"县级以上人民代表大会常务委员会在听取和审议人民政府关于审计查出问题整改情况的报告", .before, "本级人民代表大会有关专门委员会或者常务委员会预算审查监督工作机构", .duty, "组织开展对审计查出突出问题整改情况的跟踪调研，并提出跟踪调研报告，印发本级人民代表大会常务委员会会议参阅"⟩
theorem rule_cf2a0aa1c7dd_47 (e : Evidence) :
    (review check_cf2a0aa1c7dd_47 e = .missing ∨ review check_cf2a0aa1c7dd_47 e = .prohibited) ↔
    conflict check_cf2a0aa1c7dd_47 e := conflict_iff check_cf2a0aa1c7dd_47 e
example : tests check_cf2a0aa1c7dd_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第五十六条（节选）　违反本条例规定，造成高速公路及其附属设施或者他人损害的，应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_36a9e4726305_56 : Rule :=
  ⟨"违反本条例规定，造成高速公路及其附属设施或者他人损害", .condition, "", .duty, "依法承担赔偿责任"⟩
theorem rule_36a9e4726305_56 (e : Evidence) :
    (review check_36a9e4726305_56 e = .missing ∨ review check_36a9e4726305_56 e = .prohibited) ↔
    conflict check_36a9e4726305_56 e := conflict_iff check_36a9e4726305_56 e
example : tests check_36a9e4726305_56 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
