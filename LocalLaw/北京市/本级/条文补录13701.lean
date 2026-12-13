import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第三十一条（节选）　违反本条例规定，对北京中轴线保护区域内的不可移动文物、历史建筑、古树名木造成破坏或者损毁，未经审批在北京中轴线保护区域内进行工程建设，或者进行其他影响北京中轴线传统风貌、历史格局的活动的，依照文物保护、城乡规划、历史文化名城保护、古树名木保护等相关法律法规的规定给予处罚。
处理依据转引核对
-/
def check_b7cac74d8305_31 : Rule :=
  ⟨"违反本条例规定，对北京中轴线保护区域内的不可移动文物、历史建筑、古树名木造成破坏或者损毁，未经审批在北京中轴线保护区域内进行工程建设，或者进行其他影响北京中轴线传统风貌、历史格局的活动的", "依照文物保护、城乡规划、历史文化名城保护、古树名木保护等相关法律法规的规定给予处罚", .refer⟩
theorem rule_b7cac74d8305_31 (e : Evidence) :
    inspectCase check_b7cac74d8305_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7cac74d8305_31.situation = .yes ∧ e.responseScope check_b7cac74d8305_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7cac74d8305_31.branch e = .yes ∧
    e.record check_b7cac74d8305_31.branch check_b7cac74d8305_31.response = .yes :=
  documented_iff check_b7cac74d8305_31 e
example : tests check_b7cac74d8305_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第十七条（节选）　企业、事业单位违反本规定，侵犯专业技术人员接受继续教育权利的，由继续教育管理机关给予批评教育，责令改正；情节严重的，提请其上一级主管部门对单位负责人和直接责任人给予行政处分。
责令事项及前提核对
-/
def check_fb856ee4d24c_17 : Rule :=
  ⟨"企业、事业单位违反本规定，侵犯专业技术人员接受继续教育权利的", "由继续教育管理机关给予批评教育，责令改正", .rectify⟩
theorem rule_fb856ee4d24c_17 (e : Evidence) :
    inspectCase check_fb856ee4d24c_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb856ee4d24c_17.situation = .yes ∧ e.responseScope check_fb856ee4d24c_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb856ee4d24c_17.branch e = .yes ∧
    e.record check_fb856ee4d24c_17.branch check_fb856ee4d24c_17.response = .yes :=
  documented_iff check_fb856ee4d24c_17 e
example : tests check_fb856ee4d24c_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第五十条（节选）　负有专利保护和促进责任的相关部门及其工作人员，违反本条例规定，不履行、违法履行或者不当履行保护和审查职责的，依法追究行政责任；相关人员的行为构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_a8bf81800eda_50 : Rule :=
  ⟨"负有专利保护和促进责任的相关部门及其工作人员，违反本条例规定，不履行、违法履行或者不当履行保护和审查职责的", "依法追究行政责任", .liability⟩
theorem rule_a8bf81800eda_50 (e : Evidence) :
    inspectCase check_a8bf81800eda_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a8bf81800eda_50.situation = .yes ∧ e.responseScope check_a8bf81800eda_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a8bf81800eda_50.branch e = .yes ∧
    e.record check_a8bf81800eda_50.branch check_a8bf81800eda_50.response = .yes :=
  documented_iff check_a8bf81800eda_50 e
example : tests check_a8bf81800eda_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第九十二条（节选）　政府和有关部门及其工作人员未按照本条例的规定依法履行职责或者侵犯经营主体合法权益的，依法依规追究责任。
追责前提及认定核对
-/
def check_00d0640f5c72_92 : Rule :=
  ⟨"政府和有关部门及其工作人员未按照本条例的规定依法履行职责或者侵犯经营主体合法权益的", "依法依规追究责任", .liability⟩
theorem rule_00d0640f5c72_92 (e : Evidence) :
    inspectCase check_00d0640f5c72_92 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00d0640f5c72_92.situation = .yes ∧ e.responseScope check_00d0640f5c72_92.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00d0640f5c72_92.branch e = .yes ∧
    e.record check_00d0640f5c72_92.branch check_00d0640f5c72_92.response = .yes :=
  documented_iff check_00d0640f5c72_92 e
example : tests check_00d0640f5c72_92 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第三十八条（节选）　行政机关违反本条例第二十六条第一款规定，违法向私营企业和个体工商户收费、罚款、摊派的，由上级行政机关责令改正，退还已收取的款物；情节严重的，对行政机关的直接责任人和主要负责人给予处分。
责令事项及前提核对
-/
def check_30c186e41709_38 : Rule :=
  ⟨"行政机关违反本条例第二十六条第一款规定，违法向私营企业和个体工商户收费、罚款、摊派的", "由上级行政机关责令改正，退还已收取的款物", .rectify⟩
theorem rule_30c186e41709_38 (e : Evidence) :
    inspectCase check_30c186e41709_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30c186e41709_38.situation = .yes ∧ e.responseScope check_30c186e41709_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30c186e41709_38.branch e = .yes ∧
    e.record check_30c186e41709_38.branch check_30c186e41709_38.response = .yes :=
  documented_iff check_30c186e41709_38 e
example : tests check_30c186e41709_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第四十条（节选）　行政机关及其工作人员违法行使行政职权，侵害私营企业和个体工商户的合法权益，造成损害的，依照《中华人民共和国国家赔偿法》的规定承担赔偿责任。
处理依据转引核对
-/
def check_30c186e41709_40 : Rule :=
  ⟨"行政机关及其工作人员违法行使行政职权，侵害私营企业和个体工商户的合法权益，造成损害的", "依照《中华人民共和国国家赔偿法》的规定承担赔偿责任", .refer⟩
theorem rule_30c186e41709_40 (e : Evidence) :
    inspectCase check_30c186e41709_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30c186e41709_40.situation = .yes ∧ e.responseScope check_30c186e41709_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30c186e41709_40.branch e = .yes ∧
    e.record check_30c186e41709_40.branch check_30c186e41709_40.response = .yes :=
  documented_iff check_30c186e41709_40 e
example : tests check_30c186e41709_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十一条（节选）　国家机关及其工作人员侵害公民、法人或者其他组织的合法权益，导致信访事项发生，造成严重后果，构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_dc11849470fc_61 : Rule :=
  ⟨"国家机关及其工作人员侵害公民、法人或者其他组织的合法权益，导致信访事项发生，造成严重后果，构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法追究刑事责任", .liability⟩
theorem rule_dc11849470fc_61 (e : Evidence) :
    inspectCase check_dc11849470fc_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc11849470fc_61.situation = .yes ∧ e.responseScope check_dc11849470fc_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc11849470fc_61.branch e = .yes ∧
    e.record check_dc11849470fc_61.branch check_dc11849470fc_61.response = .yes :=
  documented_iff check_dc11849470fc_61 e
example : tests check_dc11849470fc_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十二条（节选）　国家机关在信访工作中违反本条例规定的，由有权处理的国家机关责令改正；造成严重后果，构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
责令事项及前提核对
-/
def check_dc11849470fc_62 : Rule :=
  ⟨"国家机关在信访工作中违反本条例规定的", "由有权处理的国家机关责令改正", .rectify⟩
theorem rule_dc11849470fc_62 (e : Evidence) :
    inspectCase check_dc11849470fc_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc11849470fc_62.situation = .yes ∧ e.responseScope check_dc11849470fc_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc11849470fc_62.branch e = .yes ∧
    e.record check_dc11849470fc_62.branch check_dc11849470fc_62.response = .yes :=
  documented_iff check_dc11849470fc_62 e
example : tests check_dc11849470fc_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十五条（节选）　国家机关及其工作人员对可能造成社会影响的重大、紧急信访事项和信访信息，隐瞒、谎报、缓报，或者授意他人隐瞒、谎报、缓报，造成严重后果，构成犯罪的，对直接负责的主管人员和其他直接责任人员依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_dc11849470fc_65 : Rule :=
  ⟨"国家机关及其工作人员对可能造成社会影响的重大、紧急信访事项和信访信息，隐瞒、谎报、缓报，或者授意他人隐瞒、谎报、缓报，造成严重后果，构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法追究刑事责任", .liability⟩
theorem rule_dc11849470fc_65 (e : Evidence) :
    inspectCase check_dc11849470fc_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc11849470fc_65.situation = .yes ∧ e.responseScope check_dc11849470fc_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc11849470fc_65.branch e = .yes ∧
    e.record check_dc11849470fc_65.branch check_dc11849470fc_65.response = .yes :=
  documented_iff check_dc11849470fc_65 e
example : tests check_dc11849470fc_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十六条（节选）　压制、打击报复信访人，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_dc11849470fc_66 : Rule :=
  ⟨"压制、打击报复信访人，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_dc11849470fc_66 (e : Evidence) :
    inspectCase check_dc11849470fc_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dc11849470fc_66.situation = .yes ∧ e.responseScope check_dc11849470fc_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dc11849470fc_66.branch e = .yes ∧
    e.record check_dc11849470fc_66.branch check_dc11849470fc_66.response = .yes :=
  documented_iff check_dc11849470fc_66 e
example : tests check_dc11849470fc_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三十四条（节选）　集体资产管理人员失职，造成集体资产损失、损坏的，由乡联社、村合作社追究责任。
追责前提及认定核对
-/
def check_e89f1cef2b5d_34 : Rule :=
  ⟨"集体资产管理人员失职，造成集体资产损失、损坏的", "由乡联社、村合作社追究责任", .liability⟩
theorem rule_e89f1cef2b5d_34 (e : Evidence) :
    inspectCase check_e89f1cef2b5d_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e89f1cef2b5d_34.situation = .yes ∧ e.responseScope check_e89f1cef2b5d_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e89f1cef2b5d_34.branch e = .yes ∧
    e.record check_e89f1cef2b5d_34.branch check_e89f1cef2b5d_34.response = .yes :=
  documented_iff check_e89f1cef2b5d_34 e
example : tests check_e89f1cef2b5d_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三十五条（节选）　情节严重构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_e89f1cef2b5d_35 : Rule :=
  ⟨"情节严重构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e89f1cef2b5d_35 (e : Evidence) :
    inspectCase check_e89f1cef2b5d_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e89f1cef2b5d_35.situation = .yes ∧ e.responseScope check_e89f1cef2b5d_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e89f1cef2b5d_35.branch e = .yes ∧
    e.record check_e89f1cef2b5d_35.branch check_e89f1cef2b5d_35.response = .yes :=
  documented_iff check_e89f1cef2b5d_35 e
example : tests check_e89f1cef2b5d_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第三十条（节选）　出租汽车驾驶员违反本条例第十七条的规定，拒绝载客或者中途终止客运服务的，由交通行政主管部门处以1000元至2000元的罚款，在营运资格证件上作违章记录，并可暂扣营运资格证件1个月至3个月；情节严重的，吊销营运资格证件。
处罚条件及认定核对
-/
def check_c78ade3f8e20_30 : Rule :=
  ⟨"出租汽车驾驶员违反本条例第十七条的规定，拒绝载客或者中途终止客运服务的", "由交通行政主管部门处以1000元至2000元的罚款，在营运资格证件上作违章记录，并可暂扣营运资格证件1个月至3个月", .impose⟩
theorem rule_c78ade3f8e20_30 (e : Evidence) :
    inspectCase check_c78ade3f8e20_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c78ade3f8e20_30.situation = .yes ∧ e.responseScope check_c78ade3f8e20_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c78ade3f8e20_30.branch e = .yes ∧
    e.record check_c78ade3f8e20_30.branch check_c78ade3f8e20_30.response = .yes :=
  documented_iff check_c78ade3f8e20_30 e
example : tests check_c78ade3f8e20_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第三十三条（节选）　经营者违反本条例第十条规定作虚假或者引人误解宣传的，按照消费者权益保护法、反不正当竞争法或者广告法予以处罚；电子商务平台违反本条例第十九条第二款规定，按照电子商务法予以处罚；经营者构成非法集资的，按照国家防范和处置非法集资的有关规定予以处理；经营者构成诈骗犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_490acade2619_33 : Rule :=
  ⟨"经营者违反本条例第十条规定作虚假或者引人误解宣传的", "按照消费者权益保护法、反不正当竞争法或者广告法予以处罚", .refer⟩
theorem rule_490acade2619_33 (e : Evidence) :
    inspectCase check_490acade2619_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_490acade2619_33.situation = .yes ∧ e.responseScope check_490acade2619_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_490acade2619_33.branch e = .yes ∧
    e.record check_490acade2619_33.branch check_490acade2619_33.response = .yes :=
  documented_iff check_490acade2619_33 e
example : tests check_490acade2619_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第四十五条（节选）　企业事业单位和其他生产经营者违反本条例规定，受到罚款处罚，被责令限期改正，逾期不改正的，依法作出处罚决定的行政机关可以自责令改正期限届满之日的次日起，按照原处罚数额按日连续处罚。
责令事项及前提核对
-/
def check_e7a45bffd17e_45 : Rule :=
  ⟨"企业事业单位和其他生产经营者违反本条例规定，受到罚款处罚，被责令限期改正，逾期不改正的", "依法作出处罚决定的行政机关可以自责令改正期限届满之日的次日起，按照原处罚数额按日连续处罚", .rectify⟩
theorem rule_e7a45bffd17e_45 (e : Evidence) :
    inspectCase check_e7a45bffd17e_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7a45bffd17e_45.situation = .yes ∧ e.responseScope check_e7a45bffd17e_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7a45bffd17e_45.branch e = .yes ∧
    e.record check_e7a45bffd17e_45.branch check_e7a45bffd17e_45.response = .yes :=
  documented_iff check_e7a45bffd17e_45 e
example : tests check_e7a45bffd17e_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第二十四条（节选）　砍伐、毁坏古树名木，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_f821c3e47422_24 : Rule :=
  ⟨"砍伐、毁坏古树名木，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f821c3e47422_24 (e : Evidence) :
    inspectCase check_f821c3e47422_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f821c3e47422_24.situation = .yes ∧ e.responseScope check_f821c3e47422_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f821c3e47422_24.branch e = .yes ∧
    e.record check_f821c3e47422_24.branch check_f821c3e47422_24.response = .yes :=
  documented_iff check_f821c3e47422_24 e
example : tests check_f821c3e47422_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第三十八条（节选）　司法鉴定机构和司法鉴定人违反本条例第二十条第（五）项和第二十七条规定的，由市场监督管理部门依法追究法律责任。
追责前提及认定核对
-/
def check_366595abd7c7_38 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人违反本条例第二十条第（五）项和第二十七条规定的", "由市场监督管理部门依法追究法律责任", .liability⟩
theorem rule_366595abd7c7_38 (e : Evidence) :
    inspectCase check_366595abd7c7_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_366595abd7c7_38.situation = .yes ∧ e.responseScope check_366595abd7c7_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_366595abd7c7_38.branch e = .yes ∧
    e.record check_366595abd7c7_38.branch check_366595abd7c7_38.response = .yes :=
  documented_iff check_366595abd7c7_38 e
example : tests check_366595abd7c7_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第八十二条（节选）　施工单位未按照符合标准的施工图设计文件施工，或者承接未取得规划许可的建设项目的，由住房和城乡建设主管部门处以工程合同款百分之二以上百分之四以下罚款；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。
处罚条件及认定核对
-/
def check_6265f046b122_82 : Rule :=
  ⟨"施工单位未按照符合标准的施工图设计文件施工，或者承接未取得规划许可的建设项目的", "由住房和城乡建设主管部门处以工程合同款百分之二以上百分之四以下罚款", .impose⟩
theorem rule_6265f046b122_82 (e : Evidence) :
    inspectCase check_6265f046b122_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6265f046b122_82.situation = .yes ∧ e.responseScope check_6265f046b122_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6265f046b122_82.branch e = .yes ∧
    e.record check_6265f046b122_82.branch check_6265f046b122_82.response = .yes :=
  documented_iff check_6265f046b122_82 e
example : tests check_6265f046b122_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第八十四条（节选）　建设工程投入使用后，建设单位或者所有人违反本市规划用途管制规定擅自改变使用用途的，由规划自然资源主管部门责令当事人限期改正、按照实际使用用途类型应当缴纳的土地使用权地价款数额的二倍处以罚款；情节严重的，依法无偿收回土地使用权。
处罚条件及认定核对
-/
def check_6265f046b122_84 : Rule :=
  ⟨"建设工程投入使用后，建设单位或者所有人违反本市规划用途管制规定擅自改变使用用途的", "由规划自然资源主管部门责令当事人限期改正、按照实际使用用途类型应当缴纳的土地使用权地价款数额的二倍处以罚款", .impose⟩
theorem rule_6265f046b122_84 (e : Evidence) :
    inspectCase check_6265f046b122_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6265f046b122_84.situation = .yes ∧ e.responseScope check_6265f046b122_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6265f046b122_84.branch e = .yes ∧
    e.record check_6265f046b122_84.branch check_6265f046b122_84.response = .yes :=
  documented_iff check_6265f046b122_84 e
example : tests check_6265f046b122_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第一百二十五条（节选）　违反本条例规定，排放大气污染物，造成严重污染，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_070b03337fb1_125 : Rule :=
  ⟨"违反本条例规定，排放大气污染物，造成严重污染，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_070b03337fb1_125 (e : Evidence) :
    inspectCase check_070b03337fb1_125 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_070b03337fb1_125.situation = .yes ∧ e.responseScope check_070b03337fb1_125.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_070b03337fb1_125.branch e = .yes ∧
    e.record check_070b03337fb1_125.branch check_070b03337fb1_125.response = .yes :=
  documented_iff check_070b03337fb1_125 e
example : tests check_070b03337fb1_125 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第六十一条（节选）　生产经营单位违反本条例第四十四条第一款规定，未执行专项安全生产管理措施的，责令限期改正；逾期未改正的，责令停止生产经营活动。
责令事项及前提核对
-/
def check_714a6aeecc12_61 : Rule :=
  ⟨"生产经营单位违反本条例第四十四条第一款规定，未执行专项安全生产管理措施的", "责令限期改正", .rectify⟩
theorem rule_714a6aeecc12_61 (e : Evidence) :
    inspectCase check_714a6aeecc12_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_714a6aeecc12_61.situation = .yes ∧ e.responseScope check_714a6aeecc12_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_714a6aeecc12_61.branch e = .yes ∧
    e.record check_714a6aeecc12_61.branch check_714a6aeecc12_61.response = .yes :=
  documented_iff check_714a6aeecc12_61 e
example : tests check_714a6aeecc12_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第四十九条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至给予处分。
处分对象及认定核对
-/
def check_c2c574d595ee_49 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至给予处分", .discipline⟩
theorem rule_c2c574d595ee_49 (e : Evidence) :
    inspectCase check_c2c574d595ee_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c2c574d595ee_49.situation = .yes ∧ e.responseScope check_c2c574d595ee_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c2c574d595ee_49.branch e = .yes ∧
    e.record check_c2c574d595ee_49.branch check_c2c574d595ee_49.response = .yes :=
  documented_iff check_c2c574d595ee_49 e
example : tests check_c2c574d595ee_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第四十九条（节选）　农民专业合作社管理人员侵占、挪用、私分农民专业合作社及其成员财产的，依法追究其法律责任。
追责前提及认定核对
-/
def check_964a54902e2e_49 : Rule :=
  ⟨"农民专业合作社管理人员侵占、挪用、私分农民专业合作社及其成员财产的", "依法追究其法律责任", .liability⟩
theorem rule_964a54902e2e_49 (e : Evidence) :
    inspectCase check_964a54902e2e_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_964a54902e2e_49.situation = .yes ∧ e.responseScope check_964a54902e2e_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_964a54902e2e_49.branch e = .yes ∧
    e.record check_964a54902e2e_49.branch check_964a54902e2e_49.response = .yes :=
  documented_iff check_964a54902e2e_49 e
example : tests check_964a54902e2e_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第十六条（节选）　违反本规定第六条、第七条第一款和第二款、第八条、第九条、第十条第一款和第二款、第十一条规定的，由市和区、县语言文字工作部门或者有关单位对直接责任人员进行批评教育，责令改正。
责令事项及前提核对
-/
def check_99d9be40e227_16 : Rule :=
  ⟨"违反本规定第六条、第七条第一款和第二款、第八条、第九条、第十条第一款和第二款、第十一条规定的", "由市和区、县语言文字工作部门或者有关单位对直接责任人员进行批评教育，责令改正", .rectify⟩
theorem rule_99d9be40e227_16 (e : Evidence) :
    inspectCase check_99d9be40e227_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99d9be40e227_16.situation = .yes ∧ e.responseScope check_99d9be40e227_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99d9be40e227_16.branch e = .yes ∧
    e.record check_99d9be40e227_16.branch check_99d9be40e227_16.response = .yes :=
  documented_iff check_99d9be40e227_16 e
example : tests check_99d9be40e227_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十七条（节选）　本市国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的，由其所在单位或者上级机关依法对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象及认定核对
-/
def check_608c67bfe4b5_47 : Rule :=
  ⟨"本市国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的", "由其所在单位或者上级机关依法对直接负责的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_608c67bfe4b5_47 (e : Evidence) :
    inspectCase check_608c67bfe4b5_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_608c67bfe4b5_47.situation = .yes ∧ e.responseScope check_608c67bfe4b5_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_608c67bfe4b5_47.branch e = .yes ∧
    e.record check_608c67bfe4b5_47.branch check_608c67bfe4b5_47.response = .yes :=
  documented_iff check_608c67bfe4b5_47 e
example : tests check_608c67bfe4b5_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第五十三条（节选）　违反本办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位，进行打击报复的，由人力资源社会保障部门责令改正、恢复原工作；造成损失的，给予赔偿。
责令事项及前提核对
-/
def check_b6dee3f2f244_53 : Rule :=
  ⟨"违反本办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位，进行打击报复的", "由人力资源社会保障部门责令改正、恢复原工作", .rectify⟩
theorem rule_b6dee3f2f244_53 (e : Evidence) :
    inspectCase check_b6dee3f2f244_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b6dee3f2f244_53.situation = .yes ∧ e.responseScope check_b6dee3f2f244_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b6dee3f2f244_53.branch e = .yes ∧
    e.record check_b6dee3f2f244_53.branch check_b6dee3f2f244_53.response = .yes :=
  documented_iff check_b6dee3f2f244_53 e
example : tests check_b6dee3f2f244_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第三十七条（节选）　违反本办法规定，单位和个人因采集野生植物、占用林地、采伐林木等行为造成生态环境损害的，依法承担生态环境损害赔偿责任。
赔偿和致损归属核对
-/
def check_663cc1b16af1_37 : Rule :=
  ⟨"违反本办法规定，单位和个人因采集野生植物、占用林地、采伐林木等行为造成生态环境损害的", "依法承担生态环境损害赔偿责任", .compensate⟩
theorem rule_663cc1b16af1_37 (e : Evidence) :
    inspectCase check_663cc1b16af1_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_663cc1b16af1_37.situation = .yes ∧ e.responseScope check_663cc1b16af1_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_663cc1b16af1_37.branch e = .yes ∧
    e.record check_663cc1b16af1_37.branch check_663cc1b16af1_37.response = .yes :=
  documented_iff check_663cc1b16af1_37 e
example : tests check_663cc1b16af1_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第六十条（节选）　拒不招收符合条件的残疾人入学，在国家规定的录取标准以外附加条件限制残疾学生入学或者其他侵犯残疾人受教育权的，由上级机关或者有关主管部门对责任单位给予批评教育并责令限期改正；对拒不改正的，由其上级机关或者所在单位给予直接责任者行政处分。
责令事项及前提核对
-/
def check_d4c0b22ca88a_60 : Rule :=
  ⟨"拒不招收符合条件的残疾人入学，在国家规定的录取标准以外附加条件限制残疾学生入学或者其他侵犯残疾人受教育权的", "由上级机关或者有关主管部门对责任单位给予批评教育并责令限期改正", .rectify⟩
theorem rule_d4c0b22ca88a_60 (e : Evidence) :
    inspectCase check_d4c0b22ca88a_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4c0b22ca88a_60.situation = .yes ∧ e.responseScope check_d4c0b22ca88a_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4c0b22ca88a_60.branch e = .yes ∧
    e.record check_d4c0b22ca88a_60.branch check_d4c0b22ca88a_60.response = .yes :=
  documented_iff check_d4c0b22ca88a_60 e
example : tests check_d4c0b22ca88a_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第十八条（节选）　从事服务业的经营者违反本办法第十二条第一款规定，不标明服务价格的，由物价管理部门按照国家有关价格管理的规定予以处罚。
处罚条件及认定核对
-/
def check_6a7f1ac0321c_18 : Rule :=
  ⟨"从事服务业的经营者违反本办法第十二条第一款规定，不标明服务价格的", "由物价管理部门按照国家有关价格管理的规定予以处罚", .impose⟩
theorem rule_6a7f1ac0321c_18 (e : Evidence) :
    inspectCase check_6a7f1ac0321c_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a7f1ac0321c_18.situation = .yes ∧ e.responseScope check_6a7f1ac0321c_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a7f1ac0321c_18.branch e = .yes ∧
    e.record check_6a7f1ac0321c_18.branch check_6a7f1ac0321c_18.response = .yes :=
  documented_iff check_6a7f1ac0321c_18 e
example : tests check_6a7f1ac0321c_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第二十一条（节选）　矿山安全监督人员和安全管理人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予处分。
追责前提及认定核对
-/
def check_290ebfbcc630_21 : Rule :=
  ⟨"矿山安全监督人员和安全管理人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_290ebfbcc630_21 (e : Evidence) :
    inspectCase check_290ebfbcc630_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_290ebfbcc630_21.situation = .yes ∧ e.responseScope check_290ebfbcc630_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_290ebfbcc630_21.branch e = .yes ∧
    e.record check_290ebfbcc630_21.branch check_290ebfbcc630_21.response = .yes :=
  documented_iff check_290ebfbcc630_21 e
example : tests check_290ebfbcc630_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第八十条（节选）　违反道路交通安全法律、行政法规和本办法规定的行为，依照《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和本办法以及其他有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_b63be49b9f98_80 : Rule :=
  ⟨"违反道路交通安全法律、行政法规和本办法规定的行为", "依照《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和本办法以及其他有关法律、法规的规定处罚", .refer⟩
theorem rule_b63be49b9f98_80 (e : Evidence) :
    inspectCase check_b63be49b9f98_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b63be49b9f98_80.situation = .yes ∧ e.responseScope check_b63be49b9f98_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b63be49b9f98_80.branch e = .yes ∧
    e.record check_b63be49b9f98_80.branch check_b63be49b9f98_80.response = .yes :=
  documented_iff check_b63be49b9f98_80 e
example : tests check_b63be49b9f98_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第四十四条（节选）　违反本办法，依照《防洪法》和本办法追究法律责任。
处理依据转引核对
-/
def check_48a8b1488034_44 : Rule :=
  ⟨"违反本办法", "依照《防洪法》和本办法追究法律责任", .refer⟩
theorem rule_48a8b1488034_44 (e : Evidence) :
    inspectCase check_48a8b1488034_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48a8b1488034_44.situation = .yes ∧ e.responseScope check_48a8b1488034_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48a8b1488034_44.branch e = .yes ∧
    e.record check_48a8b1488034_44.branch check_48a8b1488034_44.response = .yes :=
  documented_iff check_48a8b1488034_44 e
example : tests check_48a8b1488034_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第四十七条（节选）　国家工作人员违反《防洪法》和本办法，依照《防洪法》第六十四条规定，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，给予行政处分。
追责前提及认定核对
-/
def check_48a8b1488034_47 : Rule :=
  ⟨"国家工作人员违反《防洪法》和本办法，依照《防洪法》第六十四条规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_48a8b1488034_47 (e : Evidence) :
    inspectCase check_48a8b1488034_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48a8b1488034_47.situation = .yes ∧ e.responseScope check_48a8b1488034_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48a8b1488034_47.branch e = .yes ∧
    e.record check_48a8b1488034_47.branch check_48a8b1488034_47.response = .yes :=
  documented_iff check_48a8b1488034_47 e
example : tests check_48a8b1488034_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十八条（节选）　对违反《中华人民共和国集会游行示威法》和本办法的，依法追究法律责任。
追责前提及认定核对
-/
def check_9b2965b41970_18 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》和本办法的", "依法追究法律责任", .liability⟩
theorem rule_9b2965b41970_18 (e : Evidence) :
    inspectCase check_9b2965b41970_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b2965b41970_18.situation = .yes ∧ e.responseScope check_9b2965b41970_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b2965b41970_18.branch e = .yes ∧
    e.record check_9b2965b41970_18.branch check_9b2965b41970_18.response = .yes :=
  documented_iff check_9b2965b41970_18 e
example : tests check_9b2965b41970_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第二十一条（节选）　对小规模食品生产经营者的食品安全违法行为，依照本规定追究法律责任；未作规定的，依照《中华人民共和国食品安全法》追究法律责任。
处理依据转引核对
-/
def check_02061cc0a627_21 : Rule :=
  ⟨"对小规模食品生产经营者的食品安全违法行为", "依照本规定追究法律责任", .refer⟩
theorem rule_02061cc0a627_21 (e : Evidence) :
    inspectCase check_02061cc0a627_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_02061cc0a627_21.situation = .yes ∧ e.responseScope check_02061cc0a627_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_02061cc0a627_21.branch e = .yes ∧
    e.record check_02061cc0a627_21.branch check_02061cc0a627_21.response = .yes :=
  documented_iff check_02061cc0a627_21 e
example : tests check_02061cc0a627_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第三十八条（节选）　违反本条例第二十六条的规定，复制、印刷、出版、发行、销售、出租、放映有歧视、侮辱少数民族内容的音像制品、出版物，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，按照国家和本市有关规定予以处罚。
追责前提及认定核对
-/
def check_3a418b23f3a3_38 : Rule :=
  ⟨"违反本条例第二十六条的规定，复制、印刷、出版、发行、销售、出租、放映有歧视、侮辱少数民族内容的音像制品、出版物，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3a418b23f3a3_38 (e : Evidence) :
    inspectCase check_3a418b23f3a3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a418b23f3a3_38.situation = .yes ∧ e.responseScope check_3a418b23f3a3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a418b23f3a3_38.branch e = .yes ∧
    e.record check_3a418b23f3a3_38.branch check_3a418b23f3a3_38.response = .yes :=
  documented_iff check_3a418b23f3a3_38 e
example : tests check_3a418b23f3a3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第七十二条（节选）　国家机关工作人员在建设工程质量监督管理工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_635dcb8af2d1_72 : Rule :=
  ⟨"国家机关工作人员在建设工程质量监督管理工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_635dcb8af2d1_72 (e : Evidence) :
    inspectCase check_635dcb8af2d1_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_635dcb8af2d1_72.situation = .yes ∧ e.responseScope check_635dcb8af2d1_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_635dcb8af2d1_72.branch e = .yes ∧
    e.record check_635dcb8af2d1_72.branch check_635dcb8af2d1_72.response = .yes :=
  documented_iff check_635dcb8af2d1_72 e
example : tests check_635dcb8af2d1_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第七十五条（节选）　违反本条例第十一条规定，施工单位在施工中偷工减料，使用不合格建筑材料、建筑构配件和设备，或者有不按照施工图设计文件或者施工技术标准施工的，由住房城乡建设或者专业工程行政主管部门责令改正，处工程合同价款百分之二以上百分之四以下的罚款；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。
责令事项及前提核对
-/
def check_635dcb8af2d1_75 : Rule :=
  ⟨"违反本条例第十一条规定，施工单位在施工中偷工减料，使用不合格建筑材料、建筑构配件和设备，或者有不按照施工图设计文件或者施工技术标准施工的", "由住房城乡建设或者专业工程行政主管部门责令改正，处工程合同价款百分之二以上百分之四以下的罚款", .rectify⟩
theorem rule_635dcb8af2d1_75 (e : Evidence) :
    inspectCase check_635dcb8af2d1_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_635dcb8af2d1_75.situation = .yes ∧ e.responseScope check_635dcb8af2d1_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_635dcb8af2d1_75.branch e = .yes ∧
    e.record check_635dcb8af2d1_75.branch check_635dcb8af2d1_75.response = .yes :=
  documented_iff check_635dcb8af2d1_75 e
example : tests check_635dcb8af2d1_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第八十二条（节选）　违反本条例第二十四条规定，建设单位将一个单位工程发包给两个以上的施工单位，或者将预拌混凝土直接发包的，由住房城乡建设或者专业工程行政主管部门责令改正，处单位工程合同价款百分之零点五以上百分之一以下的罚款；对全部或者部分使用国有资金的项目，可以暂停项目执行或者资金拨付。
责令事项及前提核对
-/
def check_635dcb8af2d1_82 : Rule :=
  ⟨"违反本条例第二十四条规定，建设单位将一个单位工程发包给两个以上的施工单位，或者将预拌混凝土直接发包的", "由住房城乡建设或者专业工程行政主管部门责令改正，处单位工程合同价款百分之零点五以上百分之一以下的罚款", .rectify⟩
theorem rule_635dcb8af2d1_82 (e : Evidence) :
    inspectCase check_635dcb8af2d1_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_635dcb8af2d1_82.situation = .yes ∧ e.responseScope check_635dcb8af2d1_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_635dcb8af2d1_82.branch e = .yes ∧
    e.record check_635dcb8af2d1_82.branch check_635dcb8af2d1_82.response = .yes :=
  documented_iff check_635dcb8af2d1_82 e
example : tests check_635dcb8af2d1_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第一百零三条（节选）　违反本条例规定，建设工程有关单位和从业人员构成犯罪的，对直接责任人员依法追究刑事责任；造成损失的，责任单位依法承担赔偿责任。
追责前提及认定核对
-/
def check_635dcb8af2d1_103 : Rule :=
  ⟨"违反本条例规定，建设工程有关单位和从业人员构成犯罪的", "对直接责任人员依法追究刑事责任", .liability⟩
theorem rule_635dcb8af2d1_103 (e : Evidence) :
    inspectCase check_635dcb8af2d1_103 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_635dcb8af2d1_103.situation = .yes ∧ e.responseScope check_635dcb8af2d1_103.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_635dcb8af2d1_103.branch e = .yes ∧
    e.record check_635dcb8af2d1_103.branch check_635dcb8af2d1_103.response = .yes :=
  documented_iff check_635dcb8af2d1_103 e
example : tests check_635dcb8af2d1_103 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第五十一条（节选）　违反本条例第二十六条规定，未按照公共汽电车车身户外广告设置方案设置公共汽电车车身户外广告，或者在非公共汽电车车身上设置广告的，由城市管理综合执法机构责令限期改正；逾期不改正的，按照每辆车五千元处以罚款。
责令事项及前提核对
-/
def check_a7be32fafc73_51 : Rule :=
  ⟨"违反本条例第二十六条规定，未按照公共汽电车车身户外广告设置方案设置公共汽电车车身户外广告，或者在非公共汽电车车身上设置广告的", "由城市管理综合执法机构责令限期改正", .rectify⟩
theorem rule_a7be32fafc73_51 (e : Evidence) :
    inspectCase check_a7be32fafc73_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a7be32fafc73_51.situation = .yes ∧ e.responseScope check_a7be32fafc73_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a7be32fafc73_51.branch e = .yes ∧
    e.record check_a7be32fafc73_51.branch check_a7be32fafc73_51.response = .yes :=
  documented_iff check_a7be32fafc73_51 e
example : tests check_a7be32fafc73_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第五十三条（节选）　违反本条例第三十四条规定，设置的车身标识不符合要求的，由城市管理综合执法机构责令限期改正；逾期不改正的，按照每辆车二千元处以罚款。
责令事项及前提核对
-/
def check_a7be32fafc73_53 : Rule :=
  ⟨"违反本条例第三十四条规定，设置的车身标识不符合要求的", "由城市管理综合执法机构责令限期改正", .rectify⟩
theorem rule_a7be32fafc73_53 (e : Evidence) :
    inspectCase check_a7be32fafc73_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a7be32fafc73_53.situation = .yes ∧ e.responseScope check_a7be32fafc73_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a7be32fafc73_53.branch e = .yes ∧
    e.record check_a7be32fafc73_53.branch check_a7be32fafc73_53.response = .yes :=
  documented_iff check_a7be32fafc73_53 e
example : tests check_a7be32fafc73_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第四十六条（节选）　违反本条例的行为，法律、行政法规有规定的，依照其规定追究法律责任；没有法律、行政法规规定的，适用本条例规定。
处理依据转引核对
-/
def check_2acedd4bc502_46 : Rule :=
  ⟨"违反本条例的行为，法律、行政法规有规定的", "依照其规定追究法律责任", .refer⟩
theorem rule_2acedd4bc502_46 (e : Evidence) :
    inspectCase check_2acedd4bc502_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2acedd4bc502_46.situation = .yes ∧ e.responseScope check_2acedd4bc502_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2acedd4bc502_46.branch e = .yes ∧
    e.record check_2acedd4bc502_46.branch check_2acedd4bc502_46.response = .yes :=
  documented_iff check_2acedd4bc502_46 e
example : tests check_2acedd4bc502_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第六十八条（节选）　旅行社违反本条例第二十八条规定，委派不符合规定的导游为团队旅游提供服务，未向导游全额支付团队旅游接待和服务费用，要求导游垫付或者向导游收取费用的，由旅游行政部门按照《中华人民共和国旅游法》第九十六条规定处罚。
处罚条件及认定核对
-/
def check_4c578a87a59e_68 : Rule :=
  ⟨"旅行社违反本条例第二十八条规定，委派不符合规定的导游为团队旅游提供服务，未向导游全额支付团队旅游接待和服务费用，要求导游垫付或者向导游收取费用的", "由旅游行政部门按照《中华人民共和国旅游法》第九十六条规定处罚", .impose⟩
theorem rule_4c578a87a59e_68 (e : Evidence) :
    inspectCase check_4c578a87a59e_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c578a87a59e_68.situation = .yes ∧ e.responseScope check_4c578a87a59e_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c578a87a59e_68.branch e = .yes ∧
    e.record check_4c578a87a59e_68.branch check_4c578a87a59e_68.response = .yes :=
  documented_iff check_4c578a87a59e_68 e
example : tests check_4c578a87a59e_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第七十二条（节选）　景区在旅游者数量可能达到最大承载量时，未依照本条例规定公告或者未向所在地区人民政府报告，未及时采取疏导、分流等措施，或者超过最大承载量接待旅游者的，由景区主管部门按照《中华人民共和国旅游法》第一百零五条规定处罚。
处罚条件及认定核对
-/
def check_4c578a87a59e_72 : Rule :=
  ⟨"景区在旅游者数量可能达到最大承载量时，未依照本条例规定公告或者未向所在地区人民政府报告，未及时采取疏导、分流等措施，或者超过最大承载量接待旅游者的", "由景区主管部门按照《中华人民共和国旅游法》第一百零五条规定处罚", .impose⟩
theorem rule_4c578a87a59e_72 (e : Evidence) :
    inspectCase check_4c578a87a59e_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c578a87a59e_72.situation = .yes ∧ e.responseScope check_4c578a87a59e_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c578a87a59e_72.branch e = .yes ∧
    e.record check_4c578a87a59e_72.branch check_4c578a87a59e_72.response = .yes :=
  documented_iff check_4c578a87a59e_72 e
example : tests check_4c578a87a59e_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第七十三条（节选）　旅行社违反本条例第四十条第二款规定，使用不具有旅游客运资质的车辆为团队旅游服务的，由旅游行政部门按照《中华人民共和国旅游法》第九十七条规定处罚。
处罚条件及认定核对
-/
def check_4c578a87a59e_73 : Rule :=
  ⟨"旅行社违反本条例第四十条第二款规定，使用不具有旅游客运资质的车辆为团队旅游服务的", "由旅游行政部门按照《中华人民共和国旅游法》第九十七条规定处罚", .impose⟩
theorem rule_4c578a87a59e_73 (e : Evidence) :
    inspectCase check_4c578a87a59e_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c578a87a59e_73.situation = .yes ∧ e.responseScope check_4c578a87a59e_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c578a87a59e_73.branch e = .yes ∧
    e.record check_4c578a87a59e_73.branch check_4c578a87a59e_73.response = .yes :=
  documented_iff check_4c578a87a59e_73 e
example : tests check_4c578a87a59e_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第七十六条（节选）　旅游购物场所经营者、另行付费旅游项目经营者违反本条例第四十五条规定，以回扣、人头费或者奖励费等财物或者其他手段给予旅行社、导游、旅游客运车辆驾驶人员贿赂的，由工商行政管理部门按照《中华人民共和国反不正当竞争法》相关规定处罚。
处罚条件及认定核对
-/
def check_4c578a87a59e_76 : Rule :=
  ⟨"旅游购物场所经营者、另行付费旅游项目经营者违反本条例第四十五条规定，以回扣、人头费或者奖励费等财物或者其他手段给予旅行社、导游、旅游客运车辆驾驶人员贿赂的", "由工商行政管理部门按照《中华人民共和国反不正当竞争法》相关规定处罚", .impose⟩
theorem rule_4c578a87a59e_76 (e : Evidence) :
    inspectCase check_4c578a87a59e_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c578a87a59e_76.situation = .yes ∧ e.responseScope check_4c578a87a59e_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c578a87a59e_76.branch e = .yes ∧
    e.record check_4c578a87a59e_76.branch check_4c578a87a59e_76.response = .yes :=
  documented_iff check_4c578a87a59e_76 e
example : tests check_4c578a87a59e_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第七十七条（节选）　旅游购物场所违反本条例第四十六条规定，未向旅游者提供有关商品的真实信息，销售假冒伪劣商品，或者利用虚假、引人误解的价格手段诱骗旅游者进行交易的，由工商行政管理部门、发展改革部门按照《中华人民共和国消费者权益保护法》《中华人民共和国价格法》相关规定处罚。
处罚条件及认定核对
-/
def check_4c578a87a59e_77 : Rule :=
  ⟨"旅游购物场所违反本条例第四十六条规定，未向旅游者提供有关商品的真实信息，销售假冒伪劣商品，或者利用虚假、引人误解的价格手段诱骗旅游者进行交易的", "由工商行政管理部门、发展改革部门按照《中华人民共和国消费者权益保护法》《中华人民共和国价格法》相关规定处罚", .impose⟩
theorem rule_4c578a87a59e_77 (e : Evidence) :
    inspectCase check_4c578a87a59e_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c578a87a59e_77.situation = .yes ∧ e.responseScope check_4c578a87a59e_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c578a87a59e_77.branch e = .yes ∧
    e.record check_4c578a87a59e_77.branch check_4c578a87a59e_77.response = .yes :=
  documented_iff check_4c578a87a59e_77 e
example : tests check_4c578a87a59e_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第八十二条（节选）　旅行社违反本条例第五十五条规定，在旅游合同中未明示所游览景区的具体名称或者对不进入游览的收费景区未予注明的，由旅游行政部门按照《中华人民共和国旅游法》第九十七条规定处罚。
处罚条件及认定核对
-/
def check_4c578a87a59e_82 : Rule :=
  ⟨"旅行社违反本条例第五十五条规定，在旅游合同中未明示所游览景区的具体名称或者对不进入游览的收费景区未予注明的", "由旅游行政部门按照《中华人民共和国旅游法》第九十七条规定处罚", .impose⟩
theorem rule_4c578a87a59e_82 (e : Evidence) :
    inspectCase check_4c578a87a59e_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c578a87a59e_82.situation = .yes ∧ e.responseScope check_4c578a87a59e_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c578a87a59e_82.branch e = .yes ∧
    e.record check_4c578a87a59e_82.branch check_4c578a87a59e_82.response = .yes :=
  documented_iff check_4c578a87a59e_82 e
example : tests check_4c578a87a59e_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第三十六条（节选）　建设单位、设计单位、施工单位、工程监理单位违反本条例规定的，由规划自然资源、住房和城乡建设或者专业工程行政主管部门依据职权依法处罚。
处罚条件及认定核对
-/
def check_79c697495497_36 : Rule :=
  ⟨"建设单位、设计单位、施工单位、工程监理单位违反本条例规定的", "由规划自然资源、住房和城乡建设或者专业工程行政主管部门依据职权依法处罚", .impose⟩
theorem rule_79c697495497_36 (e : Evidence) :
    inspectCase check_79c697495497_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79c697495497_36.situation = .yes ∧ e.responseScope check_79c697495497_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79c697495497_36.branch e = .yes ∧
    e.record check_79c697495497_36.branch check_79c697495497_36.response = .yes :=
  documented_iff check_79c697495497_36 e
example : tests check_79c697495497_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第三十九条（节选）　违反本条例第十七条第一款规定，擅自改变无障碍停车位用途的，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，按照擅自改变用途的无障碍停车位数量，每个泊位处一万元罚款。
责令事项及前提核对
-/
def check_79c697495497_39 : Rule :=
  ⟨"违反本条例第十七条第一款规定，擅自改变无障碍停车位用途的", "由街道办事处或者乡镇人民政府责令限期改正", .rectify⟩
theorem rule_79c697495497_39 (e : Evidence) :
    inspectCase check_79c697495497_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79c697495497_39.situation = .yes ∧ e.responseScope check_79c697495497_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79c697495497_39.branch e = .yes ∧
    e.record check_79c697495497_39.branch check_79c697495497_39.response = .yes :=
  documented_iff check_79c697495497_39 e
example : tests check_79c697495497_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第三十七条（节选）　违反本条例第二十七条、第三十条规定的，依照水、防洪、水污染防治、水土保持等法律、法规的有关规定进行处罚。
处理依据转引核对
-/
def check_67ba9cb96090_37 : Rule :=
  ⟨"违反本条例第二十七条、第三十条规定的", "依照水、防洪、水污染防治、水土保持等法律、法规的有关规定进行处罚", .refer⟩
theorem rule_67ba9cb96090_37 (e : Evidence) :
    inspectCase check_67ba9cb96090_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67ba9cb96090_37.situation = .yes ∧ e.responseScope check_67ba9cb96090_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67ba9cb96090_37.branch e = .yes ∧
    e.record check_67ba9cb96090_37.branch check_67ba9cb96090_37.response = .yes :=
  documented_iff check_67ba9cb96090_37 e
example : tests check_67ba9cb96090_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第五十二条（节选）　因污染环境、破坏生态造成生态涵养区生态环境损害的单位和个人，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_3c0366df0d92_52 : Rule :=
  ⟨"因污染环境、破坏生态造成生态涵养区生态环境损害的单位和个人", "依法承担赔偿责任", .compensate⟩
theorem rule_3c0366df0d92_52 (e : Evidence) :
    inspectCase check_3c0366df0d92_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c0366df0d92_52.situation = .yes ∧ e.responseScope check_3c0366df0d92_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c0366df0d92_52.branch e = .yes ∧
    e.record check_3c0366df0d92_52.branch check_3c0366df0d92_52.response = .yes :=
  documented_iff check_3c0366df0d92_52 e
example : tests check_3c0366df0d92_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第三十六条（节选）　负责矿产资源勘查、开采监督管理工作的国家工作人员和其他有关国家工作人员徇私舞弊、滥用职权或者玩忽职守，违法批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，或者对违法采矿行为不依法予以制止、处罚，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予行政处分。
追责前提及认定核对
-/
def check_d3a0e77d33e0_36 : Rule :=
  ⟨"负责矿产资源勘查、开采监督管理工作的国家工作人员和其他有关国家工作人员徇私舞弊、滥用职权或者玩忽职守，违法批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，或者对违法采矿行为不依法予以制止、处罚，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d3a0e77d33e0_36 (e : Evidence) :
    inspectCase check_d3a0e77d33e0_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3a0e77d33e0_36.situation = .yes ∧ e.responseScope check_d3a0e77d33e0_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3a0e77d33e0_36.branch e = .yes ∧
    e.record check_d3a0e77d33e0_36.branch check_d3a0e77d33e0_36.response = .yes :=
  documented_iff check_d3a0e77d33e0_36 e
example : tests check_d3a0e77d33e0_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第六十三条（节选）　违反本条例第二十五条规定，建设单位未按照要求公示绿地平面图的，责令限期改正；逾期不改正的，处5000元罚款。
责令事项及前提核对
-/
def check_0073d439641f_63 : Rule :=
  ⟨"违反本条例第二十五条规定，建设单位未按照要求公示绿地平面图的", "责令限期改正", .rectify⟩
theorem rule_0073d439641f_63 (e : Evidence) :
    inspectCase check_0073d439641f_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0073d439641f_63.situation = .yes ∧ e.responseScope check_0073d439641f_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0073d439641f_63.branch e = .yes ∧
    e.record check_0073d439641f_63.branch check_0073d439641f_63.response = .yes :=
  documented_iff check_0073d439641f_63 e
example : tests check_0073d439641f_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第六十九条（节选）　违反本条例第五十八条规定移植树木的，责令限期改正；无法改正的，责令在规定地点补种移植株数5倍的树木，并可以处所移植树木价值3至5倍的罚款。
责令事项及前提核对
-/
def check_0073d439641f_69 : Rule :=
  ⟨"违反本条例第五十八条规定移植树木的", "责令限期改正", .rectify⟩
theorem rule_0073d439641f_69 (e : Evidence) :
    inspectCase check_0073d439641f_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0073d439641f_69.situation = .yes ∧ e.responseScope check_0073d439641f_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0073d439641f_69.branch e = .yes ∧
    e.record check_0073d439641f_69.branch check_0073d439641f_69.response = .yes :=
  documented_iff check_0073d439641f_69 e
example : tests check_0073d439641f_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第七十条（节选）　违反本条例第五十九条规定砍伐树木的，责令停止违法行为，并在规定地点补种砍伐株数10倍的树木，处所砍伐树木价值5至10倍的罚款。
责令事项及前提核对
-/
def check_0073d439641f_70 : Rule :=
  ⟨"违反本条例第五十九条规定砍伐树木的", "责令停止违法行为，并在规定地点补种砍伐株数10倍的树木，处所砍伐树木价值5至10倍的罚款", .rectify⟩
theorem rule_0073d439641f_70 (e : Evidence) :
    inspectCase check_0073d439641f_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0073d439641f_70.situation = .yes ∧ e.responseScope check_0073d439641f_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0073d439641f_70.branch e = .yes ∧
    e.record check_0073d439641f_70.branch check_0073d439641f_70.response = .yes :=
  documented_iff check_0073d439641f_70 e
example : tests check_0073d439641f_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第四十一条（节选）　对不履行保护老年人合法权益职责的部门和单位，由其上级主管部门给予批评教育，责令改正。
责令事项及前提核对
-/
def check_e5aafec255f5_41 : Rule :=
  ⟨"对不履行保护老年人合法权益职责的部门和单位", "由其上级主管部门给予批评教育，责令改正", .rectify⟩
theorem rule_e5aafec255f5_41 (e : Evidence) :
    inspectCase check_e5aafec255f5_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5aafec255f5_41.situation = .yes ∧ e.responseScope check_e5aafec255f5_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5aafec255f5_41.branch e = .yes ∧
    e.record check_e5aafec255f5_41.branch check_e5aafec255f5_41.response = .yes :=
  documented_iff check_e5aafec255f5_41 e
example : tests check_e5aafec255f5_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第四十三条（节选）　对违反本条例规定的行为，有关法律、法规规定法律责任的，按照其规定追究法律责任。
处理依据转引核对
-/
def check_ef82b6b0f7fb_43 : Rule :=
  ⟨"对违反本条例规定的行为，有关法律、法规规定法律责任的", "按照其规定追究法律责任", .refer⟩
theorem rule_ef82b6b0f7fb_43 (e : Evidence) :
    inspectCase check_ef82b6b0f7fb_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef82b6b0f7fb_43.situation = .yes ∧ e.responseScope check_ef82b6b0f7fb_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef82b6b0f7fb_43.branch e = .yes ∧
    e.record check_ef82b6b0f7fb_43.branch check_ef82b6b0f7fb_43.response = .yes :=
  documented_iff check_ef82b6b0f7fb_43 e
example : tests check_ef82b6b0f7fb_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
