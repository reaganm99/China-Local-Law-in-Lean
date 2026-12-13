import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四十二条（节选）　以伪造、变造证明材料等手段违规提取本人住房公积金账户内的存储余额的，公积金管理中心应当责令限期退回所提资金，并可以处所提资金百分之十以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_e181b4e11718_42 : Rule :=
  ⟨"以伪造、变造证明材料等手段违规提取本人住房公积金账户内的存储余额的", "公积金管理中心应当责令限期退回所提资金，并可以处所提资金百分之十以下的罚款", .impose⟩
theorem rule_e181b4e11718_42 (e : Evidence) :
    inspectCase check_e181b4e11718_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e181b4e11718_42.situation = .yes ∧ e.responseScope check_e181b4e11718_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e181b4e11718_42.branch e = .yes ∧
    e.record check_e181b4e11718_42.branch check_e181b4e11718_42.response = .yes :=
  documented_iff check_e181b4e11718_42 e
example : tests check_e181b4e11718_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四十七条（节选）　违反国务院《住房公积金管理条例》和本条例规定，挪用住房公积金或者住房公积金增值收益的，依法追回挪用的资金，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_e181b4e11718_47 : Rule :=
  ⟨"违反国务院《住房公积金管理条例》和本条例规定，挪用住房公积金或者住房公积金增值收益的", "依法追回挪用的资金，没收违法所得", .impose⟩
theorem rule_e181b4e11718_47 (e : Evidence) :
    inspectCase check_e181b4e11718_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e181b4e11718_47.situation = .yes ∧ e.responseScope check_e181b4e11718_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e181b4e11718_47.branch e = .yes ∧
    e.record check_e181b4e11718_47.branch check_e181b4e11718_47.response = .yes :=
  documented_iff check_e181b4e11718_47 e
example : tests check_e181b4e11718_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第四十八条（节选）　学校违反法律、法规和本条例的规定，未履行安全管理职责的，由学校主管部门或者其他有关部门予以警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_7833e3d77cd0_48 : Rule :=
  ⟨"学校违反法律、法规和本条例的规定，未履行安全管理职责的", "由学校主管部门或者其他有关部门予以警告，责令限期改正", .impose⟩
theorem rule_7833e3d77cd0_48 (e : Evidence) :
    inspectCase check_7833e3d77cd0_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7833e3d77cd0_48.situation = .yes ∧ e.responseScope check_7833e3d77cd0_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7833e3d77cd0_48.branch e = .yes ∧
    e.record check_7833e3d77cd0_48.branch check_7833e3d77cd0_48.response = .yes :=
  documented_iff check_7833e3d77cd0_48 e
example : tests check_7833e3d77cd0_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第六十一条（节选）　水行政、生态环境和卫生健康等部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，依法追究直接负责的主管人员和其他直接责任人员的责任。
明示条件分句·追责前提及认定核对
-/
def check_91bbf04d9f30_61 : Rule :=
  ⟨"水行政、生态环境和卫生健康等部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", "依法追究直接负责的主管人员和其他直接责任人员的责任", .liability⟩
theorem rule_91bbf04d9f30_61 (e : Evidence) :
    inspectCase check_91bbf04d9f30_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_91bbf04d9f30_61.situation = .yes ∧ e.responseScope check_91bbf04d9f30_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_91bbf04d9f30_61.branch e = .yes ∧
    e.record check_91bbf04d9f30_61.branch check_91bbf04d9f30_61.response = .yes :=
  documented_iff check_91bbf04d9f30_61 e
example : tests check_91bbf04d9f30_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第五十条（节选）　违反本条例规定，未经批准或者未按照批准的要求，在历史文化风貌街区或者优秀历史建筑的保护范围、建设控制地带内进行施工、建设的，由规划、城管部门按照市人民政府规定的职责分工依法予以处理；
明示条件分句·处理依据转引核对
-/
def check_a8199ea501d2_50 : Rule :=
  ⟨"违反本条例规定，未经批准或者未按照批准的要求，在历史文化风貌街区或者优秀历史建筑的保护范围、建设控制地带内进行施工、建设的", "由规划、城管部门按照市人民政府规定的职责分工依法予以处理", .refer⟩
theorem rule_a8199ea501d2_50 (e : Evidence) :
    inspectCase check_a8199ea501d2_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a8199ea501d2_50.situation = .yes ∧ e.responseScope check_a8199ea501d2_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a8199ea501d2_50.branch e = .yes ∧
    e.record check_a8199ea501d2_50.branch check_a8199ea501d2_50.response = .yes :=
  documented_iff check_a8199ea501d2_50 e
example : tests check_a8199ea501d2_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第七十四条（节选）　对妨碍城市综合管理及行政执法等公务活动的，由公安机关及时制止并责令改正；
明示条件分句·责令事项及前提核对
-/
def check_3af3303b7a9b_74 : Rule :=
  ⟨"对妨碍城市综合管理及行政执法等公务活动的", "由公安机关及时制止并责令改正", .rectify⟩
theorem rule_3af3303b7a9b_74 (e : Evidence) :
    inspectCase check_3af3303b7a9b_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3af3303b7a9b_74.situation = .yes ∧ e.responseScope check_3af3303b7a9b_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3af3303b7a9b_74.branch e = .yes ∧
    e.record check_3af3303b7a9b_74.branch check_3af3303b7a9b_74.response = .yes :=
  documented_iff check_3af3303b7a9b_74 e
example : tests check_3af3303b7a9b_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第五十二条（节选）　违反本条例规定，法律法规对法律责任已有规定的，从其规定；
明示条件分句·处理依据转引核对
-/
def check_a15f76180be2_52 : Rule :=
  ⟨"违反本条例规定，法律法规对法律责任已有规定的", "从其规定", .refer⟩
theorem rule_a15f76180be2_52 (e : Evidence) :
    inspectCase check_a15f76180be2_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a15f76180be2_52.situation = .yes ∧ e.responseScope check_a15f76180be2_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a15f76180be2_52.branch e = .yes ∧
    e.record check_a15f76180be2_52.branch check_a15f76180be2_52.response = .yes :=
  documented_iff check_a15f76180be2_52 e
example : tests check_a15f76180be2_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第五十五条（节选）　以虚报、伪造等手段骗取循环经济发展相关资金的，收回已拨付的相关资金，对直接负责的主管人员和其他直接责任人员依法追究责任。
明示条件分句·追责前提及认定核对
-/
def check_f13be06f7fe1_55 : Rule :=
  ⟨"以虚报、伪造等手段骗取循环经济发展相关资金的", "收回已拨付的相关资金，对直接负责的主管人员和其他直接责任人员依法追究责任", .liability⟩
theorem rule_f13be06f7fe1_55 (e : Evidence) :
    inspectCase check_f13be06f7fe1_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f13be06f7fe1_55.situation = .yes ∧ e.responseScope check_f13be06f7fe1_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f13be06f7fe1_55.branch e = .yes ∧
    e.record check_f13be06f7fe1_55.branch check_f13be06f7fe1_55.response = .yes :=
  documented_iff check_f13be06f7fe1_55 e
example : tests check_f13be06f7fe1_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第五十四条（节选）　在本市行政区域内发生道路交通事故造成人身损害的，残疾赔偿金、死亡赔偿金等赔偿项目按照国家有关规定计算；
明示条件分句·赔偿和致损归属核对
-/
def check_d0d85bf6baa2_54 : Rule :=
  ⟨"在本市行政区域内发生道路交通事故造成人身损害的", "残疾赔偿金、死亡赔偿金等赔偿项目按照国家有关规定计算", .compensate⟩
theorem rule_d0d85bf6baa2_54 (e : Evidence) :
    inspectCase check_d0d85bf6baa2_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0d85bf6baa2_54.situation = .yes ∧ e.responseScope check_d0d85bf6baa2_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0d85bf6baa2_54.branch e = .yes ∧
    e.record check_d0d85bf6baa2_54.branch check_d0d85bf6baa2_54.response = .yes :=
  documented_iff check_d0d85bf6baa2_54 e
example : tests check_d0d85bf6baa2_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第六十三条（节选）　行人、乘车人违反道路通行规定的，由公安交管部门依据《中华人民共和国道路交通安全法》第八十九条的规定处理。
明示条件分句·处理依据转引核对
-/
def check_d0d85bf6baa2_63 : Rule :=
  ⟨"行人、乘车人违反道路通行规定的", "由公安交管部门依据《中华人民共和国道路交通安全法》第八十九条的规定处理", .refer⟩
theorem rule_d0d85bf6baa2_63 (e : Evidence) :
    inspectCase check_d0d85bf6baa2_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0d85bf6baa2_63.situation = .yes ∧ e.responseScope check_d0d85bf6baa2_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0d85bf6baa2_63.branch e = .yes ∧
    e.record check_d0d85bf6baa2_63.branch check_d0d85bf6baa2_63.response = .yes :=
  documented_iff check_d0d85bf6baa2_63 e
example : tests check_d0d85bf6baa2_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第五十四条（节选）　巡游车经营企业年度服务质量信誉考核等级评定为不合格或者连续二年为基本合格的，由交通运输主管部门收回其百分之十的车辆经营权，吊销相应车辆的巡游车道路运输证；
明示条件分句·处罚条件及认定核对
-/
def check_4def67cc9945_54 : Rule :=
  ⟨"巡游车经营企业年度服务质量信誉考核等级评定为不合格或者连续二年为基本合格的", "由交通运输主管部门收回其百分之十的车辆经营权，吊销相应车辆的巡游车道路运输证", .impose⟩
theorem rule_4def67cc9945_54 (e : Evidence) :
    inspectCase check_4def67cc9945_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4def67cc9945_54.situation = .yes ∧ e.responseScope check_4def67cc9945_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4def67cc9945_54.branch e = .yes ∧
    e.record check_4def67cc9945_54.branch check_4def67cc9945_54.response = .yes :=
  documented_iff check_4def67cc9945_54 e
example : tests check_4def67cc9945_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十三条（节选）　以志愿服务名义实施营利性或其他非法活动的，由民政、工商、公安等部门按照各自职责，依法追究其法律责任。
明示条件分句·追责前提及认定核对
-/
def check_365b5dc7a592_43 : Rule :=
  ⟨"以志愿服务名义实施营利性或其他非法活动的", "由民政、工商、公安等部门按照各自职责，依法追究其法律责任", .liability⟩
theorem rule_365b5dc7a592_43 (e : Evidence) :
    inspectCase check_365b5dc7a592_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_365b5dc7a592_43.situation = .yes ∧ e.responseScope check_365b5dc7a592_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_365b5dc7a592_43.branch e = .yes ∧
    e.record check_365b5dc7a592_43.branch check_365b5dc7a592_43.response = .yes :=
  documented_iff check_365b5dc7a592_43 e
example : tests check_365b5dc7a592_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六十八条（节选）　单位或者个人违反本条例第五十二条第二款规定的，由文化、公安部门予以警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_486b456528a5_68 : Rule :=
  ⟨"单位或者个人违反本条例第五十二条第二款规定的", "由文化、公安部门予以警告，责令改正", .impose⟩
theorem rule_486b456528a5_68 (e : Evidence) :
    inspectCase check_486b456528a5_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_486b456528a5_68.situation = .yes ∧ e.responseScope check_486b456528a5_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_486b456528a5_68.branch e = .yes ∧
    e.record check_486b456528a5_68.branch check_486b456528a5_68.response = .yes :=
  documented_iff check_486b456528a5_68 e
example : tests check_486b456528a5_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文节选
第十一条（节选）　监护人未履行管理和教育责任，致使被监护人违反本规定的，对监护人处以罚款；
明示条件分句·处罚条件及认定核对
-/
def check_26b473cc0db1_11 : Rule :=
  ⟨"监护人未履行管理和教育责任，致使被监护人违反本规定的", "对监护人处以罚款", .impose⟩
theorem rule_26b473cc0db1_11 (e : Evidence) :
    inspectCase check_26b473cc0db1_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26b473cc0db1_11.situation = .yes ∧ e.responseScope check_26b473cc0db1_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26b473cc0db1_11.branch e = .yes ∧
    e.record check_26b473cc0db1_11.branch check_26b473cc0db1_11.response = .yes :=
  documented_iff check_26b473cc0db1_11 e
example : tests check_26b473cc0db1_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第三十五条（节选）　见义勇为人员获得奖励后，被发现有弄虚作假的，经原确认机构核实，报请原批准机关追回所获奖金、抚恤金和其他补助（补贴）费用，并依法追究相关单位和个人的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_1de8a7f27c28_35 : Rule :=
  ⟨"见义勇为人员获得奖励后，被发现有弄虚作假的", "经原确认机构核实，报请原批准机关追回所获奖金、抚恤金和其他补助（补贴）费用，并依法追究相关单位和个人的法律责任", .liability⟩
theorem rule_1de8a7f27c28_35 (e : Evidence) :
    inspectCase check_1de8a7f27c28_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1de8a7f27c28_35.situation = .yes ∧ e.responseScope check_1de8a7f27c28_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1de8a7f27c28_35.branch e = .yes ∧
    e.record check_1de8a7f27c28_35.branch check_1de8a7f27c28_35.response = .yes :=
  documented_iff check_1de8a7f27c28_35 e
example : tests check_1de8a7f27c28_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
