import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第三十二条（节选）　科学技术行政部门和其他有关部门工作人员在科技成果转化中玩忽职守、徇私舞弊的，由有关部门给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_ce65f8a77d3f_32 : Rule :=
  ⟨"科学技术行政部门和其他有关部门工作人员在科技成果转化中玩忽职守、徇私舞弊的", "由有关部门给予处分", .discipline⟩
theorem rule_ce65f8a77d3f_32 (e : Evidence) :
    inspectCase check_ce65f8a77d3f_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce65f8a77d3f_32.situation = .yes ∧ e.responseScope check_ce65f8a77d3f_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce65f8a77d3f_32.branch e = .yes ∧
    e.record check_ce65f8a77d3f_32.branch check_ce65f8a77d3f_32.response = .yes :=
  documented_iff check_ce65f8a77d3f_32 e
example : tests check_ce65f8a77d3f_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第二十六条（节选）　未取得营业执照而从事再生资源回收经营业务的，由市场监督管理部门依照国务院《无证无照经营查处办法》的规定予以处罚。
处罚条件及认定核对
-/
def check_365204189779_26 : Rule :=
  ⟨"未取得营业执照而从事再生资源回收经营业务的", "由市场监督管理部门依照国务院《无证无照经营查处办法》的规定予以处罚", .impose⟩
theorem rule_365204189779_26 (e : Evidence) :
    inspectCase check_365204189779_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_365204189779_26.situation = .yes ∧ e.responseScope check_365204189779_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_365204189779_26.branch e = .yes ∧
    e.record check_365204189779_26.branch check_365204189779_26.response = .yes :=
  documented_iff check_365204189779_26 e
example : tests check_365204189779_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第二十八条（节选）　违反本条例有关环境保护、市容环境卫生等管理规定的，由有关主管部门依法处罚。
处罚条件及认定核对
-/
def check_365204189779_28 : Rule :=
  ⟨"违反本条例有关环境保护、市容环境卫生等管理规定的", "由有关主管部门依法处罚", .impose⟩
theorem rule_365204189779_28 (e : Evidence) :
    inspectCase check_365204189779_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_365204189779_28.situation = .yes ∧ e.responseScope check_365204189779_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_365204189779_28.branch e = .yes ∧
    e.record check_365204189779_28.branch check_365204189779_28.response = .yes :=
  documented_iff check_365204189779_28 e
example : tests check_365204189779_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第六十二条（节选）　未按照规划要求和有关规定进行规划设计，或者为违法建设项目进行设计的，由城乡规划主管部门责令设计单位限期改正，没收违法收入，可以处违法建设部分的标准设计费百分之二十以上百分之一百以下的罚款，并可以由市城乡规划、建设主管部门按照职责分工，决定停止其二年以内在本市承担规划设计任务和参与建筑设计投标，并将处理决定抄送相关资质管理机构；对设计单位的直接责任人员，可以决定其停止二年以内在本市承担设计任务，并将处理决定抄送相关资格管理机构。
处罚条件及认定核对
-/
def check_052e8e0f0cf3_62 : Rule :=
  ⟨"未按照规划要求和有关规定进行规划设计，或者为违法建设项目进行设计的", "由城乡规划主管部门责令设计单位限期改正，没收违法收入，可以处违法建设部分的标准设计费百分之二十以上百分之一百以下的罚款，并可以由市城乡规划、建设主管部门按照职责分工，决定停止其二年以内在本市承担规划设计任务和参与建筑设计投标，并将处理决定抄送相关资质管理机构", .impose⟩
theorem rule_052e8e0f0cf3_62 (e : Evidence) :
    inspectCase check_052e8e0f0cf3_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_052e8e0f0cf3_62.situation = .yes ∧ e.responseScope check_052e8e0f0cf3_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_052e8e0f0cf3_62.branch e = .yes ∧
    e.record check_052e8e0f0cf3_62.branch check_052e8e0f0cf3_62.response = .yes :=
  documented_iff check_052e8e0f0cf3_62 e
example : tests check_052e8e0f0cf3_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第四十条（节选）　在公园内组织或者开展晨练、演出等活动，违反噪声污染防治规定的，依照《中华人民共和国生态环境法典》的规定实施处罚。
处理依据转引核对
-/
def check_2312fd1bb6b7_40 : Rule :=
  ⟨"在公园内组织或者开展晨练、演出等活动，违反噪声污染防治规定的", "依照《中华人民共和国生态环境法典》的规定实施处罚", .refer⟩
theorem rule_2312fd1bb6b7_40 (e : Evidence) :
    inspectCase check_2312fd1bb6b7_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2312fd1bb6b7_40.situation = .yes ∧ e.responseScope check_2312fd1bb6b7_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2312fd1bb6b7_40.branch e = .yes ∧
    e.record check_2312fd1bb6b7_40.branch check_2312fd1bb6b7_40.response = .yes :=
  documented_iff check_2312fd1bb6b7_40 e
example : tests check_2312fd1bb6b7_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第四十七条（节选）　单位或者个人违反本条例规定的，由有关主管部门依照有关法律、法规的规定予以处罚；造成山体、水体、农田、林地、湿地、绿地等生态要素破坏的，责令限期整改、恢复原状，并依法承担民事责任。
处罚条件及认定核对
-/
def check_2d0221cc7fc0_47 : Rule :=
  ⟨"单位或者个人违反本条例规定的", "由有关主管部门依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_2d0221cc7fc0_47 (e : Evidence) :
    inspectCase check_2d0221cc7fc0_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d0221cc7fc0_47.situation = .yes ∧ e.responseScope check_2d0221cc7fc0_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d0221cc7fc0_47.branch e = .yes ∧
    e.record check_2d0221cc7fc0_47.branch check_2d0221cc7fc0_47.response = .yes :=
  documented_iff check_2d0221cc7fc0_47 e
example : tests check_2d0221cc7fc0_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第三十三条（节选）　违反本条例，相关法律、法规有处理规定的，从其规定；没有处理规定的，依照本条例的规定予以处理。
处理依据转引核对
-/
def check_95f689ff31a6_33 : Rule :=
  ⟨"违反本条例，相关法律、法规有处理规定的", "从其规定", .refer⟩
theorem rule_95f689ff31a6_33 (e : Evidence) :
    inspectCase check_95f689ff31a6_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95f689ff31a6_33.situation = .yes ∧ e.responseScope check_95f689ff31a6_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95f689ff31a6_33.branch e = .yes ∧
    e.record check_95f689ff31a6_33.branch check_95f689ff31a6_33.response = .yes :=
  documented_iff check_95f689ff31a6_33 e
example : tests check_95f689ff31a6_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第四十七条（节选）　单位或者个人在工会审计活动中，违反国家法律，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_c6bac84f89d1_47 : Rule :=
  ⟨"单位或者个人在工会审计活动中，违反国家法律，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c6bac84f89d1_47 (e : Evidence) :
    inspectCase check_c6bac84f89d1_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6bac84f89d1_47.situation = .yes ∧ e.responseScope check_c6bac84f89d1_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6bac84f89d1_47.branch e = .yes ∧
    e.record check_c6bac84f89d1_47.branch check_c6bac84f89d1_47.response = .yes :=
  documented_iff check_c6bac84f89d1_47 e
example : tests check_c6bac84f89d1_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十五条（节选）　侵占、私分、挪用志愿服务经费的，依法追究相关人员和单位的法律责任。
追责前提及认定核对
-/
def check_365b5dc7a592_45 : Rule :=
  ⟨"侵占、私分、挪用志愿服务经费的", "依法追究相关人员和单位的法律责任", .liability⟩
theorem rule_365b5dc7a592_45 (e : Evidence) :
    inspectCase check_365b5dc7a592_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_365b5dc7a592_45.situation = .yes ∧ e.responseScope check_365b5dc7a592_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_365b5dc7a592_45.branch e = .yes ∧
    e.record check_365b5dc7a592_45.branch check_365b5dc7a592_45.response = .yes :=
  documented_iff check_365b5dc7a592_45 e
example : tests check_365b5dc7a592_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第五十二条（节选）　房屋主管部门和相关管理部门、街道办事处、乡（镇）人民政府工作人员在房屋安全管理工作中滥用职权、徇私舞弊或者不履行房屋使用安全监督管理职责的，按照有关规定给予行政处分。
处理依据转引核对
-/
def check_de65460be91e_52 : Rule :=
  ⟨"房屋主管部门和相关管理部门、街道办事处、乡（镇）人民政府工作人员在房屋安全管理工作中滥用职权、徇私舞弊或者不履行房屋使用安全监督管理职责的", "按照有关规定给予行政处分", .refer⟩
theorem rule_de65460be91e_52 (e : Evidence) :
    inspectCase check_de65460be91e_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_de65460be91e_52.situation = .yes ∧ e.responseScope check_de65460be91e_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_de65460be91e_52.branch e = .yes ∧
    e.record check_de65460be91e_52.branch check_de65460be91e_52.response = .yes :=
  documented_iff check_de65460be91e_52 e
example : tests check_de65460be91e_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第三十四条（节选）　国家机关及其工作人员违反本条例规定，不依法履行控制吸烟职责，或者滥用职权、徇私舞弊的，依法追究直接负责的主管人员和其他直接责任人员的责任。
追责前提及认定核对
-/
def check_a55396d5dbd2_34 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，不依法履行控制吸烟职责，或者滥用职权、徇私舞弊的", "依法追究直接负责的主管人员和其他直接责任人员的责任", .liability⟩
theorem rule_a55396d5dbd2_34 (e : Evidence) :
    inspectCase check_a55396d5dbd2_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a55396d5dbd2_34.situation = .yes ∧ e.responseScope check_a55396d5dbd2_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a55396d5dbd2_34.branch e = .yes ∧
    e.record check_a55396d5dbd2_34.branch check_a55396d5dbd2_34.response = .yes :=
  documented_iff check_a55396d5dbd2_34 e
example : tests check_a55396d5dbd2_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第十八条（节选）　未经批准进行临时建设、未按照批准内容进行临时建设或者临时建（构）筑物超过批准的使用期限不拆除的，由执法机关责令限期拆除，可以并处临时建设工程造价一倍的罚款。
责令事项及前提核对
-/
def check_382b34c31b66_18 : Rule :=
  ⟨"未经批准进行临时建设、未按照批准内容进行临时建设或者临时建（构）筑物超过批准的使用期限不拆除的", "由执法机关责令限期拆除，可以并处临时建设工程造价一倍的罚款", .rectify⟩
theorem rule_382b34c31b66_18 (e : Evidence) :
    inspectCase check_382b34c31b66_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_382b34c31b66_18.situation = .yes ∧ e.responseScope check_382b34c31b66_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_382b34c31b66_18.branch e = .yes ∧
    e.record check_382b34c31b66_18.branch check_382b34c31b66_18.response = .yes :=
  documented_iff check_382b34c31b66_18 e
example : tests check_382b34c31b66_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第三十一条（节选）　文化市场管理人员不履行管理职责，或玩忽职守、滥用职权、徇私枉法的，由所在单位或上级主管部门、监察部门给予处分；文化市场管理部门及其管理人员违反本办法造成文化经营单位或个人经济损失的，应承担赔偿责任；情节严重，构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_1ec5836c191b_31 : Rule :=
  ⟨"文化市场管理人员不履行管理职责，或玩忽职守、滥用职权、徇私枉法的", "由所在单位或上级主管部门、监察部门给予处分", .discipline⟩
theorem rule_1ec5836c191b_31 (e : Evidence) :
    inspectCase check_1ec5836c191b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ec5836c191b_31.situation = .yes ∧ e.responseScope check_1ec5836c191b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ec5836c191b_31.branch e = .yes ∧
    e.record check_1ec5836c191b_31.branch check_1ec5836c191b_31.response = .yes :=
  documented_iff check_1ec5836c191b_31 e
example : tests check_1ec5836c191b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第四十四条（节选）　有本条例第四十三条所列行为，情节严重且行为人拒不改正的，行政执法部门可以将行政处罚决定告知行为人所在单位或者居民委员会（村民委员会）。
处罚条件及认定核对
-/
def check_5d0326d43d71_44 : Rule :=
  ⟨"有本条例第四十三条所列行为，情节严重且行为人拒不改正的", "行政执法部门可以将行政处罚决定告知行为人所在单位或者居民委员会（村民委员会）", .impose⟩
theorem rule_5d0326d43d71_44 (e : Evidence) :
    inspectCase check_5d0326d43d71_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d0326d43d71_44.situation = .yes ∧ e.responseScope check_5d0326d43d71_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d0326d43d71_44.branch e = .yes ∧
    e.record check_5d0326d43d71_44.branch check_5d0326d43d71_44.response = .yes :=
  documented_iff check_5d0326d43d71_44 e
example : tests check_5d0326d43d71_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第二十五条（节选）　违反本条其他有关规定，档案法律、法规和国家、省市其他有关规定中有处罚规定的，从其规定。
处理依据转引核对
-/
def check_2b7db9dc2ddb_25 : Rule :=
  ⟨"违反本条其他有关规定，档案法律、法规和国家、省市其他有关规定中有处罚规定的", "从其规定", .refer⟩
theorem rule_2b7db9dc2ddb_25 (e : Evidence) :
    inspectCase check_2b7db9dc2ddb_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b7db9dc2ddb_25.situation = .yes ∧ e.responseScope check_2b7db9dc2ddb_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b7db9dc2ddb_25.branch e = .yes ∧
    e.record check_2b7db9dc2ddb_25.branch check_2b7db9dc2ddb_25.response = .yes :=
  documented_iff check_2b7db9dc2ddb_25 e
example : tests check_2b7db9dc2ddb_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第二十九条（节选）　违法开山采石的，由国土资源主管部门按照矿产资源管理法律法规的有关规定予以处罚。
处罚条件及认定核对
-/
def check_e86d94a9dbed_29 : Rule :=
  ⟨"违法开山采石的", "由国土资源主管部门按照矿产资源管理法律法规的有关规定予以处罚", .impose⟩
theorem rule_e86d94a9dbed_29 (e : Evidence) :
    inspectCase check_e86d94a9dbed_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e86d94a9dbed_29.situation = .yes ∧ e.responseScope check_e86d94a9dbed_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e86d94a9dbed_29.branch e = .yes ∧
    e.record check_e86d94a9dbed_29.branch check_e86d94a9dbed_29.response = .yes :=
  documented_iff check_e86d94a9dbed_29 e
example : tests check_e86d94a9dbed_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第三十一条（节选）　拒不改正的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚。
责令事项及前提核对
-/
def check_5f86a9b1f830_31 : Rule :=
  ⟨"拒不改正的", "可以自责令改正之日的次日起，按照原罚款数额按日连续处罚", .rectify⟩
theorem rule_5f86a9b1f830_31 (e : Evidence) :
    inspectCase check_5f86a9b1f830_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f86a9b1f830_31.situation = .yes ∧ e.responseScope check_5f86a9b1f830_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f86a9b1f830_31.branch e = .yes ∧
    e.record check_5f86a9b1f830_31.branch check_5f86a9b1f830_31.response = .yes :=
  documented_iff check_5f86a9b1f830_31 e
example : tests check_5f86a9b1f830_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第三十五条（节选）　湖泊保护责任单位不履行保护职责，由水行政主管部门责令其改正，并建议其上级主管部门或者监察机关对负有责任的领导人员和直接责任人员给予处分。
责令事项及前提核对
-/
def check_5f86a9b1f830_35 : Rule :=
  ⟨"湖泊保护责任单位不履行保护职责", "由水行政主管部门责令其改正，并建议其上级主管部门或者监察机关对负有责任的领导人员和直接责任人员给予处分", .rectify⟩
theorem rule_5f86a9b1f830_35 (e : Evidence) :
    inspectCase check_5f86a9b1f830_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f86a9b1f830_35.situation = .yes ∧ e.responseScope check_5f86a9b1f830_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f86a9b1f830_35.branch e = .yes ∧
    e.record check_5f86a9b1f830_35.branch check_5f86a9b1f830_35.response = .yes :=
  documented_iff check_5f86a9b1f830_35 e
example : tests check_5f86a9b1f830_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第十二条（节选）　违反本规定，生产、销售含磷洗涤用品的，由质量技术监督部门和工商行政管理部门按照各自职责，责令其停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以上三倍以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_4ed78de65167_12 : Rule :=
  ⟨"违反本规定，生产、销售含磷洗涤用品的", "由质量技术监督部门和工商行政管理部门按照各自职责，责令其停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以上三倍以下的罚款", .rectify⟩
theorem rule_4ed78de65167_12 (e : Evidence) :
    inspectCase check_4ed78de65167_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ed78de65167_12.situation = .yes ∧ e.responseScope check_4ed78de65167_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ed78de65167_12.branch e = .yes ∧
    e.record check_4ed78de65167_12.branch check_4ed78de65167_12.response = .yes :=
  documented_iff check_4ed78de65167_12 e
example : tests check_4ed78de65167_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第三十六条（节选）　未取得道路运输经营许可证，进行运送伤病员及家属的营运活动的，由道路运输管理机构按照《中华人民共和国道路运输条例》的有关规定予以处罚。
处罚条件及认定核对
-/
def check_be3d90d59304_36 : Rule :=
  ⟨"未取得道路运输经营许可证，进行运送伤病员及家属的营运活动的", "由道路运输管理机构按照《中华人民共和国道路运输条例》的有关规定予以处罚", .impose⟩
theorem rule_be3d90d59304_36 (e : Evidence) :
    inspectCase check_be3d90d59304_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_be3d90d59304_36.situation = .yes ∧ e.responseScope check_be3d90d59304_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_be3d90d59304_36.branch e = .yes ∧
    e.record check_be3d90d59304_36.branch check_be3d90d59304_36.response = .yes :=
  documented_iff check_be3d90d59304_36 e
example : tests check_be3d90d59304_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第二十条（节选）　国家机关、国有企业事业单位、人民团体发生职务犯罪案件，致使国家、集体财产和人民群众生命、财产遭受重大损失，或者造成恶劣影响的，由其上级或者主管部门给予直接负责的主管人员和其他直接责任人员行政处分。
处分对象及认定核对
-/
def check_2017ff9a155f_20 : Rule :=
  ⟨"国家机关、国有企业事业单位、人民团体发生职务犯罪案件，致使国家、集体财产和人民群众生命、财产遭受重大损失，或者造成恶劣影响的", "由其上级或者主管部门给予直接负责的主管人员和其他直接责任人员行政处分", .discipline⟩
theorem rule_2017ff9a155f_20 (e : Evidence) :
    inspectCase check_2017ff9a155f_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2017ff9a155f_20.situation = .yes ∧ e.responseScope check_2017ff9a155f_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2017ff9a155f_20.branch e = .yes ∧
    e.record check_2017ff9a155f_20.branch check_2017ff9a155f_20.response = .yes :=
  documented_iff check_2017ff9a155f_20 e
example : tests check_2017ff9a155f_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
