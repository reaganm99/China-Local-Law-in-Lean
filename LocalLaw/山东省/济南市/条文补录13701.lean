import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第十八条（节选）　对违反《中华人民共和国集会游行示威法》、《山东省实施〈中华人民共和国集会游行示威法〉办法》和本规定的，依法追究其法律责任。
追责前提及认定核对
-/
def check_e679374f2202_18 : Rule :=
  ⟨"对违反《中华人民共和国集会游行示威法》、《山东省实施〈中华人民共和国集会游行示威法〉办法》和本规定的", "依法追究其法律责任", .liability⟩
theorem rule_e679374f2202_18 (e : Evidence) :
    inspectCase check_e679374f2202_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e679374f2202_18.situation = .yes ∧ e.responseScope check_e679374f2202_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e679374f2202_18.branch e = .yes ∧
    e.record check_e679374f2202_18.branch check_e679374f2202_18.response = .yes :=
  documented_iff check_e679374f2202_18 e
example : tests check_e679374f2202_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第四十六条（节选）　国家机关及其工作人员在城市更新工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法追究责任。
追责前提及认定核对
-/
def check_ee104240cedd_46 : Rule :=
  ⟨"国家机关及其工作人员在城市更新工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法追究责任", .liability⟩
theorem rule_ee104240cedd_46 (e : Evidence) :
    inspectCase check_ee104240cedd_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee104240cedd_46.situation = .yes ∧ e.responseScope check_ee104240cedd_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee104240cedd_46.branch e = .yes ∧
    e.record check_ee104240cedd_46.branch check_ee104240cedd_46.response = .yes :=
  documented_iff check_ee104240cedd_46 e
example : tests check_ee104240cedd_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第十二条（节选）　违反第五条第二款规定，在井盖设施上未标明产权单位和维护责任单位，经责令整改逾期未整改的，由城市管理行政执法部门按照每个井盖设施处以五百元罚款。
处罚条件及认定核对
-/
def check_50cc0b53432a_12 : Rule :=
  ⟨"违反第五条第二款规定，在井盖设施上未标明产权单位和维护责任单位，经责令整改逾期未整改的", "由城市管理行政执法部门按照每个井盖设施处以五百元罚款", .impose⟩
theorem rule_50cc0b53432a_12 (e : Evidence) :
    inspectCase check_50cc0b53432a_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50cc0b53432a_12.situation = .yes ∧ e.responseScope check_50cc0b53432a_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50cc0b53432a_12.branch e = .yes ∧
    e.record check_50cc0b53432a_12.branch check_50cc0b53432a_12.response = .yes :=
  documented_iff check_50cc0b53432a_12 e
example : tests check_50cc0b53432a_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第三十二条（节选）　贪污、侵占、挪用或者截留志愿服务经费的，依法追究法律责任。
追责前提及认定核对
-/
def check_11dc18d790f9_32 : Rule :=
  ⟨"贪污、侵占、挪用或者截留志愿服务经费的", "依法追究法律责任", .liability⟩
theorem rule_11dc18d790f9_32 (e : Evidence) :
    inspectCase check_11dc18d790f9_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11dc18d790f9_32.situation = .yes ∧ e.responseScope check_11dc18d790f9_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11dc18d790f9_32.branch e = .yes ∧
    e.record check_11dc18d790f9_32.branch check_11dc18d790f9_32.response = .yes :=
  documented_iff check_11dc18d790f9_32 e
example : tests check_11dc18d790f9_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、法规已明确规定法律责任的，从其规定；法律、法规未明确规定法律责任的，按照本条例执行。
处理依据转引核对
-/
def check_d8558067ceb3_42 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已明确规定法律责任的", "从其规定", .refer⟩
theorem rule_d8558067ceb3_42 (e : Evidence) :
    inspectCase check_d8558067ceb3_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8558067ceb3_42.situation = .yes ∧ e.responseScope check_d8558067ceb3_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8558067ceb3_42.branch e = .yes ∧
    e.record check_d8558067ceb3_42.branch check_d8558067ceb3_42.response = .yes :=
  documented_iff check_d8558067ceb3_42 e
example : tests check_d8558067ceb3_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第四十六条（节选）　违反第三十三条规定开办犬类养殖场，设立大型犬、烈性犬交易市场的，由有关部门依照法律法规规定予以处罚。
处罚条件及认定核对
-/
def check_d8558067ceb3_46 : Rule :=
  ⟨"违反第三十三条规定开办犬类养殖场，设立大型犬、烈性犬交易市场的", "由有关部门依照法律法规规定予以处罚", .impose⟩
theorem rule_d8558067ceb3_46 (e : Evidence) :
    inspectCase check_d8558067ceb3_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8558067ceb3_46.situation = .yes ∧ e.responseScope check_d8558067ceb3_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8558067ceb3_46.branch e = .yes ∧
    e.record check_d8558067ceb3_46.branch check_d8558067ceb3_46.response = .yes :=
  documented_iff check_d8558067ceb3_46 e
example : tests check_d8558067ceb3_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第三十四条（节选）　有本条例第十八条第一项、第二项、第三项、第四项、第五项行为之一，违反道路交通安全规定的，依据有关道路交通安全法律法规的规定予以处罚。
处理依据转引核对
-/
def check_4a785150e67e_34 : Rule :=
  ⟨"有本条例第十八条第一项、第二项、第三项、第四项、第五项行为之一，违反道路交通安全规定的", "依据有关道路交通安全法律法规的规定予以处罚", .refer⟩
theorem rule_4a785150e67e_34 (e : Evidence) :
    inspectCase check_4a785150e67e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a785150e67e_34.situation = .yes ∧ e.responseScope check_4a785150e67e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a785150e67e_34.branch e = .yes ∧
    e.record check_4a785150e67e_34.branch check_4a785150e67e_34.response = .yes :=
  documented_iff check_4a785150e67e_34 e
example : tests check_4a785150e67e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第三十九条（节选）　未经批准擅自取水、未依照批准的取水许可规定条件取水的，由水行政主管部门或者综合行政执法部门依法予以行政处罚。
处罚条件及认定核对
-/
def check_c2dd07cbd482_39 : Rule :=
  ⟨"未经批准擅自取水、未依照批准的取水许可规定条件取水的", "由水行政主管部门或者综合行政执法部门依法予以行政处罚", .impose⟩
theorem rule_c2dd07cbd482_39 (e : Evidence) :
    inspectCase check_c2dd07cbd482_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c2dd07cbd482_39.situation = .yes ∧ e.responseScope check_c2dd07cbd482_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c2dd07cbd482_39.branch e = .yes ∧
    e.record check_c2dd07cbd482_39.branch check_c2dd07cbd482_39.response = .yes :=
  documented_iff check_c2dd07cbd482_39 e
example : tests check_c2dd07cbd482_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第二十八条（节选）　违法生产、销售、储存、运输烟草专卖品，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_9a2180065b06_28 : Rule :=
  ⟨"违法生产、销售、储存、运输烟草专卖品，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9a2180065b06_28 (e : Evidence) :
    inspectCase check_9a2180065b06_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a2180065b06_28.situation = .yes ∧ e.responseScope check_9a2180065b06_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a2180065b06_28.branch e = .yes ∧
    e.record check_9a2180065b06_28.branch check_9a2180065b06_28.response = .yes :=
  documented_iff check_9a2180065b06_28 e
example : tests check_9a2180065b06_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六十二条（节选）　违反本条例第二十七条第二款、第三十四条、第三十五条、第三十七条、第五十一条第一项和第四项规定，电力供应企业无故中断供电、拒绝供电或者未在规定时间内恢复供电的，由电力行政主管部门依法给予处罚。
处罚条件及认定核对
-/
def check_65a54c721f6f_62 : Rule :=
  ⟨"违反本条例第二十七条第二款、第三十四条、第三十五条、第三十七条、第五十一条第一项和第四项规定，电力供应企业无故中断供电、拒绝供电或者未在规定时间内恢复供电的", "由电力行政主管部门依法给予处罚", .impose⟩
theorem rule_65a54c721f6f_62 (e : Evidence) :
    inspectCase check_65a54c721f6f_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65a54c721f6f_62.situation = .yes ∧ e.responseScope check_65a54c721f6f_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65a54c721f6f_62.branch e = .yes ∧
    e.record check_65a54c721f6f_62.branch check_65a54c721f6f_62.response = .yes :=
  documented_iff check_65a54c721f6f_62 e
example : tests check_65a54c721f6f_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六十九条（节选）　违反本条例第四十九条第二款、第五十一条第二项规定，自立收费项目、擅自更改收费标准或者加价收取电费的，由价格行政主管部门依法给予处罚。
处罚条件及认定核对
-/
def check_65a54c721f6f_69 : Rule :=
  ⟨"违反本条例第四十九条第二款、第五十一条第二项规定，自立收费项目、擅自更改收费标准或者加价收取电费的", "由价格行政主管部门依法给予处罚", .impose⟩
theorem rule_65a54c721f6f_69 (e : Evidence) :
    inspectCase check_65a54c721f6f_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65a54c721f6f_69.situation = .yes ∧ e.responseScope check_65a54c721f6f_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65a54c721f6f_69.branch e = .yes ∧
    e.record check_65a54c721f6f_69.branch check_65a54c721f6f_69.response = .yes :=
  documented_iff check_65a54c721f6f_69 e
example : tests check_65a54c721f6f_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十三条（节选）　滥用职权、压制科学技术发明或者合理化建议，情节严重的，由上级机关或者所在单位对直接责任人员给予行政处分。
处分对象及认定核对
-/
def check_a73b39daba73_33 : Rule :=
  ⟨"滥用职权、压制科学技术发明或者合理化建议，情节严重的", "由上级机关或者所在单位对直接责任人员给予行政处分", .discipline⟩
theorem rule_a73b39daba73_33 (e : Evidence) :
    inspectCase check_a73b39daba73_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a73b39daba73_33.situation = .yes ∧ e.responseScope check_a73b39daba73_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a73b39daba73_33.branch e = .yes ∧
    e.record check_a73b39daba73_33.branch check_a73b39daba73_33.response = .yes :=
  documented_iff check_a73b39daba73_33 e
example : tests check_a73b39daba73_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第二十八条（节选）　对无证收费、超范围收费、擅自立项收费和提高收费标准等违反物价管理规定的，由物价管理部门依照《中华人民共和国价格法》等规定给予处罚。
处罚条件及认定核对
-/
def check_55e8a2cee520_28 : Rule :=
  ⟨"对无证收费、超范围收费、擅自立项收费和提高收费标准等违反物价管理规定的", "由物价管理部门依照《中华人民共和国价格法》等规定给予处罚", .impose⟩
theorem rule_55e8a2cee520_28 (e : Evidence) :
    inspectCase check_55e8a2cee520_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_55e8a2cee520_28.situation = .yes ∧ e.responseScope check_55e8a2cee520_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_55e8a2cee520_28.branch e = .yes ∧
    e.record check_55e8a2cee520_28.branch check_55e8a2cee520_28.response = .yes :=
  documented_iff check_55e8a2cee520_28 e
example : tests check_55e8a2cee520_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
