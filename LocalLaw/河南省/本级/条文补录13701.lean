import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第三十五条（节选）　生产者、销售者违反本条例第二十九条规定的，责令改正，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款；有违法所得的，并处没收违法所得；情节严重的，依照《中华人民共和国产品质量法》第五十三条的规定吊销营业执照。
责令事项及前提核对
-/
def check_b58a1ca4ad30_35 : Rule :=
  ⟨"生产者、销售者违反本条例第二十九条规定的", "责令改正，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款", .rectify⟩
theorem rule_b58a1ca4ad30_35 (e : Evidence) :
    inspectCase check_b58a1ca4ad30_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b58a1ca4ad30_35.situation = .yes ∧ e.responseScope check_b58a1ca4ad30_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b58a1ca4ad30_35.branch e = .yes ∧
    e.record check_b58a1ca4ad30_35.branch check_b58a1ca4ad30_35.response = .yes :=
  documented_iff check_b58a1ca4ad30_35 e
example : tests check_b58a1ca4ad30_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第三十条（节选）　违反本办法规定的单位和个人，由省人大常委会予以通报批评，并责令改正；情节严重的，由有管理权限的机关对负有责任的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_399f28a2a29b_30 : Rule :=
  ⟨"违反本办法规定的单位和个人", "由省人大常委会予以通报批评，并责令改正", .rectify⟩
theorem rule_399f28a2a29b_30 (e : Evidence) :
    inspectCase check_399f28a2a29b_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_399f28a2a29b_30.situation = .yes ∧ e.responseScope check_399f28a2a29b_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_399f28a2a29b_30.branch e = .yes ∧
    e.record check_399f28a2a29b_30.branch check_399f28a2a29b_30.response = .yes :=
  documented_iff check_399f28a2a29b_30 e
example : tests check_399f28a2a29b_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第四十六条（节选）　违反本条例规定，单位逾期不缴或者少缴住房公积金的，由住房公积金管理中心责令限期补缴本息。
责令事项及前提核对
-/
def check_df76a975640b_46 : Rule :=
  ⟨"违反本条例规定，单位逾期不缴或者少缴住房公积金的", "由住房公积金管理中心责令限期补缴本息", .rectify⟩
theorem rule_df76a975640b_46 (e : Evidence) :
    inspectCase check_df76a975640b_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df76a975640b_46.situation = .yes ∧ e.responseScope check_df76a975640b_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df76a975640b_46.branch e = .yes ∧
    e.record check_df76a975640b_46.branch check_df76a975640b_46.response = .yes :=
  documented_iff check_df76a975640b_46 e
example : tests check_df76a975640b_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第四十七条（节选）　住房公积金管理中心及其工作人员违反本条例规定，未按规定办理职工住房公积金手续，或者未在规定期限内向社会公布住房公积金归集和使用情况，或者向社会公布住房公积金虚假情况的，由省建设行政主管部门责令限期改正，对负有责任的主管人员和其他直接责任人员，依法给予行政处分。
责令事项及前提核对
-/
def check_df76a975640b_47 : Rule :=
  ⟨"住房公积金管理中心及其工作人员违反本条例规定，未按规定办理职工住房公积金手续，或者未在规定期限内向社会公布住房公积金归集和使用情况，或者向社会公布住房公积金虚假情况的", "由省建设行政主管部门责令限期改正，对负有责任的主管人员和其他直接责任人员，依法给予行政处分", .rectify⟩
theorem rule_df76a975640b_47 (e : Evidence) :
    inspectCase check_df76a975640b_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df76a975640b_47.situation = .yes ∧ e.responseScope check_df76a975640b_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df76a975640b_47.branch e = .yes ∧
    e.record check_df76a975640b_47.branch check_df76a975640b_47.response = .yes :=
  documented_iff check_df76a975640b_47 e
example : tests check_df76a975640b_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第四十四条（节选）　侵占、挪用、截留、私分或者以其他方式侵犯供销合作社财产，非法干预供销合作社出资企业和基层供销合作社生产经营活动，强迫供销合作社接受有偿服务，造成供销合作社经济损失的，依法追究法律责任。
追责前提及认定核对
-/
def check_c61d383ebe2d_44 : Rule :=
  ⟨"侵占、挪用、截留、私分或者以其他方式侵犯供销合作社财产，非法干预供销合作社出资企业和基层供销合作社生产经营活动，强迫供销合作社接受有偿服务，造成供销合作社经济损失的", "依法追究法律责任", .liability⟩
theorem rule_c61d383ebe2d_44 (e : Evidence) :
    inspectCase check_c61d383ebe2d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c61d383ebe2d_44.situation = .yes ∧ e.responseScope check_c61d383ebe2d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c61d383ebe2d_44.branch e = .yes ∧
    e.record check_c61d383ebe2d_44.branch check_c61d383ebe2d_44.response = .yes :=
  documented_iff check_c61d383ebe2d_44 e
example : tests check_c61d383ebe2d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第三十六条（节选）　违反本条例规定，污染饮用水水源，造成严重后果的，依法追究刑事责任。
追责前提及认定核对
-/
def check_396681e8ad0c_36 : Rule :=
  ⟨"违反本条例规定，污染饮用水水源，造成严重后果的", "依法追究刑事责任", .liability⟩
theorem rule_396681e8ad0c_36 (e : Evidence) :
    inspectCase check_396681e8ad0c_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_396681e8ad0c_36.situation = .yes ∧ e.responseScope check_396681e8ad0c_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_396681e8ad0c_36.branch e = .yes ∧
    e.record check_396681e8ad0c_36.branch check_396681e8ad0c_36.response = .yes :=
  documented_iff check_396681e8ad0c_36 e
example : tests check_396681e8ad0c_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二十五条（节选）　有义务协助代表进行视察活动而拒绝履行义务的，有关单位应当给予批评教育，直至给予处分。
处分对象及认定核对
-/
def check_79487aff9e8d_25 : Rule :=
  ⟨"有义务协助代表进行视察活动而拒绝履行义务的", "有关单位应当给予批评教育，直至给予处分", .discipline⟩
theorem rule_79487aff9e8d_25 (e : Evidence) :
    inspectCase check_79487aff9e8d_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79487aff9e8d_25.situation = .yes ∧ e.responseScope check_79487aff9e8d_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79487aff9e8d_25.branch e = .yes ∧
    e.record check_79487aff9e8d_25.branch check_79487aff9e8d_25.response = .yes :=
  documented_iff check_79487aff9e8d_25 e
example : tests check_79487aff9e8d_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第二十九条（节选）　违反土地管理法律、法规的行为，情节严重，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_da4667a964d0_29 : Rule :=
  ⟨"违反土地管理法律、法规的行为，情节严重，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_da4667a964d0_29 (e : Evidence) :
    inspectCase check_da4667a964d0_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da4667a964d0_29.situation = .yes ∧ e.responseScope check_da4667a964d0_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da4667a964d0_29.branch e = .yes ∧
    e.record check_da4667a964d0_29.branch check_da4667a964d0_29.response = .yes :=
  documented_iff check_da4667a964d0_29 e
example : tests check_da4667a964d0_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第三十三条（节选）　土地管理部门对查封的建筑材料和设备丢失、损坏的，应依法给予赔偿，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
赔偿和致损归属核对
-/
def check_da4667a964d0_33 : Rule :=
  ⟨"土地管理部门对查封的建筑材料和设备丢失、损坏的", "应依法给予赔偿，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .compensate⟩
theorem rule_da4667a964d0_33 (e : Evidence) :
    inspectCase check_da4667a964d0_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da4667a964d0_33.situation = .yes ∧ e.responseScope check_da4667a964d0_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da4667a964d0_33.branch e = .yes ∧
    e.record check_da4667a964d0_33.branch check_da4667a964d0_33.response = .yes :=
  documented_iff check_da4667a964d0_33 e
example : tests check_da4667a964d0_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第四十一条（节选）　违反本条例规定，向房地产开发企业收取法律、法规规定之外费用的，由价格、财政等行政主管部门责令退回所收费用，由主管部门或监察部门对主管负责人员或者直接责任人员给予行政处分。
责令事项及前提核对
-/
def check_05959a896a9e_41 : Rule :=
  ⟨"违反本条例规定，向房地产开发企业收取法律、法规规定之外费用的", "由价格、财政等行政主管部门责令退回所收费用，由主管部门或监察部门对主管负责人员或者直接责任人员给予行政处分", .rectify⟩
theorem rule_05959a896a9e_41 (e : Evidence) :
    inspectCase check_05959a896a9e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_05959a896a9e_41.situation = .yes ∧ e.responseScope check_05959a896a9e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_05959a896a9e_41.branch e = .yes ∧
    e.record check_05959a896a9e_41.branch check_05959a896a9e_41.response = .yes :=
  documented_iff check_05959a896a9e_41 e
example : tests check_05959a896a9e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第三十一条（节选）　从事基本农田保护管理的有关部门和人员不认真履行职责，对工作造成损失的，由同级人民政府或行政主管部门对其批评教育，责令改正，并可按有关规定给予直接负责的主管人员和直接责任人员行政处分；对滥用职权、徇私舞弊、敲诈勒索、收受贿赂，构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_f35c2731f1ab_31 : Rule :=
  ⟨"从事基本农田保护管理的有关部门和人员不认真履行职责，对工作造成损失的", "由同级人民政府或行政主管部门对其批评教育，责令改正，并可按有关规定给予直接负责的主管人员和直接责任人员行政处分", .rectify⟩
theorem rule_f35c2731f1ab_31 (e : Evidence) :
    inspectCase check_f35c2731f1ab_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f35c2731f1ab_31.situation = .yes ∧ e.responseScope check_f35c2731f1ab_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f35c2731f1ab_31.branch e = .yes ∧
    e.record check_f35c2731f1ab_31.branch check_f35c2731f1ab_31.response = .yes :=
  documented_iff check_f35c2731f1ab_31 e
example : tests check_f35c2731f1ab_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第二十一条（节选）　造成生态环境损害的，按照有关规定实施生态环境损害责任追究。
处理依据转引核对
-/
def check_770015c23e98_21 : Rule :=
  ⟨"造成生态环境损害的", "按照有关规定实施生态环境损害责任追究", .refer⟩
theorem rule_770015c23e98_21 (e : Evidence) :
    inspectCase check_770015c23e98_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_770015c23e98_21.situation = .yes ∧ e.responseScope check_770015c23e98_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_770015c23e98_21.branch e = .yes ∧
    e.record check_770015c23e98_21.branch check_770015c23e98_21.response = .yes :=
  documented_iff check_770015c23e98_21 e
example : tests check_770015c23e98_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第四十六条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至给予处分。
处分对象及认定核对
-/
def check_f1c7849e8b92_46 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至给予处分", .discipline⟩
theorem rule_f1c7849e8b92_46 (e : Evidence) :
    inspectCase check_f1c7849e8b92_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1c7849e8b92_46.situation = .yes ∧ e.responseScope check_f1c7849e8b92_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1c7849e8b92_46.branch e = .yes ∧
    e.record check_f1c7849e8b92_46.branch check_f1c7849e8b92_46.response = .yes :=
  documented_iff check_f1c7849e8b92_46 e
example : tests check_f1c7849e8b92_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第三十条（节选）　有第一款（二）、（五）项行为之一，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_961dcc051eac_30 : Rule :=
  ⟨"有第一款（二）、（五）项行为之一，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_961dcc051eac_30 (e : Evidence) :
    inspectCase check_961dcc051eac_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_961dcc051eac_30.situation = .yes ∧ e.responseScope check_961dcc051eac_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_961dcc051eac_30.branch e = .yes ∧
    e.record check_961dcc051eac_30.branch check_961dcc051eac_30.response = .yes :=
  documented_iff check_961dcc051eac_30 e
example : tests check_961dcc051eac_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第三十一条（节选）　在农业技术服务和经营服务中，以次充好，掺杂使假，欺骗用户，造成经济损失的，应当承担民事赔偿责任，并按有关法律、法规的规定予以处罚。
赔偿和致损归属核对
-/
def check_961dcc051eac_31 : Rule :=
  ⟨"在农业技术服务和经营服务中，以次充好，掺杂使假，欺骗用户，造成经济损失的", "应当承担民事赔偿责任，并按有关法律、法规的规定予以处罚", .compensate⟩
theorem rule_961dcc051eac_31 (e : Evidence) :
    inspectCase check_961dcc051eac_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_961dcc051eac_31.situation = .yes ∧ e.responseScope check_961dcc051eac_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_961dcc051eac_31.branch e = .yes ∧
    e.record check_961dcc051eac_31.branch check_961dcc051eac_31.response = .yes :=
  documented_iff check_961dcc051eac_31 e
example : tests check_961dcc051eac_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第五十一条（节选）　对违反本办法的行为，招标投标法有明确处罚规定的，按照其规定进行处罚。
处理依据转引核对
-/
def check_25a91bd07b24_51 : Rule :=
  ⟨"对违反本办法的行为，招标投标法有明确处罚规定的", "按照其规定进行处罚", .refer⟩
theorem rule_25a91bd07b24_51 (e : Evidence) :
    inspectCase check_25a91bd07b24_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25a91bd07b24_51.situation = .yes ∧ e.responseScope check_25a91bd07b24_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25a91bd07b24_51.branch e = .yes ∧
    e.record check_25a91bd07b24_51.branch check_25a91bd07b24_51.response = .yes :=
  documented_iff check_25a91bd07b24_51 e
example : tests check_25a91bd07b24_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第三十条（节选）　违反国家财政制度、财务制度，挪用、克扣国家财政用于教育的经费或者教育事业费附加，造成严重妨碍教育教学工作，拖欠教师工资，损害教师合法权益的，由上级机关责令限期归还被挪用、克扣的经费，并对直接负责的主管人员和直接责任人员给予行政处分；情节严重，构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_4b1068a9293d_30 : Rule :=
  ⟨"违反国家财政制度、财务制度，挪用、克扣国家财政用于教育的经费或者教育事业费附加，造成严重妨碍教育教学工作，拖欠教师工资，损害教师合法权益的", "由上级机关责令限期归还被挪用、克扣的经费，并对直接负责的主管人员和直接责任人员给予行政处分", .rectify⟩
theorem rule_4b1068a9293d_30 (e : Evidence) :
    inspectCase check_4b1068a9293d_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b1068a9293d_30.situation = .yes ∧ e.responseScope check_4b1068a9293d_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b1068a9293d_30.branch e = .yes ∧
    e.record check_4b1068a9293d_30.branch check_4b1068a9293d_30.response = .yes :=
  documented_iff check_4b1068a9293d_30 e
example : tests check_4b1068a9293d_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第三十二条（节选）　伪造、变造教师资格证书构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_4b1068a9293d_32 : Rule :=
  ⟨"伪造、变造教师资格证书构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_4b1068a9293d_32 (e : Evidence) :
    inspectCase check_4b1068a9293d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b1068a9293d_32.situation = .yes ∧ e.responseScope check_4b1068a9293d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b1068a9293d_32.branch e = .yes ∧
    e.record check_4b1068a9293d_32.branch check_4b1068a9293d_32.response = .yes :=
  documented_iff check_4b1068a9293d_32 e
example : tests check_4b1068a9293d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第四十二条（节选）　对违反本办法的行为，《森林法》、《实施条例》和有关法律、法规已有明确处罚规定的，按其规定执行。
处理依据转引核对
-/
def check_e22dfacb51db_42 : Rule :=
  ⟨"对违反本办法的行为，《森林法》、《实施条例》和有关法律、法规已有明确处罚规定的", "按其规定执行", .refer⟩
theorem rule_e22dfacb51db_42 (e : Evidence) :
    inspectCase check_e22dfacb51db_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e22dfacb51db_42.situation = .yes ∧ e.responseScope check_e22dfacb51db_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e22dfacb51db_42.branch e = .yes ∧
    e.record check_e22dfacb51db_42.branch check_e22dfacb51db_42.response = .yes :=
  documented_iff check_e22dfacb51db_42 e
example : tests check_e22dfacb51db_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第四十四条（节选）　未办理采伐许可证砍伐有争议林木的，按滥伐林木处理。
处理依据转引核对
-/
def check_e22dfacb51db_44 : Rule :=
  ⟨"未办理采伐许可证砍伐有争议林木的", "按滥伐林木处理", .refer⟩
theorem rule_e22dfacb51db_44 (e : Evidence) :
    inspectCase check_e22dfacb51db_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e22dfacb51db_44.situation = .yes ∧ e.responseScope check_e22dfacb51db_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e22dfacb51db_44.branch e = .yes ∧
    e.record check_e22dfacb51db_44.branch check_e22dfacb51db_44.response = .yes :=
  documented_iff check_e22dfacb51db_44 e
example : tests check_e22dfacb51db_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第五十一条（节选）　违反本办法的行为，同时又违反其他法律、法规的，有关部门还应按照有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_6ecc53321c72_51 : Rule :=
  ⟨"违反本办法的行为，同时又违反其他法律、法规的", "有关部门还应按照有关法律、法规的规定处罚", .impose⟩
theorem rule_6ecc53321c72_51 (e : Evidence) :
    inspectCase check_6ecc53321c72_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ecc53321c72_51.situation = .yes ∧ e.responseScope check_6ecc53321c72_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ecc53321c72_51.branch e = .yes ∧
    e.record check_6ecc53321c72_51.branch check_6ecc53321c72_51.response = .yes :=
  documented_iff check_6ecc53321c72_51 e
example : tests check_6ecc53321c72_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第三十九条（节选）　违反本办法的行为，《防洪法》和有关法律、法规的处罚规定的，按《防洪法》和有关法律、法规的规定执行。
处理依据转引核对
-/
def check_2c856d295ec0_39 : Rule :=
  ⟨"违反本办法的行为，《防洪法》和有关法律、法规的处罚规定的", "按《防洪法》和有关法律、法规的规定执行", .refer⟩
theorem rule_2c856d295ec0_39 (e : Evidence) :
    inspectCase check_2c856d295ec0_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2c856d295ec0_39.situation = .yes ∧ e.responseScope check_2c856d295ec0_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2c856d295ec0_39.branch e = .yes ∧
    e.record check_2c856d295ec0_39.branch check_2c856d295ec0_39.response = .yes :=
  documented_iff check_2c856d295ec0_39 e
example : tests check_2c856d295ec0_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第五十二条（节选）　违反本办法规定的矿产资源勘查、开采行为，《矿产资源法》及有关法律、法规已经作出处罚规定的，依照其规定予以处罚。
处理依据转引核对
-/
def check_82a48a07c49f_52 : Rule :=
  ⟨"违反本办法规定的矿产资源勘查、开采行为，《矿产资源法》及有关法律、法规已经作出处罚规定的", "依照其规定予以处罚", .refer⟩
theorem rule_82a48a07c49f_52 (e : Evidence) :
    inspectCase check_82a48a07c49f_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_82a48a07c49f_52.situation = .yes ∧ e.responseScope check_82a48a07c49f_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_82a48a07c49f_52.branch e = .yes ∧
    e.record check_82a48a07c49f_52.branch check_82a48a07c49f_52.response = .yes :=
  documented_iff check_82a48a07c49f_52 e
example : tests check_82a48a07c49f_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第五十五条（节选）　单位或者个人违反本条例规定挪用工伤保险基金，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_8c347c7af640_55 : Rule :=
  ⟨"单位或者个人违反本条例规定挪用工伤保险基金，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8c347c7af640_55 (e : Evidence) :
    inspectCase check_8c347c7af640_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c347c7af640_55.situation = .yes ∧ e.responseScope check_8c347c7af640_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c347c7af640_55.branch e = .yes ∧
    e.record check_8c347c7af640_55.branch check_8c347c7af640_55.response = .yes :=
  documented_iff check_8c347c7af640_55 e
example : tests check_8c347c7af640_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第十九条（节选）　违反本条例规定，在潞简王墓保护区域内进行违法建设的，由相关行政管理部门依据有关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_380f58847a3a_19 : Rule :=
  ⟨"违反本条例规定，在潞简王墓保护区域内进行违法建设的", "由相关行政管理部门依据有关法律、法规予以处罚", .impose⟩
theorem rule_380f58847a3a_19 (e : Evidence) :
    inspectCase check_380f58847a3a_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_380f58847a3a_19.situation = .yes ∧ e.responseScope check_380f58847a3a_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_380f58847a3a_19.branch e = .yes ∧
    e.record check_380f58847a3a_19.branch check_380f58847a3a_19.response = .yes :=
  documented_iff check_380f58847a3a_19 e
example : tests check_380f58847a3a_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第二十三条（节选）　违反本条例第六条第一款规定的，由工业和信息化、市场监督管理等部门依法处罚。
处罚条件及认定核对
-/
def check_980af972a570_23 : Rule :=
  ⟨"违反本条例第六条第一款规定的", "由工业和信息化、市场监督管理等部门依法处罚", .impose⟩
theorem rule_980af972a570_23 (e : Evidence) :
    inspectCase check_980af972a570_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_980af972a570_23.situation = .yes ∧ e.responseScope check_980af972a570_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_980af972a570_23.branch e = .yes ∧
    e.record check_980af972a570_23.branch check_980af972a570_23.response = .yes :=
  documented_iff check_980af972a570_23 e
example : tests check_980af972a570_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第四十二条（节选）　烟草专卖行政主管部门和烟草公司及其工作人员利用职权，违反烟草专卖法律法规的，依法处罚；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_c80d7d012819_42 : Rule :=
  ⟨"烟草专卖行政主管部门和烟草公司及其工作人员利用职权，违反烟草专卖法律法规的", "依法处罚", .impose⟩
theorem rule_c80d7d012819_42 (e : Evidence) :
    inspectCase check_c80d7d012819_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c80d7d012819_42.situation = .yes ∧ e.responseScope check_c80d7d012819_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c80d7d012819_42.branch e = .yes ∧
    e.record check_c80d7d012819_42.branch check_c80d7d012819_42.response = .yes :=
  documented_iff check_c80d7d012819_42 e
example : tests check_c80d7d012819_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第三十二条（节选）　盐业行政主管部门的执法人员滥用职权、徇私舞弊或玩忽职守的，按照有关规定给予行政处分；给行政相对人造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_8dffd0848354_32 : Rule :=
  ⟨"盐业行政主管部门的执法人员滥用职权、徇私舞弊或玩忽职守的", "按照有关规定给予行政处分", .refer⟩
theorem rule_8dffd0848354_32 (e : Evidence) :
    inspectCase check_8dffd0848354_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8dffd0848354_32.situation = .yes ∧ e.responseScope check_8dffd0848354_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8dffd0848354_32.branch e = .yes ∧
    e.record check_8dffd0848354_32.branch check_8dffd0848354_32.response = .yes :=
  documented_iff check_8dffd0848354_32 e
example : tests check_8dffd0848354_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第二十二条（节选）　造成错案的，对办案单位和有关责任人员应当依照有关规定追究责任。
追责前提及认定核对
-/
def check_0c0869e07a9b_22 : Rule :=
  ⟨"造成错案的", "对办案单位和有关责任人员应当依照有关规定追究责任", .liability⟩
theorem rule_0c0869e07a9b_22 (e : Evidence) :
    inspectCase check_0c0869e07a9b_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c0869e07a9b_22.situation = .yes ∧ e.responseScope check_0c0869e07a9b_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c0869e07a9b_22.branch e = .yes ∧
    e.record check_0c0869e07a9b_22.branch check_0c0869e07a9b_22.response = .yes :=
  documented_iff check_0c0869e07a9b_22 e
example : tests check_0c0869e07a9b_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第二十九条（节选）　违反本条例的，由科学技术行政部门或有关部门依照国家科普法律的规定追究法律责任。
追责前提及认定核对
-/
def check_0f80bf35f19a_29 : Rule :=
  ⟨"违反本条例的", "由科学技术行政部门或有关部门依照国家科普法律的规定追究法律责任", .liability⟩
theorem rule_0f80bf35f19a_29 (e : Evidence) :
    inspectCase check_0f80bf35f19a_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f80bf35f19a_29.situation = .yes ∧ e.responseScope check_0f80bf35f19a_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f80bf35f19a_29.branch e = .yes ∧
    e.record check_0f80bf35f19a_29.branch check_0f80bf35f19a_29.response = .yes :=
  documented_iff check_0f80bf35f19a_29 e
example : tests check_0f80bf35f19a_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第四十九条（节选）　违反道路交通安全法律、行政法规和本条例的行为，依照《中华人民共和国道路交通安全法》等法律、行政法规和本条例的规定处理，其中予以罚款处罚的，执行本条例规定的具体标准。
处理依据转引核对
-/
def check_3964195a0ce9_49 : Rule :=
  ⟨"违反道路交通安全法律、行政法规和本条例的行为，依照《中华人民共和国道路交通安全法》等法律、行政法规和本条例的规定处理，其中予以罚款处罚的", "执行本条例规定的具体标准", .refer⟩
theorem rule_3964195a0ce9_49 (e : Evidence) :
    inspectCase check_3964195a0ce9_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3964195a0ce9_49.situation = .yes ∧ e.responseScope check_3964195a0ce9_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3964195a0ce9_49.branch e = .yes ∧
    e.record check_3964195a0ce9_49.branch check_3964195a0ce9_49.response = .yes :=
  documented_iff check_3964195a0ce9_49 e
example : tests check_3964195a0ce9_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第二十四条（节选）　未经批准擅自出售、收购省重点保护野生植物的，由野生植物主管部门、市场监督管理部门按照职责分工没收野生植物和违法所得，可以并处违法所得八倍以下的罚款。
处罚条件及认定核对
-/
def check_172c9066cf00_24 : Rule :=
  ⟨"未经批准擅自出售、收购省重点保护野生植物的", "由野生植物主管部门、市场监督管理部门按照职责分工没收野生植物和违法所得，可以并处违法所得八倍以下的罚款", .impose⟩
theorem rule_172c9066cf00_24 (e : Evidence) :
    inspectCase check_172c9066cf00_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_172c9066cf00_24.situation = .yes ∧ e.responseScope check_172c9066cf00_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_172c9066cf00_24.branch e = .yes ∧
    e.record check_172c9066cf00_24.branch check_172c9066cf00_24.response = .yes :=
  documented_iff check_172c9066cf00_24 e
example : tests check_172c9066cf00_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第五十条（节选）　违反本条例规定，未依法将所有政府收入和支出列入预算、虚列收入和支出或者有其他预算弄虚作假行为的，责令改正，对负有直接责任的主管人员和其他直接责任人员依法给予降级、撤职、开除处分。
责令事项及前提核对
-/
def check_cf2a0aa1c7dd_50 : Rule :=
  ⟨"违反本条例规定，未依法将所有政府收入和支出列入预算、虚列收入和支出或者有其他预算弄虚作假行为的", "责令改正，对负有直接责任的主管人员和其他直接责任人员依法给予降级、撤职、开除处分", .rectify⟩
theorem rule_cf2a0aa1c7dd_50 (e : Evidence) :
    inspectCase check_cf2a0aa1c7dd_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf2a0aa1c7dd_50.situation = .yes ∧ e.responseScope check_cf2a0aa1c7dd_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf2a0aa1c7dd_50.branch e = .yes ∧
    e.record check_cf2a0aa1c7dd_50.branch check_cf2a0aa1c7dd_50.response = .yes :=
  documented_iff check_cf2a0aa1c7dd_50 e
example : tests check_cf2a0aa1c7dd_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第五十一条（节选）　县级以上人民政府违反规定举借债务的，责令改正，对负有直接责任的主管人员和其他直接责任人员，依法给予撤职、开除处分。
责令事项及前提核对
-/
def check_cf2a0aa1c7dd_51 : Rule :=
  ⟨"县级以上人民政府违反规定举借债务的", "责令改正，对负有直接责任的主管人员和其他直接责任人员，依法给予撤职、开除处分", .rectify⟩
theorem rule_cf2a0aa1c7dd_51 (e : Evidence) :
    inspectCase check_cf2a0aa1c7dd_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf2a0aa1c7dd_51.situation = .yes ∧ e.responseScope check_cf2a0aa1c7dd_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf2a0aa1c7dd_51.branch e = .yes ∧
    e.record check_cf2a0aa1c7dd_51.branch check_cf2a0aa1c7dd_51.response = .yes :=
  documented_iff check_cf2a0aa1c7dd_51 e
example : tests check_cf2a0aa1c7dd_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第三十五条（节选）　对违反本条例规定的行为，有关法律、法规已作出处罚、处理规定的，依照其规定执行。
处理依据转引核对
-/
def check_5a858afb2679_35 : Rule :=
  ⟨"对违反本条例规定的行为，有关法律、法规已作出处罚、处理规定的", "依照其规定执行", .refer⟩
theorem rule_5a858afb2679_35 (e : Evidence) :
    inspectCase check_5a858afb2679_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a858afb2679_35.situation = .yes ∧ e.responseScope check_5a858afb2679_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a858afb2679_35.branch e = .yes ∧
    e.record check_5a858afb2679_35.branch check_5a858afb2679_35.response = .yes :=
  documented_iff check_5a858afb2679_35 e
example : tests check_5a858afb2679_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第四十条（节选）　违反本条例规定，向高标准粮田内排放可能造成污染的废水、废气和废渣的，由县级以上人民政府环境保护主管部门依法进行处罚。
处罚条件及认定核对
-/
def check_5a858afb2679_40 : Rule :=
  ⟨"违反本条例规定，向高标准粮田内排放可能造成污染的废水、废气和废渣的", "由县级以上人民政府环境保护主管部门依法进行处罚", .impose⟩
theorem rule_5a858afb2679_40 (e : Evidence) :
    inspectCase check_5a858afb2679_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a858afb2679_40.situation = .yes ∧ e.responseScope check_5a858afb2679_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a858afb2679_40.branch e = .yes ∧
    e.record check_5a858afb2679_40.branch check_5a858afb2679_40.response = .yes :=
  documented_iff check_5a858afb2679_40 e
example : tests check_5a858afb2679_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
