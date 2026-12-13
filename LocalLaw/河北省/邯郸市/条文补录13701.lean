import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第八十三条（节选）　构成犯罪的，由司法机关追究刑事责任。
追责前提及认定核对
-/
def check_2b7615f24642_83 : Rule :=
  ⟨"构成犯罪的", "由司法机关追究刑事责任", .liability⟩
theorem rule_2b7615f24642_83 (e : Evidence) :
    inspectCase check_2b7615f24642_83 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b7615f24642_83.situation = .yes ∧ e.responseScope check_2b7615f24642_83.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b7615f24642_83.branch e = .yes ∧
    e.record check_2b7615f24642_83.branch check_2b7615f24642_83.response = .yes :=
  documented_iff check_2b7615f24642_83 e
example : tests check_2b7615f24642_83 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第二十八条（节选）　违反本条例第十六条第一款规定的，责令其限期改正或采取其他补救措施，并对建设单位处以该绿化工程设计费或绿化工程承包价款总额百分之五至百分之十的罚款。
责令事项及前提核对
-/
def check_1639ddf492bc_28 : Rule :=
  ⟨"违反本条例第十六条第一款规定的", "责令其限期改正或采取其他补救措施，并对建设单位处以该绿化工程设计费或绿化工程承包价款总额百分之五至百分之十的罚款", .rectify⟩
theorem rule_1639ddf492bc_28 (e : Evidence) :
    inspectCase check_1639ddf492bc_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1639ddf492bc_28.situation = .yes ∧ e.responseScope check_1639ddf492bc_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1639ddf492bc_28.branch e = .yes ∧
    e.record check_1639ddf492bc_28.branch check_1639ddf492bc_28.response = .yes :=
  documented_iff check_1639ddf492bc_28 e
example : tests check_1639ddf492bc_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三十二条（节选）　违反本条例第二十条规定，擅自砍伐城市树木的，责令其按砍伐树木株数的三倍补种，并处砍伐树木价值五至十倍的罚款；擅自移植城市树木的，处移植树木价值三至五倍的罚款。
责令事项及前提核对
-/
def check_1639ddf492bc_32 : Rule :=
  ⟨"违反本条例第二十条规定，擅自砍伐城市树木的", "责令其按砍伐树木株数的三倍补种，并处砍伐树木价值五至十倍的罚款", .rectify⟩
theorem rule_1639ddf492bc_32 (e : Evidence) :
    inspectCase check_1639ddf492bc_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1639ddf492bc_32.situation = .yes ∧ e.responseScope check_1639ddf492bc_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1639ddf492bc_32.branch e = .yes ∧
    e.record check_1639ddf492bc_32.branch check_1639ddf492bc_32.response = .yes :=
  documented_iff check_1639ddf492bc_32 e
example : tests check_1639ddf492bc_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第二十三条（节选）　国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的，依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象及认定核对
-/
def check_b5fa0ed35a9c_23 : Rule :=
  ⟨"国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的", "依法对直接负责的主管人员和其他直接责任人员给予处分", .discipline⟩
theorem rule_b5fa0ed35a9c_23 (e : Evidence) :
    inspectCase check_b5fa0ed35a9c_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5fa0ed35a9c_23.situation = .yes ∧ e.responseScope check_b5fa0ed35a9c_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5fa0ed35a9c_23.branch e = .yes ∧
    e.record check_b5fa0ed35a9c_23.branch check_b5fa0ed35a9c_23.response = .yes :=
  documented_iff check_b5fa0ed35a9c_23 e
example : tests check_b5fa0ed35a9c_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第三十五条（节选）　情节严重的，处以违法所得一倍至五倍的罚款。
处罚条件及认定核对
-/
def check_77217e2e99d3_35 : Rule :=
  ⟨"情节严重的", "处以违法所得一倍至五倍的罚款", .impose⟩
theorem rule_77217e2e99d3_35 (e : Evidence) :
    inspectCase check_77217e2e99d3_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77217e2e99d3_35.situation = .yes ∧ e.responseScope check_77217e2e99d3_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77217e2e99d3_35.branch e = .yes ∧
    e.record check_77217e2e99d3_35.branch check_77217e2e99d3_35.response = .yes :=
  documented_iff check_77217e2e99d3_35 e
example : tests check_77217e2e99d3_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第二十九条（节选）　违反本条例规定，造成严重水土流失，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_77b68d9072af_29 : Rule :=
  ⟨"违反本条例规定，造成严重水土流失，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_77b68d9072af_29 (e : Evidence) :
    inspectCase check_77b68d9072af_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77b68d9072af_29.situation = .yes ∧ e.responseScope check_77b68d9072af_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77b68d9072af_29.branch e = .yes ∧
    e.record check_77b68d9072af_29.branch check_77b68d9072af_29.response = .yes :=
  documented_iff check_77b68d9072af_29 e
example : tests check_77b68d9072af_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第三十九条（节选）　违反本条例第二十八条第一款、第二款和第三十条规定的，依照《中华人民共和国水污染防治法》的规定予以处罚。
处理依据转引核对
-/
def check_f0d16e0372f3_39 : Rule :=
  ⟨"违反本条例第二十八条第一款、第二款和第三十条规定的", "依照《中华人民共和国水污染防治法》的规定予以处罚", .refer⟩
theorem rule_f0d16e0372f3_39 (e : Evidence) :
    inspectCase check_f0d16e0372f3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0d16e0372f3_39.situation = .yes ∧ e.responseScope check_f0d16e0372f3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0d16e0372f3_39.branch e = .yes ∧
    e.record check_f0d16e0372f3_39.branch check_f0d16e0372f3_39.response = .yes :=
  documented_iff check_f0d16e0372f3_39 e
example : tests check_f0d16e0372f3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第三十条（节选）　违反本条例第十条、第十四条第一款、第十六条规定，未经市人民政府水行政主管部门同意，擅自设置排水口、修建水工程，或者建设桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆的，由市、县（区）人民政府水行政主管部门依据职权，责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物及其他设施；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_f146e5a771be_30 : Rule :=
  ⟨"违反本条例第十条、第十四条第一款、第十六条规定，未经市人民政府水行政主管部门同意，擅自设置排水口、修建水工程，或者建设桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆的", "由市、县（区）人民政府水行政主管部门依据职权，责令停止违法行为，限期补办有关手续", .rectify⟩
theorem rule_f146e5a771be_30 (e : Evidence) :
    inspectCase check_f146e5a771be_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f146e5a771be_30.situation = .yes ∧ e.responseScope check_f146e5a771be_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f146e5a771be_30.branch e = .yes ∧
    e.record check_f146e5a771be_30.branch check_f146e5a771be_30.response = .yes :=
  documented_iff check_f146e5a771be_30 e
example : tests check_f146e5a771be_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第二十五条（节选）　违反本条例第十二条第七项、第八项规定，在渠道内设置拦河渔具，在堤防和护渠地建房、放牧、开渠、打井、挖窖、葬坟、存放物料、开采地下资源以及开展集市贸易活动的，由市、县级人民政府水行政主管部门依据职权，责令其纠正违法行为，按照《中华人民共和国河道管理条例》等规定予以处罚。
责令事项及前提核对
-/
def check_caa4d2abf55d_25 : Rule :=
  ⟨"违反本条例第十二条第七项、第八项规定，在渠道内设置拦河渔具，在堤防和护渠地建房、放牧、开渠、打井、挖窖、葬坟、存放物料、开采地下资源以及开展集市贸易活动的", "由市、县级人民政府水行政主管部门依据职权，责令其纠正违法行为，按照《中华人民共和国河道管理条例》等规定予以处罚", .rectify⟩
theorem rule_caa4d2abf55d_25 (e : Evidence) :
    inspectCase check_caa4d2abf55d_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_caa4d2abf55d_25.situation = .yes ∧ e.responseScope check_caa4d2abf55d_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_caa4d2abf55d_25.branch e = .yes ∧
    e.record check_caa4d2abf55d_25.branch check_caa4d2abf55d_25.response = .yes :=
  documented_iff check_caa4d2abf55d_25 e
example : tests check_caa4d2abf55d_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第二十一条（节选）　预防单位违反本条例，不履行预防职务犯罪工作职责的，由其上级机关或者主管部门责令整改或者通报批评；对拒不接受预防职务犯罪工作建议，致使本单位发生职务犯罪案件的，依照有关规定追究其主管人员和直接责任人员的责任；情节严重构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_a6cfcb8bb40d_21 : Rule :=
  ⟨"预防单位违反本条例，不履行预防职务犯罪工作职责的", "由其上级机关或者主管部门责令整改或者通报批评", .rectify⟩
theorem rule_a6cfcb8bb40d_21 (e : Evidence) :
    inspectCase check_a6cfcb8bb40d_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6cfcb8bb40d_21.situation = .yes ∧ e.responseScope check_a6cfcb8bb40d_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6cfcb8bb40d_21.branch e = .yes ∧
    e.record check_a6cfcb8bb40d_21.branch check_a6cfcb8bb40d_21.response = .yes :=
  documented_iff check_a6cfcb8bb40d_21 e
example : tests check_a6cfcb8bb40d_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第二十二条（节选）　负责预防职务犯罪工作的主管人员和工作人员在工作中有违纪违法行为的，由其所在单位或者上级机关或主管部门给予行政处分；情节严重构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_a6cfcb8bb40d_22 : Rule :=
  ⟨"负责预防职务犯罪工作的主管人员和工作人员在工作中有违纪违法行为的", "由其所在单位或者上级机关或主管部门给予行政处分", .discipline⟩
theorem rule_a6cfcb8bb40d_22 (e : Evidence) :
    inspectCase check_a6cfcb8bb40d_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6cfcb8bb40d_22.situation = .yes ∧ e.responseScope check_a6cfcb8bb40d_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6cfcb8bb40d_22.branch e = .yes ∧
    e.record check_a6cfcb8bb40d_22.branch check_a6cfcb8bb40d_22.response = .yes :=
  documented_iff check_a6cfcb8bb40d_22 e
example : tests check_a6cfcb8bb40d_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
