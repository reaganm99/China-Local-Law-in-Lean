import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第四十三条（节选）　违反本办法规定，农产品生产者、经营者造成消费者人身、财产损害的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_06422e514f3a_43 : Rule :=
  ⟨"违反本办法规定，农产品生产者、经营者造成消费者人身、财产损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_06422e514f3a_43 (e : Evidence) :
    inspectCase check_06422e514f3a_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06422e514f3a_43.situation = .yes ∧ e.responseScope check_06422e514f3a_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06422e514f3a_43.branch e = .yes ∧
    e.record check_06422e514f3a_43.branch check_06422e514f3a_43.response = .yes :=
  documented_iff check_06422e514f3a_43 e
example : tests check_06422e514f3a_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第四十四条（节选）　农业农村主管部门和其他相关部门工作人员滥用职权、玩忽职守、徇私舞弊的，由相关有权机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_06422e514f3a_44 : Rule :=
  ⟨"农业农村主管部门和其他相关部门工作人员滥用职权、玩忽职守、徇私舞弊的", "由相关有权机关依法给予处分", .discipline⟩
theorem rule_06422e514f3a_44 (e : Evidence) :
    inspectCase check_06422e514f3a_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06422e514f3a_44.situation = .yes ∧ e.responseScope check_06422e514f3a_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06422e514f3a_44.branch e = .yes ∧
    e.record check_06422e514f3a_44.branch check_06422e514f3a_44.response = .yes :=
  documented_iff check_06422e514f3a_44 e
example : tests check_06422e514f3a_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第五十一条（节选）　违反本办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位，进行打击报复的，由劳动行政部门责令改正、恢复原工作；造成损失的，给予赔偿。
责令事项及前提核对
-/
def check_14a8966173ab_51 : Rule :=
  ⟨"违反本办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位，进行打击报复的", "由劳动行政部门责令改正、恢复原工作", .rectify⟩
theorem rule_14a8966173ab_51 (e : Evidence) :
    inspectCase check_14a8966173ab_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14a8966173ab_51.situation = .yes ∧ e.responseScope check_14a8966173ab_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14a8966173ab_51.branch e = .yes ∧
    e.record check_14a8966173ab_51.branch check_14a8966173ab_51.response = .yes :=
  documented_iff check_14a8966173ab_51 e
example : tests check_14a8966173ab_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第五十二条（节选）　工会工作人员违反本办法规定，损害职工、工会或者用人单位权益的，由本级工会或者上级工会责令改正，予以处分；情节严重的，依照《中国工会章程》予以罢免；造成损失的应当承担赔偿责任；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_14a8966173ab_52 : Rule :=
  ⟨"工会工作人员违反本办法规定，损害职工、工会或者用人单位权益的", "由本级工会或者上级工会责令改正，予以处分", .rectify⟩
theorem rule_14a8966173ab_52 (e : Evidence) :
    inspectCase check_14a8966173ab_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14a8966173ab_52.situation = .yes ∧ e.responseScope check_14a8966173ab_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14a8966173ab_52.branch e = .yes ∧
    e.record check_14a8966173ab_52.branch check_14a8966173ab_52.response = .yes :=
  documented_iff check_14a8966173ab_52 e
example : tests check_14a8966173ab_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第三十条（节选）　国家机关工作人员玩忽职守或者滥用职权，致使归侨、侨眷合法权益受到损害的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_a65552261a7d_30 : Rule :=
  ⟨"国家机关工作人员玩忽职守或者滥用职权，致使归侨、侨眷合法权益受到损害的", "由其所在单位或者上级主管部门依法给予行政处分", .discipline⟩
theorem rule_a65552261a7d_30 (e : Evidence) :
    inspectCase check_a65552261a7d_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a65552261a7d_30.situation = .yes ∧ e.responseScope check_a65552261a7d_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a65552261a7d_30.branch e = .yes ∧
    e.record check_a65552261a7d_30.branch check_a65552261a7d_30.response = .yes :=
  documented_iff check_a65552261a7d_30 e
example : tests check_a65552261a7d_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第二十六条（节选）　违反本规定，负有报告义务的单位及其工作人员未履行报告义务造成严重后果的，由上级主管部门或者所在单位对直接负责的主管人员或者其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8c3e7e9b926d_26 : Rule :=
  ⟨"违反本规定，负有报告义务的单位及其工作人员未履行报告义务造成严重后果的", "由上级主管部门或者所在单位对直接负责的主管人员或者其他直接责任人员依法给予处分", .discipline⟩
theorem rule_8c3e7e9b926d_26 (e : Evidence) :
    inspectCase check_8c3e7e9b926d_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c3e7e9b926d_26.situation = .yes ∧ e.responseScope check_8c3e7e9b926d_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c3e7e9b926d_26.branch e = .yes ∧
    e.record check_8c3e7e9b926d_26.branch check_8c3e7e9b926d_26.response = .yes :=
  documented_iff check_8c3e7e9b926d_26 e
example : tests check_8c3e7e9b926d_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第二十七条（节选）　违反本规定的其他行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_8c3e7e9b926d_27 : Rule :=
  ⟨"违反本规定的其他行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_8c3e7e9b926d_27 (e : Evidence) :
    inspectCase check_8c3e7e9b926d_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c3e7e9b926d_27.situation = .yes ∧ e.responseScope check_8c3e7e9b926d_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c3e7e9b926d_27.branch e = .yes ∧
    e.record check_8c3e7e9b926d_27.branch check_8c3e7e9b926d_27.response = .yes :=
  documented_iff check_8c3e7e9b926d_27 e
example : tests check_8c3e7e9b926d_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第四十二条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_fba39083c630_42 : Rule :=
  ⟨"违反本办法规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_fba39083c630_42 (e : Evidence) :
    inspectCase check_fba39083c630_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fba39083c630_42.situation = .yes ∧ e.responseScope check_fba39083c630_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fba39083c630_42.branch e = .yes ∧
    e.record check_fba39083c630_42.branch check_fba39083c630_42.response = .yes :=
  documented_iff check_fba39083c630_42 e
example : tests check_fba39083c630_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第二十二条（节选）　违反本办法规定，采集发菜或者在水土流失重点预防区和重点治理区铲草皮、挖树兜、滥挖甘草、麻黄等的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，可以处五万元以下罚款。
责令事项及前提核对
-/
def check_3d1da0e2e8d2_22 : Rule :=
  ⟨"违反本办法规定，采集发菜或者在水土流失重点预防区和重点治理区铲草皮、挖树兜、滥挖甘草、麻黄等的", "由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，没收违法所得，并处违法所得一倍以上五倍以下罚款", .rectify⟩
theorem rule_3d1da0e2e8d2_22 (e : Evidence) :
    inspectCase check_3d1da0e2e8d2_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d1da0e2e8d2_22.situation = .yes ∧ e.responseScope check_3d1da0e2e8d2_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d1da0e2e8d2_22.branch e = .yes ∧
    e.record check_3d1da0e2e8d2_22.branch check_3d1da0e2e8d2_22.response = .yes :=
  documented_iff check_3d1da0e2e8d2_22 e
example : tests check_3d1da0e2e8d2_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第二十三条（节选）　违反本办法规定，在水土保持方案确定的专门存放地以外的区域倾倒砂、石、土、矸石、尾矿、废渣等的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清理，按照倾倒数量处每立方米十元以上二十元以下的罚款；逾期仍不清理的，县级以上人民政府水行政主管部门可以指定有清理能力的单位代为清理，所需费用由违法行为人承担。
责令事项及前提核对
-/
def check_3d1da0e2e8d2_23 : Rule :=
  ⟨"违反本办法规定，在水土保持方案确定的专门存放地以外的区域倾倒砂、石、土、矸石、尾矿、废渣等的", "由县级以上人民政府水行政主管部门责令停止违法行为，限期清理，按照倾倒数量处每立方米十元以上二十元以下的罚款", .rectify⟩
theorem rule_3d1da0e2e8d2_23 (e : Evidence) :
    inspectCase check_3d1da0e2e8d2_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d1da0e2e8d2_23.situation = .yes ∧ e.responseScope check_3d1da0e2e8d2_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d1da0e2e8d2_23.branch e = .yes ∧
    e.record check_3d1da0e2e8d2_23.branch check_3d1da0e2e8d2_23.response = .yes :=
  documented_iff check_3d1da0e2e8d2_23 e
example : tests check_3d1da0e2e8d2_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第二十四条（节选）　违反本办法规定，毁林、毁草开垦的，依照《中华人民共和国森林法》、《中华人民共和国草原法》的有关规定处罚。
处理依据转引核对
-/
def check_3d1da0e2e8d2_24 : Rule :=
  ⟨"违反本办法规定，毁林、毁草开垦的", "依照《中华人民共和国森林法》、《中华人民共和国草原法》的有关规定处罚", .refer⟩
theorem rule_3d1da0e2e8d2_24 (e : Evidence) :
    inspectCase check_3d1da0e2e8d2_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d1da0e2e8d2_24.situation = .yes ∧ e.responseScope check_3d1da0e2e8d2_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d1da0e2e8d2_24.branch e = .yes ∧
    e.record check_3d1da0e2e8d2_24.branch check_3d1da0e2e8d2_24.response = .yes :=
  documented_iff check_3d1da0e2e8d2_24 e
example : tests check_3d1da0e2e8d2_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第二十五条（节选）　水行政主管部门工作人员在水土保持工作中滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_3d1da0e2e8d2_25 : Rule :=
  ⟨"水行政主管部门工作人员在水土保持工作中滥用职权、徇私舞弊、玩忽职守的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3d1da0e2e8d2_25 (e : Evidence) :
    inspectCase check_3d1da0e2e8d2_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d1da0e2e8d2_25.situation = .yes ∧ e.responseScope check_3d1da0e2e8d2_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d1da0e2e8d2_25.branch e = .yes ∧
    e.record check_3d1da0e2e8d2_25.branch check_3d1da0e2e8d2_25.response = .yes :=
  documented_iff check_3d1da0e2e8d2_25 e
example : tests check_3d1da0e2e8d2_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第五十一条（节选）　违反本办法规定，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_0422c44dafe8_51 : Rule :=
  ⟨"违反本办法规定，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_0422c44dafe8_51 (e : Evidence) :
    inspectCase check_0422c44dafe8_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0422c44dafe8_51.situation = .yes ∧ e.responseScope check_0422c44dafe8_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0422c44dafe8_51.branch e = .yes ∧
    e.record check_0422c44dafe8_51.branch check_0422c44dafe8_51.response = .yes :=
  documented_iff check_0422c44dafe8_51 e
example : tests check_0422c44dafe8_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第四十三条（节选）　违反本办法第十三条、第十四条、第十五条、第十六条、第十七条、第十八条、第十九条、第二十二条、第二十三条、第三十条规定的，由矿山安全行政主管部门责令改正，可以处以矿山企业１千元以上２万元以下的罚款。
责令事项及前提核对
-/
def check_0e915245e41b_43 : Rule :=
  ⟨"违反本办法第十三条、第十四条、第十五条、第十六条、第十七条、第十八条、第十九条、第二十二条、第二十三条、第三十条规定的", "由矿山安全行政主管部门责令改正，可以处以矿山企业１千元以上２万元以下的罚款", .rectify⟩
theorem rule_0e915245e41b_43 (e : Evidence) :
    inspectCase check_0e915245e41b_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e915245e41b_43.situation = .yes ∧ e.responseScope check_0e915245e41b_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e915245e41b_43.branch e = .yes ∧
    e.record check_0e915245e41b_43.branch check_0e915245e41b_43.response = .yes :=
  documented_iff check_0e915245e41b_43 e
example : tests check_0e915245e41b_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第四十五条（节选）　矿山安全监督人员、安全管理人员和有关主管机关工作人员滥用职权、玩忽职守、徇私舞弊，未构成犯罪的，给予行政处分，并调离现岗位；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0e915245e41b_45 : Rule :=
  ⟨"矿山安全监督人员、安全管理人员和有关主管机关工作人员滥用职权、玩忽职守、徇私舞弊，未构成犯罪的", "给予行政处分，并调离现岗位", .discipline⟩
theorem rule_0e915245e41b_45 (e : Evidence) :
    inspectCase check_0e915245e41b_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e915245e41b_45.situation = .yes ∧ e.responseScope check_0e915245e41b_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e915245e41b_45.branch e = .yes ∧
    e.record check_0e915245e41b_45.branch check_0e915245e41b_45.response = .yes :=
  documented_iff check_0e915245e41b_45 e
example : tests check_0e915245e41b_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第二十三条（节选）　红十字会的工作人员在社会救助工作中，徇私舞弊、玩忽职守、索贿受贿，或者贪污、截留、挪用救灾款物的，按有关规定给予处分；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_e27477af83f1_23 : Rule :=
  ⟨"红十字会的工作人员在社会救助工作中，徇私舞弊、玩忽职守、索贿受贿，或者贪污、截留、挪用救灾款物的", "按有关规定给予处分", .refer⟩
theorem rule_e27477af83f1_23 (e : Evidence) :
    inspectCase check_e27477af83f1_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e27477af83f1_23.situation = .yes ∧ e.responseScope check_e27477af83f1_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e27477af83f1_23.branch e = .yes ∧
    e.record check_e27477af83f1_23.branch check_e27477af83f1_23.response = .yes :=
  documented_iff check_e27477af83f1_23 e
example : tests check_e27477af83f1_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十六条（节选）　违反本办法规定，生产、进口、销售不符合强制性能源效率标准的用能产品、设备的，由市场监督管理部门责令停止生产、进口、销售，没收违法生产、进口、销售的用能产品、设备和违法所得，并处违法所得一倍以上五倍以下罚款；情节严重的，依法吊销营业执照。
责令事项及前提核对
-/
def check_cc38368cd389_46 : Rule :=
  ⟨"违反本办法规定，生产、进口、销售不符合强制性能源效率标准的用能产品、设备的", "由市场监督管理部门责令停止生产、进口、销售，没收违法生产、进口、销售的用能产品、设备和违法所得，并处违法所得一倍以上五倍以下罚款", .rectify⟩
theorem rule_cc38368cd389_46 (e : Evidence) :
    inspectCase check_cc38368cd389_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc38368cd389_46.situation = .yes ∧ e.responseScope check_cc38368cd389_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc38368cd389_46.branch e = .yes ∧
    e.record check_cc38368cd389_46.branch check_cc38368cd389_46.response = .yes :=
  documented_iff check_cc38368cd389_46 e
example : tests check_cc38368cd389_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十七条（节选）　违反本办法规定，使用国家明令淘汰的用能设备、生产工艺的，由县级以上人民政府节能行政主管部门责令停止使用，没收用能设备；情节严重的，由县级以上人民政府节能行政主管部门报请本级人民政府按照规定的权限责令停业整顿或者关闭。
责令事项及前提核对
-/
def check_cc38368cd389_47 : Rule :=
  ⟨"违反本办法规定，使用国家明令淘汰的用能设备、生产工艺的", "由县级以上人民政府节能行政主管部门责令停止使用，没收用能设备", .rectify⟩
theorem rule_cc38368cd389_47 (e : Evidence) :
    inspectCase check_cc38368cd389_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc38368cd389_47.situation = .yes ∧ e.responseScope check_cc38368cd389_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc38368cd389_47.branch e = .yes ∧
    e.record check_cc38368cd389_47.branch check_cc38368cd389_47.response = .yes :=
  documented_iff check_cc38368cd389_47 e
example : tests check_cc38368cd389_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第五十条（节选）　违反本办法规定，设计、施工、监理单位违反建筑节能标准的，由建设行政主管部门责令改正，处十万元以上五十万元以下罚款；情节严重的，由颁发资质证书的部门降低资质等级或者依法吊销资质证书；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_cc38368cd389_50 : Rule :=
  ⟨"违反本办法规定，设计、施工、监理单位违反建筑节能标准的", "由建设行政主管部门责令改正，处十万元以上五十万元以下罚款", .rectify⟩
theorem rule_cc38368cd389_50 (e : Evidence) :
    inspectCase check_cc38368cd389_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc38368cd389_50.situation = .yes ∧ e.responseScope check_cc38368cd389_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc38368cd389_50.branch e = .yes ∧
    e.record check_cc38368cd389_50.branch check_cc38368cd389_50.response = .yes :=
  documented_iff check_cc38368cd389_50 e
example : tests check_cc38368cd389_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第五十三条（节选）　负责审批政府投资项目的机关对不符合强制性节能标准的项目予以批准建设的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_cc38368cd389_53 : Rule :=
  ⟨"负责审批政府投资项目的机关对不符合强制性节能标准的项目予以批准建设的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_cc38368cd389_53 (e : Evidence) :
    inspectCase check_cc38368cd389_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc38368cd389_53.situation = .yes ∧ e.responseScope check_cc38368cd389_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc38368cd389_53.branch e = .yes ∧
    e.record check_cc38368cd389_53.branch check_cc38368cd389_53.response = .yes :=
  documented_iff check_cc38368cd389_53 e
example : tests check_cc38368cd389_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第五十四条（节选）　国家工作人员在节能管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_cc38368cd389_54 : Rule :=
  ⟨"国家工作人员在节能管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_cc38368cd389_54 (e : Evidence) :
    inspectCase check_cc38368cd389_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc38368cd389_54.situation = .yes ∧ e.responseScope check_cc38368cd389_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc38368cd389_54.branch e = .yes ∧
    e.record check_cc38368cd389_54.branch check_cc38368cd389_54.response = .yes :=
  documented_iff check_cc38368cd389_54 e
example : tests check_cc38368cd389_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第二十条（节选）　对违反《集会游行示威法》和本办法的，依法追究集会、游行、示威的负责人或者直接责任人员的法律责任。
追责前提及认定核对
-/
def check_a9b58b671801_20 : Rule :=
  ⟨"对违反《集会游行示威法》和本办法的", "依法追究集会、游行、示威的负责人或者直接责任人员的法律责任", .liability⟩
theorem rule_a9b58b671801_20 (e : Evidence) :
    inspectCase check_a9b58b671801_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a9b58b671801_20.situation = .yes ∧ e.responseScope check_a9b58b671801_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a9b58b671801_20.branch e = .yes ∧
    e.record check_a9b58b671801_20.branch check_a9b58b671801_20.response = .yes :=
  documented_iff check_a9b58b671801_20 e
example : tests check_a9b58b671801_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十六条（节选）　审计机关核查社会审计机构出具的相关审计报告时，发现社会审计机构存在违反法律、法规或者执业准则等情况的，应当移送有关主管机关依法追究责任。
追责前提及认定核对
-/
def check_4fb2fbdb2a09_26 : Rule :=
  ⟨"审计机关核查社会审计机构出具的相关审计报告时，发现社会审计机构存在违反法律、法规或者执业准则等情况的", "应当移送有关主管机关依法追究责任", .liability⟩
theorem rule_4fb2fbdb2a09_26 (e : Evidence) :
    inspectCase check_4fb2fbdb2a09_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fb2fbdb2a09_26.situation = .yes ∧ e.responseScope check_4fb2fbdb2a09_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fb2fbdb2a09_26.branch e = .yes ∧
    e.record check_4fb2fbdb2a09_26.branch check_4fb2fbdb2a09_26.response = .yes :=
  documented_iff check_4fb2fbdb2a09_26 e
example : tests check_4fb2fbdb2a09_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十一条（节选）　法律、行政法规对被审计单位违反国家规定的财务收支行为处理、处罚另有规定的，从其规定。
处理依据转引核对
-/
def check_4fb2fbdb2a09_41 : Rule :=
  ⟨"法律、行政法规对被审计单位违反国家规定的财务收支行为处理、处罚另有规定的", "从其规定", .refer⟩
theorem rule_4fb2fbdb2a09_41 (e : Evidence) :
    inspectCase check_4fb2fbdb2a09_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fb2fbdb2a09_41.situation = .yes ∧ e.responseScope check_4fb2fbdb2a09_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fb2fbdb2a09_41.branch e = .yes ∧
    e.record check_4fb2fbdb2a09_41.branch check_4fb2fbdb2a09_41.response = .yes :=
  documented_iff check_4fb2fbdb2a09_41 e
example : tests check_4fb2fbdb2a09_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十四条（节选）　被审计单位的财政收支、财务收支违反法律、行政法规的规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_4fb2fbdb2a09_44 : Rule :=
  ⟨"被审计单位的财政收支、财务收支违反法律、行政法规的规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4fb2fbdb2a09_44 (e : Evidence) :
    inspectCase check_4fb2fbdb2a09_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fb2fbdb2a09_44.situation = .yes ∧ e.responseScope check_4fb2fbdb2a09_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fb2fbdb2a09_44.branch e = .yes ∧
    e.record check_4fb2fbdb2a09_44.branch check_4fb2fbdb2a09_44.response = .yes :=
  documented_iff check_4fb2fbdb2a09_44 e
example : tests check_4fb2fbdb2a09_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十八条（节选）　审计人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_4fb2fbdb2a09_48 : Rule :=
  ⟨"审计人员滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_4fb2fbdb2a09_48 (e : Evidence) :
    inspectCase check_4fb2fbdb2a09_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fb2fbdb2a09_48.situation = .yes ∧ e.responseScope check_4fb2fbdb2a09_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fb2fbdb2a09_48.branch e = .yes ∧
    e.record check_4fb2fbdb2a09_48.branch check_4fb2fbdb2a09_48.response = .yes :=
  documented_iff check_4fb2fbdb2a09_48 e
example : tests check_4fb2fbdb2a09_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四十一条（节选）　家庭服务经营者违反本条例第十条、第十四条、第十九条规定的，依照国家有关法律、法规的规定处理。
处理依据转引核对
-/
def check_0a83b2fe9373_41 : Rule :=
  ⟨"家庭服务经营者违反本条例第十条、第十四条、第十九条规定的", "依照国家有关法律、法规的规定处理", .refer⟩
theorem rule_0a83b2fe9373_41 (e : Evidence) :
    inspectCase check_0a83b2fe9373_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a83b2fe9373_41.situation = .yes ∧ e.responseScope check_0a83b2fe9373_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a83b2fe9373_41.branch e = .yes ∧
    e.record check_0a83b2fe9373_41.branch check_0a83b2fe9373_41.response = .yes :=
  documented_iff check_0a83b2fe9373_41 e
example : tests check_0a83b2fe9373_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四十二条（节选）　家庭服务消费者、家庭服务经营者、家庭服务人员有本条例第二十条、第三十一条、第三十二条规定情形的，依法承担违约责任或者赔偿责任。
追责前提及认定核对
-/
def check_0a83b2fe9373_42 : Rule :=
  ⟨"家庭服务消费者、家庭服务经营者、家庭服务人员有本条例第二十条、第三十一条、第三十二条规定情形的", "依法承担违约责任或者赔偿责任", .liability⟩
theorem rule_0a83b2fe9373_42 (e : Evidence) :
    inspectCase check_0a83b2fe9373_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a83b2fe9373_42.situation = .yes ∧ e.responseScope check_0a83b2fe9373_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a83b2fe9373_42.branch e = .yes ∧
    e.record check_0a83b2fe9373_42.branch check_0a83b2fe9373_42.response = .yes :=
  documented_iff check_0a83b2fe9373_42 e
example : tests check_0a83b2fe9373_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四十三条（节选）　中介组织及其执业人员违反本条例第二十二条、第二十三条规定，造成家庭服务人员或者家庭服务消费者合法权益损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
赔偿和致损归属核对
-/
def check_0a83b2fe9373_43 : Rule :=
  ⟨"中介组织及其执业人员违反本条例第二十二条、第二十三条规定，造成家庭服务人员或者家庭服务消费者合法权益损害的", "依法承担赔偿责任", .compensate⟩
theorem rule_0a83b2fe9373_43 (e : Evidence) :
    inspectCase check_0a83b2fe9373_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a83b2fe9373_43.situation = .yes ∧ e.responseScope check_0a83b2fe9373_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a83b2fe9373_43.branch e = .yes ∧
    e.record check_0a83b2fe9373_43.branch check_0a83b2fe9373_43.response = .yes :=
  documented_iff check_0a83b2fe9373_43 e
example : tests check_0a83b2fe9373_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四十五条（节选）　家庭服务经营者指派的家庭服务人员因执行工作任务，造成家庭服务消费者或者第三人损害的，由家庭服务经营者依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_0a83b2fe9373_45 : Rule :=
  ⟨"家庭服务经营者指派的家庭服务人员因执行工作任务，造成家庭服务消费者或者第三人损害的", "由家庭服务经营者依法承担赔偿责任", .compensate⟩
theorem rule_0a83b2fe9373_45 (e : Evidence) :
    inspectCase check_0a83b2fe9373_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a83b2fe9373_45.situation = .yes ∧ e.responseScope check_0a83b2fe9373_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a83b2fe9373_45.branch e = .yes ∧
    e.record check_0a83b2fe9373_45.branch check_0a83b2fe9373_45.response = .yes :=
  documented_iff check_0a83b2fe9373_45 e
example : tests check_0a83b2fe9373_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第四十六条（节选）　商务、人力资源和社会保障、工商等有关部门及其工作人员，玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0a83b2fe9373_46 : Rule :=
  ⟨"商务、人力资源和社会保障、工商等有关部门及其工作人员，玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_0a83b2fe9373_46 (e : Evidence) :
    inspectCase check_0a83b2fe9373_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a83b2fe9373_46.situation = .yes ∧ e.responseScope check_0a83b2fe9373_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a83b2fe9373_46.branch e = .yes ∧
    e.record check_0a83b2fe9373_46.branch check_0a83b2fe9373_46.response = .yes :=
  documented_iff check_0a83b2fe9373_46 e
example : tests check_0a83b2fe9373_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第三十条（节选）　（四）违反本条例第十九条第三项、第四项规定的，由文物主管部门没收违法工具和制品，处二千元以上一万元以下罚款。
处罚条件及认定核对
-/
def check_67b64eb1b442_30 : Rule :=
  ⟨"（四）违反本条例第十九条第三项、第四项规定的", "由文物主管部门没收违法工具和制品，处二千元以上一万元以下罚款", .impose⟩
theorem rule_67b64eb1b442_30 (e : Evidence) :
    inspectCase check_67b64eb1b442_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67b64eb1b442_30.situation = .yes ∧ e.responseScope check_67b64eb1b442_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67b64eb1b442_30.branch e = .yes ∧
    e.record check_67b64eb1b442_30.branch check_67b64eb1b442_30.response = .yes :=
  documented_iff check_67b64eb1b442_30 e
example : tests check_67b64eb1b442_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第三十二条（节选）　文物主管部门及其所属文物管理机构工作人员违反本条例规定，不依法履行职责，有玩忽职守、滥用职权、徇私舞弊等行为的，依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象及认定核对
-/
def check_67b64eb1b442_32 : Rule :=
  ⟨"文物主管部门及其所属文物管理机构工作人员违反本条例规定，不依法履行职责，有玩忽职守、滥用职权、徇私舞弊等行为的", "依法对直接负责的主管人员和其他直接责任人员给予处分", .discipline⟩
theorem rule_67b64eb1b442_32 (e : Evidence) :
    inspectCase check_67b64eb1b442_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67b64eb1b442_32.situation = .yes ∧ e.responseScope check_67b64eb1b442_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67b64eb1b442_32.branch e = .yes ∧
    e.record check_67b64eb1b442_32.branch check_67b64eb1b442_32.response = .yes :=
  documented_iff check_67b64eb1b442_32 e
example : tests check_67b64eb1b442_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十六条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_788d88d6087e_46 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_788d88d6087e_46 (e : Evidence) :
    inspectCase check_788d88d6087e_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_788d88d6087e_46.situation = .yes ∧ e.responseScope check_788d88d6087e_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_788d88d6087e_46.branch e = .yes ∧
    e.record check_788d88d6087e_46.branch check_788d88d6087e_46.response = .yes :=
  documented_iff check_788d88d6087e_46 e
example : tests check_788d88d6087e_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五十七条（节选）　施工单位不履行保修义务或者拖延履行保修义务的，责令改正，可以处十万元以上二十万元以下的罚款，并对在保修期内因质量缺陷造成的损失依法承担赔偿责任。
责令事项及前提核对
-/
def check_270a545e5fe5_57 : Rule :=
  ⟨"施工单位不履行保修义务或者拖延履行保修义务的", "责令改正，可以处十万元以上二十万元以下的罚款，并对在保修期内因质量缺陷造成的损失依法承担赔偿责任", .rectify⟩
theorem rule_270a545e5fe5_57 (e : Evidence) :
    inspectCase check_270a545e5fe5_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_270a545e5fe5_57.situation = .yes ∧ e.responseScope check_270a545e5fe5_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_270a545e5fe5_57.branch e = .yes ∧
    e.record check_270a545e5fe5_57.branch check_270a545e5fe5_57.response = .yes :=
  documented_iff check_270a545e5fe5_57 e
example : tests check_270a545e5fe5_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第六十二条（节选）　国家机关工作人员在建筑活动监督管理中，滥用职权，玩忽职守，徇私舞弊的，由相关有权机关给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_270a545e5fe5_62 : Rule :=
  ⟨"国家机关工作人员在建筑活动监督管理中，滥用职权，玩忽职守，徇私舞弊的", "由相关有权机关给予处分", .discipline⟩
theorem rule_270a545e5fe5_62 (e : Evidence) :
    inspectCase check_270a545e5fe5_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_270a545e5fe5_62.situation = .yes ∧ e.responseScope check_270a545e5fe5_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_270a545e5fe5_62.branch e = .yes ∧
    e.record check_270a545e5fe5_62.branch check_270a545e5fe5_62.response = .yes :=
  documented_iff check_270a545e5fe5_62 e
example : tests check_270a545e5fe5_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第六十三条（节选）　建设、勘察、设计、施工、工程监理、中介服务机构及其工作人员，违反本条例规定，造成工程质量损失的，由责任方依法承担赔偿责任或者连带赔偿责任。
赔偿和致损归属核对
-/
def check_270a545e5fe5_63 : Rule :=
  ⟨"建设、勘察、设计、施工、工程监理、中介服务机构及其工作人员，违反本条例规定，造成工程质量损失的", "由责任方依法承担赔偿责任或者连带赔偿责任", .compensate⟩
theorem rule_270a545e5fe5_63 (e : Evidence) :
    inspectCase check_270a545e5fe5_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_270a545e5fe5_63.situation = .yes ∧ e.responseScope check_270a545e5fe5_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_270a545e5fe5_63.branch e = .yes ∧
    e.record check_270a545e5fe5_63.branch check_270a545e5fe5_63.response = .yes :=
  documented_iff check_270a545e5fe5_63 e
example : tests check_270a545e5fe5_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第六十四条（节选）　违反本条例规定，对不具备相应资质等级的单位颁发该等级资质证书的，由其上级机关责令收回，对直接负责的主管人员和其他责任人员给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_270a545e5fe5_64 : Rule :=
  ⟨"违反本条例规定，对不具备相应资质等级的单位颁发该等级资质证书的", "由其上级机关责令收回，对直接负责的主管人员和其他责任人员给予处分", .discipline⟩
theorem rule_270a545e5fe5_64 (e : Evidence) :
    inspectCase check_270a545e5fe5_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_270a545e5fe5_64.situation = .yes ∧ e.responseScope check_270a545e5fe5_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_270a545e5fe5_64.branch e = .yes ∧
    e.record check_270a545e5fe5_64.branch check_270a545e5fe5_64.response = .yes :=
  documented_iff check_270a545e5fe5_64 e
example : tests check_270a545e5fe5_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十六条（节选）　违反本条例规定，相互串通、弄虚作假、高估冒算的，由县级以上人民政府建设行政主管部门责令改正，没收违法所得，处以一万元以上十万元以下罚款；情节严重的，依法降低其资质等级或者吊销其资质证书。
责令事项及前提核对
-/
def check_dc8ed44634e3_36 : Rule :=
  ⟨"违反本条例规定，相互串通、弄虚作假、高估冒算的", "由县级以上人民政府建设行政主管部门责令改正，没收违法所得，处以一万元以上十万元以下罚款", .rectify⟩
theorem rule_dc8ed44634e3_36 (e : Evidence) :
    inspectCase check_dc8ed44634e3_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc8ed44634e3_36.situation = .yes ∧ e.responseScope check_dc8ed44634e3_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc8ed44634e3_36.branch e = .yes ∧
    e.record check_dc8ed44634e3_36.branch check_dc8ed44634e3_36.response = .yes :=
  documented_iff check_dc8ed44634e3_36 e
example : tests check_dc8ed44634e3_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十七条（节选）　违反本条例规定，设计单位擅自提高或者降低定额标准编制投资估算、初步设计概算的，由原审批行政主管部门责令改正，没收违法所得，处以该建设工程总设计费百分之十的罚款；拒不改正的，依法降低其资质等级或者吊销资质证书。
责令事项及前提核对
-/
def check_dc8ed44634e3_37 : Rule :=
  ⟨"违反本条例规定，设计单位擅自提高或者降低定额标准编制投资估算、初步设计概算的", "由原审批行政主管部门责令改正，没收违法所得，处以该建设工程总设计费百分之十的罚款", .rectify⟩
theorem rule_dc8ed44634e3_37 (e : Evidence) :
    inspectCase check_dc8ed44634e3_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc8ed44634e3_37.situation = .yes ∧ e.responseScope check_dc8ed44634e3_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc8ed44634e3_37.branch e = .yes ∧
    e.record check_dc8ed44634e3_37.branch check_dc8ed44634e3_37.response = .yes :=
  documented_iff check_dc8ed44634e3_37 e
example : tests check_dc8ed44634e3_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十八条（节选）　违反本条例规定，建设单位、施工企业擅自提高或者降低定额标准编制建设工程项目预算、结算的，由县级以上人民政府建设行政主管部门责令改正，没收违法所得，处以一万元以上十万元以下罚款；拒不改正的，依法降低其资质等级或者吊销资质证书。
责令事项及前提核对
-/
def check_dc8ed44634e3_38 : Rule :=
  ⟨"违反本条例规定，建设单位、施工企业擅自提高或者降低定额标准编制建设工程项目预算、结算的", "由县级以上人民政府建设行政主管部门责令改正，没收违法所得，处以一万元以上十万元以下罚款", .rectify⟩
theorem rule_dc8ed44634e3_38 (e : Evidence) :
    inspectCase check_dc8ed44634e3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc8ed44634e3_38.situation = .yes ∧ e.responseScope check_dc8ed44634e3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc8ed44634e3_38.branch e = .yes ∧
    e.record check_dc8ed44634e3_38.branch check_dc8ed44634e3_38.response = .yes :=
  documented_iff check_dc8ed44634e3_38 e
example : tests check_dc8ed44634e3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十九条（节选）　违反本条例规定，工程造价咨询企业有第二十九条第一项、第三项规定行为之一的，由县级以上人民政府建设行政主管部门责令改正，没收违法所得，处以一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_dc8ed44634e3_39 : Rule :=
  ⟨"违反本条例规定，工程造价咨询企业有第二十九条第一项、第三项规定行为之一的", "由县级以上人民政府建设行政主管部门责令改正，没收违法所得，处以一万元以上五万元以下罚款", .rectify⟩
theorem rule_dc8ed44634e3_39 (e : Evidence) :
    inspectCase check_dc8ed44634e3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc8ed44634e3_39.situation = .yes ∧ e.responseScope check_dc8ed44634e3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc8ed44634e3_39.branch e = .yes ∧
    e.record check_dc8ed44634e3_39.branch check_dc8ed44634e3_39.response = .yes :=
  documented_iff check_dc8ed44634e3_39 e
example : tests check_dc8ed44634e3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第四十条（节选）　违反本条例规定，注册造价工程师有第三十条规定行为之一的，由县级以上人民政府建设行政主管部门责令改正，没收违法所得，处以五千元以上三万元以下罚款；情节严重的，依法吊销注册造价工程师资格证书。
责令事项及前提核对
-/
def check_dc8ed44634e3_40 : Rule :=
  ⟨"违反本条例规定，注册造价工程师有第三十条规定行为之一的", "由县级以上人民政府建设行政主管部门责令改正，没收违法所得，处以五千元以上三万元以下罚款", .rectify⟩
theorem rule_dc8ed44634e3_40 (e : Evidence) :
    inspectCase check_dc8ed44634e3_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc8ed44634e3_40.situation = .yes ∧ e.responseScope check_dc8ed44634e3_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc8ed44634e3_40.branch e = .yes ∧
    e.record check_dc8ed44634e3_40.branch check_dc8ed44634e3_40.response = .yes :=
  documented_iff check_dc8ed44634e3_40 e
example : tests check_dc8ed44634e3_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第四十一条（节选）　建设行政主管部门以及相关行政主管部门及其工作人员，在建设工程造价及其监督管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_dc8ed44634e3_41 : Rule :=
  ⟨"建设行政主管部门以及相关行政主管部门及其工作人员，在建设工程造价及其监督管理工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_dc8ed44634e3_41 (e : Evidence) :
    inspectCase check_dc8ed44634e3_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc8ed44634e3_41.situation = .yes ∧ e.responseScope check_dc8ed44634e3_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc8ed44634e3_41.branch e = .yes ∧
    e.record check_dc8ed44634e3_41.branch check_dc8ed44634e3_41.response = .yes :=
  documented_iff check_dc8ed44634e3_41 e
example : tests check_dc8ed44634e3_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二十六条（节选）　违反本条例第十八条第二款或者第十九条第一项规定的，由引黄古灌区遗产所在地县级以上人民政府水行政主管部门或者有执法权的水工程管理机构依据职权责令停止违法行为、限期改正；逾期不改正的，处以五百元以上五千元以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_12ea20c4d814_26 : Rule :=
  ⟨"违反本条例第十八条第二款或者第十九条第一项规定的", "由引黄古灌区遗产所在地县级以上人民政府水行政主管部门或者有执法权的水工程管理机构依据职权责令停止违法行为、限期改正", .rectify⟩
theorem rule_12ea20c4d814_26 (e : Evidence) :
    inspectCase check_12ea20c4d814_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12ea20c4d814_26.situation = .yes ∧ e.responseScope check_12ea20c4d814_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12ea20c4d814_26.branch e = .yes ∧
    e.record check_12ea20c4d814_26.branch check_12ea20c4d814_26.response = .yes :=
  documented_iff check_12ea20c4d814_26 e
example : tests check_12ea20c4d814_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二十八条（节选）　水行政主管部门、水工程管理机构及其工作人员在引黄古灌区遗产保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_12ea20c4d814_28 : Rule :=
  ⟨"水行政主管部门、水工程管理机构及其工作人员在引黄古灌区遗产保护工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_12ea20c4d814_28 (e : Evidence) :
    inspectCase check_12ea20c4d814_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12ea20c4d814_28.situation = .yes ∧ e.responseScope check_12ea20c4d814_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12ea20c4d814_28.branch e = .yes ∧
    e.record check_12ea20c4d814_28.branch check_12ea20c4d814_28.response = .yes :=
  documented_iff check_12ea20c4d814_28 e
example : tests check_12ea20c4d814_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚的，从其规定；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_2e6d9f9fe35d_40 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有行政处罚的", "从其规定", .refer⟩
theorem rule_2e6d9f9fe35d_40 (e : Evidence) :
    inspectCase check_2e6d9f9fe35d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e6d9f9fe35d_40.situation = .yes ∧ e.responseScope check_2e6d9f9fe35d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e6d9f9fe35d_40.branch e = .yes ∧
    e.record check_2e6d9f9fe35d_40.branch check_2e6d9f9fe35d_40.response = .yes :=
  documented_iff check_2e6d9f9fe35d_40 e
example : tests check_2e6d9f9fe35d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三十四条（节选）　违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_2ee503995010_34 : Rule :=
  ⟨"违反本条例规定的行为，有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_2ee503995010_34 (e : Evidence) :
    inspectCase check_2ee503995010_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ee503995010_34.situation = .yes ∧ e.responseScope check_2ee503995010_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ee503995010_34.branch e = .yes ∧
    e.record check_2ee503995010_34.branch check_2ee503995010_34.response = .yes :=
  documented_iff check_2ee503995010_34 e
example : tests check_2ee503995010_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_7d1cdf90eea6_56 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_7d1cdf90eea6_56 (e : Evidence) :
    inspectCase check_7d1cdf90eea6_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7d1cdf90eea6_56.situation = .yes ∧ e.responseScope check_7d1cdf90eea6_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7d1cdf90eea6_56.branch e = .yes ∧
    e.record check_7d1cdf90eea6_56.branch check_7d1cdf90eea6_56.response = .yes :=
  documented_iff check_7d1cdf90eea6_56 e
example : tests check_7d1cdf90eea6_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十六条（节选）　违反本条例规定，侵占、破坏水源和抗旱防汛设施的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处以一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_d4cfe08f06ad_36 : Rule :=
  ⟨"违反本条例规定，侵占、破坏水源和抗旱防汛设施的", "由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处以一万元以上五万元以下的罚款", .rectify⟩
theorem rule_d4cfe08f06ad_36 (e : Evidence) :
    inspectCase check_d4cfe08f06ad_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4cfe08f06ad_36.situation = .yes ∧ e.responseScope check_d4cfe08f06ad_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4cfe08f06ad_36.branch e = .yes ∧
    e.record check_d4cfe08f06ad_36.branch check_d4cfe08f06ad_36.response = .yes :=
  documented_iff check_d4cfe08f06ad_36 e
example : tests check_d4cfe08f06ad_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第二十二条（节选）　违反本条例规定，擅自印制、销毁或者转借、串用、代开、买卖、伪造、使用伪造财政收入票据的，由县级以上人民政府财政部门销毁非法印制的票据，没收违法所得，对单位处以五千元以上十万元以下罚款；对直接负责的主管人员和其他直接责任人员处以三千元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_fbc7bc9088fc_22 : Rule :=
  ⟨"违反本条例规定，擅自印制、销毁或者转借、串用、代开、买卖、伪造、使用伪造财政收入票据的", "由县级以上人民政府财政部门销毁非法印制的票据，没收违法所得，对单位处以五千元以上十万元以下罚款", .impose⟩
theorem rule_fbc7bc9088fc_22 (e : Evidence) :
    inspectCase check_fbc7bc9088fc_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbc7bc9088fc_22.situation = .yes ∧ e.responseScope check_fbc7bc9088fc_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbc7bc9088fc_22.branch e = .yes ∧
    e.record check_fbc7bc9088fc_22.branch check_fbc7bc9088fc_22.response = .yes :=
  documented_iff check_fbc7bc9088fc_22 e
example : tests check_fbc7bc9088fc_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第二十三条（节选）　违反本条例规定，隐瞒、截留、滞留、挤占、坐支、挪用、私分或者变相私分非税收入资金的，由县级以上人民政府财政部门收缴应当上缴的非税收入，责令退还违法所得。
责令事项及前提核对
-/
def check_fbc7bc9088fc_23 : Rule :=
  ⟨"违反本条例规定，隐瞒、截留、滞留、挤占、坐支、挪用、私分或者变相私分非税收入资金的", "由县级以上人民政府财政部门收缴应当上缴的非税收入，责令退还违法所得", .rectify⟩
theorem rule_fbc7bc9088fc_23 (e : Evidence) :
    inspectCase check_fbc7bc9088fc_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbc7bc9088fc_23.situation = .yes ∧ e.responseScope check_fbc7bc9088fc_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbc7bc9088fc_23.branch e = .yes ∧
    e.record check_fbc7bc9088fc_23.branch check_fbc7bc9088fc_23.response = .yes :=
  documented_iff check_fbc7bc9088fc_23 e
example : tests check_fbc7bc9088fc_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第二十四条（节选）　财政部门和其他相关部门的工作人员在非税收入管理工作中，玩忽职守、徇私舞弊、滥用职权的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_fbc7bc9088fc_24 : Rule :=
  ⟨"财政部门和其他相关部门的工作人员在非税收入管理工作中，玩忽职守、徇私舞弊、滥用职权的", "由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_fbc7bc9088fc_24 (e : Evidence) :
    inspectCase check_fbc7bc9088fc_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbc7bc9088fc_24.situation = .yes ∧ e.responseScope check_fbc7bc9088fc_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbc7bc9088fc_24.branch e = .yes ∧
    e.record check_fbc7bc9088fc_24.branch check_fbc7bc9088fc_24.response = .yes :=
  documented_iff check_fbc7bc9088fc_24 e
example : tests check_fbc7bc9088fc_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第十七条（节选）　违反本条例第十二条第一款规定，禁止现场搅拌混凝土和砂浆区域范围内的工程建设项目，不具备规定情形进行现场搅拌的，由县级以上人民政府散装水泥主管部门责令限期改正；逾期不改正的，处以五千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_d29709da019b_17 : Rule :=
  ⟨"违反本条例第十二条第一款规定，禁止现场搅拌混凝土和砂浆区域范围内的工程建设项目，不具备规定情形进行现场搅拌的", "由县级以上人民政府散装水泥主管部门责令限期改正", .rectify⟩
theorem rule_d29709da019b_17 (e : Evidence) :
    inspectCase check_d29709da019b_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d29709da019b_17.situation = .yes ∧ e.responseScope check_d29709da019b_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d29709da019b_17.branch e = .yes ∧
    e.record check_d29709da019b_17.branch check_d29709da019b_17.response = .yes :=
  documented_iff check_d29709da019b_17 e
example : tests check_d29709da019b_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第十八条（节选）　散装水泥主管部门和其他相关部门的工作人员在散装水泥、预拌混凝土、预拌砂浆推广应用的监督管理工作中，玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d29709da019b_18 : Rule :=
  ⟨"散装水泥主管部门和其他相关部门的工作人员在散装水泥、预拌混凝土、预拌砂浆推广应用的监督管理工作中，玩忽职守、滥用职权、徇私舞弊的", "由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_d29709da019b_18 (e : Evidence) :
    inspectCase check_d29709da019b_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d29709da019b_18.situation = .yes ∧ e.responseScope check_d29709da019b_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d29709da019b_18.branch e = .yes ∧
    e.record check_d29709da019b_18.branch check_d29709da019b_18.response = .yes :=
  documented_iff check_d29709da019b_18 e
example : tests check_d29709da019b_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第五十五条（节选）　违反本条例，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_a517d136b85e_55 : Rule :=
  ⟨"违反本条例，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_a517d136b85e_55 (e : Evidence) :
    inspectCase check_a517d136b85e_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a517d136b85e_55.situation = .yes ∧ e.responseScope check_a517d136b85e_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a517d136b85e_55.branch e = .yes ∧
    e.record check_a517d136b85e_55.branch check_a517d136b85e_55.response = .yes :=
  documented_iff check_a517d136b85e_55 e
example : tests check_a517d136b85e_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第二十二条（节选）　负有机动车和非道路移动机械排放污染监督管理职责的部门及其工作人员，滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_5131b4984288_22 : Rule :=
  ⟨"负有机动车和非道路移动机械排放污染监督管理职责的部门及其工作人员，滥用职权、玩忽职守、徇私舞弊、弄虚作假的", "依法给予处分", .discipline⟩
theorem rule_5131b4984288_22 (e : Evidence) :
    inspectCase check_5131b4984288_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5131b4984288_22.situation = .yes ∧ e.responseScope check_5131b4984288_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5131b4984288_22.branch e = .yes ∧
    e.record check_5131b4984288_22.branch check_5131b4984288_22.response = .yes :=
  documented_iff check_5131b4984288_22 e
example : tests check_5131b4984288_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第二十四条（节选）　违反本条例规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，处每辆五千元的罚款。
责令事项及前提核对
-/
def check_5131b4984288_24 : Rule :=
  ⟨"违反本条例规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的", "由生态环境主管部门责令改正，处每辆五千元的罚款", .rectify⟩
theorem rule_5131b4984288_24 (e : Evidence) :
    inspectCase check_5131b4984288_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5131b4984288_24.situation = .yes ∧ e.responseScope check_5131b4984288_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5131b4984288_24.branch e = .yes ∧
    e.record check_5131b4984288_24.branch check_5131b4984288_24.response = .yes :=
  documented_iff check_5131b4984288_24 e
example : tests check_5131b4984288_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第五十一条（节选）　违反本条例规定，伪造枸杞原料的原始记录、生产记录、产地，以及伪造或者冒用他人厂名、厂址的，由县级以上人民政府市场监督管理部门责令改正，没收违法生产、加工的枸杞及其制品，并处违法生产、加工的枸杞及其制品货值金额等值以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_acb9fa39af93_51 : Rule :=
  ⟨"违反本条例规定，伪造枸杞原料的原始记录、生产记录、产地，以及伪造或者冒用他人厂名、厂址的", "由县级以上人民政府市场监督管理部门责令改正，没收违法生产、加工的枸杞及其制品，并处违法生产、加工的枸杞及其制品货值金额等值以下的罚款", .rectify⟩
theorem rule_acb9fa39af93_51 (e : Evidence) :
    inspectCase check_acb9fa39af93_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_acb9fa39af93_51.situation = .yes ∧ e.responseScope check_acb9fa39af93_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_acb9fa39af93_51.branch e = .yes ∧
    e.record check_acb9fa39af93_51.branch check_acb9fa39af93_51.response = .yes :=
  documented_iff check_acb9fa39af93_51 e
example : tests check_acb9fa39af93_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第五十三条（节选）　县级以上人民政府林业草原（枸杞）管理部门和其他有关部门的工作人员在枸杞产业发展工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_acb9fa39af93_53 : Rule :=
  ⟨"县级以上人民政府林业草原（枸杞）管理部门和其他有关部门的工作人员在枸杞产业发展工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_acb9fa39af93_53 (e : Evidence) :
    inspectCase check_acb9fa39af93_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_acb9fa39af93_53.situation = .yes ∧ e.responseScope check_acb9fa39af93_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_acb9fa39af93_53.branch e = .yes ∧
    e.record check_acb9fa39af93_53.branch check_acb9fa39af93_53.response = .yes :=
  documented_iff check_acb9fa39af93_53 e
example : tests check_acb9fa39af93_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第五十四条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_acb9fa39af93_54 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_acb9fa39af93_54 (e : Evidence) :
    inspectCase check_acb9fa39af93_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_acb9fa39af93_54.situation = .yes ∧ e.responseScope check_acb9fa39af93_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_acb9fa39af93_54.branch e = .yes ∧
    e.record check_acb9fa39af93_54.branch check_acb9fa39af93_54.response = .yes :=
  documented_iff check_acb9fa39af93_54 e
example : tests check_acb9fa39af93_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十九条（节选）　档案主管部门和其他有关单位及其工作人员违反本条例规定，未依法履行档案监督管理职责或者玩忽职守，造成档案损毁、灭失的，由县级以上档案主管部门、有关机关对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_ebb54f093d10_49 : Rule :=
  ⟨"档案主管部门和其他有关单位及其工作人员违反本条例规定，未依法履行档案监督管理职责或者玩忽职守，造成档案损毁、灭失的", "由县级以上档案主管部门、有关机关对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_ebb54f093d10_49 (e : Evidence) :
    inspectCase check_ebb54f093d10_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ebb54f093d10_49.situation = .yes ∧ e.responseScope check_ebb54f093d10_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ebb54f093d10_49.branch e = .yes ∧
    e.record check_ebb54f093d10_49.branch check_ebb54f093d10_49.response = .yes :=
  documented_iff check_ebb54f093d10_49 e
example : tests check_ebb54f093d10_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
处理依据转引核对
-/
def check_ebb54f093d10_50 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处理规定的", "从其规定", .refer⟩
theorem rule_ebb54f093d10_50 (e : Evidence) :
    inspectCase check_ebb54f093d10_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ebb54f093d10_50.situation = .yes ∧ e.responseScope check_ebb54f093d10_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ebb54f093d10_50.branch e = .yes ∧
    e.record check_ebb54f093d10_50.branch check_ebb54f093d10_50.response = .yes :=
  documented_iff check_ebb54f093d10_50 e
example : tests check_ebb54f093d10_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第五十五条（节选）　各机关各部门、社会团体、企业事业组织和其他组织、个人有违反本条例规定的行为，依据有关法律法规予以处罚。
处理依据转引核对
-/
def check_486237c3273b_55 : Rule :=
  ⟨"各机关各部门、社会团体、企业事业组织和其他组织、个人有违反本条例规定的行为", "依据有关法律法规予以处罚", .refer⟩
theorem rule_486237c3273b_55 (e : Evidence) :
    inspectCase check_486237c3273b_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_486237c3273b_55.situation = .yes ∧ e.responseScope check_486237c3273b_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_486237c3273b_55.branch e = .yes ∧
    e.record check_486237c3273b_55.branch check_486237c3273b_55.response = .yes :=
  documented_iff check_486237c3273b_55 e
example : tests check_486237c3273b_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_dd13725a4479_53 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_dd13725a4479_53 (e : Evidence) :
    inspectCase check_dd13725a4479_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd13725a4479_53.situation = .yes ∧ e.responseScope check_dd13725a4479_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd13725a4479_53.branch e = .yes ∧
    e.record check_dd13725a4479_53.branch check_dd13725a4479_53.response = .yes :=
  documented_iff check_dd13725a4479_53 e
example : tests check_dd13725a4479_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十六条（节选）　违反本条例第七条、第九条第二款、第十条规定的，由县级以上气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_4f0ce48c8e81_26 : Rule :=
  ⟨"违反本条例第七条、第九条第二款、第十条规定的", "由县级以上气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处五万元以下罚款", .rectify⟩
theorem rule_4f0ce48c8e81_26 (e : Evidence) :
    inspectCase check_4f0ce48c8e81_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f0ce48c8e81_26.situation = .yes ∧ e.responseScope check_4f0ce48c8e81_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f0ce48c8e81_26.branch e = .yes ∧
    e.record check_4f0ce48c8e81_26.branch check_4f0ce48c8e81_26.response = .yes :=
  documented_iff check_4f0ce48c8e81_26 e
example : tests check_4f0ce48c8e81_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第三十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_1c7120a31bcb_39 : Rule :=
  ⟨"违反本条例规定，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_1c7120a31bcb_39 (e : Evidence) :
    inspectCase check_1c7120a31bcb_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c7120a31bcb_39.situation = .yes ∧ e.responseScope check_1c7120a31bcb_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c7120a31bcb_39.branch e = .yes ∧
    e.record check_1c7120a31bcb_39.branch check_1c7120a31bcb_39.response = .yes :=
  documented_iff check_1c7120a31bcb_39 e
example : tests check_1c7120a31bcb_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四十三条（节选）　违反本条例第二十六条、第二十七条、第二十八条第二款规定的，由县级以上人民政府水行政主管部门或者自治区水行政主管部门所属的水工程管理机构依据职权责令纠正违法行为，采取补救措施，可以处五万元以下罚款。
责令事项及前提核对
-/
def check_1c7120a31bcb_43 : Rule :=
  ⟨"违反本条例第二十六条、第二十七条、第二十八条第二款规定的", "由县级以上人民政府水行政主管部门或者自治区水行政主管部门所属的水工程管理机构依据职权责令纠正违法行为，采取补救措施，可以处五万元以下罚款", .rectify⟩
theorem rule_1c7120a31bcb_43 (e : Evidence) :
    inspectCase check_1c7120a31bcb_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c7120a31bcb_43.situation = .yes ∧ e.responseScope check_1c7120a31bcb_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c7120a31bcb_43.branch e = .yes ∧
    e.record check_1c7120a31bcb_43.branch check_1c7120a31bcb_43.response = .yes :=
  documented_iff check_1c7120a31bcb_43 e
example : tests check_1c7120a31bcb_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四十六条（节选）　水行政主管部门和水工程管理机构及其工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_1c7120a31bcb_46 : Rule :=
  ⟨"水行政主管部门和水工程管理机构及其工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管部门给予处分", .discipline⟩
theorem rule_1c7120a31bcb_46 (e : Evidence) :
    inspectCase check_1c7120a31bcb_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c7120a31bcb_46.situation = .yes ∧ e.responseScope check_1c7120a31bcb_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c7120a31bcb_46.branch e = .yes ∧
    e.record check_1c7120a31bcb_46.branch check_1c7120a31bcb_46.response = .yes :=
  documented_iff check_1c7120a31bcb_46 e
example : tests check_1c7120a31bcb_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第五十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_5481e0afd7a1_50 : Rule :=
  ⟨"违反本条例规定，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_5481e0afd7a1_50 (e : Evidence) :
    inspectCase check_5481e0afd7a1_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5481e0afd7a1_50.situation = .yes ∧ e.responseScope check_5481e0afd7a1_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5481e0afd7a1_50.branch e = .yes ∧
    e.record check_5481e0afd7a1_50.branch check_5481e0afd7a1_50.response = .yes :=
  documented_iff check_5481e0afd7a1_50 e
example : tests check_5481e0afd7a1_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三十九条（节选）　取水单位或者个人未按照规定安装取水计量设施的，由县级以上人民政府水行政主管部门责令限期安装，按照日最大取水能力计算的取水量计征相关费用，并按照《中华人民共和国黄河保护法》、《地下水管理条例》等法律法规处罚。
责令事项及前提核对
-/
def check_6c459d7cdb52_39 : Rule :=
  ⟨"取水单位或者个人未按照规定安装取水计量设施的", "由县级以上人民政府水行政主管部门责令限期安装，按照日最大取水能力计算的取水量计征相关费用，并按照《中华人民共和国黄河保护法》、《地下水管理条例》等法律法规处罚", .rectify⟩
theorem rule_6c459d7cdb52_39 (e : Evidence) :
    inspectCase check_6c459d7cdb52_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c459d7cdb52_39.situation = .yes ∧ e.responseScope check_6c459d7cdb52_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c459d7cdb52_39.branch e = .yes ∧
    e.record check_6c459d7cdb52_39.branch check_6c459d7cdb52_39.response = .yes :=
  documented_iff check_6c459d7cdb52_39 e
example : tests check_6c459d7cdb52_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十八条（节选）　生态环境主管部门和其他相关部门的工作人员在污染物排放监督管理工作中，玩忽职守、徇私舞弊、滥用职权的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_bed5e5192b3f_28 : Rule :=
  ⟨"生态环境主管部门和其他相关部门的工作人员在污染物排放监督管理工作中，玩忽职守、徇私舞弊、滥用职权的", "由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_bed5e5192b3f_28 (e : Evidence) :
    inspectCase check_bed5e5192b3f_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bed5e5192b3f_28.situation = .yes ∧ e.responseScope check_bed5e5192b3f_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bed5e5192b3f_28.branch e = .yes ∧
    e.record check_bed5e5192b3f_28.branch check_bed5e5192b3f_28.response = .yes :=
  documented_iff check_bed5e5192b3f_28 e
example : tests check_bed5e5192b3f_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十九条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_bed5e5192b3f_29 : Rule :=
  ⟨"违反本条例规定，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_bed5e5192b3f_29 (e : Evidence) :
    inspectCase check_bed5e5192b3f_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bed5e5192b3f_29.situation = .yes ∧ e.responseScope check_bed5e5192b3f_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bed5e5192b3f_29.branch e = .yes ∧
    e.record check_bed5e5192b3f_29.branch check_bed5e5192b3f_29.response = .yes :=
  documented_iff check_bed5e5192b3f_29 e
example : tests check_bed5e5192b3f_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第二十五条（节选）　水行政主管部门、生态环境和其他有关部门不履行河湖管理保护职责，造成河湖生态环境损害的，依法追究主要负责人和直接责任人的责任。
追责前提及认定核对
-/
def check_2bc87f90eaa3_25 : Rule :=
  ⟨"水行政主管部门、生态环境和其他有关部门不履行河湖管理保护职责，造成河湖生态环境损害的", "依法追究主要负责人和直接责任人的责任", .liability⟩
theorem rule_2bc87f90eaa3_25 (e : Evidence) :
    inspectCase check_2bc87f90eaa3_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2bc87f90eaa3_25.situation = .yes ∧ e.responseScope check_2bc87f90eaa3_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2bc87f90eaa3_25.branch e = .yes ∧
    e.record check_2bc87f90eaa3_25.branch check_2bc87f90eaa3_25.response = .yes :=
  documented_iff check_2bc87f90eaa3_25 e
example : tests check_2bc87f90eaa3_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第二十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_2bc87f90eaa3_27 : Rule :=
  ⟨"违反本条例规定，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_2bc87f90eaa3_27 (e : Evidence) :
    inspectCase check_2bc87f90eaa3_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2bc87f90eaa3_27.situation = .yes ∧ e.responseScope check_2bc87f90eaa3_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2bc87f90eaa3_27.branch e = .yes ∧
    e.record check_2bc87f90eaa3_27.branch check_2bc87f90eaa3_27.response = .yes :=
  documented_iff check_2bc87f90eaa3_27 e
example : tests check_2bc87f90eaa3_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第三十三条（节选）　国家机关及其工作人员在法律援助工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象及认定核对
-/
def check_35eb53f3edd1_33 : Rule :=
  ⟨"国家机关及其工作人员在法律援助工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_35eb53f3edd1_33 (e : Evidence) :
    inspectCase check_35eb53f3edd1_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35eb53f3edd1_33.situation = .yes ∧ e.responseScope check_35eb53f3edd1_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35eb53f3edd1_33.branch e = .yes ∧
    e.record check_35eb53f3edd1_33.branch check_35eb53f3edd1_33.response = .yes :=
  documented_iff check_35eb53f3edd1_33 e
example : tests check_35eb53f3edd1_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第三十四条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_35eb53f3edd1_34 : Rule :=
  ⟨"违反本条例规定，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_35eb53f3edd1_34 (e : Evidence) :
    inspectCase check_35eb53f3edd1_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35eb53f3edd1_34.situation = .yes ∧ e.responseScope check_35eb53f3edd1_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35eb53f3edd1_34.branch e = .yes ∧
    e.record check_35eb53f3edd1_34.branch check_35eb53f3edd1_34.response = .yes :=
  documented_iff check_35eb53f3edd1_34 e
example : tests check_35eb53f3edd1_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第三十一条（节选）　司法行政部门的法治宣传教育工作人员玩忽职守、滥用职权、徇私舞弊，贪污、挪用法治宣传教育经费的，由其所在单位或者上级主管部门给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_66198c7e8493_31 : Rule :=
  ⟨"司法行政部门的法治宣传教育工作人员玩忽职守、滥用职权、徇私舞弊，贪污、挪用法治宣传教育经费的", "由其所在单位或者上级主管部门给予处分", .discipline⟩
theorem rule_66198c7e8493_31 (e : Evidence) :
    inspectCase check_66198c7e8493_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66198c7e8493_31.situation = .yes ∧ e.responseScope check_66198c7e8493_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66198c7e8493_31.branch e = .yes ∧
    e.record check_66198c7e8493_31.branch check_66198c7e8493_31.response = .yes :=
  documented_iff check_66198c7e8493_31 e
example : tests check_66198c7e8493_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十五条（节选）　违反本条例第七条第二款、第四款规定，超越资质等级许可的范围从事测绘活动、以其他测绘单位的名义从事测绘活动或者允许其他单位以本单位的名义从事测绘活动的，责令停止违法行为，没收违法所得和测绘成果，处测绘约定报酬一倍以上二倍以下的罚款，并可以责令停业整顿或者降低资质等级；情节严重的，吊销测绘资质证书。
责令事项及前提核对
-/
def check_2ddb56b6a1aa_35 : Rule :=
  ⟨"违反本条例第七条第二款、第四款规定，超越资质等级许可的范围从事测绘活动、以其他测绘单位的名义从事测绘活动或者允许其他单位以本单位的名义从事测绘活动的", "责令停止违法行为，没收违法所得和测绘成果，处测绘约定报酬一倍以上二倍以下的罚款，并可以责令停业整顿或者降低资质等级", .rectify⟩
theorem rule_2ddb56b6a1aa_35 (e : Evidence) :
    inspectCase check_2ddb56b6a1aa_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ddb56b6a1aa_35.situation = .yes ∧ e.responseScope check_2ddb56b6a1aa_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ddb56b6a1aa_35.branch e = .yes ∧
    e.record check_2ddb56b6a1aa_35.branch check_2ddb56b6a1aa_35.response = .yes :=
  documented_iff check_2ddb56b6a1aa_35 e
example : tests check_2ddb56b6a1aa_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十条（节选）　违反本条例规定，骗取、伪造、转让、租借、买卖《清真食品准营证》的，由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门没收《清真食品准营证》，并处以二千元至二万元的罚款；有违法所得的，没收违法所得。
处罚条件及认定核对
-/
def check_90ce0cc03161_30 : Rule :=
  ⟨"违反本条例规定，骗取、伪造、转让、租借、买卖《清真食品准营证》的", "由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门没收《清真食品准营证》，并处以二千元至二万元的罚款", .impose⟩
theorem rule_90ce0cc03161_30 (e : Evidence) :
    inspectCase check_90ce0cc03161_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_30.situation = .yes ∧ e.responseScope check_90ce0cc03161_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_30.branch e = .yes ∧
    e.record check_90ce0cc03161_30.branch check_90ce0cc03161_30.response = .yes :=
  documented_iff check_90ce0cc03161_30 e
example : tests check_90ce0cc03161_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十七条（节选）　违反本条例规定，清真食品生产、经营的企业和个体工商户使用的原料不符合回族等少数民族清真饮食习惯的，由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门予以查封并监督其处理，处以一千元至一万元的罚款；情节严重的，吊销《清真食品准营证》。
处罚条件及认定核对
-/
def check_90ce0cc03161_37 : Rule :=
  ⟨"违反本条例规定，清真食品生产、经营的企业和个体工商户使用的原料不符合回族等少数民族清真饮食习惯的", "由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门予以查封并监督其处理，处以一千元至一万元的罚款", .impose⟩
theorem rule_90ce0cc03161_37 (e : Evidence) :
    inspectCase check_90ce0cc03161_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_37.situation = .yes ∧ e.responseScope check_90ce0cc03161_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_37.branch e = .yes ∧
    e.record check_90ce0cc03161_37.branch check_90ce0cc03161_37.response = .yes :=
  documented_iff check_90ce0cc03161_37 e
example : tests check_90ce0cc03161_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十八条（节选）　违反本条例规定，生产清真牛羊肉及其他清真畜、禽肉，未按照回族等少数民族清真饮食习惯屠宰的，由市、县(市、区)民族事务工作部门、市场监督管理部门或者综合执法部门责令停止生产，限期改正；逾期不改正的，处以一千元至一万元的罚款；情节严重的，吊销《清真食品准营证》。
责令事项及前提核对
-/
def check_90ce0cc03161_38 : Rule :=
  ⟨"违反本条例规定，生产清真牛羊肉及其他清真畜、禽肉，未按照回族等少数民族清真饮食习惯屠宰的", "由市、县(市、区)民族事务工作部门、市场监督管理部门或者综合执法部门责令停止生产，限期改正", .rectify⟩
theorem rule_90ce0cc03161_38 (e : Evidence) :
    inspectCase check_90ce0cc03161_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_38.situation = .yes ∧ e.responseScope check_90ce0cc03161_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_38.branch e = .yes ∧
    e.record check_90ce0cc03161_38.branch check_90ce0cc03161_38.response = .yes :=
  documented_iff check_90ce0cc03161_38 e
example : tests check_90ce0cc03161_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第四十二条（节选）　违反本条例规定，印刷企业为无《清真食品准营证》的企业、个体工商户印刷清真标志或者其他象征清真意义的文字、图案标志以及包装物的，由市、县（市、区）市场监督管理部门没收所印物品，并处以二千元至二万元的罚款；有违法所得的，没收违法所得。
处罚条件及认定核对
-/
def check_90ce0cc03161_42 : Rule :=
  ⟨"违反本条例规定，印刷企业为无《清真食品准营证》的企业、个体工商户印刷清真标志或者其他象征清真意义的文字、图案标志以及包装物的", "由市、县（市、区）市场监督管理部门没收所印物品，并处以二千元至二万元的罚款", .impose⟩
theorem rule_90ce0cc03161_42 (e : Evidence) :
    inspectCase check_90ce0cc03161_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_42.situation = .yes ∧ e.responseScope check_90ce0cc03161_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_42.branch e = .yes ∧
    e.record check_90ce0cc03161_42.branch check_90ce0cc03161_42.response = .yes :=
  documented_iff check_90ce0cc03161_42 e
example : tests check_90ce0cc03161_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第四十三条（节选）　违反本条例规定，生产、经营单位和个人无《清真食品准营证》而发布清真食品广告，或者广告经营者和广告发布者为无《清真食品准营证》的生产、经营单位和个人发布清真食品广告的，由市、县（市、区）市场监督管理部门责令广告主停止发布并以等额广告费用在相应范围内公开更正消除影响，并处以广告费用一倍以上五倍以下的罚款；对负有责任的广告经营者、广告发布者没收广告费用，并处以广告费用一倍以上五倍以下的罚款。
处罚条件及认定核对
-/
def check_90ce0cc03161_43 : Rule :=
  ⟨"违反本条例规定，生产、经营单位和个人无《清真食品准营证》而发布清真食品广告，或者广告经营者和广告发布者为无《清真食品准营证》的生产、经营单位和个人发布清真食品广告的", "由市、县（市、区）市场监督管理部门责令广告主停止发布并以等额广告费用在相应范围内公开更正消除影响，并处以广告费用一倍以上五倍以下的罚款", .impose⟩
theorem rule_90ce0cc03161_43 (e : Evidence) :
    inspectCase check_90ce0cc03161_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_43.situation = .yes ∧ e.responseScope check_90ce0cc03161_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_43.branch e = .yes ∧
    e.record check_90ce0cc03161_43.branch check_90ce0cc03161_43.response = .yes :=
  documented_iff check_90ce0cc03161_43 e
example : tests check_90ce0cc03161_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第四十六条（节选）　在清真食品管理活动中，有关行政机关及其工作人员不依法履行职责，或者滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_90ce0cc03161_46 : Rule :=
  ⟨"在清真食品管理活动中，有关行政机关及其工作人员不依法履行职责，或者滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_90ce0cc03161_46 (e : Evidence) :
    inspectCase check_90ce0cc03161_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_46.situation = .yes ∧ e.responseScope check_90ce0cc03161_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_46.branch e = .yes ∧
    e.record check_90ce0cc03161_46.branch check_90ce0cc03161_46.response = .yes :=
  documented_iff check_90ce0cc03161_46 e
example : tests check_90ce0cc03161_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，由有关部门按照其规定予以处罚。
处罚条件及认定核对
-/
def check_d54ad78be947_35 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "由有关部门按照其规定予以处罚", .impose⟩
theorem rule_d54ad78be947_35 (e : Evidence) :
    inspectCase check_d54ad78be947_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d54ad78be947_35.situation = .yes ∧ e.responseScope check_d54ad78be947_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d54ad78be947_35.branch e = .yes ∧
    e.record check_d54ad78be947_35.branch check_d54ad78be947_35.response = .yes :=
  documented_iff check_d54ad78be947_35 e
example : tests check_d54ad78be947_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十六条（节选）　违反本条例规定，破坏或者擅自改变湿地保护界标、界桩的，由界标、界桩所在地的县（市、区）人民政府林业草原主管部门责令限期恢复。
责令事项及前提核对
-/
def check_d54ad78be947_36 : Rule :=
  ⟨"违反本条例规定，破坏或者擅自改变湿地保护界标、界桩的", "由界标、界桩所在地的县（市、区）人民政府林业草原主管部门责令限期恢复", .rectify⟩
theorem rule_d54ad78be947_36 (e : Evidence) :
    inspectCase check_d54ad78be947_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d54ad78be947_36.situation = .yes ∧ e.responseScope check_d54ad78be947_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d54ad78be947_36.branch e = .yes ∧
    e.record check_d54ad78be947_36.branch check_d54ad78be947_36.response = .yes :=
  documented_iff check_d54ad78be947_36 e
example : tests check_d54ad78be947_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十七条（节选）　建设项目占用重要湿地，未依照法律、法规规定恢复、重建湿地的，由县级以上人民政府林业草原主管部门责令限期恢复、重建湿地；逾期未改正的，由县级以上人民政府林业草原主管部门委托他人代为履行，所需费用由违法行为人承担，按照占用湿地的面积，处每平方米五百元以上二千元以下罚款。
责令事项及前提核对
-/
def check_d54ad78be947_37 : Rule :=
  ⟨"建设项目占用重要湿地，未依照法律、法规规定恢复、重建湿地的", "由县级以上人民政府林业草原主管部门责令限期恢复、重建湿地", .rectify⟩
theorem rule_d54ad78be947_37 (e : Evidence) :
    inspectCase check_d54ad78be947_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d54ad78be947_37.situation = .yes ∧ e.responseScope check_d54ad78be947_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d54ad78be947_37.branch e = .yes ∧
    e.record check_d54ad78be947_37.branch check_d54ad78be947_37.response = .yes :=
  documented_iff check_d54ad78be947_37 e
example : tests check_d54ad78be947_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十八条（节选）　从事湿地保护和行政管理的工作人员，滥用职权、玩忽职守、徇私舞弊，造成湿地资源破坏的，由其所在单位或者上级主管部门给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d54ad78be947_38 : Rule :=
  ⟨"从事湿地保护和行政管理的工作人员，滥用职权、玩忽职守、徇私舞弊，造成湿地资源破坏的", "由其所在单位或者上级主管部门给予处分", .discipline⟩
theorem rule_d54ad78be947_38 (e : Evidence) :
    inspectCase check_d54ad78be947_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d54ad78be947_38.situation = .yes ∧ e.responseScope check_d54ad78be947_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d54ad78be947_38.branch e = .yes ∧
    e.record check_d54ad78be947_38.branch check_d54ad78be947_38.response = .yes :=
  documented_iff check_d54ad78be947_38 e
example : tests check_d54ad78be947_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第五十条（节选）　各级人民政府和有关部门及其工作人员在燃气管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_31dd8a21a374_50 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员在燃气管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_31dd8a21a374_50 (e : Evidence) :
    inspectCase check_31dd8a21a374_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31dd8a21a374_50.situation = .yes ∧ e.responseScope check_31dd8a21a374_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31dd8a21a374_50.branch e = .yes ∧
    e.record check_31dd8a21a374_50.branch check_31dd8a21a374_50.response = .yes :=
  documented_iff check_31dd8a21a374_50 e
example : tests check_31dd8a21a374_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第五十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_31dd8a21a374_55 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_31dd8a21a374_55 (e : Evidence) :
    inspectCase check_31dd8a21a374_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31dd8a21a374_55.situation = .yes ∧ e.responseScope check_31dd8a21a374_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31dd8a21a374_55.branch e = .yes ∧
    e.record check_31dd8a21a374_55.branch check_31dd8a21a374_55.response = .yes :=
  documented_iff check_31dd8a21a374_55 e
example : tests check_31dd8a21a374_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第四十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_7927c0488fde_46 : Rule :=
  ⟨"违反本条例规定，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_7927c0488fde_46 (e : Evidence) :
    inspectCase check_7927c0488fde_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7927c0488fde_46.situation = .yes ∧ e.responseScope check_7927c0488fde_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7927c0488fde_46.branch e = .yes ∧
    e.record check_7927c0488fde_46.branch check_7927c0488fde_46.response = .yes :=
  documented_iff check_7927c0488fde_46 e
example : tests check_7927c0488fde_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第四十八条（节选）　违反本条例规定，餐饮服务从业人员未按规定佩戴清洁口罩的，由县级以上人民政府市场监督管理部门责令改正，对个体工商户处五十元罚款，对其他餐饮经营主体处二百元以上一千元以下罚款。
责令事项及前提核对
-/
def check_7927c0488fde_48 : Rule :=
  ⟨"违反本条例规定，餐饮服务从业人员未按规定佩戴清洁口罩的", "由县级以上人民政府市场监督管理部门责令改正，对个体工商户处五十元罚款，对其他餐饮经营主体处二百元以上一千元以下罚款", .rectify⟩
theorem rule_7927c0488fde_48 (e : Evidence) :
    inspectCase check_7927c0488fde_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7927c0488fde_48.situation = .yes ∧ e.responseScope check_7927c0488fde_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7927c0488fde_48.branch e = .yes ∧
    e.record check_7927c0488fde_48.branch check_7927c0488fde_48.response = .yes :=
  documented_iff check_7927c0488fde_48 e
example : tests check_7927c0488fde_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十二条（节选）　物业服务企业未能履行物业服务合同的约定，导致业主人身、财产安全受到损害的，应当依法承担相应的法律责任。
追责前提及认定核对
-/
def check_165598f092ac_22 : Rule :=
  ⟨"物业服务企业未能履行物业服务合同的约定，导致业主人身、财产安全受到损害的", "应当依法承担相应的法律责任", .liability⟩
theorem rule_165598f092ac_22 (e : Evidence) :
    inspectCase check_165598f092ac_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_165598f092ac_22.situation = .yes ∧ e.responseScope check_165598f092ac_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_165598f092ac_22.branch e = .yes ∧
    e.record check_165598f092ac_22.branch check_165598f092ac_22.response = .yes :=
  documented_iff check_165598f092ac_22 e
example : tests check_165598f092ac_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十条（节选）　违反本条例规定，不移交有关资料的，由设区的市、县（市、区）房地产行政主管部门责令限期改正；逾期仍不移交有关资料的，对建设单位、物业服务企业予以通报，处一万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_165598f092ac_50 : Rule :=
  ⟨"违反本条例规定，不移交有关资料的", "由设区的市、县（市、区）房地产行政主管部门责令限期改正", .rectify⟩
theorem rule_165598f092ac_50 (e : Evidence) :
    inspectCase check_165598f092ac_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_165598f092ac_50.situation = .yes ∧ e.responseScope check_165598f092ac_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_165598f092ac_50.branch e = .yes ∧
    e.record check_165598f092ac_50.branch check_165598f092ac_50.response = .yes :=
  documented_iff check_165598f092ac_50 e
example : tests check_165598f092ac_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十二条（节选）　违反本条例规定，物业服务企业将一个物业管理区域内的全部物业管理一并委托给他人的，由设区的市、县（市、区）房地产行政主管部门依据职权责令限期改正，处以委托合同价款百分之三十以上百分之五十以下的罚款。
责令事项及前提核对
-/
def check_165598f092ac_52 : Rule :=
  ⟨"违反本条例规定，物业服务企业将一个物业管理区域内的全部物业管理一并委托给他人的", "由设区的市、县（市、区）房地产行政主管部门依据职权责令限期改正，处以委托合同价款百分之三十以上百分之五十以下的罚款", .rectify⟩
theorem rule_165598f092ac_52 (e : Evidence) :
    inspectCase check_165598f092ac_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_165598f092ac_52.situation = .yes ∧ e.responseScope check_165598f092ac_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_165598f092ac_52.branch e = .yes ∧
    e.record check_165598f092ac_52.branch check_165598f092ac_52.response = .yes :=
  documented_iff check_165598f092ac_52 e
example : tests check_165598f092ac_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十六条（节选）　房地产行政主管部门、街道办事处或者乡（镇）人民政府及其工作人员，在物业管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_165598f092ac_56 : Rule :=
  ⟨"房地产行政主管部门、街道办事处或者乡（镇）人民政府及其工作人员，在物业管理工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_165598f092ac_56 (e : Evidence) :
    inspectCase check_165598f092ac_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_165598f092ac_56.situation = .yes ∧ e.responseScope check_165598f092ac_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_165598f092ac_56.branch e = .yes ∧
    e.record check_165598f092ac_56.branch check_165598f092ac_56.response = .yes :=
  documented_iff check_165598f092ac_56 e
example : tests check_165598f092ac_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_165598f092ac_57 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_165598f092ac_57 (e : Evidence) :
    inspectCase check_165598f092ac_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_165598f092ac_57.situation = .yes ∧ e.responseScope check_165598f092ac_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_165598f092ac_57.branch e = .yes ∧
    e.record check_165598f092ac_57.branch check_165598f092ac_57.response = .yes :=
  documented_iff check_165598f092ac_57 e
example : tests check_165598f092ac_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二十八条（节选）　造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_b3316b2921b1_28 : Rule :=
  ⟨"造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_b3316b2921b1_28 (e : Evidence) :
    inspectCase check_b3316b2921b1_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b3316b2921b1_28.situation = .yes ∧ e.responseScope check_b3316b2921b1_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b3316b2921b1_28.branch e = .yes ∧
    e.record check_b3316b2921b1_28.branch check_b3316b2921b1_28.response = .yes :=
  documented_iff check_b3316b2921b1_28 e
example : tests check_b3316b2921b1_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第五十条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_9caedf8acae3_50 : Rule :=
  ⟨"违反本条例规定，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_9caedf8acae3_50 (e : Evidence) :
    inspectCase check_9caedf8acae3_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9caedf8acae3_50.situation = .yes ∧ e.responseScope check_9caedf8acae3_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9caedf8acae3_50.branch e = .yes ∧
    e.record check_9caedf8acae3_50.branch check_9caedf8acae3_50.response = .yes :=
  documented_iff check_9caedf8acae3_50 e
example : tests check_9caedf8acae3_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
