import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第三十二条（节选）　用人单位违反本条例第十二条第（二）项、第（六）项规定，不保证专业技术人员参加继续教育的时间及其工资、福利待遇，或者不按规定列支继续教育经费的，由人力资源和社会保障主管部门或者其上级主管部门批评教育，责令限期改正；逾期不改正的，向社会公布。
责令事项及前提核对
-/
def check_b2edb1bc5388_32 : Rule :=
  ⟨"用人单位违反本条例第十二条第（二）项、第（六）项规定，不保证专业技术人员参加继续教育的时间及其工资、福利待遇，或者不按规定列支继续教育经费的", "由人力资源和社会保障主管部门或者其上级主管部门批评教育，责令限期改正", .rectify⟩
theorem rule_b2edb1bc5388_32 (e : Evidence) :
    inspectCase check_b2edb1bc5388_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b2edb1bc5388_32.situation = .yes ∧ e.responseScope check_b2edb1bc5388_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b2edb1bc5388_32.branch e = .yes ∧
    e.record check_b2edb1bc5388_32.branch check_b2edb1bc5388_32.response = .yes :=
  documented_iff check_b2edb1bc5388_32 e
example : tests check_b2edb1bc5388_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第三十四条（节选）　产品标识不符合《产品质量法》相关规定的，责令改正；有包装的产品不符合《产品质量法》相关规定，情节严重的，可以责令停止生产或销售，并处违法生产、销售产品货值金额百分之三十以下的罚款。
责令事项及前提核对
-/
def check_8eac5d407c67_34 : Rule :=
  ⟨"产品标识不符合《产品质量法》相关规定的", "责令改正", .rectify⟩
theorem rule_8eac5d407c67_34 (e : Evidence) :
    inspectCase check_8eac5d407c67_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8eac5d407c67_34.situation = .yes ∧ e.responseScope check_8eac5d407c67_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8eac5d407c67_34.branch e = .yes ∧
    e.record check_8eac5d407c67_34.branch check_8eac5d407c67_34.response = .yes :=
  documented_iff check_8eac5d407c67_34 e
example : tests check_8eac5d407c67_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第三十八条（节选）　法律、法规对行使行政处罚权的机关另有规定的，依照有关法律、法规的规定执行。
处理依据转引核对
-/
def check_8eac5d407c67_38 : Rule :=
  ⟨"法律、法规对行使行政处罚权的机关另有规定的", "依照有关法律、法规的规定执行", .refer⟩
theorem rule_8eac5d407c67_38 (e : Evidence) :
    inspectCase check_8eac5d407c67_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8eac5d407c67_38.situation = .yes ∧ e.responseScope check_8eac5d407c67_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8eac5d407c67_38.branch e = .yes ∧
    e.record check_8eac5d407c67_38.branch check_8eac5d407c67_38.response = .yes :=
  documented_iff check_8eac5d407c67_38 e
example : tests check_8eac5d407c67_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第四十二条（节选）　企业方面代表组织工作人员在集体协商工作中不依法履行职责或者损害企业合法权益，由企业方面代表组织责令改正；情节严重的，依照企业方面代表组织的章程予以罢免，或者依法给予处分。
责令事项及前提核对
-/
def check_bc12a371715c_42 : Rule :=
  ⟨"企业方面代表组织工作人员在集体协商工作中不依法履行职责或者损害企业合法权益", "由企业方面代表组织责令改正", .rectify⟩
theorem rule_bc12a371715c_42 (e : Evidence) :
    inspectCase check_bc12a371715c_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc12a371715c_42.situation = .yes ∧ e.responseScope check_bc12a371715c_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc12a371715c_42.branch e = .yes ∧
    e.record check_bc12a371715c_42.branch check_bc12a371715c_42.response = .yes :=
  documented_iff check_bc12a371715c_42 e
example : tests check_bc12a371715c_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第六十一条（节选）　违反本条例第三十八条第二款规定，化妆品生产经营者提供虚假证据材料，或者隐匿、转移、毁灭有关资料，妨碍监督管理部门监督检查的，由县级以上人民政府化妆品监督管理部门对单位处五千元以上三万元以下罚款；对责任人处三千元以上两万元以下罚款。
处罚条件及认定核对
-/
def check_da649505dfcc_61 : Rule :=
  ⟨"违反本条例第三十八条第二款规定，化妆品生产经营者提供虚假证据材料，或者隐匿、转移、毁灭有关资料，妨碍监督管理部门监督检查的", "由县级以上人民政府化妆品监督管理部门对单位处五千元以上三万元以下罚款", .impose⟩
theorem rule_da649505dfcc_61 (e : Evidence) :
    inspectCase check_da649505dfcc_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da649505dfcc_61.situation = .yes ∧ e.responseScope check_da649505dfcc_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da649505dfcc_61.branch e = .yes ∧
    e.record check_da649505dfcc_61.branch check_da649505dfcc_61.response = .yes :=
  documented_iff check_da649505dfcc_61 e
example : tests check_da649505dfcc_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第十三条（节选）　县级以上人民政府及其有关行政部门对企业不依照本条例的规定实行厂务公开的，责令其改正，并给予通报批评；对弄虚作假，欺骗职工的，责令其改正，并给予有关责任人员批评教育或者行政处分；对拒不改正或者打击报复举报人、控告人、依法履行厂务公开职责的工作人员的，依法给予有关责任人员行政处分。
责令事项及前提核对
-/
def check_49e727816ee5_13 : Rule :=
  ⟨"县级以上人民政府及其有关行政部门对企业不依照本条例的规定实行厂务公开的", "责令其改正，并给予通报批评", .rectify⟩
theorem rule_49e727816ee5_13 (e : Evidence) :
    inspectCase check_49e727816ee5_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_49e727816ee5_13.situation = .yes ∧ e.responseScope check_49e727816ee5_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_49e727816ee5_13.branch e = .yes ∧
    e.record check_49e727816ee5_13.branch check_49e727816ee5_13.response = .yes :=
  documented_iff check_49e727816ee5_13 e
example : tests check_49e727816ee5_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第六十九条（节选）　国家机关工作人员在司法鉴定监督管理或者委托鉴定过程中玩忽职守、滥用职权、徇私舞弊，违法办理登记，干预司法鉴定，收受当事人财物，牟取不正当利益，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_30a0141263f9_69 : Rule :=
  ⟨"国家机关工作人员在司法鉴定监督管理或者委托鉴定过程中玩忽职守、滥用职权、徇私舞弊，违法办理登记，干预司法鉴定，收受当事人财物，牟取不正当利益，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_30a0141263f9_69 (e : Evidence) :
    inspectCase check_30a0141263f9_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30a0141263f9_69.situation = .yes ∧ e.responseScope check_30a0141263f9_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30a0141263f9_69.branch e = .yes ∧
    e.record check_30a0141263f9_69.branch check_30a0141263f9_69.response = .yes :=
  documented_iff check_30a0141263f9_69 e
example : tests check_30a0141263f9_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第三十七条（节选）　违反本条例第十三条第三款规定预售商品房的，主管部门应当责令其停止预售，补办手续，没收违法所得，可以并处违法所得五倍以下的罚款。
责令事项及前提核对
-/
def check_104061040fa4_37 : Rule :=
  ⟨"违反本条例第十三条第三款规定预售商品房的", "主管部门应当责令其停止预售，补办手续，没收违法所得，可以并处违法所得五倍以下的罚款", .rectify⟩
theorem rule_104061040fa4_37 (e : Evidence) :
    inspectCase check_104061040fa4_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_104061040fa4_37.situation = .yes ∧ e.responseScope check_104061040fa4_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_104061040fa4_37.branch e = .yes ∧
    e.record check_104061040fa4_37.branch check_104061040fa4_37.response = .yes :=
  documented_iff check_104061040fa4_37 e
example : tests check_104061040fa4_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第四十条（节选）　预售人违反本条例第三十条第一款规定使用商品房预售款和违反本条例第三十一条第一款规定直接收存商品房预售款的，主管部门应当责令其改正，降低或者注销其房地产开发资质，可以处以违法使用款项百分之十以上百分之二十以下的罚款。
责令事项及前提核对
-/
def check_104061040fa4_40 : Rule :=
  ⟨"预售人违反本条例第三十条第一款规定使用商品房预售款和违反本条例第三十一条第一款规定直接收存商品房预售款的", "主管部门应当责令其改正，降低或者注销其房地产开发资质，可以处以违法使用款项百分之十以上百分之二十以下的罚款", .rectify⟩
theorem rule_104061040fa4_40 (e : Evidence) :
    inspectCase check_104061040fa4_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_104061040fa4_40.situation = .yes ∧ e.responseScope check_104061040fa4_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_104061040fa4_40.branch e = .yes ∧
    e.record check_104061040fa4_40.branch check_104061040fa4_40.response = .yes :=
  documented_iff check_104061040fa4_40 e
example : tests check_104061040fa4_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第五十一条（节选）　各级人民政府违反本条例规定，未履行生活垃圾管理职责的，由上级人民政府追究主要负责人行政责任。
追责前提及认定核对
-/
def check_f58a6e422c0b_51 : Rule :=
  ⟨"各级人民政府违反本条例规定，未履行生活垃圾管理职责的", "由上级人民政府追究主要负责人行政责任", .liability⟩
theorem rule_f58a6e422c0b_51 (e : Evidence) :
    inspectCase check_f58a6e422c0b_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f58a6e422c0b_51.situation = .yes ∧ e.responseScope check_f58a6e422c0b_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f58a6e422c0b_51.branch e = .yes ∧
    e.record check_f58a6e422c0b_51.branch check_f58a6e422c0b_51.response = .yes :=
  documented_iff check_f58a6e422c0b_51 e
example : tests check_f58a6e422c0b_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第八十条（节选）　建设单位或者个人违反本条例第四十条规定，未依法取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由当地城市、县人民政府城乡规划主管部门责令停止建设。
责令事项及前提核对
-/
def check_af315c3996bd_80 : Rule :=
  ⟨"建设单位或者个人违反本条例第四十条规定，未依法取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "由当地城市、县人民政府城乡规划主管部门责令停止建设", .rectify⟩
theorem rule_af315c3996bd_80 (e : Evidence) :
    inspectCase check_af315c3996bd_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af315c3996bd_80.situation = .yes ∧ e.responseScope check_af315c3996bd_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af315c3996bd_80.branch e = .yes ∧
    e.record check_af315c3996bd_80.branch check_af315c3996bd_80.response = .yes :=
  documented_iff check_af315c3996bd_80 e
example : tests check_af315c3996bd_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第二十九条（节选）　国家工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；不构成犯罪的，由其所在单位给予处分。
追责前提及认定核对
-/
def check_dca7ece526e2_29 : Rule :=
  ⟨"国家工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_dca7ece526e2_29 (e : Evidence) :
    inspectCase check_dca7ece526e2_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dca7ece526e2_29.situation = .yes ∧ e.responseScope check_dca7ece526e2_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dca7ece526e2_29.branch e = .yes ∧
    e.record check_dca7ece526e2_29.branch check_dca7ece526e2_29.response = .yes :=
  documented_iff check_dca7ece526e2_29 e
example : tests check_dca7ece526e2_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_7d307a6cf9f1_22 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_7d307a6cf9f1_22 (e : Evidence) :
    inspectCase check_7d307a6cf9f1_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7d307a6cf9f1_22.situation = .yes ∧ e.responseScope check_7d307a6cf9f1_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7d307a6cf9f1_22.branch e = .yes ∧
    e.record check_7d307a6cf9f1_22.branch check_7d307a6cf9f1_22.response = .yes :=
  documented_iff check_7d307a6cf9f1_22 e
example : tests check_7d307a6cf9f1_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十三条（节选）　残疾人的赡养人、抚养人、扶养人、监护人违反本办法第九条第一款规定，不履行赡养、抚养、扶养义务和监护职责的，依法追究法律责任。
追责前提及认定核对
-/
def check_effc2d126e0f_73 : Rule :=
  ⟨"残疾人的赡养人、抚养人、扶养人、监护人违反本办法第九条第一款规定，不履行赡养、抚养、扶养义务和监护职责的", "依法追究法律责任", .liability⟩
theorem rule_effc2d126e0f_73 (e : Evidence) :
    inspectCase check_effc2d126e0f_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_effc2d126e0f_73.situation = .yes ∧ e.responseScope check_effc2d126e0f_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_effc2d126e0f_73.branch e = .yes ∧
    e.record check_effc2d126e0f_73.branch check_effc2d126e0f_73.response = .yes :=
  documented_iff check_effc2d126e0f_73 e
example : tests check_effc2d126e0f_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第四十一条（节选）　公办学校未经批准参与举办民办学校或者未按照规定将参与举办民办学校的收益纳入统一管理使用的，由主管部门责令限期改正，并对负有直接责任的主管人员和其他直接责任人员给予处分；有违法所得的，没收违法所得。
责令事项及前提核对
-/
def check_3af66db4b8d8_41 : Rule :=
  ⟨"公办学校未经批准参与举办民办学校或者未按照规定将参与举办民办学校的收益纳入统一管理使用的", "由主管部门责令限期改正，并对负有直接责任的主管人员和其他直接责任人员给予处分", .rectify⟩
theorem rule_3af66db4b8d8_41 (e : Evidence) :
    inspectCase check_3af66db4b8d8_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3af66db4b8d8_41.situation = .yes ∧ e.responseScope check_3af66db4b8d8_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3af66db4b8d8_41.branch e = .yes ∧
    e.record check_3af66db4b8d8_41.branch check_3af66db4b8d8_41.response = .yes :=
  documented_iff check_3af66db4b8d8_41 e
example : tests check_3af66db4b8d8_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第四十三条（节选）　民办学校未依法登记开展活动的，由登记管理机关依法予以处罚。
处罚条件及认定核对
-/
def check_3af66db4b8d8_43 : Rule :=
  ⟨"民办学校未依法登记开展活动的", "由登记管理机关依法予以处罚", .impose⟩
theorem rule_3af66db4b8d8_43 (e : Evidence) :
    inspectCase check_3af66db4b8d8_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3af66db4b8d8_43.situation = .yes ∧ e.responseScope check_3af66db4b8d8_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3af66db4b8d8_43.branch e = .yes ∧
    e.record check_3af66db4b8d8_43.branch check_3af66db4b8d8_43.response = .yes :=
  documented_iff check_3af66db4b8d8_43 e
example : tests check_3af66db4b8d8_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第三十条（节选）　依照本条例规定给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额的百分之五以上百分之十以下的罚款。
处罚条件及认定核对
-/
def check_7dc95508f848_30 : Rule :=
  ⟨"依照本条例规定给予单位罚款处罚的", "对单位直接负责的主管人员和其他直接责任人员处单位罚款数额的百分之五以上百分之十以下的罚款", .impose⟩
theorem rule_7dc95508f848_30 (e : Evidence) :
    inspectCase check_7dc95508f848_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7dc95508f848_30.situation = .yes ∧ e.responseScope check_7dc95508f848_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7dc95508f848_30.branch e = .yes ∧
    e.record check_7dc95508f848_30.branch check_7dc95508f848_30.response = .yes :=
  documented_iff check_7dc95508f848_30 e
example : tests check_7dc95508f848_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第五十二条（节选）　依照本条例规定，给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下的罚款。
处罚条件及认定核对
-/
def check_fd2496bc8ea2_52 : Rule :=
  ⟨"依照本条例规定，给予单位罚款处罚的", "对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下的罚款", .impose⟩
theorem rule_fd2496bc8ea2_52 (e : Evidence) :
    inspectCase check_fd2496bc8ea2_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd2496bc8ea2_52.situation = .yes ∧ e.responseScope check_fd2496bc8ea2_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd2496bc8ea2_52.branch e = .yes ∧
    e.record check_fd2496bc8ea2_52.branch check_fd2496bc8ea2_52.response = .yes :=
  documented_iff check_fd2496bc8ea2_52 e
example : tests check_fd2496bc8ea2_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第三十六条（节选）　任何组织和个人违反本条例第二十二条第二款规定，私分、挪用或者侵占志愿服务经费的，依法追究有关人员的法律责任。
追责前提及认定核对
-/
def check_2965f1952397_36 : Rule :=
  ⟨"任何组织和个人违反本条例第二十二条第二款规定，私分、挪用或者侵占志愿服务经费的", "依法追究有关人员的法律责任", .liability⟩
theorem rule_2965f1952397_36 (e : Evidence) :
    inspectCase check_2965f1952397_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2965f1952397_36.situation = .yes ∧ e.responseScope check_2965f1952397_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2965f1952397_36.branch e = .yes ∧
    e.record check_2965f1952397_36.branch check_2965f1952397_36.response = .yes :=
  documented_iff check_2965f1952397_36 e
example : tests check_2965f1952397_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第二十七条（节选）　违反第十二条规定转让土地使用权的，由县以上土地管理部门对转让方处以没收非法所得，并按非法所得百分之三十以上、百分之五十以下的标准罚款。
处罚条件及认定核对
-/
def check_b412aa7e86aa_27 : Rule :=
  ⟨"违反第十二条规定转让土地使用权的", "由县以上土地管理部门对转让方处以没收非法所得，并按非法所得百分之三十以上、百分之五十以下的标准罚款", .impose⟩
theorem rule_b412aa7e86aa_27 (e : Evidence) :
    inspectCase check_b412aa7e86aa_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b412aa7e86aa_27.situation = .yes ∧ e.responseScope check_b412aa7e86aa_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b412aa7e86aa_27.branch e = .yes ∧
    e.record check_b412aa7e86aa_27.branch check_b412aa7e86aa_27.response = .yes :=
  documented_iff check_b412aa7e86aa_27 e
example : tests check_b412aa7e86aa_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第十七条（节选）　旅游经营者与旅游从业人员之间或者旅游经营者之间、旅游从业人员之间发生争议或者合法权益受到侵害时，按照有关法律、法规的规定处理。
处理依据转引核对
-/
def check_42272f657f0e_17 : Rule :=
  ⟨"旅游经营者与旅游从业人员之间或者旅游经营者之间、旅游从业人员之间发生争议或者合法权益受到侵害时", "按照有关法律、法规的规定处理", .refer⟩
theorem rule_42272f657f0e_17 (e : Evidence) :
    inspectCase check_42272f657f0e_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42272f657f0e_17.situation = .yes ∧ e.responseScope check_42272f657f0e_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42272f657f0e_17.branch e = .yes ∧
    e.record check_42272f657f0e_17.branch check_42272f657f0e_17.response = .yes :=
  documented_iff check_42272f657f0e_17 e
example : tests check_42272f657f0e_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第五十二条（节选）　旅游者违反本条例第十条规定，在旅游活动中对社会秩序和公共安全造成妨害的，依法追究其法律责任。
追责前提及认定核对
-/
def check_42272f657f0e_52 : Rule :=
  ⟨"旅游者违反本条例第十条规定，在旅游活动中对社会秩序和公共安全造成妨害的", "依法追究其法律责任", .liability⟩
theorem rule_42272f657f0e_52 (e : Evidence) :
    inspectCase check_42272f657f0e_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42272f657f0e_52.situation = .yes ∧ e.responseScope check_42272f657f0e_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42272f657f0e_52.branch e = .yes ∧
    e.record check_42272f657f0e_52.branch check_42272f657f0e_52.response = .yes :=
  documented_iff check_42272f657f0e_52 e
example : tests check_42272f657f0e_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第五十六条（节选）　受委托参与调处的代理人违反本条例第二十八条第二款规定，依法追究其法律责任。
追责前提及认定核对
-/
def check_49b213a3db02_56 : Rule :=
  ⟨"受委托参与调处的代理人违反本条例第二十八条第二款规定", "依法追究其法律责任", .liability⟩
theorem rule_49b213a3db02_56 (e : Evidence) :
    inspectCase check_49b213a3db02_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_49b213a3db02_56.situation = .yes ∧ e.responseScope check_49b213a3db02_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_49b213a3db02_56.branch e = .yes ∧
    e.record check_49b213a3db02_56.branch check_49b213a3db02_56.response = .yes :=
  documented_iff check_49b213a3db02_56 e
example : tests check_49b213a3db02_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第五十四条（节选）　生产、销售假冒伪劣商品或者为生产、销售假冒伪劣商品提供服务，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_cc1bc7fc310f_54 : Rule :=
  ⟨"生产、销售假冒伪劣商品或者为生产、销售假冒伪劣商品提供服务，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cc1bc7fc310f_54 (e : Evidence) :
    inspectCase check_cc1bc7fc310f_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc1bc7fc310f_54.situation = .yes ∧ e.responseScope check_cc1bc7fc310f_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc1bc7fc310f_54.branch e = .yes ∧
    e.record check_cc1bc7fc310f_54.branch check_cc1bc7fc310f_54.response = .yes :=
  documented_iff check_cc1bc7fc310f_54 e
example : tests check_cc1bc7fc310f_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第六十条（节选）　违反本条例第二十条规定，擅自启封、转移、使用、改动、销毁、销售被查封物品的，处物品货值金额等值以上三倍以下的罚款；有违法所得的，并处没收违法所得。
处罚条件及认定核对
-/
def check_cc1bc7fc310f_60 : Rule :=
  ⟨"违反本条例第二十条规定，擅自启封、转移、使用、改动、销毁、销售被查封物品的", "处物品货值金额等值以上三倍以下的罚款", .impose⟩
theorem rule_cc1bc7fc310f_60 (e : Evidence) :
    inspectCase check_cc1bc7fc310f_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc1bc7fc310f_60.situation = .yes ∧ e.responseScope check_cc1bc7fc310f_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc1bc7fc310f_60.branch e = .yes ∧
    e.record check_cc1bc7fc310f_60.branch check_cc1bc7fc310f_60.response = .yes :=
  documented_iff check_cc1bc7fc310f_60 e
example : tests check_cc1bc7fc310f_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第四十一条（节选）　档案中介服务机构在从事档案评估、整理、鉴定、寄存等中介服务中，损坏、丢失他人档案或者给他人造成其他损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_a0809deadbb0_41 : Rule :=
  ⟨"档案中介服务机构在从事档案评估、整理、鉴定、寄存等中介服务中，损坏、丢失他人档案或者给他人造成其他损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_a0809deadbb0_41 (e : Evidence) :
    inspectCase check_a0809deadbb0_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0809deadbb0_41.situation = .yes ∧ e.responseScope check_a0809deadbb0_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0809deadbb0_41.branch e = .yes ∧
    e.record check_a0809deadbb0_41.branch check_a0809deadbb0_41.response = .yes :=
  documented_iff check_a0809deadbb0_41 e
example : tests check_a0809deadbb0_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第十五条（节选）　违反本规定的，依照《中华人民共和国气象条例》和有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_0a929c6257c0_15 : Rule :=
  ⟨"违反本规定的", "依照《中华人民共和国气象条例》和有关法律、法规的规定处罚", .refer⟩
theorem rule_0a929c6257c0_15 (e : Evidence) :
    inspectCase check_0a929c6257c0_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a929c6257c0_15.situation = .yes ∧ e.responseScope check_0a929c6257c0_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a929c6257c0_15.branch e = .yes ∧
    e.record check_0a929c6257c0_15.branch check_0a929c6257c0_15.response = .yes :=
  documented_iff check_0a929c6257c0_15 e
example : tests check_0a929c6257c0_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第三十一条（节选）　违反本条例第二十条的规定，移动和破坏水利工程管理单位埋设的永久界桩的，责令其停止违法行为，恢复原状或者赔偿损失。
责令事项及前提核对
-/
def check_986893156eb5_31 : Rule :=
  ⟨"违反本条例第二十条的规定，移动和破坏水利工程管理单位埋设的永久界桩的", "责令其停止违法行为，恢复原状或者赔偿损失", .rectify⟩
theorem rule_986893156eb5_31 (e : Evidence) :
    inspectCase check_986893156eb5_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_986893156eb5_31.situation = .yes ∧ e.responseScope check_986893156eb5_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_986893156eb5_31.branch e = .yes ∧
    e.record check_986893156eb5_31.branch check_986893156eb5_31.response = .yes :=
  documented_iff check_986893156eb5_31 e
example : tests check_986893156eb5_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第二十九条（节选）　违反本条例第二十一条、第二十二条、第二十三条、第二十四条规定的，由自然资源、渔业、交通、林业行政管理部门依照有关法律法规的规定处罚。
处罚条件及认定核对
-/
def check_1097b28602ee_29 : Rule :=
  ⟨"违反本条例第二十一条、第二十二条、第二十三条、第二十四条规定的", "由自然资源、渔业、交通、林业行政管理部门依照有关法律法规的规定处罚", .impose⟩
theorem rule_1097b28602ee_29 (e : Evidence) :
    inspectCase check_1097b28602ee_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1097b28602ee_29.situation = .yes ∧ e.responseScope check_1097b28602ee_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1097b28602ee_29.branch e = .yes ∧
    e.record check_1097b28602ee_29.branch check_1097b28602ee_29.response = .yes :=
  documented_iff check_1097b28602ee_29 e
example : tests check_1097b28602ee_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第二十八条（节选）　人民团体、企业事业单位和其他组织未履行本条例规定职责的，由其主管单位责令限期改正；逾期不改正的，给予通报批评；情节严重的，按照规定追究负有责任的主管人员和其他直接责任人员的责任。
责令事项及前提核对
-/
def check_b7dbaa5b76f6_28 : Rule :=
  ⟨"人民团体、企业事业单位和其他组织未履行本条例规定职责的", "由其主管单位责令限期改正", .rectify⟩
theorem rule_b7dbaa5b76f6_28 (e : Evidence) :
    inspectCase check_b7dbaa5b76f6_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7dbaa5b76f6_28.situation = .yes ∧ e.responseScope check_b7dbaa5b76f6_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7dbaa5b76f6_28.branch e = .yes ∧
    e.record check_b7dbaa5b76f6_28.branch check_b7dbaa5b76f6_28.response = .yes :=
  documented_iff check_b7dbaa5b76f6_28 e
example : tests check_b7dbaa5b76f6_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第三十九条（节选）　港口经营人违反本条例第二十二条规定收取港口经营服务费的，由县级以上人民政府价格主管部门依法处罚。
处罚条件及认定核对
-/
def check_5cb5fa1f73a2_39 : Rule :=
  ⟨"港口经营人违反本条例第二十二条规定收取港口经营服务费的", "由县级以上人民政府价格主管部门依法处罚", .impose⟩
theorem rule_5cb5fa1f73a2_39 (e : Evidence) :
    inspectCase check_5cb5fa1f73a2_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5cb5fa1f73a2_39.situation = .yes ∧ e.responseScope check_5cb5fa1f73a2_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5cb5fa1f73a2_39.branch e = .yes ∧
    e.record check_5cb5fa1f73a2_39.branch check_5cb5fa1f73a2_39.response = .yes :=
  documented_iff check_5cb5fa1f73a2_39 e
example : tests check_5cb5fa1f73a2_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第四十二条（节选）　交通主管部门、港口行政管理部门以及其他相关行政管理部门的工作人员在管理活动中利用职权贪污受贿，或者滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，给予处分。
追责前提及认定核对
-/
def check_5cb5fa1f73a2_42 : Rule :=
  ⟨"交通主管部门、港口行政管理部门以及其他相关行政管理部门的工作人员在管理活动中利用职权贪污受贿，或者滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5cb5fa1f73a2_42 (e : Evidence) :
    inspectCase check_5cb5fa1f73a2_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5cb5fa1f73a2_42.situation = .yes ∧ e.responseScope check_5cb5fa1f73a2_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5cb5fa1f73a2_42.branch e = .yes ∧
    e.record check_5cb5fa1f73a2_42.branch check_5cb5fa1f73a2_42.response = .yes :=
  documented_iff check_5cb5fa1f73a2_42 e
example : tests check_5cb5fa1f73a2_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第六十七条（节选）　违反本条例第二十三条第一款规定，饲养家禽家畜影响市容和环境卫生的，由县级以上负责城市市容环境卫生工作的主管部门或者其委托的单位，责令其限期处理或者予以没收，处五十元以上二百元以下罚款。
责令事项及前提核对
-/
def check_27e71cb82a11_67 : Rule :=
  ⟨"违反本条例第二十三条第一款规定，饲养家禽家畜影响市容和环境卫生的", "由县级以上负责城市市容环境卫生工作的主管部门或者其委托的单位，责令其限期处理或者予以没收，处五十元以上二百元以下罚款", .rectify⟩
theorem rule_27e71cb82a11_67 (e : Evidence) :
    inspectCase check_27e71cb82a11_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27e71cb82a11_67.situation = .yes ∧ e.responseScope check_27e71cb82a11_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27e71cb82a11_67.branch e = .yes ∧
    e.record check_27e71cb82a11_67.branch check_27e71cb82a11_67.response = .yes :=
  documented_iff check_27e71cb82a11_67 e
example : tests check_27e71cb82a11_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第六十七条（节选）　违反本条例规定，泄露业主资料或者将业主资料用于与物业管理服务无关的活动的，依法追究法律责任。
追责前提及认定核对
-/
def check_ed8512bba398_67 : Rule :=
  ⟨"违反本条例规定，泄露业主资料或者将业主资料用于与物业管理服务无关的活动的", "依法追究法律责任", .liability⟩
theorem rule_ed8512bba398_67 (e : Evidence) :
    inspectCase check_ed8512bba398_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed8512bba398_67.situation = .yes ∧ e.responseScope check_ed8512bba398_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed8512bba398_67.branch e = .yes ∧
    e.record check_ed8512bba398_67.branch check_ed8512bba398_67.response = .yes :=
  documented_iff check_ed8512bba398_67 e
example : tests check_ed8512bba398_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三十八条（节选）　违反本条例第十一条、第十六条、第十七条、第二十八条第一款规定的，责令停止生产和销售，没收盐产品和违法所得，处以盐产品价值和违法所得三倍以下的罚款。
责令事项及前提核对
-/
def check_c7a0b5ac66f3_38 : Rule :=
  ⟨"违反本条例第十一条、第十六条、第十七条、第二十八条第一款规定的", "责令停止生产和销售，没收盐产品和违法所得，处以盐产品价值和违法所得三倍以下的罚款", .rectify⟩
theorem rule_c7a0b5ac66f3_38 (e : Evidence) :
    inspectCase check_c7a0b5ac66f3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7a0b5ac66f3_38.situation = .yes ∧ e.responseScope check_c7a0b5ac66f3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7a0b5ac66f3_38.branch e = .yes ∧
    e.record check_c7a0b5ac66f3_38.branch check_c7a0b5ac66f3_38.response = .yes :=
  documented_iff check_c7a0b5ac66f3_38 e
example : tests check_c7a0b5ac66f3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第四十一条（节选）　违反本条例第十八条、第十九条、第二十条、第二十一条、第二十二条、第二十三条规定的，责令其改正，没收盐产品和违法所得，并可处以盐产品价值和违法所得三倍以下的罚款。
责令事项及前提核对
-/
def check_c7a0b5ac66f3_41 : Rule :=
  ⟨"违反本条例第十八条、第十九条、第二十条、第二十一条、第二十二条、第二十三条规定的", "责令其改正，没收盐产品和违法所得，并可处以盐产品价值和违法所得三倍以下的罚款", .rectify⟩
theorem rule_c7a0b5ac66f3_41 (e : Evidence) :
    inspectCase check_c7a0b5ac66f3_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7a0b5ac66f3_41.situation = .yes ∧ e.responseScope check_c7a0b5ac66f3_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7a0b5ac66f3_41.branch e = .yes ∧
    e.record check_c7a0b5ac66f3_41.branch check_c7a0b5ac66f3_41.response = .yes :=
  documented_iff check_c7a0b5ac66f3_41 e
example : tests check_c7a0b5ac66f3_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第四十五条（节选）　违反本条例第三十一条规定的，责令改正；造成食盐污染的，没收盐产品，处以盐产品价值三倍以下的罚款。
责令事项及前提核对
-/
def check_c7a0b5ac66f3_45 : Rule :=
  ⟨"违反本条例第三十一条规定的", "责令改正", .rectify⟩
theorem rule_c7a0b5ac66f3_45 (e : Evidence) :
    inspectCase check_c7a0b5ac66f3_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7a0b5ac66f3_45.situation = .yes ∧ e.responseScope check_c7a0b5ac66f3_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7a0b5ac66f3_45.branch e = .yes ∧
    e.record check_c7a0b5ac66f3_45.branch check_c7a0b5ac66f3_45.response = .yes :=
  documented_iff check_c7a0b5ac66f3_45 e
example : tests check_c7a0b5ac66f3_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第四十六条（节选）　违反本条例的规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_c7a0b5ac66f3_46 : Rule :=
  ⟨"违反本条例的规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c7a0b5ac66f3_46 (e : Evidence) :
    inspectCase check_c7a0b5ac66f3_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7a0b5ac66f3_46.situation = .yes ∧ e.responseScope check_c7a0b5ac66f3_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7a0b5ac66f3_46.branch e = .yes ∧
    e.record check_c7a0b5ac66f3_46.branch check_c7a0b5ac66f3_46.response = .yes :=
  documented_iff check_c7a0b5ac66f3_46 e
example : tests check_c7a0b5ac66f3_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第七十条（节选）　违反社会保险相关法律，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_1f31acfacfe0_70 : Rule :=
  ⟨"违反社会保险相关法律，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1f31acfacfe0_70 (e : Evidence) :
    inspectCase check_1f31acfacfe0_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1f31acfacfe0_70.situation = .yes ∧ e.responseScope check_1f31acfacfe0_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1f31acfacfe0_70.branch e = .yes ∧
    e.record check_1f31acfacfe0_70.branch check_1f31acfacfe0_70.response = .yes :=
  documented_iff check_1f31acfacfe0_70 e
example : tests check_1f31acfacfe0_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第九十一条（节选）　采取虚报、隐瞒、伪造等手段，骗取社会救助资金、物资或者服务的，依法追究法律责任。
追责前提及认定核对
-/
def check_8df9b92c80c1_91 : Rule :=
  ⟨"采取虚报、隐瞒、伪造等手段，骗取社会救助资金、物资或者服务的", "依法追究法律责任", .liability⟩
theorem rule_8df9b92c80c1_91 (e : Evidence) :
    inspectCase check_8df9b92c80c1_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8df9b92c80c1_91.situation = .yes ∧ e.responseScope check_8df9b92c80c1_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8df9b92c80c1_91.branch e = .yes ∧
    e.record check_8df9b92c80c1_91.branch check_8df9b92c80c1_91.response = .yes :=
  documented_iff check_8df9b92c80c1_91 e
example : tests check_8df9b92c80c1_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第二十六条（节选）　政府统计机构发现下级人民政府及其统计机构、有关部门未履行防范和惩治统计弄虚作假职责，或者履行职责不到位、存在严重统计违法行为的，可以约谈其负责人，并可以依法向任免机关、监察机关等有关机关提出追究相关责任人责任的建议。
追责前提及认定核对
-/
def check_61ad0282761c_26 : Rule :=
  ⟨"政府统计机构发现下级人民政府及其统计机构、有关部门未履行防范和惩治统计弄虚作假职责，或者履行职责不到位、存在严重统计违法行为的", "可以约谈其负责人，并可以依法向任免机关、监察机关等有关机关提出追究相关责任人责任的建议", .liability⟩
theorem rule_61ad0282761c_26 (e : Evidence) :
    inspectCase check_61ad0282761c_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_61ad0282761c_26.situation = .yes ∧ e.responseScope check_61ad0282761c_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_61ad0282761c_26.branch e = .yes ∧
    e.record check_61ad0282761c_26.branch check_61ad0282761c_26.response = .yes :=
  documented_iff check_61ad0282761c_26 e
example : tests check_61ad0282761c_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第四十条（节选）　行政执法主体及其工作人员在行政执法中不履行或者不正确履行法定职责，破坏行政管理秩序或者损害行政相对人合法权益，造成不良后果的，按照行政过错责任追究以及相关问责规定，通过责令公开道歉、停职检查、引咎辞职、责令辞职、罢免、处分等方式，追究行政执法主体及其工作人员的行政过错责任。
处理依据转引核对
-/
def check_c63a87e21e80_40 : Rule :=
  ⟨"行政执法主体及其工作人员在行政执法中不履行或者不正确履行法定职责，破坏行政管理秩序或者损害行政相对人合法权益，造成不良后果的", "按照行政过错责任追究以及相关问责规定，通过责令公开道歉、停职检查、引咎辞职、责令辞职、罢免、处分等方式，追究行政执法主体及其工作人员的行政过错责任", .refer⟩
theorem rule_c63a87e21e80_40 (e : Evidence) :
    inspectCase check_c63a87e21e80_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c63a87e21e80_40.situation = .yes ∧ e.responseScope check_c63a87e21e80_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c63a87e21e80_40.branch e = .yes ∧
    e.record check_c63a87e21e80_40.branch check_c63a87e21e80_40.response = .yes :=
  documented_iff check_c63a87e21e80_40 e
example : tests check_c63a87e21e80_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第三十八条（节选）　机构编制管理机关及其工作人员在机构编制管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_1606ed57b61b_38 : Rule :=
  ⟨"机构编制管理机关及其工作人员在机构编制管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1606ed57b61b_38 (e : Evidence) :
    inspectCase check_1606ed57b61b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1606ed57b61b_38.situation = .yes ∧ e.responseScope check_1606ed57b61b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1606ed57b61b_38.branch e = .yes ∧
    e.record check_1606ed57b61b_38.branch check_1606ed57b61b_38.response = .yes :=
  documented_iff check_1606ed57b61b_38 e
example : tests check_1606ed57b61b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第七十一条（节选）　对道路交通安全违法行为的罚款处罚，可以实行异地缴纳罚款制度，具体办法由省人民政府自本条例施行之日起一年内制定。
处罚条件及认定核对
-/
def check_9798e26ad56c_71 : Rule :=
  ⟨"对道路交通安全违法行为的罚款处罚", "可以实行异地缴纳罚款制度，具体办法由省人民政府自本条例施行之日起一年内制定", .impose⟩
theorem rule_9798e26ad56c_71 (e : Evidence) :
    inspectCase check_9798e26ad56c_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9798e26ad56c_71.situation = .yes ∧ e.responseScope check_9798e26ad56c_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9798e26ad56c_71.branch e = .yes ∧
    e.record check_9798e26ad56c_71.branch check_9798e26ad56c_71.response = .yes :=
  documented_iff check_9798e26ad56c_71 e
example : tests check_9798e26ad56c_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第六十九条（节选）　违反本条例第四十一条、第四十二条规定的，由负有安全生产监督管理职责的部门依照《中华人民共和国安全生产法》和《广东省安全生产条例》的规定处罚。
处罚条件及认定核对
-/
def check_853061e5b1f4_69 : Rule :=
  ⟨"违反本条例第四十一条、第四十二条规定的", "由负有安全生产监督管理职责的部门依照《中华人民共和国安全生产法》和《广东省安全生产条例》的规定处罚", .impose⟩
theorem rule_853061e5b1f4_69 (e : Evidence) :
    inspectCase check_853061e5b1f4_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_853061e5b1f4_69.situation = .yes ∧ e.responseScope check_853061e5b1f4_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_853061e5b1f4_69.branch e = .yes ∧
    e.record check_853061e5b1f4_69.branch check_853061e5b1f4_69.response = .yes :=
  documented_iff check_853061e5b1f4_69 e
example : tests check_853061e5b1f4_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第五十六条（节选）　违反本条例第四十一条规定，食品小作坊和食品摊贩未按照国家和省的有关规定处理废弃物的，按照有关规定处罚；废弃物回流入食品加工、经营等环节，情节严重的，由登记部门吊销食品小作坊登记证或者食品摊贩登记卡。
处理依据转引核对
-/
def check_3a2b557dc59b_56 : Rule :=
  ⟨"违反本条例第四十一条规定，食品小作坊和食品摊贩未按照国家和省的有关规定处理废弃物的", "按照有关规定处罚", .refer⟩
theorem rule_3a2b557dc59b_56 (e : Evidence) :
    inspectCase check_3a2b557dc59b_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a2b557dc59b_56.situation = .yes ∧ e.responseScope check_3a2b557dc59b_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a2b557dc59b_56.branch e = .yes ∧
    e.record check_3a2b557dc59b_56.branch check_3a2b557dc59b_56.response = .yes :=
  documented_iff check_3a2b557dc59b_56 e
example : tests check_3a2b557dc59b_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
