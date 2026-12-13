import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第二十一条（节选）　继续教育行政管理工作人员玩忽职守、徇私舞弊的，依法给予行政处分。
处分对象及认定核对
-/
def check_580fd4d878e2_21 : Rule :=
  ⟨"继续教育行政管理工作人员玩忽职守、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_580fd4d878e2_21 (e : Evidence) :
    inspectCase check_580fd4d878e2_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_580fd4d878e2_21.situation = .yes ∧ e.responseScope check_580fd4d878e2_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_580fd4d878e2_21.branch e = .yes ∧
    e.record check_580fd4d878e2_21.branch check_580fd4d878e2_21.response = .yes :=
  documented_iff check_580fd4d878e2_21 e
example : tests check_580fd4d878e2_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十七条（节选）　销售者不履行修理、更换、退货或者赔偿损失义务的，责令改正；拒不改正的，处以该产品销售价格一倍以上五倍以下罚款。
责令事项及前提核对
-/
def check_1b117e7da3da_37 : Rule :=
  ⟨"销售者不履行修理、更换、退货或者赔偿损失义务的", "责令改正", .rectify⟩
theorem rule_1b117e7da3da_37 (e : Evidence) :
    inspectCase check_1b117e7da3da_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b117e7da3da_37.situation = .yes ∧ e.responseScope check_1b117e7da3da_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b117e7da3da_37.branch e = .yes ∧
    e.record check_1b117e7da3da_37.branch check_1b117e7da3da_37.response = .yes :=
  documented_iff check_1b117e7da3da_37 e
example : tests check_1b117e7da3da_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十八条（节选）　造成损失的，依法承担相应的赔偿责任。
赔偿和致损归属核对
-/
def check_1b117e7da3da_38 : Rule :=
  ⟨"造成损失的", "依法承担相应的赔偿责任", .compensate⟩
theorem rule_1b117e7da3da_38 (e : Evidence) :
    inspectCase check_1b117e7da3da_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b117e7da3da_38.situation = .yes ∧ e.responseScope check_1b117e7da3da_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b117e7da3da_38.branch e = .yes ∧
    e.record check_1b117e7da3da_38.branch check_1b117e7da3da_38.response = .yes :=
  documented_iff check_1b117e7da3da_38 e
example : tests check_1b117e7da3da_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十九条（节选）　行政执法部门对产品质量违法行为进行查处时，生产者、销售者不如实提供产品数量、价格情况，致使货值金额难以确认的，处以五千元以上五万元以下罚款。
处罚条件及认定核对
-/
def check_1b117e7da3da_39 : Rule :=
  ⟨"行政执法部门对产品质量违法行为进行查处时，生产者、销售者不如实提供产品数量、价格情况，致使货值金额难以确认的", "处以五千元以上五万元以下罚款", .impose⟩
theorem rule_1b117e7da3da_39 (e : Evidence) :
    inspectCase check_1b117e7da3da_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b117e7da3da_39.situation = .yes ∧ e.responseScope check_1b117e7da3da_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b117e7da3da_39.branch e = .yes ∧
    e.record check_1b117e7da3da_39.branch check_1b117e7da3da_39.response = .yes :=
  documented_iff check_1b117e7da3da_39 e
example : tests check_1b117e7da3da_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第四十一条（节选）　违法对企业产品质量进行评比、排序或者举办带有推荐性的信息发布活动的或者以监制、监销等方式参与产品经营活动的，由其上级主管部门或者监察机关责令改正，消除影响，有违法收入的予以没收；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_1b117e7da3da_41 : Rule :=
  ⟨"违法对企业产品质量进行评比、排序或者举办带有推荐性的信息发布活动的或者以监制、监销等方式参与产品经营活动的", "由其上级主管部门或者监察机关责令改正，消除影响，有违法收入的予以没收", .rectify⟩
theorem rule_1b117e7da3da_41 (e : Evidence) :
    inspectCase check_1b117e7da3da_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b117e7da3da_41.situation = .yes ∧ e.responseScope check_1b117e7da3da_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b117e7da3da_41.branch e = .yes ∧
    e.record check_1b117e7da3da_41.branch check_1b117e7da3da_41.response = .yes :=
  documented_iff check_1b117e7da3da_41 e
example : tests check_1b117e7da3da_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第四十二条（节选）　产品质量监督管理部门或者其他部门采取不当强制措施或者违反规定超期对封存、扣押产品作出鉴定结论，给生产者、销售者造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_1b117e7da3da_42 : Rule :=
  ⟨"产品质量监督管理部门或者其他部门采取不当强制措施或者违反规定超期对封存、扣押产品作出鉴定结论，给生产者、销售者造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_1b117e7da3da_42 (e : Evidence) :
    inspectCase check_1b117e7da3da_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b117e7da3da_42.situation = .yes ∧ e.responseScope check_1b117e7da3da_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b117e7da3da_42.branch e = .yes ∧
    e.record check_1b117e7da3da_42.branch check_1b117e7da3da_42.response = .yes :=
  documented_iff check_1b117e7da3da_42 e
example : tests check_1b117e7da3da_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第四十三条（节选）　法律、行政法规对产品质量违法行为有处罚规定的，按照法律、行政法规的有关规定执行。
处理依据转引核对
-/
def check_1b117e7da3da_43 : Rule :=
  ⟨"法律、行政法规对产品质量违法行为有处罚规定的", "按照法律、行政法规的有关规定执行", .refer⟩
theorem rule_1b117e7da3da_43 (e : Evidence) :
    inspectCase check_1b117e7da3da_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b117e7da3da_43.situation = .yes ∧ e.responseScope check_1b117e7da3da_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b117e7da3da_43.branch e = .yes ∧
    e.record check_1b117e7da3da_43.branch check_1b117e7da3da_43.response = .yes :=
  documented_iff check_1b117e7da3da_43 e
example : tests check_1b117e7da3da_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第十六条（节选）　造成损失的，应当赔偿消费者的损失。
赔偿和致损归属核对
-/
def check_3bcca7453f14_16 : Rule :=
  ⟨"造成损失的", "应当赔偿消费者的损失", .compensate⟩
theorem rule_3bcca7453f14_16 (e : Evidence) :
    inspectCase check_3bcca7453f14_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bcca7453f14_16.situation = .yes ∧ e.responseScope check_3bcca7453f14_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bcca7453f14_16.branch e = .yes ∧
    e.record check_3bcca7453f14_16.branch check_3bcca7453f14_16.response = .yes :=
  documented_iff check_3bcca7453f14_16 e
example : tests check_3bcca7453f14_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十二条（节选）　经营者对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求，故意拖延或者无理拒绝的，依照《中华人民共和国消费者权益保护法》的相关规定处理。
处理依据转引核对
-/
def check_3bcca7453f14_32 : Rule :=
  ⟨"经营者对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求，故意拖延或者无理拒绝的", "依照《中华人民共和国消费者权益保护法》的相关规定处理", .refer⟩
theorem rule_3bcca7453f14_32 (e : Evidence) :
    inspectCase check_3bcca7453f14_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bcca7453f14_32.situation = .yes ∧ e.responseScope check_3bcca7453f14_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bcca7453f14_32.branch e = .yes ∧
    e.record check_3bcca7453f14_32.branch check_3bcca7453f14_32.response = .yes :=
  documented_iff check_3bcca7453f14_32 e
example : tests check_3bcca7453f14_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十四条（节选）　消费者在购买、使用商品或者接受服务时，其合法权益受到损害的，可以向销售者、服务者要求赔偿。
赔偿和致损归属核对
-/
def check_3bcca7453f14_34 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时，其合法权益受到损害的", "可以向销售者、服务者要求赔偿", .compensate⟩
theorem rule_3bcca7453f14_34 (e : Evidence) :
    inspectCase check_3bcca7453f14_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bcca7453f14_34.situation = .yes ∧ e.responseScope check_3bcca7453f14_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bcca7453f14_34.branch e = .yes ∧
    e.record check_3bcca7453f14_34.branch check_3bcca7453f14_34.response = .yes :=
  documented_iff check_3bcca7453f14_34 e
example : tests check_3bcca7453f14_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十六条（节选）　当事人逾期不申请复议、也不起诉、又不履行处罚决定的，由作出处罚决定的机关依照《中华人民共和国行政处罚法》的规定执行。
处罚条件及认定核对
-/
def check_3bcca7453f14_36 : Rule :=
  ⟨"当事人逾期不申请复议、也不起诉、又不履行处罚决定的", "由作出处罚决定的机关依照《中华人民共和国行政处罚法》的规定执行", .impose⟩
theorem rule_3bcca7453f14_36 (e : Evidence) :
    inspectCase check_3bcca7453f14_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bcca7453f14_36.situation = .yes ∧ e.responseScope check_3bcca7453f14_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bcca7453f14_36.branch e = .yes ∧
    e.record check_3bcca7453f14_36.branch check_3bcca7453f14_36.response = .yes :=
  documented_iff check_3bcca7453f14_36 e
example : tests check_3bcca7453f14_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十八条（节选）　有关行政部门及其工作人员，在保护消费者合法权益工作中不依法履行职责，玩忽职守、徇私舞弊、滥用职权的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_3bcca7453f14_38 : Rule :=
  ⟨"有关行政部门及其工作人员，在保护消费者合法权益工作中不依法履行职责，玩忽职守、徇私舞弊、滥用职权的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3bcca7453f14_38 (e : Evidence) :
    inspectCase check_3bcca7453f14_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bcca7453f14_38.situation = .yes ∧ e.responseScope check_3bcca7453f14_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bcca7453f14_38.branch e = .yes ∧
    e.record check_3bcca7453f14_38.branch check_3bcca7453f14_38.response = .yes :=
  documented_iff check_3bcca7453f14_38 e
example : tests check_3bcca7453f14_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第十二条（节选）　对打击报复案件，经查证属实，情节较轻的，由主管部门给予纪律处分；致人伤残、死亡或造成其他严重后果，构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_f69ec1744fd5_12 : Rule :=
  ⟨"对打击报复案件，经查证属实，情节较轻的", "由主管部门给予纪律处分", .discipline⟩
theorem rule_f69ec1744fd5_12 (e : Evidence) :
    inspectCase check_f69ec1744fd5_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f69ec1744fd5_12.situation = .yes ∧ e.responseScope check_f69ec1744fd5_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f69ec1744fd5_12.branch e = .yes ∧
    e.record check_f69ec1744fd5_12.branch check_f69ec1744fd5_12.response = .yes :=
  documented_iff check_f69ec1744fd5_12 e
example : tests check_f69ec1744fd5_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_7e82613b92be_33 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_7e82613b92be_33 (e : Evidence) :
    inspectCase check_7e82613b92be_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7e82613b92be_33.situation = .yes ∧ e.responseScope check_7e82613b92be_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7e82613b92be_33.branch e = .yes ∧
    e.record check_7e82613b92be_33.branch check_7e82613b92be_33.response = .yes :=
  documented_iff check_7e82613b92be_33 e
example : tests check_7e82613b92be_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十五条（节选）　农业机械维修经营者使用不符合农业机械安全技术标准的配件维修农业机械，或者拼装、改装农业机械整机，或者承揽维修已经达到报废条件的农业机械的，由县级以上人民政府农业机械行政主管部门责令改正，没收违法所得，并处违法经营额一倍以上二倍以下罚款；拒不改正的，处违法经营额二倍以上五倍以下罚款。
责令事项及前提核对
-/
def check_7e82613b92be_35 : Rule :=
  ⟨"农业机械维修经营者使用不符合农业机械安全技术标准的配件维修农业机械，或者拼装、改装农业机械整机，或者承揽维修已经达到报废条件的农业机械的", "由县级以上人民政府农业机械行政主管部门责令改正，没收违法所得，并处违法经营额一倍以上二倍以下罚款", .rectify⟩
theorem rule_7e82613b92be_35 (e : Evidence) :
    inspectCase check_7e82613b92be_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7e82613b92be_35.situation = .yes ∧ e.responseScope check_7e82613b92be_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7e82613b92be_35.branch e = .yes ∧
    e.record check_7e82613b92be_35.branch check_7e82613b92be_35.response = .yes :=
  documented_iff check_7e82613b92be_35 e
example : tests check_7e82613b92be_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十六条（节选）　违反本条例规定，截留、侵占、挪用有关补贴资金的，由上级主管机关责令限期归还被截留、侵占、挪用的资金，没收非法所得，并由相关有权机关对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_7e82613b92be_36 : Rule :=
  ⟨"违反本条例规定，截留、侵占、挪用有关补贴资金的", "由上级主管机关责令限期归还被截留、侵占、挪用的资金，没收非法所得，并由相关有权机关对直接负责的主管人员和其他直接责任人员给予处分", .rectify⟩
theorem rule_7e82613b92be_36 (e : Evidence) :
    inspectCase check_7e82613b92be_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7e82613b92be_36.situation = .yes ∧ e.responseScope check_7e82613b92be_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7e82613b92be_36.branch e = .yes ∧
    e.record check_7e82613b92be_36.branch check_7e82613b92be_36.response = .yes :=
  documented_iff check_7e82613b92be_36 e
example : tests check_7e82613b92be_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三十九条（节选）　违反本条例规定，侵害劳动者合法权益，造成财产损失或者其他损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_5f8ced0e476d_39 : Rule :=
  ⟨"违反本条例规定，侵害劳动者合法权益，造成财产损失或者其他损害的", "依法承担民事责任", .liability⟩
theorem rule_5f8ced0e476d_39 (e : Evidence) :
    inspectCase check_5f8ced0e476d_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f8ced0e476d_39.situation = .yes ∧ e.responseScope check_5f8ced0e476d_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f8ced0e476d_39.branch e = .yes ∧
    e.record check_5f8ced0e476d_39.branch check_5f8ced0e476d_39.response = .yes :=
  documented_iff check_5f8ced0e476d_39 e
example : tests check_5f8ced0e476d_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十六条（节选）　用人单位违反本条例规定，未与劳动者订立劳动合同，或者劳动合同期满后继续使用劳动者未办理续签劳动合同手续的，由劳动保障行政部门责令限期改正；逾期不改正的，根据未订立或者续签劳动合同的人数和在该单位的工作时间，按照每人每月三百元处以罚款。
责令事项及前提核对
-/
def check_99e644f36e45_46 : Rule :=
  ⟨"用人单位违反本条例规定，未与劳动者订立劳动合同，或者劳动合同期满后继续使用劳动者未办理续签劳动合同手续的", "由劳动保障行政部门责令限期改正", .rectify⟩
theorem rule_99e644f36e45_46 (e : Evidence) :
    inspectCase check_99e644f36e45_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e644f36e45_46.situation = .yes ∧ e.responseScope check_99e644f36e45_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e644f36e45_46.branch e = .yes ∧
    e.record check_99e644f36e45_46.branch check_99e644f36e45_46.response = .yes :=
  documented_iff check_99e644f36e45_46 e
example : tests check_99e644f36e45_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十九条（节选）　用人单位违法解除、终止劳动合同的，由劳动保障行政部门责令改正；对劳动者造成损失的，应当依法承担赔偿责任。
责令事项及前提核对
-/
def check_99e644f36e45_49 : Rule :=
  ⟨"用人单位违法解除、终止劳动合同的", "由劳动保障行政部门责令改正", .rectify⟩
theorem rule_99e644f36e45_49 (e : Evidence) :
    inspectCase check_99e644f36e45_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e644f36e45_49.situation = .yes ∧ e.responseScope check_99e644f36e45_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e644f36e45_49.branch e = .yes ∧
    e.record check_99e644f36e45_49.branch check_99e644f36e45_49.response = .yes :=
  documented_iff check_99e644f36e45_49 e
example : tests check_99e644f36e45_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第五十一条（节选）　用人单位违反本条例规定，未给予劳动者经济补偿的，由劳动保障行政部门责令其在期限内向劳动者支付经济补偿金。
责令事项及前提核对
-/
def check_99e644f36e45_51 : Rule :=
  ⟨"用人单位违反本条例规定，未给予劳动者经济补偿的", "由劳动保障行政部门责令其在期限内向劳动者支付经济补偿金", .rectify⟩
theorem rule_99e644f36e45_51 (e : Evidence) :
    inspectCase check_99e644f36e45_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e644f36e45_51.situation = .yes ∧ e.responseScope check_99e644f36e45_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e644f36e45_51.branch e = .yes ∧
    e.record check_99e644f36e45_51.branch check_99e644f36e45_51.response = .yes :=
  documented_iff check_99e644f36e45_51 e
example : tests check_99e644f36e45_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第五十四条（节选）　劳动合同当事人违反本条例规定和劳动合同约定或者由于一方当事人的原因导致劳动合同无效或者部分无效，给对方造成经济损失的，应当依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_99e644f36e45_54 : Rule :=
  ⟨"劳动合同当事人违反本条例规定和劳动合同约定或者由于一方当事人的原因导致劳动合同无效或者部分无效，给对方造成经济损失的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_99e644f36e45_54 (e : Evidence) :
    inspectCase check_99e644f36e45_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e644f36e45_54.situation = .yes ∧ e.responseScope check_99e644f36e45_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e644f36e45_54.branch e = .yes ∧
    e.record check_99e644f36e45_54.branch check_99e644f36e45_54.response = .yes :=
  documented_iff check_99e644f36e45_54 e
example : tests check_99e644f36e45_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第五十五条（节选）　劳动保障行政部门或者有关部门工作人员玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的，对直接负责的主管人员和其他责任人员，由其所在单位或者上级主管部门依法给予行政处分；给当事人造成损失的，依法给予赔偿；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_99e644f36e45_55 : Rule :=
  ⟨"劳动保障行政部门或者有关部门工作人员玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的", "对直接负责的主管人员和其他责任人员，由其所在单位或者上级主管部门依法给予行政处分", .discipline⟩
theorem rule_99e644f36e45_55 (e : Evidence) :
    inspectCase check_99e644f36e45_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e644f36e45_55.situation = .yes ∧ e.responseScope check_99e644f36e45_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e644f36e45_55.branch e = .yes ∧
    e.record check_99e644f36e45_55.branch check_99e644f36e45_55.response = .yes :=
  documented_iff check_99e644f36e45_55 e
example : tests check_99e644f36e45_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三十一条（节选）　经营者违反本条例规定，给被侵害的经营者造成损害的，应当承担赔偿责任。
赔偿和致损归属核对
-/
def check_3d6bc906a97c_31 : Rule :=
  ⟨"经营者违反本条例规定，给被侵害的经营者造成损害的", "应当承担赔偿责任", .compensate⟩
theorem rule_3d6bc906a97c_31 (e : Evidence) :
    inspectCase check_3d6bc906a97c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d6bc906a97c_31.situation = .yes ∧ e.responseScope check_3d6bc906a97c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d6bc906a97c_31.branch e = .yes ∧
    e.record check_3d6bc906a97c_31.branch check_3d6bc906a97c_31.response = .yes :=
  documented_iff check_3d6bc906a97c_31 e
example : tests check_3d6bc906a97c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三十四条（节选）　经营者违反本条例第十条规定，假冒他人注册商标的，依照商标法律、行政法规的规定处罚；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_3d6bc906a97c_34 : Rule :=
  ⟨"经营者违反本条例第十条规定，假冒他人注册商标的", "依照商标法律、行政法规的规定处罚", .refer⟩
theorem rule_3d6bc906a97c_34 (e : Evidence) :
    inspectCase check_3d6bc906a97c_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d6bc906a97c_34.situation = .yes ∧ e.responseScope check_3d6bc906a97c_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d6bc906a97c_34.branch e = .yes ∧
    e.record check_3d6bc906a97c_34.branch check_3d6bc906a97c_34.response = .yes :=
  documented_iff check_3d6bc906a97c_34 e
example : tests check_3d6bc906a97c_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十四条（节选）　违反本条例第二十二条规定，构成犯罪的，依法追究刑事责任；不构成犯罪的，监督检查部门可根据情节处以一万元至二十万元的罚款，有违法所得的，予以没收。
追责前提及认定核对
-/
def check_3d6bc906a97c_44 : Rule :=
  ⟨"违反本条例第二十二条规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3d6bc906a97c_44 (e : Evidence) :
    inspectCase check_3d6bc906a97c_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d6bc906a97c_44.situation = .yes ∧ e.responseScope check_3d6bc906a97c_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d6bc906a97c_44.branch e = .yes ∧
    e.record check_3d6bc906a97c_44.branch check_3d6bc906a97c_44.response = .yes :=
  documented_iff check_3d6bc906a97c_44 e
example : tests check_3d6bc906a97c_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十六条（节选）　政府及其所属部门违反本条例第二十五条、第二十六条规定，滥用行政权力限制公平竞争的，由上级行政机关责令改正；情节严重的，由同级或者上级行政机关对直接责任人员给予行政处分。
责令事项及前提核对
-/
def check_3d6bc906a97c_46 : Rule :=
  ⟨"政府及其所属部门违反本条例第二十五条、第二十六条规定，滥用行政权力限制公平竞争的", "由上级行政机关责令改正", .rectify⟩
theorem rule_3d6bc906a97c_46 (e : Evidence) :
    inspectCase check_3d6bc906a97c_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d6bc906a97c_46.situation = .yes ∧ e.responseScope check_3d6bc906a97c_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d6bc906a97c_46.branch e = .yes ∧
    e.record check_3d6bc906a97c_46.branch check_3d6bc906a97c_46.response = .yes :=
  documented_iff check_3d6bc906a97c_46 e
example : tests check_3d6bc906a97c_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三十四条（节选）　违反本条例第十三条规定，挪用、克扣、截留中医经费的，由其上级行政主管部门责令限期改正，对直接负责的主管人员和直接责任人员由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_b10012f1c9bd_34 : Rule :=
  ⟨"违反本条例第十三条规定，挪用、克扣、截留中医经费的", "由其上级行政主管部门责令限期改正，对直接负责的主管人员和直接责任人员由其所在单位或者上级主管部门给予行政处分", .rectify⟩
theorem rule_b10012f1c9bd_34 (e : Evidence) :
    inspectCase check_b10012f1c9bd_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b10012f1c9bd_34.situation = .yes ∧ e.responseScope check_b10012f1c9bd_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b10012f1c9bd_34.branch e = .yes ∧
    e.record check_b10012f1c9bd_34.branch check_b10012f1c9bd_34.response = .yes :=
  documented_iff check_b10012f1c9bd_34 e
example : tests check_b10012f1c9bd_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三十七条（节选）　卫生行政管理部门和有关部门的工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_b10012f1c9bd_37 : Rule :=
  ⟨"卫生行政管理部门和有关部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_b10012f1c9bd_37 (e : Evidence) :
    inspectCase check_b10012f1c9bd_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b10012f1c9bd_37.situation = .yes ∧ e.responseScope check_b10012f1c9bd_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b10012f1c9bd_37.branch e = .yes ∧
    e.record check_b10012f1c9bd_37.branch check_b10012f1c9bd_37.response = .yes :=
  documented_iff check_b10012f1c9bd_37 e
example : tests check_b10012f1c9bd_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三十五条（节选）　违反本条例规定，破坏基本农田保护标志或者擅自改变保护标志的，由县级以上人民政府土地行政主管部门责令其恢复原状或者赔偿损失，可处以一千元以下罚款。
责令事项及前提核对
-/
def check_8cc958491582_35 : Rule :=
  ⟨"违反本条例规定，破坏基本农田保护标志或者擅自改变保护标志的", "由县级以上人民政府土地行政主管部门责令其恢复原状或者赔偿损失，可处以一千元以下罚款", .rectify⟩
theorem rule_8cc958491582_35 (e : Evidence) :
    inspectCase check_8cc958491582_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cc958491582_35.situation = .yes ∧ e.responseScope check_8cc958491582_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cc958491582_35.branch e = .yes ∧
    e.record check_8cc958491582_35.branch check_8cc958491582_35.response = .yes :=
  documented_iff check_8cc958491582_35 e
example : tests check_8cc958491582_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三十六条（节选）　违反本条例规定，在基本农田保护区内建窑、建房、建坟、采矿、挖砂、采石、挖塘养鱼、堆放固体废弃物，擅自取土，发展林果业或者从事其他活动破坏基本农田，毁坏耕种条件的，由县级以上人民政府土地行政主管部门责令其限期治理，恢复原耕种条件，并处以占用基本农田耕地开垦费一倍以上二倍以下的罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_8cc958491582_36 : Rule :=
  ⟨"违反本条例规定，在基本农田保护区内建窑、建房、建坟、采矿、挖砂、采石、挖塘养鱼、堆放固体废弃物，擅自取土，发展林果业或者从事其他活动破坏基本农田，毁坏耕种条件的", "由县级以上人民政府土地行政主管部门责令其限期治理，恢复原耕种条件，并处以占用基本农田耕地开垦费一倍以上二倍以下的罚款", .rectify⟩
theorem rule_8cc958491582_36 (e : Evidence) :
    inspectCase check_8cc958491582_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cc958491582_36.situation = .yes ∧ e.responseScope check_8cc958491582_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cc958491582_36.branch e = .yes ∧
    e.record check_8cc958491582_36.branch check_8cc958491582_36.response = .yes :=
  documented_iff check_8cc958491582_36 e
example : tests check_8cc958491582_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三十七条（节选）　侵占、挪用基本农田耕地开垦费、土地闲置费，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予行政处分或者纪律处分。
追责前提及认定核对
-/
def check_8cc958491582_37 : Rule :=
  ⟨"侵占、挪用基本农田耕地开垦费、土地闲置费，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8cc958491582_37 (e : Evidence) :
    inspectCase check_8cc958491582_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cc958491582_37.situation = .yes ∧ e.responseScope check_8cc958491582_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cc958491582_37.branch e = .yes ∧
    e.record check_8cc958491582_37.branch check_8cc958491582_37.response = .yes :=
  documented_iff check_8cc958491582_37 e
example : tests check_8cc958491582_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十八条（节选）　任何组织或者个人侵害归侨、侨眷合法权益，造成归侨、侨眷财产损失或者其他损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_a65552261a7d_28 : Rule :=
  ⟨"任何组织或者个人侵害归侨、侨眷合法权益，造成归侨、侨眷财产损失或者其他损害的", "依法承担民事责任", .liability⟩
theorem rule_a65552261a7d_28 (e : Evidence) :
    inspectCase check_a65552261a7d_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a65552261a7d_28.situation = .yes ∧ e.responseScope check_a65552261a7d_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a65552261a7d_28.branch e = .yes ∧
    e.record check_a65552261a7d_28.branch check_a65552261a7d_28.response = .yes :=
  documented_iff check_a65552261a7d_28 e
example : tests check_a65552261a7d_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第三十四条（节选）　违反本办法第二十五条第二款规定，未经批准擅自调取馆藏文物的，由县级以上人民政府文物行政主管部门责令改正。
责令事项及前提核对
-/
def check_c16c85cf3155_34 : Rule :=
  ⟨"违反本办法第二十五条第二款规定，未经批准擅自调取馆藏文物的", "由县级以上人民政府文物行政主管部门责令改正", .rectify⟩
theorem rule_c16c85cf3155_34 (e : Evidence) :
    inspectCase check_c16c85cf3155_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c16c85cf3155_34.situation = .yes ∧ e.responseScope check_c16c85cf3155_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c16c85cf3155_34.branch e = .yes ∧
    e.record check_c16c85cf3155_34.branch check_c16c85cf3155_34.response = .yes :=
  documented_iff check_c16c85cf3155_34 e
example : tests check_c16c85cf3155_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第三十五条（节选）　上级人民政府对下级人民政府不履行文物保护职责的，应当责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_c16c85cf3155_35 : Rule :=
  ⟨"上级人民政府对下级人民政府不履行文物保护职责的", "应当责令改正", .rectify⟩
theorem rule_c16c85cf3155_35 (e : Evidence) :
    inspectCase check_c16c85cf3155_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c16c85cf3155_35.situation = .yes ∧ e.responseScope check_c16c85cf3155_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c16c85cf3155_35.branch e = .yes ∧
    e.record check_c16c85cf3155_35.branch check_c16c85cf3155_35.response = .yes :=
  documented_iff check_c16c85cf3155_35 e
example : tests check_c16c85cf3155_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第三十条（节选）　获得认证证书的产品不符合认证标准而使用认证标志进行销售的，由县级以上地方人民政府标准化行政主管部门责令其停止销售，并处以违法所得2倍以下的罚款；情节严重的，由认证部门撤销其认证证书。
责令事项及前提核对
-/
def check_f50ca03f939c_30 : Rule :=
  ⟨"获得认证证书的产品不符合认证标准而使用认证标志进行销售的", "由县级以上地方人民政府标准化行政主管部门责令其停止销售，并处以违法所得2倍以下的罚款", .rectify⟩
theorem rule_f50ca03f939c_30 (e : Evidence) :
    inspectCase check_f50ca03f939c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f50ca03f939c_30.situation = .yes ∧ e.responseScope check_f50ca03f939c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f50ca03f939c_30.branch e = .yes ∧
    e.record check_f50ca03f939c_30.branch check_f50ca03f939c_30.response = .yes :=
  documented_iff check_f50ca03f939c_30 e
example : tests check_f50ca03f939c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第三十三条（节选）　标准化行政主管部门和有关行政主管部门的工作人员玩忽职守，滥用职权，徇私舞弊，索贿受贿的，由其所在单位或上级机关给予行政处分；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_f50ca03f939c_33 : Rule :=
  ⟨"标准化行政主管部门和有关行政主管部门的工作人员玩忽职守，滥用职权，徇私舞弊，索贿受贿的", "由其所在单位或上级机关给予行政处分", .discipline⟩
theorem rule_f50ca03f939c_33 (e : Evidence) :
    inspectCase check_f50ca03f939c_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f50ca03f939c_33.situation = .yes ∧ e.responseScope check_f50ca03f939c_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f50ca03f939c_33.branch e = .yes ∧
    e.record check_f50ca03f939c_33.branch check_f50ca03f939c_33.response = .yes :=
  documented_iff check_f50ca03f939c_33 e
example : tests check_f50ca03f939c_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十三条（节选）　违反本条例规定，未经批准擅自拆除环境卫生设施或者未按批准的拆迁方案进行拆迁的，责令停止违法行为，限期采取补救措施，对违法行为单位处十万元以上一百万元以下的罚款。
责令事项及前提核对
-/
def check_788d88d6087e_43 : Rule :=
  ⟨"违反本条例规定，未经批准擅自拆除环境卫生设施或者未按批准的拆迁方案进行拆迁的", "责令停止违法行为，限期采取补救措施，对违法行为单位处十万元以上一百万元以下的罚款", .rectify⟩
theorem rule_788d88d6087e_43 (e : Evidence) :
    inspectCase check_788d88d6087e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_788d88d6087e_43.situation = .yes ∧ e.responseScope check_788d88d6087e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_788d88d6087e_43.branch e = .yes ∧
    e.record check_788d88d6087e_43.branch check_788d88d6087e_43.response = .yes :=
  documented_iff check_788d88d6087e_43 e
example : tests check_788d88d6087e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十三条（节选）　违反本条例规定，承包单位将所承揽的建设工程勘察、设计转包的或者违法分包的，责令改正，没收违法所得，处合同约定的勘察、设计费百分之二十五以上百分之五十以下的罚款，可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
责令事项及前提核对
-/
def check_6ee58cbdb214_33 : Rule :=
  ⟨"违反本条例规定，承包单位将所承揽的建设工程勘察、设计转包的或者违法分包的", "责令改正，没收违法所得，处合同约定的勘察、设计费百分之二十五以上百分之五十以下的罚款，可以责令停业整顿，降低资质等级", .rectify⟩
theorem rule_6ee58cbdb214_33 (e : Evidence) :
    inspectCase check_6ee58cbdb214_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ee58cbdb214_33.situation = .yes ∧ e.responseScope check_6ee58cbdb214_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ee58cbdb214_33.branch e = .yes ∧
    e.record check_6ee58cbdb214_33.branch check_6ee58cbdb214_33.response = .yes :=
  documented_iff check_6ee58cbdb214_33 e
example : tests check_6ee58cbdb214_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十六条（节选）　违反本条例规定，建设工程勘察、设计注册执业人员和其他专业技术人员同时受聘于两个以上或者未受聘于建设工程勘察、设计单位，从事建设工程勘察、设计的，责令停止违法行为，没收违法所得，处违法所得二倍以上五倍以下的罚款；情节严重的，可以责令停止执行业务或者吊销资格证书；给他人造成损失的依法承担赔偿责任。
责令事项及前提核对
-/
def check_6ee58cbdb214_36 : Rule :=
  ⟨"违反本条例规定，建设工程勘察、设计注册执业人员和其他专业技术人员同时受聘于两个以上或者未受聘于建设工程勘察、设计单位，从事建设工程勘察、设计的", "责令停止违法行为，没收违法所得，处违法所得二倍以上五倍以下的罚款", .rectify⟩
theorem rule_6ee58cbdb214_36 (e : Evidence) :
    inspectCase check_6ee58cbdb214_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ee58cbdb214_36.situation = .yes ∧ e.responseScope check_6ee58cbdb214_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ee58cbdb214_36.branch e = .yes ∧
    e.record check_6ee58cbdb214_36.branch check_6ee58cbdb214_36.response = .yes :=
  documented_iff check_6ee58cbdb214_36 e
example : tests check_6ee58cbdb214_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十九条（节选）　违反本条例规定，发包方将建设工程勘察、设计业务发包给不具有相应资质等级的建设工程勘察、设计单位的，责令改正，处五十万元以上一百万元以下罚款。
责令事项及前提核对
-/
def check_6ee58cbdb214_39 : Rule :=
  ⟨"违反本条例规定，发包方将建设工程勘察、设计业务发包给不具有相应资质等级的建设工程勘察、设计单位的", "责令改正，处五十万元以上一百万元以下罚款", .rectify⟩
theorem rule_6ee58cbdb214_39 (e : Evidence) :
    inspectCase check_6ee58cbdb214_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ee58cbdb214_39.situation = .yes ∧ e.responseScope check_6ee58cbdb214_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ee58cbdb214_39.branch e = .yes ∧
    e.record check_6ee58cbdb214_39.branch check_6ee58cbdb214_39.response = .yes :=
  documented_iff check_6ee58cbdb214_39 e
example : tests check_6ee58cbdb214_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第四十二条（节选）　国家机关工作人员在建设工程勘察、设计管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_6ee58cbdb214_42 : Rule :=
  ⟨"国家机关工作人员在建设工程勘察、设计管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_6ee58cbdb214_42 (e : Evidence) :
    inspectCase check_6ee58cbdb214_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ee58cbdb214_42.situation = .yes ∧ e.responseScope check_6ee58cbdb214_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ee58cbdb214_42.branch e = .yes ∧
    e.record check_6ee58cbdb214_42.branch check_6ee58cbdb214_42.response = .yes :=
  documented_iff check_6ee58cbdb214_42 e
example : tests check_6ee58cbdb214_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二十五条（节选）　违反本条例第十一条、第十三条规定的，由技术市场主管部门没收违法所得，并处以违法所得2至5倍的罚款；给当事人造成损失的，应当依法承担民事责任；构成犯罪的，由司法机关依法追究刑事责任。
处罚条件及认定核对
-/
def check_3a00ab540ea8_25 : Rule :=
  ⟨"违反本条例第十一条、第十三条规定的", "由技术市场主管部门没收违法所得，并处以违法所得2至5倍的罚款", .impose⟩
theorem rule_3a00ab540ea8_25 (e : Evidence) :
    inspectCase check_3a00ab540ea8_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a00ab540ea8_25.situation = .yes ∧ e.responseScope check_3a00ab540ea8_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a00ab540ea8_25.branch e = .yes ∧
    e.record check_3a00ab540ea8_25.branch check_3a00ab540ea8_25.response = .yes :=
  documented_iff check_3a00ab540ea8_25 e
example : tests check_3a00ab540ea8_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二十六条（节选）　违反本条例第十四条规定，设计、制作、代理和发布内容虚假，证明材料不全的技术商品广告的，由市场监督管理部门依法予以处罚。
处罚条件及认定核对
-/
def check_3a00ab540ea8_26 : Rule :=
  ⟨"违反本条例第十四条规定，设计、制作、代理和发布内容虚假，证明材料不全的技术商品广告的", "由市场监督管理部门依法予以处罚", .impose⟩
theorem rule_3a00ab540ea8_26 (e : Evidence) :
    inspectCase check_3a00ab540ea8_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a00ab540ea8_26.situation = .yes ∧ e.responseScope check_3a00ab540ea8_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a00ab540ea8_26.branch e = .yes ∧
    e.record check_3a00ab540ea8_26.branch check_3a00ab540ea8_26.response = .yes :=
  documented_iff check_3a00ab540ea8_26 e
example : tests check_3a00ab540ea8_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二十九条（节选）　技术市场主管部门的工作人员徇私舞弊，收受贿赂，玩忽职守，滥用职权的，由所在单位或其上一级主管部门给予行政处分；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_3a00ab540ea8_29 : Rule :=
  ⟨"技术市场主管部门的工作人员徇私舞弊，收受贿赂，玩忽职守，滥用职权的", "由所在单位或其上一级主管部门给予行政处分", .discipline⟩
theorem rule_3a00ab540ea8_29 (e : Evidence) :
    inspectCase check_3a00ab540ea8_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a00ab540ea8_29.situation = .yes ∧ e.responseScope check_3a00ab540ea8_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a00ab540ea8_29.branch e = .yes ∧
    e.record check_3a00ab540ea8_29.branch check_3a00ab540ea8_29.response = .yes :=
  documented_iff check_3a00ab540ea8_29 e
example : tests check_3a00ab540ea8_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十一条（节选）　擅自在公路上设立收费站（卡）收取车辆通行费的，由自治区人民政府交通主管部门责令改正，强制拆除收费设施；有违法所得的，没收违法所得，并处违法所得二倍以上五倍以下的罚款；没有违法所得的，处一万元以上五万元以下的罚款；负有责任的主管人员和其他直接责任人员属于国家工作人员的，依法给予记大过直至开除的行政处分。
责令事项及前提核对
-/
def check_7c328f5835db_31 : Rule :=
  ⟨"擅自在公路上设立收费站（卡）收取车辆通行费的", "由自治区人民政府交通主管部门责令改正，强制拆除收费设施", .rectify⟩
theorem rule_7c328f5835db_31 (e : Evidence) :
    inspectCase check_7c328f5835db_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c328f5835db_31.situation = .yes ∧ e.responseScope check_7c328f5835db_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c328f5835db_31.branch e = .yes ∧
    e.record check_7c328f5835db_31.branch check_7c328f5835db_31.response = .yes :=
  documented_iff check_7c328f5835db_31 e
example : tests check_7c328f5835db_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十四条（节选）　违反本条例规定，采用伪造通行费票据、通行卡和各种证件等弄虚作假手段逃交、少交车辆通行费的，由自治区人民政府交通主管部门或者其委托的管理公路机构责令其足额补交，没收假票、凭证；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_7c328f5835db_34 : Rule :=
  ⟨"违反本条例规定，采用伪造通行费票据、通行卡和各种证件等弄虚作假手段逃交、少交车辆通行费的", "由自治区人民政府交通主管部门或者其委托的管理公路机构责令其足额补交，没收假票、凭证", .rectify⟩
theorem rule_7c328f5835db_34 (e : Evidence) :
    inspectCase check_7c328f5835db_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c328f5835db_34.situation = .yes ∧ e.responseScope check_7c328f5835db_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c328f5835db_34.branch e = .yes ∧
    e.record check_7c328f5835db_34.branch check_7c328f5835db_34.response = .yes :=
  documented_iff check_7c328f5835db_34 e
example : tests check_7c328f5835db_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十九条（节选）　交通管理部门、收费公路管理机构及其工作人员在收费公路管理工作中，玩忽职守、徇私舞弊、滥用职权的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任；给收费公路使用者造成损失的，依法承担赔偿责任。
处分对象及认定核对
-/
def check_7c328f5835db_39 : Rule :=
  ⟨"交通管理部门、收费公路管理机构及其工作人员在收费公路管理工作中，玩忽职守、徇私舞弊、滥用职权的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_7c328f5835db_39 (e : Evidence) :
    inspectCase check_7c328f5835db_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c328f5835db_39.situation = .yes ∧ e.responseScope check_7c328f5835db_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c328f5835db_39.branch e = .yes ∧
    e.record check_7c328f5835db_39.branch check_7c328f5835db_39.response = .yes :=
  documented_iff check_7c328f5835db_39 e
example : tests check_7c328f5835db_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四十一条（节选）　违反本条例第十七条第一款规定，未经有关水行政主管部门审查同意，擅自在河道、灌溉渠道、排水沟道管理范围内修建桥梁、码头或者其他建筑物、构筑物，铺设管道、电缆，且其他法律、行政法规未作规定的，由县级以上人民政府水行政主管部门或者自治区水行政主管部门所属的水工程管理机构依据职权责令停止违法行为，限期补办有关手续；逾期不补办或者补办未批准的，责令限期拆除违法建筑物、构筑物，逾期不拆除的，强行拆除，所需费用由违法单位或者个人承担，并处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_1c7120a31bcb_41 : Rule :=
  ⟨"违反本条例第十七条第一款规定，未经有关水行政主管部门审查同意，擅自在河道、灌溉渠道、排水沟道管理范围内修建桥梁、码头或者其他建筑物、构筑物，铺设管道、电缆，且其他法律、行政法规未作规定的", "由县级以上人民政府水行政主管部门或者自治区水行政主管部门所属的水工程管理机构依据职权责令停止违法行为，限期补办有关手续", .rectify⟩
theorem rule_1c7120a31bcb_41 (e : Evidence) :
    inspectCase check_1c7120a31bcb_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c7120a31bcb_41.situation = .yes ∧ e.responseScope check_1c7120a31bcb_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c7120a31bcb_41.branch e = .yes ∧
    e.record check_1c7120a31bcb_41.branch check_1c7120a31bcb_41.response = .yes :=
  documented_iff check_1c7120a31bcb_41 e
example : tests check_1c7120a31bcb_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四十二条（节选）　违反本条例第二十一条第二款、第二十二条第一款规定的，由县级以上人民政府水行政主管部门或者自治区水行政主管部门所属的水工程管理机构依据职权责令纠正违法行为，可以处一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_1c7120a31bcb_42 : Rule :=
  ⟨"违反本条例第二十一条第二款、第二十二条第一款规定的", "由县级以上人民政府水行政主管部门或者自治区水行政主管部门所属的水工程管理机构依据职权责令纠正违法行为，可以处一万元以上五万元以下罚款", .rectify⟩
theorem rule_1c7120a31bcb_42 (e : Evidence) :
    inspectCase check_1c7120a31bcb_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c7120a31bcb_42.situation = .yes ∧ e.responseScope check_1c7120a31bcb_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c7120a31bcb_42.branch e = .yes ∧
    e.record check_1c7120a31bcb_42.branch check_1c7120a31bcb_42.response = .yes :=
  documented_iff check_1c7120a31bcb_42 e
example : tests check_1c7120a31bcb_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四十四条（节选）　违反本条例规定，擅自改变供水计划或者不按计划供水，给用水户造成损失的，应当赔偿损失。
赔偿和致损归属核对
-/
def check_1c7120a31bcb_44 : Rule :=
  ⟨"违反本条例规定，擅自改变供水计划或者不按计划供水，给用水户造成损失的", "应当赔偿损失", .compensate⟩
theorem rule_1c7120a31bcb_44 (e : Evidence) :
    inspectCase check_1c7120a31bcb_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c7120a31bcb_44.situation = .yes ∧ e.responseScope check_1c7120a31bcb_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c7120a31bcb_44.branch e = .yes ∧
    e.record check_1c7120a31bcb_44.branch check_1c7120a31bcb_44.response = .yes :=
  documented_iff check_1c7120a31bcb_44 e
example : tests check_1c7120a31bcb_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第三十条（节选）　在法制宣传教育工作中，弄虚作假、骗取荣誉称号的，由有关主管机关撤销荣誉称号，并对负有责任的主管人员和直接责任人员给予行政处分。
处分对象及认定核对
-/
def check_e83f645c482c_30 : Rule :=
  ⟨"在法制宣传教育工作中，弄虚作假、骗取荣誉称号的", "由有关主管机关撤销荣誉称号，并对负有责任的主管人员和直接责任人员给予行政处分", .discipline⟩
theorem rule_e83f645c482c_30 (e : Evidence) :
    inspectCase check_e83f645c482c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83f645c482c_30.situation = .yes ∧ e.responseScope check_e83f645c482c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83f645c482c_30.branch e = .yes ∧
    e.record check_e83f645c482c_30.branch check_e83f645c482c_30.response = .yes :=
  documented_iff check_e83f645c482c_30 e
example : tests check_e83f645c482c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第三十一条（节选）　司法行政部门的法制宣传教育工作人员玩忽职守、滥用职权、徇私舞弊，贪污、挪用法制宣传教育经费的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e83f645c482c_31 : Rule :=
  ⟨"司法行政部门的法制宣传教育工作人员玩忽职守、滥用职权、徇私舞弊，贪污、挪用法制宣传教育经费的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_e83f645c482c_31 (e : Evidence) :
    inspectCase check_e83f645c482c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83f645c482c_31.situation = .yes ∧ e.responseScope check_e83f645c482c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83f645c482c_31.branch e = .yes ∧
    e.record check_e83f645c482c_31.branch check_e83f645c482c_31.response = .yes :=
  documented_iff check_e83f645c482c_31 e
example : tests check_e83f645c482c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第三十条（节选）　在法治宣传教育工作中，弄虚作假、骗取荣誉称号的，由有关主管机关撤销荣誉称号，并对负有责任的主管人员和直接责任人员给予处分。
处分对象及认定核对
-/
def check_66198c7e8493_30 : Rule :=
  ⟨"在法治宣传教育工作中，弄虚作假、骗取荣誉称号的", "由有关主管机关撤销荣誉称号，并对负有责任的主管人员和直接责任人员给予处分", .discipline⟩
theorem rule_66198c7e8493_30 (e : Evidence) :
    inspectCase check_66198c7e8493_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66198c7e8493_30.situation = .yes ∧ e.responseScope check_66198c7e8493_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66198c7e8493_30.branch e = .yes ∧
    e.record check_66198c7e8493_30.branch check_66198c7e8493_30.response = .yes :=
  documented_iff check_66198c7e8493_30 e
example : tests check_66198c7e8493_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十四条（节选）　违反本条例第七条第一款规定，未取得测绘资质证书，擅自从事测绘活动的，责令停止违法行为，没收违法所得和测绘成果，并处测绘约定报酬一倍以上二倍以下的罚款；情节严重的，没收测绘工具。
责令事项及前提核对
-/
def check_2ddb56b6a1aa_34 : Rule :=
  ⟨"违反本条例第七条第一款规定，未取得测绘资质证书，擅自从事测绘活动的", "责令停止违法行为，没收违法所得和测绘成果，并处测绘约定报酬一倍以上二倍以下的罚款", .rectify⟩
theorem rule_2ddb56b6a1aa_34 (e : Evidence) :
    inspectCase check_2ddb56b6a1aa_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ddb56b6a1aa_34.situation = .yes ∧ e.responseScope check_2ddb56b6a1aa_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ddb56b6a1aa_34.branch e = .yes ∧
    e.record check_2ddb56b6a1aa_34.branch check_2ddb56b6a1aa_34.response = .yes :=
  documented_iff check_2ddb56b6a1aa_34 e
example : tests check_2ddb56b6a1aa_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十六条（节选）　违反本条例第十九条规定，不汇交测绘成果资料的，责令限期汇交；测绘项目出资人逾期不汇交的，处重测所需费用一倍以上二倍以下的罚款；承担国家投资的测绘项目的单位逾期不汇交的，处五万元以上二十万元以下的罚款，并依法暂扣测绘资质证书，自暂扣测绘资质证书之日起六个月内仍不汇交的，依法吊销测绘资质证书；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_2ddb56b6a1aa_36 : Rule :=
  ⟨"违反本条例第十九条规定，不汇交测绘成果资料的", "责令限期汇交", .rectify⟩
theorem rule_2ddb56b6a1aa_36 (e : Evidence) :
    inspectCase check_2ddb56b6a1aa_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ddb56b6a1aa_36.situation = .yes ∧ e.responseScope check_2ddb56b6a1aa_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ddb56b6a1aa_36.branch e = .yes ∧
    e.record check_2ddb56b6a1aa_36.branch check_2ddb56b6a1aa_36.response = .yes :=
  documented_iff check_2ddb56b6a1aa_36 e
example : tests check_2ddb56b6a1aa_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十九条（节选）　国家工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_26f009961dfc_29 : Rule :=
  ⟨"国家工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管部门给予处分", .discipline⟩
theorem rule_26f009961dfc_29 (e : Evidence) :
    inspectCase check_26f009961dfc_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26f009961dfc_29.situation = .yes ∧ e.responseScope check_26f009961dfc_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26f009961dfc_29.branch e = .yes ∧
    e.record check_26f009961dfc_29.branch check_26f009961dfc_29.response = .yes :=
  documented_iff check_26f009961dfc_29 e
example : tests check_26f009961dfc_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四十二条（节选）　违反本条例第三十条、第三十二条、第三十三条、第三十四条规定的，由县级以上人民政府电力管理部门责令停止违法行为，对个人处以三百元以上五千元以下罚款，对单位处以二千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_cde6c0e0527e_42 : Rule :=
  ⟨"违反本条例第三十条、第三十二条、第三十三条、第三十四条规定的", "由县级以上人民政府电力管理部门责令停止违法行为，对个人处以三百元以上五千元以下罚款，对单位处以二千元以上一万元以下罚款", .rectify⟩
theorem rule_cde6c0e0527e_42 (e : Evidence) :
    inspectCase check_cde6c0e0527e_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cde6c0e0527e_42.situation = .yes ∧ e.responseScope check_cde6c0e0527e_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cde6c0e0527e_42.branch e = .yes ∧
    e.record check_cde6c0e0527e_42.branch check_cde6c0e0527e_42.response = .yes :=
  documented_iff check_cde6c0e0527e_42 e
example : tests check_cde6c0e0527e_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第三十条（节选）　科协工作人员在工作中玩忽职守、弄虚作假、徇私舞弊的，由其所在单位或者有关部门给予行政处分；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_ae48ca3e0447_30 : Rule :=
  ⟨"科协工作人员在工作中玩忽职守、弄虚作假、徇私舞弊的", "由其所在单位或者有关部门给予行政处分", .discipline⟩
theorem rule_ae48ca3e0447_30 (e : Evidence) :
    inspectCase check_ae48ca3e0447_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae48ca3e0447_30.situation = .yes ∧ e.responseScope check_ae48ca3e0447_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae48ca3e0447_30.branch e = .yes ∧
    e.record check_ae48ca3e0447_30.branch check_ae48ca3e0447_30.response = .yes :=
  documented_iff check_ae48ca3e0447_30 e
example : tests check_ae48ca3e0447_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第三十五条（节选）　卫生行政部门和结核病防治机构的工作人员滥用职权，玩忽职守，造成结核病传播或者流行的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_2e395d601de4_35 : Rule :=
  ⟨"卫生行政部门和结核病防治机构的工作人员滥用职权，玩忽职守，造成结核病传播或者流行的", "依法给予行政处分", .discipline⟩
theorem rule_2e395d601de4_35 (e : Evidence) :
    inspectCase check_2e395d601de4_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e395d601de4_35.situation = .yes ∧ e.responseScope check_2e395d601de4_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e395d601de4_35.branch e = .yes ∧
    e.record check_2e395d601de4_35.branch check_2e395d601de4_35.response = .yes :=
  documented_iff check_2e395d601de4_35 e
example : tests check_2e395d601de4_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第二十三条（节选）　利用统计调查损害社会公共利益或者进行欺诈活动的，由县级以上人民政府统计部门责令改正，没收违法所得，处以五千元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_08ed4e88bc27_23 : Rule :=
  ⟨"利用统计调查损害社会公共利益或者进行欺诈活动的", "由县级以上人民政府统计部门责令改正，没收违法所得，处以五千元以上五万元以下罚款", .rectify⟩
theorem rule_08ed4e88bc27_23 (e : Evidence) :
    inspectCase check_08ed4e88bc27_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08ed4e88bc27_23.situation = .yes ∧ e.responseScope check_08ed4e88bc27_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08ed4e88bc27_23.branch e = .yes ∧
    e.record check_08ed4e88bc27_23.branch check_08ed4e88bc27_23.response = .yes :=
  documented_iff check_08ed4e88bc27_23 e
example : tests check_08ed4e88bc27_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第二十五条（节选）　统计人员在统计工作中，以权谋私，弄虚作假，徇私舞弊的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_08ed4e88bc27_25 : Rule :=
  ⟨"统计人员在统计工作中，以权谋私，弄虚作假，徇私舞弊的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_08ed4e88bc27_25 (e : Evidence) :
    inspectCase check_08ed4e88bc27_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08ed4e88bc27_25.situation = .yes ∧ e.responseScope check_08ed4e88bc27_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08ed4e88bc27_25.branch e = .yes ∧
    e.record check_08ed4e88bc27_25.branch check_08ed4e88bc27_25.response = .yes :=
  documented_iff check_08ed4e88bc27_25 e
example : tests check_08ed4e88bc27_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第三十一条（节选）　违反本实施办法规定，情节严重、构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_0df778fd1941_31 : Rule :=
  ⟨"违反本实施办法规定，情节严重、构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0df778fd1941_31 (e : Evidence) :
    inspectCase check_0df778fd1941_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0df778fd1941_31.situation = .yes ∧ e.responseScope check_0df778fd1941_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0df778fd1941_31.branch e = .yes ∧
    e.record check_0df778fd1941_31.branch check_0df778fd1941_31.response = .yes :=
  documented_iff check_0df778fd1941_31 e
example : tests check_0df778fd1941_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第三十二条（节选）　林业行政主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或其上级主管机关给予行政处分；情节严重、构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0df778fd1941_32 : Rule :=
  ⟨"林业行政主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或其上级主管机关给予行政处分", .discipline⟩
theorem rule_0df778fd1941_32 (e : Evidence) :
    inspectCase check_0df778fd1941_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0df778fd1941_32.situation = .yes ∧ e.responseScope check_0df778fd1941_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0df778fd1941_32.branch e = .yes ∧
    e.record check_0df778fd1941_32.branch check_0df778fd1941_32.response = .yes :=
  documented_iff check_0df778fd1941_32 e
example : tests check_0df778fd1941_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十七条（节选）　学校因教育管理不力导致在校未成年人违法犯罪情况严重的，由人民政府或者教育行政部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_73080d1649fa_37 : Rule :=
  ⟨"学校因教育管理不力导致在校未成年人违法犯罪情况严重的", "由人民政府或者教育行政部门给予通报批评，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_73080d1649fa_37 (e : Evidence) :
    inspectCase check_73080d1649fa_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73080d1649fa_37.situation = .yes ∧ e.responseScope check_73080d1649fa_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73080d1649fa_37.branch e = .yes ∧
    e.record check_73080d1649fa_37.branch check_73080d1649fa_37.response = .yes :=
  documented_iff check_73080d1649fa_37 e
example : tests check_73080d1649fa_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十八条（节选）　违反本条例第二十一条第一款规定，擅自在中小学、中等专业学校周围二百米范围内和居民住宅楼（院）内开办互联网上网服务营业场所、营业性歌舞厅、营业性电子游戏场所以及其他未成年人不宜进入的营业场所的，由行政主管部门依法予以关闭，并处二万元以上十万元以下罚款。
处罚条件及认定核对
-/
def check_73080d1649fa_38 : Rule :=
  ⟨"违反本条例第二十一条第一款规定，擅自在中小学、中等专业学校周围二百米范围内和居民住宅楼（院）内开办互联网上网服务营业场所、营业性歌舞厅、营业性电子游戏场所以及其他未成年人不宜进入的营业场所的", "由行政主管部门依法予以关闭，并处二万元以上十万元以下罚款", .impose⟩
theorem rule_73080d1649fa_38 (e : Evidence) :
    inspectCase check_73080d1649fa_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73080d1649fa_38.situation = .yes ∧ e.responseScope check_73080d1649fa_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73080d1649fa_38.branch e = .yes ∧
    e.record check_73080d1649fa_38.branch check_73080d1649fa_38.response = .yes :=
  documented_iff check_73080d1649fa_38 e
example : tests check_73080d1649fa_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十九条（节选）　违反本条例第二十二条第二款规定的，由新闻出版行政部门没收出版物和违法所得，并处违法所得三倍以上十倍以下罚款；情节严重的，没收出版物和违法所得，责令停业整顿或者吊销许可证；对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款。
处罚条件及认定核对
-/
def check_73080d1649fa_39 : Rule :=
  ⟨"违反本条例第二十二条第二款规定的", "由新闻出版行政部门没收出版物和违法所得，并处违法所得三倍以上十倍以下罚款", .impose⟩
theorem rule_73080d1649fa_39 (e : Evidence) :
    inspectCase check_73080d1649fa_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73080d1649fa_39.situation = .yes ∧ e.responseScope check_73080d1649fa_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73080d1649fa_39.branch e = .yes ∧
    e.record check_73080d1649fa_39.branch check_73080d1649fa_39.response = .yes :=
  documented_iff check_73080d1649fa_39 e
example : tests check_73080d1649fa_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第四十二条（节选）　违反本条例第二十五条第一款规定的，由工商行政管理部门责令改正，并处一千元以上五千元以下罚款。
责令事项及前提核对
-/
def check_73080d1649fa_42 : Rule :=
  ⟨"违反本条例第二十五条第一款规定的", "由工商行政管理部门责令改正，并处一千元以上五千元以下罚款", .rectify⟩
theorem rule_73080d1649fa_42 (e : Evidence) :
    inspectCase check_73080d1649fa_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73080d1649fa_42.situation = .yes ∧ e.responseScope check_73080d1649fa_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73080d1649fa_42.branch e = .yes ∧
    e.record check_73080d1649fa_42.branch check_73080d1649fa_42.response = .yes :=
  documented_iff check_73080d1649fa_42 e
example : tests check_73080d1649fa_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第四十五条（节选）　国家机关及其工作人员不履行监督管理责任，滥用职权、玩忽职守、徇私舞弊，情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_73080d1649fa_45 : Rule :=
  ⟨"国家机关及其工作人员不履行监督管理责任，滥用职权、玩忽职守、徇私舞弊，情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_73080d1649fa_45 (e : Evidence) :
    inspectCase check_73080d1649fa_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73080d1649fa_45.situation = .yes ∧ e.responseScope check_73080d1649fa_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73080d1649fa_45.branch e = .yes ∧
    e.record check_73080d1649fa_45.branch check_73080d1649fa_45.response = .yes :=
  documented_iff check_73080d1649fa_45 e
example : tests check_73080d1649fa_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
