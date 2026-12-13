import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第六十三条（节选）　适龄儿童、少年的父母或者其他法定监护人无正当理由未依法送适龄儿童、少年入学接受并完成义务教育的，由当地乡镇人民政府或者区县（自治县）教育行政部门给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_309203bf7c3a_63 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人无正当理由未依法送适龄儿童、少年入学接受并完成义务教育的", "由当地乡镇人民政府或者区县（自治县）教育行政部门给予批评教育，责令限期改正", .rectify⟩
theorem rule_309203bf7c3a_63 (e : Evidence) :
    inspectCase check_309203bf7c3a_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_309203bf7c3a_63.situation = .yes ∧ e.responseScope check_309203bf7c3a_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_309203bf7c3a_63.branch e = .yes ∧
    e.record check_309203bf7c3a_63.branch check_309203bf7c3a_63.response = .yes :=
  documented_iff check_309203bf7c3a_63 e
example : tests check_309203bf7c3a_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第四十条（节选）　对不履行计划生育管理职责和义务的部门，由本级人民政府责令改正，并给予通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_300e74380f35_40 : Rule :=
  ⟨"对不履行计划生育管理职责和义务的部门", "由本级人民政府责令改正，并给予通报批评", .rectify⟩
theorem rule_300e74380f35_40 (e : Evidence) :
    inspectCase check_300e74380f35_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_300e74380f35_40.situation = .yes ∧ e.responseScope check_300e74380f35_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_300e74380f35_40.branch e = .yes ∧
    e.record check_300e74380f35_40.branch check_300e74380f35_40.response = .yes :=
  documented_iff check_300e74380f35_40 e
example : tests check_300e74380f35_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第三十一条（节选）　情节严重的，由有关单位依法追究相关负责人和直接责任人的责任。
追责前提及认定核对
-/
def check_60e5784da9e6_31 : Rule :=
  ⟨"情节严重的", "由有关单位依法追究相关负责人和直接责任人的责任", .liability⟩
theorem rule_60e5784da9e6_31 (e : Evidence) :
    inspectCase check_60e5784da9e6_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60e5784da9e6_31.situation = .yes ∧ e.responseScope check_60e5784da9e6_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60e5784da9e6_31.branch e = .yes ∧
    e.record check_60e5784da9e6_31.branch check_60e5784da9e6_31.response = .yes :=
  documented_iff check_60e5784da9e6_31 e
example : tests check_60e5784da9e6_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第十六条（节选）　侵占、挪用、截留、私分或者以其他方式侵犯供销合作社合法财产，非法干预社有企业和基层供销合作社生产经营活动，造成经济损失的，依法追究法律责任。
追责前提及认定核对
-/
def check_b6d4c568f101_16 : Rule :=
  ⟨"侵占、挪用、截留、私分或者以其他方式侵犯供销合作社合法财产，非法干预社有企业和基层供销合作社生产经营活动，造成经济损失的", "依法追究法律责任", .liability⟩
theorem rule_b6d4c568f101_16 (e : Evidence) :
    inspectCase check_b6d4c568f101_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b6d4c568f101_16.situation = .yes ∧ e.responseScope check_b6d4c568f101_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b6d4c568f101_16.branch e = .yes ∧
    e.record check_b6d4c568f101_16.branch check_b6d4c568f101_16.response = .yes :=
  documented_iff check_b6d4c568f101_16 e
example : tests check_b6d4c568f101_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第五十三条（节选）　国家机关工作人员在司法鉴定管理工作中滥用职权、玩忽职守、徇私舞弊的，依法追究法律责任。
追责前提及认定核对
-/
def check_7ec003e486ca_53 : Rule :=
  ⟨"国家机关工作人员在司法鉴定管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法追究法律责任", .liability⟩
theorem rule_7ec003e486ca_53 (e : Evidence) :
    inspectCase check_7ec003e486ca_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ec003e486ca_53.situation = .yes ∧ e.responseScope check_7ec003e486ca_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ec003e486ca_53.branch e = .yes ∧
    e.record check_7ec003e486ca_53.branch check_7ec003e486ca_53.response = .yes :=
  documented_iff check_7ec003e486ca_53 e
example : tests check_7ec003e486ca_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第三十条（节选）　骗取哲学社会科学表彰、奖励的，由授予的部门或者单位撤销其所获荣誉，收回奖章、证书，追回其所获奖金等物质奖励，并由其所在单位或者有关部门依法给予处分。
处分对象及认定核对
-/
def check_c7dc6621b01a_30 : Rule :=
  ⟨"骗取哲学社会科学表彰、奖励的", "由授予的部门或者单位撤销其所获荣誉，收回奖章、证书，追回其所获奖金等物质奖励，并由其所在单位或者有关部门依法给予处分", .discipline⟩
theorem rule_c7dc6621b01a_30 (e : Evidence) :
    inspectCase check_c7dc6621b01a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7dc6621b01a_30.situation = .yes ∧ e.responseScope check_c7dc6621b01a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7dc6621b01a_30.branch e = .yes ∧
    e.record check_c7dc6621b01a_30.branch check_c7dc6621b01a_30.response = .yes :=
  documented_iff check_c7dc6621b01a_30 e
example : tests check_c7dc6621b01a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第五十二条（节选）　违反本条例第三十七条规定，擅自移植古树名木和古树后备资源的，责令赔偿损失，并按照补偿费的三倍至五倍处以罚款；毁损、砍伐古树名木和古树后备资源的，责令赔偿损失，并按照补偿费的五倍至十倍处以罚款。
责令事项及前提核对
-/
def check_11d468cecb90_52 : Rule :=
  ⟨"违反本条例第三十七条规定，擅自移植古树名木和古树后备资源的", "责令赔偿损失，并按照补偿费的三倍至五倍处以罚款", .rectify⟩
theorem rule_11d468cecb90_52 (e : Evidence) :
    inspectCase check_11d468cecb90_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11d468cecb90_52.situation = .yes ∧ e.responseScope check_11d468cecb90_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11d468cecb90_52.branch e = .yes ∧
    e.record check_11d468cecb90_52.branch check_11d468cecb90_52.response = .yes :=
  documented_iff check_11d468cecb90_52 e
example : tests check_11d468cecb90_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第三十条（节选）　违反本条例规定，在大足石刻保护范围或者建设控制地带内排放大气污染物或者使用高污染燃料的，责令改正，由生态环境部门依法予以处罚。
责令事项及前提核对
-/
def check_b84bd87824c1_30 : Rule :=
  ⟨"违反本条例规定，在大足石刻保护范围或者建设控制地带内排放大气污染物或者使用高污染燃料的", "责令改正，由生态环境部门依法予以处罚", .rectify⟩
theorem rule_b84bd87824c1_30 (e : Evidence) :
    inspectCase check_b84bd87824c1_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b84bd87824c1_30.situation = .yes ∧ e.responseScope check_b84bd87824c1_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b84bd87824c1_30.branch e = .yes ∧
    e.record check_b84bd87824c1_30.branch check_b84bd87824c1_30.response = .yes :=
  documented_iff check_b84bd87824c1_30 e
example : tests check_b84bd87824c1_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第五十三条（节选）　违反本条例规定侵害妇女合法权益，法律、法规已有规定处罚的，依照法律、法规的规定处罚。
处理依据转引核对
-/
def check_9d665c54bbbc_53 : Rule :=
  ⟨"违反本条例规定侵害妇女合法权益，法律、法规已有规定处罚的", "依照法律、法规的规定处罚", .refer⟩
theorem rule_9d665c54bbbc_53 (e : Evidence) :
    inspectCase check_9d665c54bbbc_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d665c54bbbc_53.situation = .yes ∧ e.responseScope check_9d665c54bbbc_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d665c54bbbc_53.branch e = .yes ∧
    e.record check_9d665c54bbbc_53.branch check_9d665c54bbbc_53.response = .yes :=
  documented_iff check_9d665c54bbbc_53 e
example : tests check_9d665c54bbbc_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第五十五条（节选）　国家机关、企业事业、个体经济组织、民办非企业单位、社会团体违反本条例第五十四条有关规定侵害妇女合法权益的，依法追究直接负责的主管人员和其他直接责任人员的责任。
追责前提及认定核对
-/
def check_9d665c54bbbc_55 : Rule :=
  ⟨"国家机关、企业事业、个体经济组织、民办非企业单位、社会团体违反本条例第五十四条有关规定侵害妇女合法权益的", "依法追究直接负责的主管人员和其他直接责任人员的责任", .liability⟩
theorem rule_9d665c54bbbc_55 (e : Evidence) :
    inspectCase check_9d665c54bbbc_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d665c54bbbc_55.situation = .yes ∧ e.responseScope check_9d665c54bbbc_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d665c54bbbc_55.branch e = .yes ∧
    e.record check_9d665c54bbbc_55.branch check_9d665c54bbbc_55.response = .yes :=
  documented_iff check_9d665c54bbbc_55 e
example : tests check_9d665c54bbbc_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第五十一条（节选）　公共文化设施管理单位违反本办法第二十九条规定，收费标准未报请批准或者超过批准标准的，由市场监督管理部门依照《中华人民共和国价格法》等法律、行政法规予以处罚。
处罚条件及认定核对
-/
def check_e5e70d0fa486_51 : Rule :=
  ⟨"公共文化设施管理单位违反本办法第二十九条规定，收费标准未报请批准或者超过批准标准的", "由市场监督管理部门依照《中华人民共和国价格法》等法律、行政法规予以处罚", .impose⟩
theorem rule_e5e70d0fa486_51 (e : Evidence) :
    inspectCase check_e5e70d0fa486_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5e70d0fa486_51.situation = .yes ∧ e.responseScope check_e5e70d0fa486_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5e70d0fa486_51.branch e = .yes ∧
    e.record check_e5e70d0fa486_51.branch check_e5e70d0fa486_51.response = .yes :=
  documented_iff check_e5e70d0fa486_51 e
example : tests check_e5e70d0fa486_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第二十五条（节选）　依照《中华人民共和国国旗法》和本办法规定纠正违法行为，追究法律责任，应当坚持处罚与教育相结合，规范国旗使用，维护国旗尊严。
追责前提及认定核对
-/
def check_493407d72339_25 : Rule :=
  ⟨"依照《中华人民共和国国旗法》和本办法规定纠正违法行为", "追究法律责任，应当坚持处罚与教育相结合，规范国旗使用，维护国旗尊严", .liability⟩
theorem rule_493407d72339_25 (e : Evidence) :
    inspectCase check_493407d72339_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_493407d72339_25.situation = .yes ∧ e.responseScope check_493407d72339_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_493407d72339_25.branch e = .yes ∧
    e.record check_493407d72339_25.branch check_493407d72339_25.response = .yes :=
  documented_iff check_493407d72339_25 e
example : tests check_493407d72339_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第四十七条（节选）　政府及其职能部门不履行工会法和本条例规定职责，造成后果的，对有关责任人员依法追究其责任。
追责前提及认定核对
-/
def check_bbaa37f8d789_47 : Rule :=
  ⟨"政府及其职能部门不履行工会法和本条例规定职责，造成后果的", "对有关责任人员依法追究其责任", .liability⟩
theorem rule_bbaa37f8d789_47 (e : Evidence) :
    inspectCase check_bbaa37f8d789_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbaa37f8d789_47.situation = .yes ∧ e.responseScope check_bbaa37f8d789_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbaa37f8d789_47.branch e = .yes ∧
    e.record check_bbaa37f8d789_47.branch check_bbaa37f8d789_47.response = .yes :=
  documented_iff check_bbaa37f8d789_47 e
example : tests check_bbaa37f8d789_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第四十八条（节选）　工会工作人员滥用职权、玩忽职守，徇私舞弊，贪污、挪用、侵占工会财产，情节轻微的，由工会组织予以批评教育或依法罢免，或由其所在单位或主管部门给予行政处分；情节严重、构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_bbaa37f8d789_48 : Rule :=
  ⟨"工会工作人员滥用职权、玩忽职守，徇私舞弊，贪污、挪用、侵占工会财产，情节轻微的", "由工会组织予以批评教育或依法罢免，或由其所在单位或主管部门给予行政处分", .discipline⟩
theorem rule_bbaa37f8d789_48 (e : Evidence) :
    inspectCase check_bbaa37f8d789_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbaa37f8d789_48.situation = .yes ∧ e.responseScope check_bbaa37f8d789_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbaa37f8d789_48.branch e = .yes ∧
    e.record check_bbaa37f8d789_48.branch check_bbaa37f8d789_48.response = .yes :=
  documented_iff check_bbaa37f8d789_48 e
example : tests check_bbaa37f8d789_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第十七条（节选）　负有解救职责的国家工作人员接到被拐卖的妇女、儿童及其家属的解救要求或者接到其他人的举报，对被拐卖的妇女、儿童有条件解救而不进行解救，造成严重后果，构成犯罪的，依法追究刑事责任；情节轻微的，由其所在单位或主管部门给予行政处分。
追责前提及认定核对
-/
def check_bf225a005086_17 : Rule :=
  ⟨"负有解救职责的国家工作人员接到被拐卖的妇女、儿童及其家属的解救要求或者接到其他人的举报，对被拐卖的妇女、儿童有条件解救而不进行解救，造成严重后果，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_bf225a005086_17 (e : Evidence) :
    inspectCase check_bf225a005086_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf225a005086_17.situation = .yes ∧ e.responseScope check_bf225a005086_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf225a005086_17.branch e = .yes ∧
    e.record check_bf225a005086_17.branch check_bf225a005086_17.response = .yes :=
  documented_iff check_bf225a005086_17 e
example : tests check_bf225a005086_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第十八条（节选）　国家工作人员在办理拐卖妇女、儿童违法犯罪案件或者解救被拐卖的妇女、儿童工作中徇私舞弊、敲诈勒索、贪污受贿等构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_bf225a005086_18 : Rule :=
  ⟨"国家工作人员在办理拐卖妇女、儿童违法犯罪案件或者解救被拐卖的妇女、儿童工作中徇私舞弊、敲诈勒索、贪污受贿等构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_bf225a005086_18 (e : Evidence) :
    inspectCase check_bf225a005086_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf225a005086_18.situation = .yes ∧ e.responseScope check_bf225a005086_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf225a005086_18.branch e = .yes ∧
    e.record check_bf225a005086_18.branch check_bf225a005086_18.response = .yes :=
  documented_iff check_bf225a005086_18 e
example : tests check_bf225a005086_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第五十一条（节选）　村镇规划、建设和管理人员滥用职权、玩忽职守或者徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_1130839cb8ba_51 : Rule :=
  ⟨"村镇规划、建设和管理人员滥用职权、玩忽职守或者徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_1130839cb8ba_51 (e : Evidence) :
    inspectCase check_1130839cb8ba_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1130839cb8ba_51.situation = .yes ∧ e.responseScope check_1130839cb8ba_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1130839cb8ba_51.branch e = .yes ∧
    e.record check_1130839cb8ba_51.branch check_1130839cb8ba_51.response = .yes :=
  documented_iff check_1130839cb8ba_51 e
example : tests check_1130839cb8ba_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第四十七条（节选）　有其他水上交通安全违法行为的，由海事管理机构、渔政管理机构及其他管理机构根据各自法定职责和有关法律法规实施处罚。
处罚条件及认定核对
-/
def check_9ab1719119f5_47 : Rule :=
  ⟨"有其他水上交通安全违法行为的", "由海事管理机构、渔政管理机构及其他管理机构根据各自法定职责和有关法律法规实施处罚", .impose⟩
theorem rule_9ab1719119f5_47 (e : Evidence) :
    inspectCase check_9ab1719119f5_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ab1719119f5_47.situation = .yes ∧ e.responseScope check_9ab1719119f5_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ab1719119f5_47.branch e = .yes ∧
    e.record check_9ab1719119f5_47.branch check_9ab1719119f5_47.response = .yes :=
  documented_iff check_9ab1719119f5_47 e
example : tests check_9ab1719119f5_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第四十一条（节选）　违反本条例规定取用地下水的由水行政主管部门依照有关法律、行政法规规定予以处罚，水行政主管部门可以责令限期拆除取水设施。
责令事项及前提核对
-/
def check_53a67d8c3adb_41 : Rule :=
  ⟨"违反本条例规定取用地下水的由水行政主管部门依照有关法律、行政法规规定予以处罚", "水行政主管部门可以责令限期拆除取水设施", .rectify⟩
theorem rule_53a67d8c3adb_41 (e : Evidence) :
    inspectCase check_53a67d8c3adb_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_53a67d8c3adb_41.situation = .yes ∧ e.responseScope check_53a67d8c3adb_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_53a67d8c3adb_41.branch e = .yes ∧
    e.record check_53a67d8c3adb_41.branch check_53a67d8c3adb_41.response = .yes :=
  documented_iff check_53a67d8c3adb_41 e
example : tests check_53a67d8c3adb_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第三十一条（节选）　价格认定人员在价格认定活动中，因故意或重大过失行为给当事人造成损失的，其所在的价格认定机构依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_8bf2674a0b5d_31 : Rule :=
  ⟨"价格认定人员在价格认定活动中，因故意或重大过失行为给当事人造成损失的", "其所在的价格认定机构依法承担赔偿责任", .compensate⟩
theorem rule_8bf2674a0b5d_31 (e : Evidence) :
    inspectCase check_8bf2674a0b5d_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8bf2674a0b5d_31.situation = .yes ∧ e.responseScope check_8bf2674a0b5d_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8bf2674a0b5d_31.branch e = .yes ∧
    e.record check_8bf2674a0b5d_31.branch check_8bf2674a0b5d_31.response = .yes :=
  documented_iff check_8bf2674a0b5d_31 e
example : tests check_8bf2674a0b5d_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第三十一条（节选）　违法建设的港口、码头或者其他港口设施，由市、区县（自治县）人民政府或者交通主管部门责令限期改正；逾期未改正的，由作出限期改正决定的机关申请人民法院强制拆除违法建设的设施。
责令事项及前提核对
-/
def check_cc0e1a55e400_31 : Rule :=
  ⟨"违法建设的港口、码头或者其他港口设施", "由市、区县（自治县）人民政府或者交通主管部门责令限期改正", .rectify⟩
theorem rule_cc0e1a55e400_31 (e : Evidence) :
    inspectCase check_cc0e1a55e400_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc0e1a55e400_31.situation = .yes ∧ e.responseScope check_cc0e1a55e400_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc0e1a55e400_31.branch e = .yes ∧
    e.record check_cc0e1a55e400_31.branch check_cc0e1a55e400_31.response = .yes :=
  documented_iff check_cc0e1a55e400_31 e
example : tests check_cc0e1a55e400_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第三十四条（节选）　其他法律、法规对本条例规定的违法行为另有行政处罚规定的，适用其规定。
处理依据转引核对
-/
def check_9640681e89ec_34 : Rule :=
  ⟨"其他法律、法规对本条例规定的违法行为另有行政处罚规定的", "适用其规定", .refer⟩
theorem rule_9640681e89ec_34 (e : Evidence) :
    inspectCase check_9640681e89ec_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9640681e89ec_34.situation = .yes ∧ e.responseScope check_9640681e89ec_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9640681e89ec_34.branch e = .yes ∧
    e.record check_9640681e89ec_34.branch check_9640681e89ec_34.response = .yes :=
  documented_iff check_9640681e89ec_34 e
example : tests check_9640681e89ec_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第二十八条（节选）　违反本条例第十六条规定的单位和个人，由市或区县（自治县）爱卫会办公室给予批评教育，责令限期改正；逾期不改的，给予通报批评。
责令事项及前提核对
-/
def check_bd80839530a4_28 : Rule :=
  ⟨"违反本条例第十六条规定的单位和个人", "由市或区县（自治县）爱卫会办公室给予批评教育，责令限期改正", .rectify⟩
theorem rule_bd80839530a4_28 (e : Evidence) :
    inspectCase check_bd80839530a4_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd80839530a4_28.situation = .yes ∧ e.responseScope check_bd80839530a4_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd80839530a4_28.branch e = .yes ∧
    e.record check_bd80839530a4_28.branch check_bd80839530a4_28.response = .yes :=
  documented_iff check_bd80839530a4_28 e
example : tests check_bd80839530a4_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第三十四条（节选）　爱卫会委员部门不履行本条例规定的职责，造成不良后果的，由爱卫会提请监察机关对负有责任的主管人员和其他直接责任人员追究行政责任。
追责前提及认定核对
-/
def check_bd80839530a4_34 : Rule :=
  ⟨"爱卫会委员部门不履行本条例规定的职责，造成不良后果的", "由爱卫会提请监察机关对负有责任的主管人员和其他直接责任人员追究行政责任", .liability⟩
theorem rule_bd80839530a4_34 (e : Evidence) :
    inspectCase check_bd80839530a4_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd80839530a4_34.situation = .yes ∧ e.responseScope check_bd80839530a4_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd80839530a4_34.branch e = .yes ∧
    e.record check_bd80839530a4_34.branch check_bd80839530a4_34.response = .yes :=
  documented_iff check_bd80839530a4_34 e
example : tests check_bd80839530a4_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第二十一条（节选）　非法出借、转让社会保障卡，冒领、冒用、盗用他人社会保障卡，伪造、变造、买卖社会保障卡，买卖或者使用伪造、变造的社会保障卡的，由有关部门依法追究法律责任。
追责前提及认定核对
-/
def check_c0ee4c4494de_21 : Rule :=
  ⟨"非法出借、转让社会保障卡，冒领、冒用、盗用他人社会保障卡，伪造、变造、买卖社会保障卡，买卖或者使用伪造、变造的社会保障卡的", "由有关部门依法追究法律责任", .liability⟩
theorem rule_c0ee4c4494de_21 (e : Evidence) :
    inspectCase check_c0ee4c4494de_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c0ee4c4494de_21.situation = .yes ∧ e.responseScope check_c0ee4c4494de_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c0ee4c4494de_21.branch e = .yes ∧
    e.record check_c0ee4c4494de_21.branch check_c0ee4c4494de_21.response = .yes :=
  documented_iff check_c0ee4c4494de_21 e
example : tests check_c0ee4c4494de_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第四十四条（节选）　各级人民政府、政府统计机构和有关部门以及各单位的负责人，违反本条例第二十条规定，或者对本地方、本部门、本单位发生的严重统计违法行为失察的，由任免机关或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报。
处分对象及认定核对
-/
def check_842985b7e795_44 : Rule :=
  ⟨"各级人民政府、政府统计机构和有关部门以及各单位的负责人，违反本条例第二十条规定，或者对本地方、本部门、本单位发生的严重统计违法行为失察的", "由任免机关或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报", .discipline⟩
theorem rule_842985b7e795_44 (e : Evidence) :
    inspectCase check_842985b7e795_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_842985b7e795_44.situation = .yes ∧ e.responseScope check_842985b7e795_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_842985b7e795_44.branch e = .yes ∧
    e.record check_842985b7e795_44.branch check_842985b7e795_44.response = .yes :=
  documented_iff check_842985b7e795_44 e
example : tests check_842985b7e795_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第二十六条（节选）　违反本条例第十九条的规定，规划设计单位不按技术规程进行规划设计，使造林绿化及其成活率达不到最低标准的，责令退还设计费，赔偿经济损失；施工单位不按技术规程进行绿化造成损失的，责令限期补植或者赔偿经济损失。
责令事项及前提核对
-/
def check_6a51f6bb66ea_26 : Rule :=
  ⟨"违反本条例第十九条的规定，规划设计单位不按技术规程进行规划设计，使造林绿化及其成活率达不到最低标准的", "责令退还设计费，赔偿经济损失", .rectify⟩
theorem rule_6a51f6bb66ea_26 (e : Evidence) :
    inspectCase check_6a51f6bb66ea_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a51f6bb66ea_26.situation = .yes ∧ e.responseScope check_6a51f6bb66ea_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a51f6bb66ea_26.branch e = .yes ∧
    e.record check_6a51f6bb66ea_26.branch check_6a51f6bb66ea_26.response = .yes :=
  documented_iff check_6a51f6bb66ea_26 e
example : tests check_6a51f6bb66ea_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第三十九条（节选）　违反本条例第十六条规定的单位和个人，责令立即停止违法行为，造成蚕种损失的，应承担相应的赔偿责任。
赔偿和致损归属核对
-/
def check_bc4b0a915e8e_39 : Rule :=
  ⟨"违反本条例第十六条规定的单位和个人，责令立即停止违法行为，造成蚕种损失的", "应承担相应的赔偿责任", .compensate⟩
theorem rule_bc4b0a915e8e_39 (e : Evidence) :
    inspectCase check_bc4b0a915e8e_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc4b0a915e8e_39.situation = .yes ∧ e.responseScope check_bc4b0a915e8e_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc4b0a915e8e_39.branch e = .yes ∧
    e.record check_bc4b0a915e8e_39.branch check_bc4b0a915e8e_39.response = .yes :=
  documented_iff check_bc4b0a915e8e_39 e
example : tests check_bc4b0a915e8e_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第三十九条（节选）　弄虚作假骗取见义勇为奖励或者保护的，由原认定或者批准机关公开注销其奖励证书，追回所获奖励以及其他有关的经济利益，取消相关待遇，依法追究法律责任。
追责前提及认定核对
-/
def check_96d0ed89e8f3_39 : Rule :=
  ⟨"弄虚作假骗取见义勇为奖励或者保护的", "由原认定或者批准机关公开注销其奖励证书，追回所获奖励以及其他有关的经济利益，取消相关待遇，依法追究法律责任", .liability⟩
theorem rule_96d0ed89e8f3_39 (e : Evidence) :
    inspectCase check_96d0ed89e8f3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_96d0ed89e8f3_39.situation = .yes ∧ e.responseScope check_96d0ed89e8f3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_96d0ed89e8f3_39.branch e = .yes ∧
    e.record check_96d0ed89e8f3_39.branch check_96d0ed89e8f3_39.response = .yes :=
  documented_iff check_96d0ed89e8f3_39 e
example : tests check_96d0ed89e8f3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第六十二条（节选）　邮政企业、快递企业违反邮政服务、快递业务管理其他规定的，由邮政管理部门依照邮政管理法律、法规、规章的规定予以处罚。
处罚条件及认定核对
-/
def check_579a902cfc87_62 : Rule :=
  ⟨"邮政企业、快递企业违反邮政服务、快递业务管理其他规定的", "由邮政管理部门依照邮政管理法律、法规、规章的规定予以处罚", .impose⟩
theorem rule_579a902cfc87_62 (e : Evidence) :
    inspectCase check_579a902cfc87_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_579a902cfc87_62.situation = .yes ∧ e.responseScope check_579a902cfc87_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_579a902cfc87_62.branch e = .yes ∧
    e.record check_579a902cfc87_62.branch check_579a902cfc87_62.response = .yes :=
  documented_iff check_579a902cfc87_62 e
example : tests check_579a902cfc87_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第三十七条（节选）　违反本条例第十一条的规定，不按照批准的总体规划和作业设计施工的，责令限期改正；造成经济损失的，责令赔偿损失，并处相当于施工费用二倍以下的罚款。
责令事项及前提核对
-/
def check_57f5748c07d4_37 : Rule :=
  ⟨"违反本条例第十一条的规定，不按照批准的总体规划和作业设计施工的", "责令限期改正", .rectify⟩
theorem rule_57f5748c07d4_37 (e : Evidence) :
    inspectCase check_57f5748c07d4_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57f5748c07d4_37.situation = .yes ∧ e.responseScope check_57f5748c07d4_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57f5748c07d4_37.branch e = .yes ∧
    e.record check_57f5748c07d4_37.branch check_57f5748c07d4_37.response = .yes :=
  documented_iff check_57f5748c07d4_37 e
example : tests check_57f5748c07d4_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第四十一条（节选）　国务院《风景名胜区条例》或其他有关法律、法规对违反本条例规定的行为已经作出处罚规定的，依照其规定处罚。
处理依据转引核对
-/
def check_582f013a7e63_41 : Rule :=
  ⟨"国务院《风景名胜区条例》或其他有关法律、法规对违反本条例规定的行为已经作出处罚规定的", "依照其规定处罚", .refer⟩
theorem rule_582f013a7e63_41 (e : Evidence) :
    inspectCase check_582f013a7e63_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_582f013a7e63_41.situation = .yes ∧ e.responseScope check_582f013a7e63_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_582f013a7e63_41.branch e = .yes ∧
    e.record check_582f013a7e63_41.branch check_582f013a7e63_41.response = .yes :=
  documented_iff check_582f013a7e63_41 e
example : tests check_582f013a7e63_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第四十四条（节选）　违反本条例规定，县级以上人民政府及其有关部门、风景名胜区管理机构及其工作人员滥用职权、玩忽职守、徇私舞弊的，依照国务院《风景名胜区条例》的有关规定追究法律责任。
处理依据转引核对
-/
def check_582f013a7e63_44 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府及其有关部门、风景名胜区管理机构及其工作人员滥用职权、玩忽职守、徇私舞弊的", "依照国务院《风景名胜区条例》的有关规定追究法律责任", .refer⟩
theorem rule_582f013a7e63_44 (e : Evidence) :
    inspectCase check_582f013a7e63_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_582f013a7e63_44.situation = .yes ∧ e.responseScope check_582f013a7e63_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_582f013a7e63_44.branch e = .yes ∧
    e.record check_582f013a7e63_44.branch check_582f013a7e63_44.response = .yes :=
  documented_iff check_582f013a7e63_44 e
example : tests check_582f013a7e63_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
