import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十四条（节选）　产品质量监督部门或者其他国家机关违反本条例第十七条规定，向社会推荐生产者的产品或者以监制、监销等方式参与产品经营活动的，由其上级机关或者行政监察机关责令改正，消除影响，并给予通报批评；有违法收入的予以没收；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
责令事项及前提核对
-/
def check_d5e72f3df432_44 : Rule :=
  ⟨"产品质量监督部门或者其他国家机关违反本条例第十七条规定，向社会推荐生产者的产品或者以监制、监销等方式参与产品经营活动的", "由其上级机关或者行政监察机关责令改正，消除影响，并给予通报批评", .rectify⟩
theorem rule_d5e72f3df432_44 (e : Evidence) :
    inspectCase check_d5e72f3df432_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_44.situation = .yes ∧ e.responseScope check_d5e72f3df432_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_44.branch e = .yes ∧
    e.record check_d5e72f3df432_44.branch check_d5e72f3df432_44.response = .yes :=
  documented_iff check_d5e72f3df432_44 e
example : tests check_d5e72f3df432_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十六条（节选）　产品质量监督部门在行政执法中，作出错误的行政处罚决定，造成影响的，对该部门主要负责人、直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_d5e72f3df432_46 : Rule :=
  ⟨"产品质量监督部门在行政执法中，作出错误的行政处罚决定，造成影响的", "对该部门主要负责人、直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_d5e72f3df432_46 (e : Evidence) :
    inspectCase check_d5e72f3df432_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_46.situation = .yes ∧ e.responseScope check_d5e72f3df432_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_46.branch e = .yes ∧
    e.record check_d5e72f3df432_46.branch check_d5e72f3df432_46.response = .yes :=
  documented_iff check_d5e72f3df432_46 e
example : tests check_d5e72f3df432_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十七条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_d5e72f3df432_47 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_d5e72f3df432_47 (e : Evidence) :
    inspectCase check_d5e72f3df432_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_47.situation = .yes ∧ e.responseScope check_d5e72f3df432_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_47.branch e = .yes ∧
    e.record check_d5e72f3df432_47.branch check_d5e72f3df432_47.response = .yes :=
  documented_iff check_d5e72f3df432_47 e
example : tests check_d5e72f3df432_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第二十六条（节选）　体育行政部门工作人员、体育场所管理人员因玩忽职守或以权谋私致使体育场所被侵占或遭受损坏的，由其所在单位或上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_c19d20ccd193_26 : Rule :=
  ⟨"体育行政部门工作人员、体育场所管理人员因玩忽职守或以权谋私致使体育场所被侵占或遭受损坏的", "由其所在单位或上级主管部门给予行政处分", .discipline⟩
theorem rule_c19d20ccd193_26 (e : Evidence) :
    inspectCase check_c19d20ccd193_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c19d20ccd193_26.situation = .yes ∧ e.responseScope check_c19d20ccd193_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c19d20ccd193_26.branch e = .yes ∧
    e.record check_c19d20ccd193_26.branch check_c19d20ccd193_26.response = .yes :=
  documented_iff check_c19d20ccd193_26 e
example : tests check_c19d20ccd193_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第六十一条（节选）　县级以上人民政府有关部门及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊，尚未构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_1d49744e4d96_61 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊，尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_1d49744e4d96_61 (e : Evidence) :
    inspectCase check_1d49744e4d96_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d49744e4d96_61.situation = .yes ∧ e.responseScope check_1d49744e4d96_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d49744e4d96_61.branch e = .yes ∧
    e.record check_1d49744e4d96_61.branch check_1d49744e4d96_61.response = .yes :=
  documented_iff check_1d49744e4d96_61 e
example : tests check_1d49744e4d96_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第五十九条（节选）　对有意推脱掩盖，使违法行为得不到正确处理和纠正的，应当追究有关人员或领导者责任。
追责前提及认定核对
-/
def check_187968d4aeae_59 : Rule :=
  ⟨"对有意推脱掩盖，使违法行为得不到正确处理和纠正的", "应当追究有关人员或领导者责任", .liability⟩
theorem rule_187968d4aeae_59 (e : Evidence) :
    inspectCase check_187968d4aeae_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_187968d4aeae_59.situation = .yes ∧ e.responseScope check_187968d4aeae_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_187968d4aeae_59.branch e = .yes ∧
    e.record check_187968d4aeae_59.branch check_187968d4aeae_59.response = .yes :=
  documented_iff check_187968d4aeae_59 e
example : tests check_187968d4aeae_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第三十二条（节选）　国家工作人员滥用职权、玩忽职守、徇私舞弊等行为造成渤海上京遗址文物损毁、流失的，由其主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_65200513a5f1_32 : Rule :=
  ⟨"国家工作人员滥用职权、玩忽职守、徇私舞弊等行为造成渤海上京遗址文物损毁、流失的", "由其主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_65200513a5f1_32 (e : Evidence) :
    inspectCase check_65200513a5f1_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65200513a5f1_32.situation = .yes ∧ e.responseScope check_65200513a5f1_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65200513a5f1_32.branch e = .yes ∧
    e.record check_65200513a5f1_32.branch check_65200513a5f1_32.response = .yes :=
  documented_iff check_65200513a5f1_32 e
example : tests check_65200513a5f1_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第三十一条（节选）　违反本条例有关规定，侵犯少数民族合法权益的，有关部门应立即制止，并由其上级主管部门或本单位对责任人给予行政处分；造成损失的，责令其赔偿；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_ffe702c5e8ef_31 : Rule :=
  ⟨"违反本条例有关规定，侵犯少数民族合法权益的", "有关部门应立即制止，并由其上级主管部门或本单位对责任人给予行政处分", .discipline⟩
theorem rule_ffe702c5e8ef_31 (e : Evidence) :
    inspectCase check_ffe702c5e8ef_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffe702c5e8ef_31.situation = .yes ∧ e.responseScope check_ffe702c5e8ef_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffe702c5e8ef_31.branch e = .yes ∧
    e.record check_ffe702c5e8ef_31.branch check_ffe702c5e8ef_31.response = .yes :=
  documented_iff check_ffe702c5e8ef_31 e
example : tests check_ffe702c5e8ef_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第十三条（节选）　单位未按照规定缴纳和代扣代缴失业保险费的，由地方税务机关责令限期缴纳。
责令事项及前提核对
-/
def check_fe251720b6fc_13 : Rule :=
  ⟨"单位未按照规定缴纳和代扣代缴失业保险费的", "由地方税务机关责令限期缴纳", .rectify⟩
theorem rule_fe251720b6fc_13 (e : Evidence) :
    inspectCase check_fe251720b6fc_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe251720b6fc_13.situation = .yes ∧ e.responseScope check_fe251720b6fc_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe251720b6fc_13.branch e = .yes ∧
    e.record check_fe251720b6fc_13.branch check_fe251720b6fc_13.response = .yes :=
  documented_iff check_fe251720b6fc_13 e
example : tests check_fe251720b6fc_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十二条（节选）　单位未按照规定办理失业保险登记、变更登记或者注销登记，或者未按照规定申报应缴纳的失业保险费数额的，由劳动保障行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员处1000元以上5000元以下罚款；情节特别严重的，对其直接负责的主管人员和其他直接责任人员处5000元以上10000元以下罚款。
责令事项及前提核对
-/
def check_fe251720b6fc_42 : Rule :=
  ⟨"单位未按照规定办理失业保险登记、变更登记或者注销登记，或者未按照规定申报应缴纳的失业保险费数额的", "由劳动保障行政部门责令限期改正", .rectify⟩
theorem rule_fe251720b6fc_42 (e : Evidence) :
    inspectCase check_fe251720b6fc_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe251720b6fc_42.situation = .yes ∧ e.responseScope check_fe251720b6fc_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe251720b6fc_42.branch e = .yes ∧
    e.record check_fe251720b6fc_42.branch check_fe251720b6fc_42.response = .yes :=
  documented_iff check_fe251720b6fc_42 e
example : tests check_fe251720b6fc_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十三条（节选）　用人单位未按时足额缴纳失业保险费的，由失业保险费征收机构责令限期缴纳或者补足，并自欠缴之日起，按日加收0.5‰的滞纳金；逾期仍不缴纳的，由有关行政部门处欠缴数额1倍以上3倍以下的罚款。
责令事项及前提核对
-/
def check_fe251720b6fc_43 : Rule :=
  ⟨"用人单位未按时足额缴纳失业保险费的", "由失业保险费征收机构责令限期缴纳或者补足，并自欠缴之日起，按日加收0.5‰的滞纳金", .rectify⟩
theorem rule_fe251720b6fc_43 (e : Evidence) :
    inspectCase check_fe251720b6fc_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe251720b6fc_43.situation = .yes ∧ e.responseScope check_fe251720b6fc_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe251720b6fc_43.branch e = .yes ∧
    e.record check_fe251720b6fc_43.branch check_fe251720b6fc_43.response = .yes :=
  documented_iff check_fe251720b6fc_43 e
example : tests check_fe251720b6fc_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十四条（节选）　不符合享受失业保险待遇条件，骗取失业保险金和其他失业保险待遇的，由社会保险经办机构责令退还；情节严重的，由劳动保障行政部门处骗取金额1倍以上3倍以下罚款。
责令事项及前提核对
-/
def check_fe251720b6fc_44 : Rule :=
  ⟨"不符合享受失业保险待遇条件，骗取失业保险金和其他失业保险待遇的", "由社会保险经办机构责令退还", .rectify⟩
theorem rule_fe251720b6fc_44 (e : Evidence) :
    inspectCase check_fe251720b6fc_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe251720b6fc_44.situation = .yes ∧ e.responseScope check_fe251720b6fc_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe251720b6fc_44.branch e = .yes ∧
    e.record check_fe251720b6fc_44.branch check_fe251720b6fc_44.response = .yes :=
  documented_iff check_fe251720b6fc_44 e
example : tests check_fe251720b6fc_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十六条（节选）　劳动保障行政部门、地方税务机关和社会保险经办机构的工作人员滥用职权、徇私舞弊、玩忽职守，造成失业保险基金损失的，由劳动保障行政部门、地方税务机关追回损失的失业保险基金，依法给予行政处分。
处分对象及认定核对
-/
def check_fe251720b6fc_46 : Rule :=
  ⟨"劳动保障行政部门、地方税务机关和社会保险经办机构的工作人员滥用职权、徇私舞弊、玩忽职守，造成失业保险基金损失的", "由劳动保障行政部门、地方税务机关追回损失的失业保险基金，依法给予行政处分", .discipline⟩
theorem rule_fe251720b6fc_46 (e : Evidence) :
    inspectCase check_fe251720b6fc_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe251720b6fc_46.situation = .yes ∧ e.responseScope check_fe251720b6fc_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe251720b6fc_46.branch e = .yes ∧
    e.record check_fe251720b6fc_46.branch check_fe251720b6fc_46.response = .yes :=
  documented_iff check_fe251720b6fc_46 e
example : tests check_fe251720b6fc_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十四条（节选）　违反本条例第九条第二款、第十三条规定的，由县级以上畜牧行政管理部门按照国家和省的有关法律、法规规定处罚。
处罚条件及认定核对
-/
def check_0256bb63654b_44 : Rule :=
  ⟨"违反本条例第九条第二款、第十三条规定的", "由县级以上畜牧行政管理部门按照国家和省的有关法律、法规规定处罚", .impose⟩
theorem rule_0256bb63654b_44 (e : Evidence) :
    inspectCase check_0256bb63654b_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0256bb63654b_44.situation = .yes ∧ e.responseScope check_0256bb63654b_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0256bb63654b_44.branch e = .yes ∧
    e.record check_0256bb63654b_44.branch check_0256bb63654b_44.response = .yes :=
  documented_iff check_0256bb63654b_44 e
example : tests check_0256bb63654b_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十五条（节选）　违反本条例第二十条规定的，由县级以上畜牧行政管理部门责令停止销售和收购，没收违法所得，并对购销双方分别处以货值五倍至十倍罚款，对已售出和未售出的生牛奶立即追回没收，进行无害化处理。
责令事项及前提核对
-/
def check_0256bb63654b_45 : Rule :=
  ⟨"违反本条例第二十条规定的", "由县级以上畜牧行政管理部门责令停止销售和收购，没收违法所得，并对购销双方分别处以货值五倍至十倍罚款，对已售出和未售出的生牛奶立即追回没收，进行无害化处理", .rectify⟩
theorem rule_0256bb63654b_45 (e : Evidence) :
    inspectCase check_0256bb63654b_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0256bb63654b_45.situation = .yes ∧ e.responseScope check_0256bb63654b_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0256bb63654b_45.branch e = .yes ∧
    e.record check_0256bb63654b_45.branch check_0256bb63654b_45.response = .yes :=
  documented_iff check_0256bb63654b_45 e
example : tests check_0256bb63654b_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十七条（节选）　违反本条例第二十七条规定的，由县级以上畜牧行政管理部门责令停止销售，没收违法所得、没收生牛奶及器具，并处以一百元至三百元罚款。
责令事项及前提核对
-/
def check_0256bb63654b_47 : Rule :=
  ⟨"违反本条例第二十七条规定的", "由县级以上畜牧行政管理部门责令停止销售，没收违法所得、没收生牛奶及器具，并处以一百元至三百元罚款", .rectify⟩
theorem rule_0256bb63654b_47 (e : Evidence) :
    inspectCase check_0256bb63654b_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0256bb63654b_47.situation = .yes ∧ e.responseScope check_0256bb63654b_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0256bb63654b_47.branch e = .yes ∧
    e.record check_0256bb63654b_47.branch check_0256bb63654b_47.response = .yes :=
  documented_iff check_0256bb63654b_47 e
example : tests check_0256bb63654b_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第五十条（节选）　违反本条例第三十一条规定的，由县级以上畜牧行政管理部门责令停止经营活动，没收已收购的生牛奶，并处以货值一倍至三倍罚款。
责令事项及前提核对
-/
def check_0256bb63654b_50 : Rule :=
  ⟨"违反本条例第三十一条规定的", "由县级以上畜牧行政管理部门责令停止经营活动，没收已收购的生牛奶，并处以货值一倍至三倍罚款", .rectify⟩
theorem rule_0256bb63654b_50 (e : Evidence) :
    inspectCase check_0256bb63654b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0256bb63654b_50.situation = .yes ∧ e.responseScope check_0256bb63654b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0256bb63654b_50.branch e = .yes ∧
    e.record check_0256bb63654b_50.branch check_0256bb63654b_50.response = .yes :=
  documented_iff check_0256bb63654b_50 e
example : tests check_0256bb63654b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第二十八条（节选）　以捐赠为名从事营利活动和挪用、侵占捐赠款物的，由其所在单位或主管部门给予行政处分，追缴款物，并处违法所得1倍以上3倍以下罚款。
处分对象及认定核对
-/
def check_7cfc5bd2fa3b_28 : Rule :=
  ⟨"以捐赠为名从事营利活动和挪用、侵占捐赠款物的", "由其所在单位或主管部门给予行政处分，追缴款物，并处违法所得1倍以上3倍以下罚款", .discipline⟩
theorem rule_7cfc5bd2fa3b_28 (e : Evidence) :
    inspectCase check_7cfc5bd2fa3b_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cfc5bd2fa3b_28.situation = .yes ∧ e.responseScope check_7cfc5bd2fa3b_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cfc5bd2fa3b_28.branch e = .yes ∧
    e.record check_7cfc5bd2fa3b_28.branch check_7cfc5bd2fa3b_28.response = .yes :=
  documented_iff check_7cfc5bd2fa3b_28 e
example : tests check_7cfc5bd2fa3b_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第三十一条（节选）　有本办法第二十八、二十九、三十条所列违法行为，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_7cfc5bd2fa3b_31 : Rule :=
  ⟨"有本办法第二十八、二十九、三十条所列违法行为，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_7cfc5bd2fa3b_31 (e : Evidence) :
    inspectCase check_7cfc5bd2fa3b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cfc5bd2fa3b_31.situation = .yes ∧ e.responseScope check_7cfc5bd2fa3b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cfc5bd2fa3b_31.branch e = .yes ∧
    e.record check_7cfc5bd2fa3b_31.branch check_7cfc5bd2fa3b_31.response = .yes :=
  documented_iff check_7cfc5bd2fa3b_31 e
example : tests check_7cfc5bd2fa3b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第三十三条（节选）　违反本条例规定构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_34ed1c097421_33 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_34ed1c097421_33 (e : Evidence) :
    inspectCase check_34ed1c097421_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34ed1c097421_33.situation = .yes ∧ e.responseScope check_34ed1c097421_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34ed1c097421_33.branch e = .yes ∧
    e.record check_34ed1c097421_33.branch check_34ed1c097421_33.response = .yes :=
  documented_iff check_34ed1c097421_33 e
example : tests check_34ed1c097421_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第二十九条（节选）　违反本条例第十一条规定，未及时提供监测、预报气象灾害所需的气象信息和其他灾害信息的，由省、市（行署）气象主管机构或者有关主管部门责令改正；拒不改正或者造成严重后果的，由上级行政机关或者监察机关对单位负责人和直接责任人依法给予行政处分。
责令事项及前提核对
-/
def check_4d08e0b01843_29 : Rule :=
  ⟨"违反本条例第十一条规定，未及时提供监测、预报气象灾害所需的气象信息和其他灾害信息的", "由省、市（行署）气象主管机构或者有关主管部门责令改正", .rectify⟩
theorem rule_4d08e0b01843_29 (e : Evidence) :
    inspectCase check_4d08e0b01843_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d08e0b01843_29.situation = .yes ∧ e.responseScope check_4d08e0b01843_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d08e0b01843_29.branch e = .yes ∧
    e.record check_4d08e0b01843_29.branch check_4d08e0b01843_29.response = .yes :=
  documented_iff check_4d08e0b01843_29 e
example : tests check_4d08e0b01843_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二十六条（节选）　价格鉴证机构以外的其他组织或者个人，违反本条例规定从事涉案物价格鉴证业务的，作出的价格鉴证结论无效，由工商、民政、价格主管部门按照各自的职责予以处罚。
处罚条件及认定核对
-/
def check_70c73e77f330_26 : Rule :=
  ⟨"价格鉴证机构以外的其他组织或者个人，违反本条例规定从事涉案物价格鉴证业务的", "作出的价格鉴证结论无效，由工商、民政、价格主管部门按照各自的职责予以处罚", .impose⟩
theorem rule_70c73e77f330_26 (e : Evidence) :
    inspectCase check_70c73e77f330_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_70c73e77f330_26.situation = .yes ∧ e.responseScope check_70c73e77f330_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_70c73e77f330_26.branch e = .yes ∧
    e.record check_70c73e77f330_26.branch check_70c73e77f330_26.response = .yes :=
  documented_iff check_70c73e77f330_26 e
example : tests check_70c73e77f330_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三十九条（节选）　违反本条例，单位和个人雇用他人冒名献血的，由市级、县级卫生和计划生育行政部门处以违法献血量等量的用血费用5至10倍罚款。
处罚条件及认定核对
-/
def check_0bad8bc0616e_39 : Rule :=
  ⟨"违反本条例，单位和个人雇用他人冒名献血的", "由市级、县级卫生和计划生育行政部门处以违法献血量等量的用血费用5至10倍罚款", .impose⟩
theorem rule_0bad8bc0616e_39 (e : Evidence) :
    inspectCase check_0bad8bc0616e_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0bad8bc0616e_39.situation = .yes ∧ e.responseScope check_0bad8bc0616e_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0bad8bc0616e_39.branch e = .yes ∧
    e.record check_0bad8bc0616e_39.branch check_0bad8bc0616e_39.response = .yes :=
  documented_iff check_0bad8bc0616e_39 e
example : tests check_0bad8bc0616e_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第四十条（节选）　违反本条例，伪造、涂改、出租、买卖、转借《无偿献血证》的，由市级、县级卫生和计划生育部门没收该证件，并处以200元至3000元罚款。
处罚条件及认定核对
-/
def check_0bad8bc0616e_40 : Rule :=
  ⟨"违反本条例，伪造、涂改、出租、买卖、转借《无偿献血证》的", "由市级、县级卫生和计划生育部门没收该证件，并处以200元至3000元罚款", .impose⟩
theorem rule_0bad8bc0616e_40 (e : Evidence) :
    inspectCase check_0bad8bc0616e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0bad8bc0616e_40.situation = .yes ∧ e.responseScope check_0bad8bc0616e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0bad8bc0616e_40.branch e = .yes ∧
    e.record check_0bad8bc0616e_40.branch check_0bad8bc0616e_40.response = .yes :=
  documented_iff check_0bad8bc0616e_40 e
example : tests check_0bad8bc0616e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十七条（节选）　违反本条例第十八条第一款规定的，由省人民政府农业农村行政主管部门责令限期改正，并由被委托机构报所有权人，建议中止使用绿色食品标志。
责令事项及前提核对
-/
def check_b37d833d52df_37 : Rule :=
  ⟨"违反本条例第十八条第一款规定的", "由省人民政府农业农村行政主管部门责令限期改正，并由被委托机构报所有权人，建议中止使用绿色食品标志", .rectify⟩
theorem rule_b37d833d52df_37 (e : Evidence) :
    inspectCase check_b37d833d52df_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b37d833d52df_37.situation = .yes ∧ e.responseScope check_b37d833d52df_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b37d833d52df_37.branch e = .yes ∧
    e.record check_b37d833d52df_37.branch check_b37d833d52df_37.response = .yes :=
  documented_iff check_b37d833d52df_37 e
example : tests check_b37d833d52df_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十八条（节选）　违反本条例第二十三条和第二十四条第一款规定的，由县级以上市场监督管理部门责令改正，并处３０００元以上５０００元以下罚款。
责令事项及前提核对
-/
def check_b37d833d52df_38 : Rule :=
  ⟨"违反本条例第二十三条和第二十四条第一款规定的", "由县级以上市场监督管理部门责令改正，并处３０００元以上５０００元以下罚款", .rectify⟩
theorem rule_b37d833d52df_38 (e : Evidence) :
    inspectCase check_b37d833d52df_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b37d833d52df_38.situation = .yes ∧ e.responseScope check_b37d833d52df_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b37d833d52df_38.branch e = .yes ∧
    e.record check_b37d833d52df_38.branch check_b37d833d52df_38.response = .yes :=
  documented_iff check_b37d833d52df_38 e
example : tests check_b37d833d52df_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第四十三条（节选）　执法人员滥用职权、玩忽职守、徇私舞弊，尚未构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_b37d833d52df_43 : Rule :=
  ⟨"执法人员滥用职权、玩忽职守、徇私舞弊，尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_b37d833d52df_43 (e : Evidence) :
    inspectCase check_b37d833d52df_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b37d833d52df_43.situation = .yes ∧ e.responseScope check_b37d833d52df_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b37d833d52df_43.branch e = .yes ∧
    e.record check_b37d833d52df_43.branch check_b37d833d52df_43.response = .yes :=
  documented_iff check_b37d833d52df_43 e
example : tests check_b37d833d52df_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第四十二条（节选）　违反本条例规定，擅自发放学位证书、学历证书、职业资格证书或者其他学业证书的，由教育或者劳动和社会保障行政部门宣布所发证书无效，责令发证单位收回所发证书，没收违法所得，并对直接负责的主管人员和其他责任人员给予行政处分；情节严重的，取消其颁发证书的资格。
处分对象及认定核对
-/
def check_98b9df1fa250_42 : Rule :=
  ⟨"违反本条例规定，擅自发放学位证书、学历证书、职业资格证书或者其他学业证书的", "由教育或者劳动和社会保障行政部门宣布所发证书无效，责令发证单位收回所发证书，没收违法所得，并对直接负责的主管人员和其他责任人员给予行政处分", .discipline⟩
theorem rule_98b9df1fa250_42 (e : Evidence) :
    inspectCase check_98b9df1fa250_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98b9df1fa250_42.situation = .yes ∧ e.responseScope check_98b9df1fa250_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98b9df1fa250_42.branch e = .yes ∧
    e.record check_98b9df1fa250_42.branch check_98b9df1fa250_42.response = .yes :=
  documented_iff check_98b9df1fa250_42 e
example : tests check_98b9df1fa250_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第四十三条（节选）　违反本条例规定，截留、挪用、克扣职业教育经费的，由上级机关责令限期归还被截留、挪用、克扣的经费，并对直接负责的主管人员和其他责任人员给予行政处分。
责令事项及前提核对
-/
def check_98b9df1fa250_43 : Rule :=
  ⟨"违反本条例规定，截留、挪用、克扣职业教育经费的", "由上级机关责令限期归还被截留、挪用、克扣的经费，并对直接负责的主管人员和其他责任人员给予行政处分", .rectify⟩
theorem rule_98b9df1fa250_43 (e : Evidence) :
    inspectCase check_98b9df1fa250_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98b9df1fa250_43.situation = .yes ∧ e.responseScope check_98b9df1fa250_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98b9df1fa250_43.branch e = .yes ∧
    e.record check_98b9df1fa250_43.branch check_98b9df1fa250_43.response = .yes :=
  documented_iff check_98b9df1fa250_43 e
example : tests check_98b9df1fa250_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第四十六条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_98b9df1fa250_46 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_98b9df1fa250_46 (e : Evidence) :
    inspectCase check_98b9df1fa250_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98b9df1fa250_46.situation = .yes ∧ e.responseScope check_98b9df1fa250_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98b9df1fa250_46.branch e = .yes ∧
    e.record check_98b9df1fa250_46.branch check_98b9df1fa250_46.response = .yes :=
  documented_iff check_98b9df1fa250_46 e
example : tests check_98b9df1fa250_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第四十七条（节选）　公共供水企业或者自建供水设施的单位未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的，由市、县级城市供水行政主管部门责令改正，并处以二万元以上五万元以下罚款；情节严重的，报经本级人民政府批准，可以责令停业整顿。
责令事项及前提核对
-/
def check_98188cfec13d_47 : Rule :=
  ⟨"公共供水企业或者自建供水设施的单位未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的", "由市、县级城市供水行政主管部门责令改正，并处以二万元以上五万元以下罚款", .rectify⟩
theorem rule_98188cfec13d_47 (e : Evidence) :
    inspectCase check_98188cfec13d_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98188cfec13d_47.situation = .yes ∧ e.responseScope check_98188cfec13d_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98188cfec13d_47.branch e = .yes ∧
    e.record check_98188cfec13d_47.branch check_98188cfec13d_47.response = .yes :=
  documented_iff check_98188cfec13d_47 e
example : tests check_98188cfec13d_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三十二条（节选）　违反本条例规定，未按照眼角膜捐献人特殊意思表示执行或者眼角膜捐献人没有特殊意思表示，未按照申请移植登记的时间先后确定眼角膜移植顺序的，由省卫生行政部门处以五千元以上三万元以下罚款，对直接负责的主管人员和其他直接责任人员给予处分。
处分对象及认定核对
-/
def check_2890d68474e8_32 : Rule :=
  ⟨"违反本条例规定，未按照眼角膜捐献人特殊意思表示执行或者眼角膜捐献人没有特殊意思表示，未按照申请移植登记的时间先后确定眼角膜移植顺序的", "由省卫生行政部门处以五千元以上三万元以下罚款，对直接负责的主管人员和其他直接责任人员给予处分", .discipline⟩
theorem rule_2890d68474e8_32 (e : Evidence) :
    inspectCase check_2890d68474e8_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2890d68474e8_32.situation = .yes ∧ e.responseScope check_2890d68474e8_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2890d68474e8_32.branch e = .yes ∧
    e.record check_2890d68474e8_32.branch check_2890d68474e8_32.response = .yes :=
  documented_iff check_2890d68474e8_32 e
example : tests check_2890d68474e8_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三十三条（节选）　违反本条例规定，改变捐献的遗体和眼角膜用途，或者以任何形式买卖捐献的遗体和眼角膜或者用于商业活动的，由省卫生行政部门没收违法所得，处以违法所得八倍以上十倍以下罚款；没有违法所得的，处以一万元以上三万元以下罚款；对负有责任的医务人员，依法吊销其执业证书；对接受机构，取消其接受机构资格。
处罚条件及认定核对
-/
def check_2890d68474e8_33 : Rule :=
  ⟨"违反本条例规定，改变捐献的遗体和眼角膜用途，或者以任何形式买卖捐献的遗体和眼角膜或者用于商业活动的", "由省卫生行政部门没收违法所得，处以违法所得八倍以上十倍以下罚款", .impose⟩
theorem rule_2890d68474e8_33 (e : Evidence) :
    inspectCase check_2890d68474e8_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2890d68474e8_33.situation = .yes ∧ e.responseScope check_2890d68474e8_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2890d68474e8_33.branch e = .yes ∧
    e.record check_2890d68474e8_33.branch check_2890d68474e8_33.response = .yes :=
  documented_iff check_2890d68474e8_33 e
example : tests check_2890d68474e8_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三十六条（节选）　违反本条例规定，给他人造成损害的，依法承担民事责任；涉嫌犯罪的，依法移送司法机关追究刑事责任。
追责前提及认定核对
-/
def check_2890d68474e8_36 : Rule :=
  ⟨"违反本条例规定，给他人造成损害的", "依法承担民事责任", .liability⟩
theorem rule_2890d68474e8_36 (e : Evidence) :
    inspectCase check_2890d68474e8_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2890d68474e8_36.situation = .yes ∧ e.responseScope check_2890d68474e8_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2890d68474e8_36.branch e = .yes ∧
    e.record check_2890d68474e8_36.branch check_2890d68474e8_36.response = .yes :=
  documented_iff check_2890d68474e8_36 e
example : tests check_2890d68474e8_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第五十三条（节选）　违反本条例规定，涉嫌犯罪的，依法移送司法机关追究刑事责任。
追责前提及认定核对
-/
def check_8120980145dc_53 : Rule :=
  ⟨"违反本条例规定，涉嫌犯罪的", "依法移送司法机关追究刑事责任", .liability⟩
theorem rule_8120980145dc_53 (e : Evidence) :
    inspectCase check_8120980145dc_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8120980145dc_53.situation = .yes ∧ e.responseScope check_8120980145dc_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8120980145dc_53.branch e = .yes ∧
    e.record check_8120980145dc_53.branch check_8120980145dc_53.response = .yes :=
  documented_iff check_8120980145dc_53 e
example : tests check_8120980145dc_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
