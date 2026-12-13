import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第四十四条（节选）　违反本条例规定，政府设立的研究开发机构、高等院校、国有企业负责人未履行民主决策程序、合理注意义务和监督管理职责，在科技成果转化工作中失职、渎职并造成严重后果的，依法予以处分。
处分对象及认定核对
-/
def check_b856d81d772a_44 : Rule :=
  ⟨"违反本条例规定，政府设立的研究开发机构、高等院校、国有企业负责人未履行民主决策程序、合理注意义务和监督管理职责，在科技成果转化工作中失职、渎职并造成严重后果的", "依法予以处分", .discipline⟩
theorem rule_b856d81d772a_44 (e : Evidence) :
    inspectCase check_b856d81d772a_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b856d81d772a_44.situation = .yes ∧ e.responseScope check_b856d81d772a_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b856d81d772a_44.branch e = .yes ∧
    e.record check_b856d81d772a_44.branch check_b856d81d772a_44.response = .yes :=
  documented_iff check_b856d81d772a_44 e
example : tests check_b856d81d772a_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第四十四条（节选）　公证机构及其公证员与当事人恶意串通，出具错误的公证书，给他人造成损失的，由公证机构与当事人依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_76c26e2caae5_44 : Rule :=
  ⟨"公证机构及其公证员与当事人恶意串通，出具错误的公证书，给他人造成损失的", "由公证机构与当事人依法承担赔偿责任", .compensate⟩
theorem rule_76c26e2caae5_44 (e : Evidence) :
    inspectCase check_76c26e2caae5_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76c26e2caae5_44.situation = .yes ∧ e.responseScope check_76c26e2caae5_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76c26e2caae5_44.branch e = .yes ∧
    e.record check_76c26e2caae5_44.branch check_76c26e2caae5_44.response = .yes :=
  documented_iff check_76c26e2caae5_44 e
example : tests check_76c26e2caae5_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第二十七条（节选）　审计机关对内部审计工作中的违法、违规行为，应当责令有关单位限期改正。
责令事项及前提核对
-/
def check_403083af73ea_27 : Rule :=
  ⟨"审计机关对内部审计工作中的违法、违规行为", "应当责令有关单位限期改正", .rectify⟩
theorem rule_403083af73ea_27 (e : Evidence) :
    inspectCase check_403083af73ea_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_403083af73ea_27.situation = .yes ∧ e.responseScope check_403083af73ea_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_403083af73ea_27.branch e = .yes ∧
    e.record check_403083af73ea_27.branch check_403083af73ea_27.response = .yes :=
  documented_iff check_403083af73ea_27 e
example : tests check_403083af73ea_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第三十三条（节选）　违反本条例第二十条、第二十三条、第二十四条规定的，由农村能源主管部门配合技术监督、工商行政管理等部门，依照《中华人民共和国产品质量法》、《中华人民共和国消费者权益保护法》等有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_4d620c48defe_33 : Rule :=
  ⟨"违反本条例第二十条、第二十三条、第二十四条规定的", "由农村能源主管部门配合技术监督、工商行政管理等部门，依照《中华人民共和国产品质量法》、《中华人民共和国消费者权益保护法》等有关法律、法规的规定处罚", .impose⟩
theorem rule_4d620c48defe_33 (e : Evidence) :
    inspectCase check_4d620c48defe_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d620c48defe_33.situation = .yes ∧ e.responseScope check_4d620c48defe_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d620c48defe_33.branch e = .yes ∧
    e.record check_4d620c48defe_33.branch check_4d620c48defe_33.response = .yes :=
  documented_iff check_4d620c48defe_33 e
example : tests check_4d620c48defe_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第二十九条（节选）　违反本条例第二十三条第七项规定，倾倒、排放污染物的，由含山县人民政府环境保护行政部门依照有关法律、法规的规定给予处罚。
处罚条件及认定核对
-/
def check_a3468dc7078a_29 : Rule :=
  ⟨"违反本条例第二十三条第七项规定，倾倒、排放污染物的", "由含山县人民政府环境保护行政部门依照有关法律、法规的规定给予处罚", .impose⟩
theorem rule_a3468dc7078a_29 (e : Evidence) :
    inspectCase check_a3468dc7078a_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3468dc7078a_29.situation = .yes ∧ e.responseScope check_a3468dc7078a_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3468dc7078a_29.branch e = .yes ∧
    e.record check_a3468dc7078a_29.branch check_a3468dc7078a_29.response = .yes :=
  documented_iff check_a3468dc7078a_29 e
example : tests check_a3468dc7078a_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第四十条（节选）　县级以上劳动行政部门或卫生行政部门对用人单位制订的规章制度违反劳动安全卫生法律法规的，应根据各自的职责责令其限期改正；逾期不改的可提请同级政府或上级有关部门领导，追究有关领导人责任；对劳动者安全、健康造成损害的，用人单位应按国家有关规定承担赔偿责任。
责令事项及前提核对
-/
def check_4c8391f57392_40 : Rule :=
  ⟨"县级以上劳动行政部门或卫生行政部门对用人单位制订的规章制度违反劳动安全卫生法律法规的", "应根据各自的职责责令其限期改正", .rectify⟩
theorem rule_4c8391f57392_40 (e : Evidence) :
    inspectCase check_4c8391f57392_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c8391f57392_40.situation = .yes ∧ e.responseScope check_4c8391f57392_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c8391f57392_40.branch e = .yes ∧
    e.record check_4c8391f57392_40.branch check_4c8391f57392_40.response = .yes :=
  documented_iff check_4c8391f57392_40 e
example : tests check_4c8391f57392_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第二十一条（节选）　侨务部门、有关主管部门和受赠单位及其工作人员滥用职权、玩忽职守、徇私舞弊，造成捐赠财产重大损失，未构成犯罪的，依照有关规定予以处理。
处理依据转引核对
-/
def check_0cd88a91fe5b_21 : Rule :=
  ⟨"侨务部门、有关主管部门和受赠单位及其工作人员滥用职权、玩忽职守、徇私舞弊，造成捐赠财产重大损失，未构成犯罪的", "依照有关规定予以处理", .refer⟩
theorem rule_0cd88a91fe5b_21 (e : Evidence) :
    inspectCase check_0cd88a91fe5b_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cd88a91fe5b_21.situation = .yes ∧ e.responseScope check_0cd88a91fe5b_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cd88a91fe5b_21.branch e = .yes ∧
    e.record check_0cd88a91fe5b_21.branch check_0cd88a91fe5b_21.response = .yes :=
  documented_iff check_0cd88a91fe5b_21 e
example : tests check_0cd88a91fe5b_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第二十九条（节选）　违反本条例第十九条第二款规定，古树名木保护方案未经批准，建设单位擅自开工建设的，由县级以上人民政府林业、城市绿化行政主管部门责令限期改正或者采取其他补救措施；造成古树名木死亡的，依照本条例第二十七条规定处罚。
责令事项及前提核对
-/
def check_9b05e902156a_29 : Rule :=
  ⟨"违反本条例第十九条第二款规定，古树名木保护方案未经批准，建设单位擅自开工建设的", "由县级以上人民政府林业、城市绿化行政主管部门责令限期改正或者采取其他补救措施", .rectify⟩
theorem rule_9b05e902156a_29 (e : Evidence) :
    inspectCase check_9b05e902156a_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b05e902156a_29.situation = .yes ∧ e.responseScope check_9b05e902156a_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b05e902156a_29.branch e = .yes ∧
    e.record check_9b05e902156a_29.branch check_9b05e902156a_29.response = .yes :=
  documented_iff check_9b05e902156a_29 e
example : tests check_9b05e902156a_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第三十六条（节选）　擅自预售商品房的，由市、县负责房地产交易的管理部门责令其限期补办预售许可手续；不符合条件预售的，责令其向购房者退还预售款，按有关法律、法规规定没收违法所得，可以并处已收取的预付款百分之一以下的罚款。
责令事项及前提核对
-/
def check_3134aba95732_36 : Rule :=
  ⟨"擅自预售商品房的", "由市、县负责房地产交易的管理部门责令其限期补办预售许可手续", .rectify⟩
theorem rule_3134aba95732_36 (e : Evidence) :
    inspectCase check_3134aba95732_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3134aba95732_36.situation = .yes ∧ e.responseScope check_3134aba95732_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3134aba95732_36.branch e = .yes ∧
    e.record check_3134aba95732_36.branch check_3134aba95732_36.response = .yes :=
  documented_iff check_3134aba95732_36 e
example : tests check_3134aba95732_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第三十九条（节选）　负责房地产交易管理部门的工作人员玩忽职守、滥用职权，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予行政处分。
追责前提及认定核对
-/
def check_3134aba95732_39 : Rule :=
  ⟨"负责房地产交易管理部门的工作人员玩忽职守、滥用职权，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3134aba95732_39 (e : Evidence) :
    inspectCase check_3134aba95732_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3134aba95732_39.situation = .yes ∧ e.responseScope check_3134aba95732_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3134aba95732_39.branch e = .yes ∧
    e.record check_3134aba95732_39.branch check_3134aba95732_39.response = .yes :=
  documented_iff check_3134aba95732_39 e
example : tests check_3134aba95732_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二十五条（节选）　违反本条例第十五条第一、三、四、十项规定之一的，依照《安徽省实施〈中华人民共和国土地管理法〉办法》的规定，责令限期纠正，并按被毁坏基本农田每平方米5元至15元的标准处以罚款。
责令事项及前提核对
-/
def check_65c0a827f5db_25 : Rule :=
  ⟨"违反本条例第十五条第一、三、四、十项规定之一的", "依照《安徽省实施〈中华人民共和国土地管理法〉办法》的规定，责令限期纠正，并按被毁坏基本农田每平方米5元至15元的标准处以罚款", .rectify⟩
theorem rule_65c0a827f5db_25 (e : Evidence) :
    inspectCase check_65c0a827f5db_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65c0a827f5db_25.situation = .yes ∧ e.responseScope check_65c0a827f5db_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65c0a827f5db_25.branch e = .yes ∧
    e.record check_65c0a827f5db_25.branch check_65c0a827f5db_25.response = .yes :=
  documented_iff check_65c0a827f5db_25 e
example : tests check_65c0a827f5db_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第五十条（节选）　买卖农村土地，非法征收、征用、占用农村土地，或者贪污、挪用土地补偿费用，构成犯罪的，依法追究刑事责任；造成他人损害的，应当承担损害赔偿等责任。
追责前提及认定核对
-/
def check_f13257741bc5_50 : Rule :=
  ⟨"买卖农村土地，非法征收、征用、占用农村土地，或者贪污、挪用土地补偿费用，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f13257741bc5_50 (e : Evidence) :
    inspectCase check_f13257741bc5_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f13257741bc5_50.situation = .yes ∧ e.responseScope check_f13257741bc5_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f13257741bc5_50.branch e = .yes ∧
    e.record check_f13257741bc5_50.branch check_f13257741bc5_50.response = .yes :=
  documented_iff check_f13257741bc5_50 e
example : tests check_f13257741bc5_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第四十一条（节选）　违反本办法第十八条、第十九条规定，造成农民专业合作社及其成员经济损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_df2309c455d7_41 : Rule :=
  ⟨"违反本办法第十八条、第十九条规定，造成农民专业合作社及其成员经济损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_df2309c455d7_41 (e : Evidence) :
    inspectCase check_df2309c455d7_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df2309c455d7_41.situation = .yes ∧ e.responseScope check_df2309c455d7_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df2309c455d7_41.branch e = .yes ∧
    e.record check_df2309c455d7_41.branch check_df2309c455d7_41.response = .yes :=
  documented_iff check_df2309c455d7_41 e
example : tests check_df2309c455d7_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第三十一条（节选）　违反本办法规定侵犯归侨、侨眷合法权益的，依法追究相关责任。
追责前提及认定核对
-/
def check_e5efa481b26e_31 : Rule :=
  ⟨"违反本办法规定侵犯归侨、侨眷合法权益的", "依法追究相关责任", .liability⟩
theorem rule_e5efa481b26e_31 (e : Evidence) :
    inspectCase check_e5efa481b26e_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5efa481b26e_31.situation = .yes ∧ e.responseScope check_e5efa481b26e_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5efa481b26e_31.branch e = .yes ∧
    e.record check_e5efa481b26e_31.branch check_e5efa481b26e_31.response = .yes :=
  documented_iff check_e5efa481b26e_31 e
example : tests check_e5efa481b26e_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第二十六条（节选）　违反本办法第十一条第二款、第十三条第二款规定的，由烟草专卖行政主管部门处以销售总额百分之二十以上百分之五十以下的罚款。
处罚条件及认定核对
-/
def check_88171c16cdfe_26 : Rule :=
  ⟨"违反本办法第十一条第二款、第十三条第二款规定的", "由烟草专卖行政主管部门处以销售总额百分之二十以上百分之五十以下的罚款", .impose⟩
theorem rule_88171c16cdfe_26 (e : Evidence) :
    inspectCase check_88171c16cdfe_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88171c16cdfe_26.situation = .yes ∧ e.responseScope check_88171c16cdfe_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88171c16cdfe_26.branch e = .yes ∧
    e.record check_88171c16cdfe_26.branch check_88171c16cdfe_26.response = .yes :=
  documented_iff check_88171c16cdfe_26 e
example : tests check_88171c16cdfe_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第三十四条（节选）　行政执法机关对违反本办法规定构成犯罪的，应当移交司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_88171c16cdfe_34 : Rule :=
  ⟨"行政执法机关对违反本办法规定构成犯罪的", "应当移交司法机关依法追究刑事责任", .liability⟩
theorem rule_88171c16cdfe_34 (e : Evidence) :
    inspectCase check_88171c16cdfe_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88171c16cdfe_34.situation = .yes ∧ e.responseScope check_88171c16cdfe_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88171c16cdfe_34.branch e = .yes ∧
    e.record check_88171c16cdfe_34.branch check_88171c16cdfe_34.response = .yes :=
  documented_iff check_88171c16cdfe_34 e
example : tests check_88171c16cdfe_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十九条（节选）　电力管理部门或者其他行政管理部门的工作人员在电力监督管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关责令改正并依法给予处分。
责令事项及前提核对
-/
def check_b06286f3bb1d_59 : Rule :=
  ⟨"电力管理部门或者其他行政管理部门的工作人员在电力监督管理工作中滥用职权、玩忽职守、徇私舞弊的", "由有权机关责令改正并依法给予处分", .rectify⟩
theorem rule_b06286f3bb1d_59 (e : Evidence) :
    inspectCase check_b06286f3bb1d_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b06286f3bb1d_59.situation = .yes ∧ e.responseScope check_b06286f3bb1d_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b06286f3bb1d_59.branch e = .yes ∧
    e.record check_b06286f3bb1d_59.branch check_b06286f3bb1d_59.response = .yes :=
  documented_iff check_b06286f3bb1d_59 e
example : tests check_b06286f3bb1d_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第五十一条（节选）　矿山企业和有关单位接到《安全监督指令书》后，逾期不整改的，由县级以上劳动行政主管部门处以4000元至20000元罚款。
处罚条件及认定核对
-/
def check_f641ea2e23fc_51 : Rule :=
  ⟨"矿山企业和有关单位接到《安全监督指令书》后，逾期不整改的", "由县级以上劳动行政主管部门处以4000元至20000元罚款", .impose⟩
theorem rule_f641ea2e23fc_51 (e : Evidence) :
    inspectCase check_f641ea2e23fc_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f641ea2e23fc_51.situation = .yes ∧ e.responseScope check_f641ea2e23fc_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f641ea2e23fc_51.branch e = .yes ∧
    e.record check_f641ea2e23fc_51.branch check_f641ea2e23fc_51.response = .yes :=
  documented_iff check_f641ea2e23fc_51 e
example : tests check_f641ea2e23fc_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第二十四条（节选）　各级人民政府、县级以上人民政府统计机构或者有关部门、单位的负责人违反本办法第九条规定，或者对本地方、本部门、本单位发生的统计数据严重失实情况和严重统计违法行为失察的，由有权机关依法给予处分，并由县级以上人民政府统计机构予以通报。
处分对象及认定核对
-/
def check_dcaaf31cb32e_24 : Rule :=
  ⟨"各级人民政府、县级以上人民政府统计机构或者有关部门、单位的负责人违反本办法第九条规定，或者对本地方、本部门、本单位发生的统计数据严重失实情况和严重统计违法行为失察的", "由有权机关依法给予处分，并由县级以上人民政府统计机构予以通报", .discipline⟩
theorem rule_dcaaf31cb32e_24 (e : Evidence) :
    inspectCase check_dcaaf31cb32e_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dcaaf31cb32e_24.situation = .yes ∧ e.responseScope check_dcaaf31cb32e_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dcaaf31cb32e_24.branch e = .yes ∧
    e.record check_dcaaf31cb32e_24.branch check_dcaaf31cb32e_24.response = .yes :=
  documented_iff check_dcaaf31cb32e_24 e
example : tests check_dcaaf31cb32e_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第四十七条（节选）　违反本办法第十条、第十一条、第十五条、第十七条或者第二十四条规定行为之一的，按照《防洪法》的有关规定处罚。
处理依据转引核对
-/
def check_e15fc4cfeab0_47 : Rule :=
  ⟨"违反本办法第十条、第十一条、第十五条、第十七条或者第二十四条规定行为之一的", "按照《防洪法》的有关规定处罚", .refer⟩
theorem rule_e15fc4cfeab0_47 (e : Evidence) :
    inspectCase check_e15fc4cfeab0_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e15fc4cfeab0_47.situation = .yes ∧ e.responseScope check_e15fc4cfeab0_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e15fc4cfeab0_47.branch e = .yes ∧
    e.record check_e15fc4cfeab0_47.branch check_e15fc4cfeab0_47.response = .yes :=
  documented_iff check_e15fc4cfeab0_47 e
example : tests check_e15fc4cfeab0_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第二十七条（节选）　违反本办法规定的行为，依照有关法律、行政法规的规定处罚。
处理依据转引核对
-/
def check_fc1e13203ac4_27 : Rule :=
  ⟨"违反本办法规定的行为", "依照有关法律、行政法规的规定处罚", .refer⟩
theorem rule_fc1e13203ac4_27 (e : Evidence) :
    inspectCase check_fc1e13203ac4_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc1e13203ac4_27.situation = .yes ∧ e.responseScope check_fc1e13203ac4_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc1e13203ac4_27.branch e = .yes ∧
    e.record check_fc1e13203ac4_27.branch check_fc1e13203ac4_27.response = .yes :=
  documented_iff check_fc1e13203ac4_27 e
example : tests check_fc1e13203ac4_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第三十一条（节选）　违反本条例第二十三条第二款规定，虚报、冒领、贪污、挪用、截留企业技术进步经费，未构成犯罪的，依照有关财政违法行为处罚处分的规定责令改正，追回有关资金和违法所得，依法给予行政处罚；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处理依据转引核对
-/
def check_0eb8de38e23c_31 : Rule :=
  ⟨"违反本条例第二十三条第二款规定，虚报、冒领、贪污、挪用、截留企业技术进步经费，未构成犯罪的", "依照有关财政违法行为处罚处分的规定责令改正，追回有关资金和违法所得，依法给予行政处罚", .refer⟩
theorem rule_0eb8de38e23c_31 (e : Evidence) :
    inspectCase check_0eb8de38e23c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0eb8de38e23c_31.situation = .yes ∧ e.responseScope check_0eb8de38e23c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0eb8de38e23c_31.branch e = .yes ∧
    e.record check_0eb8de38e23c_31.branch check_0eb8de38e23c_31.response = .yes :=
  documented_iff check_0eb8de38e23c_31 e
example : tests check_0eb8de38e23c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第三十二条（节选）　工业经济等有关行政主管部门及其工作人员，在企业技术进步工作中玩忽职守、滥用职权、徇私舞弊，未构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象及认定核对
-/
def check_0eb8de38e23c_32 : Rule :=
  ⟨"工业经济等有关行政主管部门及其工作人员，在企业技术进步工作中玩忽职守、滥用职权、徇私舞弊，未构成犯罪的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_0eb8de38e23c_32 (e : Evidence) :
    inspectCase check_0eb8de38e23c_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0eb8de38e23c_32.situation = .yes ∧ e.responseScope check_0eb8de38e23c_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0eb8de38e23c_32.branch e = .yes ∧
    e.record check_0eb8de38e23c_32.branch check_0eb8de38e23c_32.response = .yes :=
  documented_iff check_0eb8de38e23c_32 e
example : tests check_0eb8de38e23c_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第二十八条（节选）　工会劳动法律监督员不履行职责或者不按照规定履行职责，损害职工或者用人单位合法权益的，由同级工会责令改正；情节严重的，由发证工会取消其劳动法律监督员资格，收回《工会劳动法律监督员证书》；造成损失的，依法承担法律责任。
责令事项及前提核对
-/
def check_eb2a0b9854ef_28 : Rule :=
  ⟨"工会劳动法律监督员不履行职责或者不按照规定履行职责，损害职工或者用人单位合法权益的", "由同级工会责令改正", .rectify⟩
theorem rule_eb2a0b9854ef_28 (e : Evidence) :
    inspectCase check_eb2a0b9854ef_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb2a0b9854ef_28.situation = .yes ∧ e.responseScope check_eb2a0b9854ef_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb2a0b9854ef_28.branch e = .yes ∧
    e.record check_eb2a0b9854ef_28.branch check_eb2a0b9854ef_28.response = .yes :=
  documented_iff check_eb2a0b9854ef_28 e
example : tests check_eb2a0b9854ef_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二十三条（节选）　给他人造成经济损失的，责令赔偿损失；（二）技术中介机构、技术经纪人提供虚假技术信息的；隐瞒委托方或者第三方真实情况的；与委托方或者第三方恶意串通损害另一方利益的，没收违法所得，可并处违法所得一倍以上三倍以下的罚款。
责令事项及前提核对
-/
def check_ddacd40fa304_23 : Rule :=
  ⟨"给他人造成经济损失的", "责令赔偿损失", .rectify⟩
theorem rule_ddacd40fa304_23 (e : Evidence) :
    inspectCase check_ddacd40fa304_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ddacd40fa304_23.situation = .yes ∧ e.responseScope check_ddacd40fa304_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ddacd40fa304_23.branch e = .yes ∧
    e.record check_ddacd40fa304_23.branch check_ddacd40fa304_23.response = .yes :=
  documented_iff check_ddacd40fa304_23 e
example : tests check_ddacd40fa304_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第二十一条（节选）　非法出借、转让本人社会保障卡，冒领、冒用、盗用他人社会保障卡，伪造、变造、买卖社会保障卡，买卖或者使用伪造、变造的社会保障卡的，由相关部门依法追究法律责任；并按照规定将有关失信信息归集至公共信用信息服务平台，依法实施信用惩戒措施。
追责前提及认定核对
-/
def check_8762c8b02065_21 : Rule :=
  ⟨"非法出借、转让本人社会保障卡，冒领、冒用、盗用他人社会保障卡，伪造、变造、买卖社会保障卡，买卖或者使用伪造、变造的社会保障卡的", "由相关部门依法追究法律责任", .liability⟩
theorem rule_8762c8b02065_21 (e : Evidence) :
    inspectCase check_8762c8b02065_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8762c8b02065_21.situation = .yes ∧ e.responseScope check_8762c8b02065_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8762c8b02065_21.branch e = .yes ∧
    e.record check_8762c8b02065_21.branch check_8762c8b02065_21.response = .yes :=
  documented_iff check_8762c8b02065_21 e
example : tests check_8762c8b02065_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第六十三条（节选）　旅游经营者违反本条例第四十条第三项规定，以不合理的低价等形式招徕旅游者的，由价格主管部门依法给予处罚。
处罚条件及认定核对
-/
def check_950f5ebbbdd9_63 : Rule :=
  ⟨"旅游经营者违反本条例第四十条第三项规定，以不合理的低价等形式招徕旅游者的", "由价格主管部门依法给予处罚", .impose⟩
theorem rule_950f5ebbbdd9_63 (e : Evidence) :
    inspectCase check_950f5ebbbdd9_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_950f5ebbbdd9_63.situation = .yes ∧ e.responseScope check_950f5ebbbdd9_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_950f5ebbbdd9_63.branch e = .yes ∧
    e.record check_950f5ebbbdd9_63.branch check_950f5ebbbdd9_63.response = .yes :=
  documented_iff check_950f5ebbbdd9_63 e
example : tests check_950f5ebbbdd9_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第六十八条（节选）　旅游者、旅游经营者及其从业人员违反本条例有关规定，法律、行政法规和本省其他地方性法规已作处罚规定的，从其规定；造成旅游者人身损害或者财产损失的，依法承担民事责任。
处理依据转引核对
-/
def check_950f5ebbbdd9_68 : Rule :=
  ⟨"旅游者、旅游经营者及其从业人员违反本条例有关规定，法律、行政法规和本省其他地方性法规已作处罚规定的", "从其规定", .refer⟩
theorem rule_950f5ebbbdd9_68 (e : Evidence) :
    inspectCase check_950f5ebbbdd9_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_950f5ebbbdd9_68.situation = .yes ∧ e.responseScope check_950f5ebbbdd9_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_950f5ebbbdd9_68.branch e = .yes ∧
    e.record check_950f5ebbbdd9_68.branch check_950f5ebbbdd9_68.response = .yes :=
  documented_iff check_950f5ebbbdd9_68 e
example : tests check_950f5ebbbdd9_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第四十二条（节选）　违反本条例第二十九条第三款规定，森林资源调查单位及其工作人员弄虚作假，出具不实森林资源核查报告的，其核查报告无效，由县级以上人民政府林业行政主管部门没收违法所得，并处以评估费用二至五倍的罚款；情节严重的，由颁发资质证书的部门吊销其资质证书。
处罚条件及认定核对
-/
def check_bad1e7055965_42 : Rule :=
  ⟨"违反本条例第二十九条第三款规定，森林资源调查单位及其工作人员弄虚作假，出具不实森林资源核查报告的", "其核查报告无效，由县级以上人民政府林业行政主管部门没收违法所得，并处以评估费用二至五倍的罚款", .impose⟩
theorem rule_bad1e7055965_42 (e : Evidence) :
    inspectCase check_bad1e7055965_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bad1e7055965_42.situation = .yes ∧ e.responseScope check_bad1e7055965_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bad1e7055965_42.branch e = .yes ∧
    e.record check_bad1e7055965_42.branch check_bad1e7055965_42.response = .yes :=
  documented_iff check_bad1e7055965_42 e
example : tests check_bad1e7055965_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第三十七条（节选）　国家机关工作人员在涉及民族事务工作中，滥用职权、玩忽职守、徇私舞弊，尚未构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_0c2e78fc951c_37 : Rule :=
  ⟨"国家机关工作人员在涉及民族事务工作中，滥用职权、玩忽职守、徇私舞弊，尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_0c2e78fc951c_37 (e : Evidence) :
    inspectCase check_0c2e78fc951c_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c2e78fc951c_37.situation = .yes ∧ e.responseScope check_0c2e78fc951c_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c2e78fc951c_37.branch e = .yes ∧
    e.record check_0c2e78fc951c_37.branch check_0c2e78fc951c_37.response = .yes :=
  documented_iff check_0c2e78fc951c_37 e
example : tests check_0c2e78fc951c_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第三十条（节选）　违反本条例第十九条规定，移动、破坏水工程边界固定标志的，责令停止违法行为，采取补救措施；造成损失的，责令赔偿损失。
责令事项及前提核对
-/
def check_8c4a1da34f05_30 : Rule :=
  ⟨"违反本条例第十九条规定，移动、破坏水工程边界固定标志的", "责令停止违法行为，采取补救措施", .rectify⟩
theorem rule_8c4a1da34f05_30 (e : Evidence) :
    inspectCase check_8c4a1da34f05_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c4a1da34f05_30.situation = .yes ∧ e.responseScope check_8c4a1da34f05_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c4a1da34f05_30.branch e = .yes ∧
    e.record check_8c4a1da34f05_30.branch check_8c4a1da34f05_30.response = .yes :=
  documented_iff check_8c4a1da34f05_30 e
example : tests check_8c4a1da34f05_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第二十九条（节选）　货运经营者一年内违法超限运输的货运车辆超过本单位货运车辆总数百分之十的，由道路运输管理机构责令其停业整顿；情节严重的，吊销其道路运输经营许可证，并向社会公告。
责令事项及前提核对
-/
def check_63873c4e4175_29 : Rule :=
  ⟨"货运经营者一年内违法超限运输的货运车辆超过本单位货运车辆总数百分之十的", "由道路运输管理机构责令其停业整顿", .rectify⟩
theorem rule_63873c4e4175_29 (e : Evidence) :
    inspectCase check_63873c4e4175_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63873c4e4175_29.situation = .yes ∧ e.responseScope check_63873c4e4175_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63873c4e4175_29.branch e = .yes ∧
    e.record check_63873c4e4175_29.branch check_63873c4e4175_29.response = .yes :=
  documented_iff check_63873c4e4175_29 e
example : tests check_63873c4e4175_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第六十一条（节选）　经营者违反本条例规定受到行政处罚的，作出行政处罚的行政机关应当将行政处罚信息记入经营者信用档案，并向社会公布。
处罚条件及认定核对
-/
def check_eb3019d1c5c5_61 : Rule :=
  ⟨"经营者违反本条例规定受到行政处罚的", "作出行政处罚的行政机关应当将行政处罚信息记入经营者信用档案，并向社会公布", .impose⟩
theorem rule_eb3019d1c5c5_61 (e : Evidence) :
    inspectCase check_eb3019d1c5c5_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb3019d1c5c5_61.situation = .yes ∧ e.responseScope check_eb3019d1c5c5_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb3019d1c5c5_61.branch e = .yes ∧
    e.record check_eb3019d1c5c5_61.branch check_eb3019d1c5c5_61.response = .yes :=
  documented_iff check_eb3019d1c5c5_61 e
example : tests check_eb3019d1c5c5_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第四十六条（节选）　违反本条例第二十条第二款规定，人为造成湖泊淤积，致淤单位或者个人不清淤的，由县级以上人民政府水行政主管部门、住房和城乡建设主管部门或者人民政府确定的部门责令其限期清淤；逾期不清淤，经催告仍不履行，由水行政主管部门、住房和城乡建设主管部门或者人民政府确定的部门组织清淤，所需费用由致淤单位或者个人承担。
责令事项及前提核对
-/
def check_859254ef0180_46 : Rule :=
  ⟨"违反本条例第二十条第二款规定，人为造成湖泊淤积，致淤单位或者个人不清淤的", "由县级以上人民政府水行政主管部门、住房和城乡建设主管部门或者人民政府确定的部门责令其限期清淤", .rectify⟩
theorem rule_859254ef0180_46 (e : Evidence) :
    inspectCase check_859254ef0180_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_859254ef0180_46.situation = .yes ∧ e.responseScope check_859254ef0180_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_859254ef0180_46.branch e = .yes ∧
    e.record check_859254ef0180_46.branch check_859254ef0180_46.response = .yes :=
  documented_iff check_859254ef0180_46 e
example : tests check_859254ef0180_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第四十七条（节选）　爱卫会工作人员、爱国卫生监督管理人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门通报批评，依法给予处分。
处分对象及认定核对
-/
def check_e5f7a5454c9e_47 : Rule :=
  ⟨"爱卫会工作人员、爱国卫生监督管理人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者上级主管部门通报批评，依法给予处分", .discipline⟩
theorem rule_e5f7a5454c9e_47 (e : Evidence) :
    inspectCase check_e5f7a5454c9e_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5f7a5454c9e_47.situation = .yes ∧ e.responseScope check_e5f7a5454c9e_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5f7a5454c9e_47.branch e = .yes ∧
    e.record check_e5f7a5454c9e_47.branch check_e5f7a5454c9e_47.response = .yes :=
  documented_iff check_e5f7a5454c9e_47 e
example : tests check_e5f7a5454c9e_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第五十七条（节选）　企业事业单位和其他生产经营者违反本条例第四十九条第一项至第三项规定，违法排放污染物，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
责令事项及前提核对
-/
def check_9818ce7a0287_57 : Rule :=
  ⟨"企业事业单位和其他生产经营者违反本条例第四十九条第一项至第三项规定，违法排放污染物，受到罚款处罚，被责令改正，拒不改正的", "依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .rectify⟩
theorem rule_9818ce7a0287_57 (e : Evidence) :
    inspectCase check_9818ce7a0287_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9818ce7a0287_57.situation = .yes ∧ e.responseScope check_9818ce7a0287_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9818ce7a0287_57.branch e = .yes ∧
    e.record check_9818ce7a0287_57.branch check_9818ce7a0287_57.response = .yes :=
  documented_iff check_9818ce7a0287_57 e
example : tests check_9818ce7a0287_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第四十条（节选）　违反本条例第二十五条第一款规定，有窃电行为的，由电力行政主管部门责令停止违法行为，处应交电费5倍以下的罚款；使用的窃电装置，予以没收。
责令事项及前提核对
-/
def check_d623e5a040e0_40 : Rule :=
  ⟨"违反本条例第二十五条第一款规定，有窃电行为的", "由电力行政主管部门责令停止违法行为，处应交电费5倍以下的罚款", .rectify⟩
theorem rule_d623e5a040e0_40 (e : Evidence) :
    inspectCase check_d623e5a040e0_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d623e5a040e0_40.situation = .yes ∧ e.responseScope check_d623e5a040e0_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d623e5a040e0_40.branch e = .yes ∧
    e.record check_d623e5a040e0_40.branch check_d623e5a040e0_40.response = .yes :=
  documented_iff check_d623e5a040e0_40 e
example : tests check_d623e5a040e0_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第三十六条（节选）　违反本条例第九条、第十条第一款规定，电动自行车未经强制性产品认证，擅自出厂、销售、进口或者在其他经营活动中使用的，由市场监督管理部门依法处罚。
处罚条件及认定核对
-/
def check_8b0b2a698710_36 : Rule :=
  ⟨"违反本条例第九条、第十条第一款规定，电动自行车未经强制性产品认证，擅自出厂、销售、进口或者在其他经营活动中使用的", "由市场监督管理部门依法处罚", .impose⟩
theorem rule_8b0b2a698710_36 (e : Evidence) :
    inspectCase check_8b0b2a698710_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b0b2a698710_36.situation = .yes ∧ e.responseScope check_8b0b2a698710_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b0b2a698710_36.branch e = .yes ∧
    e.record check_8b0b2a698710_36.branch check_8b0b2a698710_36.response = .yes :=
  documented_iff check_8b0b2a698710_36 e
example : tests check_8b0b2a698710_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律、法规已规定给予处罚的，从其规定。
处理依据转引核对
-/
def check_5bf7acbd44e9_35 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规已规定给予处罚的", "从其规定", .refer⟩
theorem rule_5bf7acbd44e9_35 (e : Evidence) :
    inspectCase check_5bf7acbd44e9_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5bf7acbd44e9_35.situation = .yes ∧ e.responseScope check_5bf7acbd44e9_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5bf7acbd44e9_35.branch e = .yes ∧
    e.record check_5bf7acbd44e9_35.branch check_5bf7acbd44e9_35.response = .yes :=
  documented_iff check_5bf7acbd44e9_35 e
example : tests check_5bf7acbd44e9_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四十七条（节选）　违反本办法规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_a5e857bb1b65_47 : Rule :=
  ⟨"违反本办法规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a5e857bb1b65_47 (e : Evidence) :
    inspectCase check_a5e857bb1b65_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5e857bb1b65_47.situation = .yes ∧ e.responseScope check_a5e857bb1b65_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5e857bb1b65_47.branch e = .yes ∧
    e.record check_a5e857bb1b65_47.branch check_a5e857bb1b65_47.response = .yes :=
  documented_iff check_a5e857bb1b65_47 e
example : tests check_a5e857bb1b65_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十四条（节选）　学校违反财政票据管理规定收费的，由财政行政部门依法予以处罚，并由教育行政部门对直接负责的主管人员和其他直接责任人员给予降级或者撤职处分；不出具任何票据的，给予开除处分。
处分对象及认定核对
-/
def check_6a0d08999792_14 : Rule :=
  ⟨"学校违反财政票据管理规定收费的", "由财政行政部门依法予以处罚，并由教育行政部门对直接负责的主管人员和其他直接责任人员给予降级或者撤职处分", .discipline⟩
theorem rule_6a0d08999792_14 (e : Evidence) :
    inspectCase check_6a0d08999792_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a0d08999792_14.situation = .yes ∧ e.responseScope check_6a0d08999792_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a0d08999792_14.branch e = .yes ∧
    e.record check_6a0d08999792_14.branch check_6a0d08999792_14.response = .yes :=
  documented_iff check_6a0d08999792_14 e
example : tests check_6a0d08999792_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第四十条（节选）　有关部门和单位违反本条例规定，未履行科普工作职责的，由其上级机关或者有关部门通报批评，并责令改正。
责令事项及前提核对
-/
def check_253f3f6f4997_40 : Rule :=
  ⟨"有关部门和单位违反本条例规定，未履行科普工作职责的", "由其上级机关或者有关部门通报批评，并责令改正", .rectify⟩
theorem rule_253f3f6f4997_40 (e : Evidence) :
    inspectCase check_253f3f6f4997_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_253f3f6f4997_40.situation = .yes ∧ e.responseScope check_253f3f6f4997_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_253f3f6f4997_40.branch e = .yes ∧
    e.record check_253f3f6f4997_40.branch check_253f3f6f4997_40.response = .yes :=
  documented_iff check_253f3f6f4997_40 e
example : tests check_253f3f6f4997_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第四十三条（节选）　违反本条例第三十二条规定，克扣、截留、贪污、挪用科普经费，未构成犯罪的，由县级以上人民政府有关主管部门责令限期归还；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_253f3f6f4997_43 : Rule :=
  ⟨"违反本条例第三十二条规定，克扣、截留、贪污、挪用科普经费，未构成犯罪的", "由县级以上人民政府有关主管部门责令限期归还", .rectify⟩
theorem rule_253f3f6f4997_43 (e : Evidence) :
    inspectCase check_253f3f6f4997_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_253f3f6f4997_43.situation = .yes ∧ e.responseScope check_253f3f6f4997_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_253f3f6f4997_43.branch e = .yes ∧
    e.record check_253f3f6f4997_43.branch check_253f3f6f4997_43.response = .yes :=
  documented_iff check_253f3f6f4997_43 e
example : tests check_253f3f6f4997_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第四十一条（节选）　违反本条例第二十八条规定的，责令改正；情节严重的，责令停止生产、销售，可并处货值金额百分之十五以上百分之二十以下的罚款。
责令事项及前提核对
-/
def check_e8ba5ef856ed_41 : Rule :=
  ⟨"违反本条例第二十八条规定的", "责令改正", .rectify⟩
theorem rule_e8ba5ef856ed_41 (e : Evidence) :
    inspectCase check_e8ba5ef856ed_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8ba5ef856ed_41.situation = .yes ∧ e.responseScope check_e8ba5ef856ed_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8ba5ef856ed_41.branch e = .yes ∧
    e.record check_e8ba5ef856ed_41.branch check_e8ba5ef856ed_41.response = .yes :=
  documented_iff check_e8ba5ef856ed_41 e
example : tests check_e8ba5ef856ed_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第四十三条（节选）　违反本条例第三十条、第三十二条规定的，责令停止销售，没收全部违法所得，可并处违法所得百分之十以上百分之五十以下的罚款。
责令事项及前提核对
-/
def check_e8ba5ef856ed_43 : Rule :=
  ⟨"违反本条例第三十条、第三十二条规定的", "责令停止销售，没收全部违法所得，可并处违法所得百分之十以上百分之五十以下的罚款", .rectify⟩
theorem rule_e8ba5ef856ed_43 (e : Evidence) :
    inspectCase check_e8ba5ef856ed_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8ba5ef856ed_43.situation = .yes ∧ e.responseScope check_e8ba5ef856ed_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8ba5ef856ed_43.branch e = .yes ∧
    e.record check_e8ba5ef856ed_43.branch check_e8ba5ef856ed_43.response = .yes :=
  documented_iff check_e8ba5ef856ed_43 e
example : tests check_e8ba5ef856ed_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第二十八条（节选）　财政部门、预算单位违反本条例第十条规定，造成政府性资金被骗取、滥用、浪费的，县级以上人民政府及其有关部门或者财政部门应当责令其改正，追回被骗取的政府性资金；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员，依照《财政违法行为处罚处分条例》的有关规定进行处分。
责令事项及前提核对
-/
def check_76ddd516d4d6_28 : Rule :=
  ⟨"财政部门、预算单位违反本条例第十条规定，造成政府性资金被骗取、滥用、浪费的", "县级以上人民政府及其有关部门或者财政部门应当责令其改正，追回被骗取的政府性资金", .rectify⟩
theorem rule_76ddd516d4d6_28 (e : Evidence) :
    inspectCase check_76ddd516d4d6_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76ddd516d4d6_28.situation = .yes ∧ e.responseScope check_76ddd516d4d6_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76ddd516d4d6_28.branch e = .yes ∧
    e.record check_76ddd516d4d6_28.branch check_76ddd516d4d6_28.response = .yes :=
  documented_iff check_76ddd516d4d6_28 e
example : tests check_76ddd516d4d6_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第五十二条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_b59635758246_52 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b59635758246_52 (e : Evidence) :
    inspectCase check_b59635758246_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b59635758246_52.situation = .yes ∧ e.responseScope check_b59635758246_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b59635758246_52.branch e = .yes ∧
    e.record check_b59635758246_52.branch check_b59635758246_52.response = .yes :=
  documented_iff check_b59635758246_52 e
example : tests check_b59635758246_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第八十三条（节选）　食品生产经营企业等单位违反本条例规定，故意实施违法行为、违法行为性质恶劣或者违法行为造成严重后果的，依法对单位的法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员予以处罚。
处罚条件及认定核对
-/
def check_fc44524b33ec_83 : Rule :=
  ⟨"食品生产经营企业等单位违反本条例规定，故意实施违法行为、违法行为性质恶劣或者违法行为造成严重后果的", "依法对单位的法定代表人、主要负责人、直接负责的主管人员和其他直接责任人员予以处罚", .impose⟩
theorem rule_fc44524b33ec_83 (e : Evidence) :
    inspectCase check_fc44524b33ec_83 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc44524b33ec_83.situation = .yes ∧ e.responseScope check_fc44524b33ec_83.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc44524b33ec_83.branch e = .yes ∧
    e.record check_fc44524b33ec_83.branch check_fc44524b33ec_83.response = .yes :=
  documented_iff check_fc44524b33ec_83 e
example : tests check_fc44524b33ec_83 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
