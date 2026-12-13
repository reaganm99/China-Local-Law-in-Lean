import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第二十三条（节选）　国家工作人员在乡村清洁工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者有关机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d0d36481cb91_23 : Rule :=
  ⟨"国家工作人员在乡村清洁工作中玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者有关机关依法给予处分", .discipline⟩
theorem rule_d0d36481cb91_23 (e : Evidence) :
    inspectCase check_d0d36481cb91_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0d36481cb91_23.situation = .yes ∧ e.responseScope check_d0d36481cb91_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0d36481cb91_23.branch e = .yes ∧
    e.record check_d0d36481cb91_23.branch check_d0d36481cb91_23.response = .yes :=
  documented_iff check_d0d36481cb91_23 e
example : tests check_d0d36481cb91_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第十八条（节选）　违反本条例规定的行为，依照有关法律、法规的规定予以处罚；构成犯罪的，依法追究刑事责任；造成文物灭失、损毁的，依法承担民事责任。
处理依据转引核对
-/
def check_faceed255dce_18 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_faceed255dce_18 (e : Evidence) :
    inspectCase check_faceed255dce_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_faceed255dce_18.situation = .yes ∧ e.responseScope check_faceed255dce_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_faceed255dce_18.branch e = .yes ∧
    e.record check_faceed255dce_18.branch check_faceed255dce_18.response = .yes :=
  documented_iff check_faceed255dce_18 e
example : tests check_faceed255dce_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第二十九条（节选）　土林管理机构、承担元谋土林保护职责的州、县、乡（镇）人民政府和有关职能部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级机关依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_bbf0491bf909_29 : Rule :=
  ⟨"土林管理机构、承担元谋土林保护职责的州、县、乡（镇）人民政府和有关职能部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", "由所在单位或者上级机关依法给予行政处分", .discipline⟩
theorem rule_bbf0491bf909_29 (e : Evidence) :
    inspectCase check_bbf0491bf909_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbf0491bf909_29.situation = .yes ∧ e.responseScope check_bbf0491bf909_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbf0491bf909_29.branch e = .yes ∧
    e.record check_bbf0491bf909_29.branch check_bbf0491bf909_29.response = .yes :=
  documented_iff check_bbf0491bf909_29 e
example : tests check_bbf0491bf909_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第三十一条（节选）　违反本条例规定，对土林地貌景观造成严重破坏的，由土林管理机构责令停止违法行为，并处50万元以上100万元以下罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_bbf0491bf909_31 : Rule :=
  ⟨"违反本条例规定，对土林地貌景观造成严重破坏的", "由土林管理机构责令停止违法行为，并处50万元以上100万元以下罚款", .rectify⟩
theorem rule_bbf0491bf909_31 (e : Evidence) :
    inspectCase check_bbf0491bf909_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbf0491bf909_31.situation = .yes ∧ e.responseScope check_bbf0491bf909_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbf0491bf909_31.branch e = .yes ∧
    e.record check_bbf0491bf909_31.branch check_bbf0491bf909_31.response = .yes :=
  documented_iff check_bbf0491bf909_31 e
example : tests check_bbf0491bf909_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第三十三条（节选）　违反本条例第二十五条规定的，由土林管理机构责令停止违法行为、限期整改；拒不整改的，依法拆除，并对个人处1000元以上5000元以下罚款，对单位处2万元以上5万元以下罚款。
责令事项及前提核对
-/
def check_bbf0491bf909_33 : Rule :=
  ⟨"违反本条例第二十五条规定的", "由土林管理机构责令停止违法行为、限期整改", .rectify⟩
theorem rule_bbf0491bf909_33 (e : Evidence) :
    inspectCase check_bbf0491bf909_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbf0491bf909_33.situation = .yes ∧ e.responseScope check_bbf0491bf909_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbf0491bf909_33.branch e = .yes ∧
    e.record check_bbf0491bf909_33.branch check_bbf0491bf909_33.response = .yes :=
  documented_iff check_bbf0491bf909_33 e
example : tests check_bbf0491bf909_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二十五条（节选）　违反本条例第十七条规定的，由自然资源规划、住房城乡建设行政主管部门、城市管理综合执法机构或者乡（镇）人民政府按照职责责令限期改正；拒不改正的，处200元以上1000元以下罚款。
责令事项及前提核对
-/
def check_0425870c453e_25 : Rule :=
  ⟨"违反本条例第十七条规定的", "由自然资源规划、住房城乡建设行政主管部门、城市管理综合执法机构或者乡（镇）人民政府按照职责责令限期改正", .rectify⟩
theorem rule_0425870c453e_25 (e : Evidence) :
    inspectCase check_0425870c453e_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0425870c453e_25.situation = .yes ∧ e.responseScope check_0425870c453e_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0425870c453e_25.branch e = .yes ∧
    e.record check_0425870c453e_25.branch check_0425870c453e_25.response = .yes :=
  documented_iff check_0425870c453e_25 e
example : tests check_0425870c453e_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二十六条（节选）　违反本条例第十八条第一项至第六项规定的，由自然资源规划、住房城乡建设行政主管部门、城市管理综合执法机构或者乡（镇）人民政府按照职责责令限期改正；拒不改正的，处5000元以上2万元以下罚款。
责令事项及前提核对
-/
def check_0425870c453e_26 : Rule :=
  ⟨"违反本条例第十八条第一项至第六项规定的", "由自然资源规划、住房城乡建设行政主管部门、城市管理综合执法机构或者乡（镇）人民政府按照职责责令限期改正", .rectify⟩
theorem rule_0425870c453e_26 (e : Evidence) :
    inspectCase check_0425870c453e_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0425870c453e_26.situation = .yes ∧ e.responseScope check_0425870c453e_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0425870c453e_26.branch e = .yes ∧
    e.record check_0425870c453e_26.branch check_0425870c453e_26.response = .yes :=
  documented_iff check_0425870c453e_26 e
example : tests check_0425870c453e_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二十七条（节选）　违反本条例第十八条第七项至第九项规定的，由自然资源规划、住房城乡建设行政主管部门、城市管理综合执法机构或者乡（镇）人民政府按照职责责令改正。
责令事项及前提核对
-/
def check_0425870c453e_27 : Rule :=
  ⟨"违反本条例第十八条第七项至第九项规定的", "由自然资源规划、住房城乡建设行政主管部门、城市管理综合执法机构或者乡（镇）人民政府按照职责责令改正", .rectify⟩
theorem rule_0425870c453e_27 (e : Evidence) :
    inspectCase check_0425870c453e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0425870c453e_27.situation = .yes ∧ e.responseScope check_0425870c453e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0425870c453e_27.branch e = .yes ∧
    e.record check_0425870c453e_27.branch check_0425870c453e_27.response = .yes :=
  documented_iff check_0425870c453e_27 e
example : tests check_0425870c453e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二十八条（节选）　违反本条例第十九条规定的，由自然资源规划行政主管部门或者乡（镇）人民政府按照职责责令限期改正；拒不改正的，可以对建设单位处1万元以上5万元以下的罚款。
责令事项及前提核对
-/
def check_0425870c453e_28 : Rule :=
  ⟨"违反本条例第十九条规定的", "由自然资源规划行政主管部门或者乡（镇）人民政府按照职责责令限期改正", .rectify⟩
theorem rule_0425870c453e_28 (e : Evidence) :
    inspectCase check_0425870c453e_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0425870c453e_28.situation = .yes ∧ e.responseScope check_0425870c453e_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0425870c453e_28.branch e = .yes ∧
    e.record check_0425870c453e_28.branch check_0425870c453e_28.response = .yes :=
  documented_iff check_0425870c453e_28 e
example : tests check_0425870c453e_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二十九条（节选）　违反本条例第二十条规定的，由住房城乡建设行政主管部门或者乡（镇）人民政府按照职责责令限期恢复；拒不恢复的，可以指定有恢复能力的单位代为恢复，所需费用由责任者承担，并处2000元以上1万元以下罚款；情节严重的，处1万元以上5万元以下罚款。
责令事项及前提核对
-/
def check_0425870c453e_29 : Rule :=
  ⟨"违反本条例第二十条规定的", "由住房城乡建设行政主管部门或者乡（镇）人民政府按照职责责令限期恢复", .rectify⟩
theorem rule_0425870c453e_29 (e : Evidence) :
    inspectCase check_0425870c453e_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0425870c453e_29.situation = .yes ∧ e.responseScope check_0425870c453e_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0425870c453e_29.branch e = .yes ∧
    e.record check_0425870c453e_29.branch check_0425870c453e_29.response = .yes :=
  documented_iff check_0425870c453e_29 e
example : tests check_0425870c453e_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第三十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_0425870c453e_30 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0425870c453e_30 (e : Evidence) :
    inspectCase check_0425870c453e_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0425870c453e_30.situation = .yes ∧ e.responseScope check_0425870c453e_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0425870c453e_30.branch e = .yes ∧
    e.record check_0425870c453e_30.branch check_0425870c453e_30.response = .yes :=
  documented_iff check_0425870c453e_30 e
example : tests check_0425870c453e_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五十一条（节选）　逾期不领取的，参照处理查封、扣押物品的相关规定进行处理。
处理依据转引核对
-/
def check_64ed5c446ae3_51 : Rule :=
  ⟨"逾期不领取的", "参照处理查封、扣押物品的相关规定进行处理", .refer⟩
theorem rule_64ed5c446ae3_51 (e : Evidence) :
    inspectCase check_64ed5c446ae3_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64ed5c446ae3_51.situation = .yes ∧ e.responseScope check_64ed5c446ae3_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64ed5c446ae3_51.branch e = .yes ∧
    e.record check_64ed5c446ae3_51.branch check_64ed5c446ae3_51.response = .yes :=
  documented_iff check_64ed5c446ae3_51 e
example : tests check_64ed5c446ae3_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五十四条（节选）　国家机关及其工作人员在城乡规划、建设、管理工作中玩忽职守、滥用职权、徇私舞弊情节较轻的，由所在单位、上级主管部门或者有关部门责令改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_64ed5c446ae3_54 : Rule :=
  ⟨"国家机关及其工作人员在城乡规划、建设、管理工作中玩忽职守、滥用职权、徇私舞弊情节较轻的", "由所在单位、上级主管部门或者有关部门责令改正、通报批评", .rectify⟩
theorem rule_64ed5c446ae3_54 (e : Evidence) :
    inspectCase check_64ed5c446ae3_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64ed5c446ae3_54.situation = .yes ∧ e.responseScope check_64ed5c446ae3_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64ed5c446ae3_54.branch e = .yes ∧
    e.record check_64ed5c446ae3_54.branch check_64ed5c446ae3_54.response = .yes :=
  documented_iff check_64ed5c446ae3_54 e
example : tests check_64ed5c446ae3_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五十八条（节选）　违反本条例第三十九条第一项、第四项规定的，由环境保护行政主管部门责令限期改正；逾期不改的，处500元以上2000元以下罚款；情节严重的，处5000元以上2万元以下罚款。
责令事项及前提核对
-/
def check_64ed5c446ae3_58 : Rule :=
  ⟨"违反本条例第三十九条第一项、第四项规定的", "由环境保护行政主管部门责令限期改正", .rectify⟩
theorem rule_64ed5c446ae3_58 (e : Evidence) :
    inspectCase check_64ed5c446ae3_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64ed5c446ae3_58.situation = .yes ∧ e.responseScope check_64ed5c446ae3_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64ed5c446ae3_58.branch e = .yes ∧
    e.record check_64ed5c446ae3_58.branch check_64ed5c446ae3_58.response = .yes :=
  documented_iff check_64ed5c446ae3_58 e
example : tests check_64ed5c446ae3_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第五十九条（节选）　违反本条例第四十七条规定，向违法建设当事人提供水、电、商品混凝土等商品和建设施工服务的，由查处机关责令改正，没收违法所得，并对单位处5000元以上2万元以下罚款，对个人处1000元以上5000元以下罚款；拒不改正的，对单位处2万元以上10万元以下罚款，对个人处1万元以上5万元以下罚款。
责令事项及前提核对
-/
def check_64ed5c446ae3_59 : Rule :=
  ⟨"违反本条例第四十七条规定，向违法建设当事人提供水、电、商品混凝土等商品和建设施工服务的", "由查处机关责令改正，没收违法所得，并对单位处5000元以上2万元以下罚款，对个人处1000元以上5000元以下罚款", .rectify⟩
theorem rule_64ed5c446ae3_59 (e : Evidence) :
    inspectCase check_64ed5c446ae3_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64ed5c446ae3_59.situation = .yes ∧ e.responseScope check_64ed5c446ae3_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64ed5c446ae3_59.branch e = .yes ∧
    e.record check_64ed5c446ae3_59.branch check_64ed5c446ae3_59.response = .yes :=
  documented_iff check_64ed5c446ae3_59 e
example : tests check_64ed5c446ae3_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第三十二条（节选）　违反本条例规定的行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_5982e5ac7c04_32 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_5982e5ac7c04_32 (e : Evidence) :
    inspectCase check_5982e5ac7c04_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5982e5ac7c04_32.situation = .yes ∧ e.responseScope check_5982e5ac7c04_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5982e5ac7c04_32.branch e = .yes ∧
    e.record check_5982e5ac7c04_32.branch check_5982e5ac7c04_32.response = .yes :=
  documented_iff check_5982e5ac7c04_32 e
example : tests check_5982e5ac7c04_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第三十四条（节选）　国家机关及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_5982e5ac7c04_34 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_5982e5ac7c04_34 (e : Evidence) :
    inspectCase check_5982e5ac7c04_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5982e5ac7c04_34.situation = .yes ∧ e.responseScope check_5982e5ac7c04_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5982e5ac7c04_34.branch e = .yes ∧
    e.record check_5982e5ac7c04_34.branch check_5982e5ac7c04_34.response = .yes :=
  documented_iff check_5982e5ac7c04_34 e
example : tests check_5982e5ac7c04_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第三十三条（节选）　违反本条例第二十二条第二项至第五项规定的，由住房城乡建设主管部门责令停止违法行为，限期恢复原状，可以并处100元以上1000元以下罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_bb2e60a752e5_33 : Rule :=
  ⟨"违反本条例第二十二条第二项至第五项规定的", "由住房城乡建设主管部门责令停止违法行为，限期恢复原状，可以并处100元以上1000元以下罚款", .rectify⟩
theorem rule_bb2e60a752e5_33 (e : Evidence) :
    inspectCase check_bb2e60a752e5_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb2e60a752e5_33.situation = .yes ∧ e.responseScope check_bb2e60a752e5_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb2e60a752e5_33.branch e = .yes ∧
    e.record check_bb2e60a752e5_33.branch check_bb2e60a752e5_33.response = .yes :=
  documented_iff check_bb2e60a752e5_33 e
example : tests check_bb2e60a752e5_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第三十四条（节选）　违反本条例规定，擅自移动或者损坏河湖岸线界桩、公告牌等标识的，由水行政主管部门责令停止违法行为，限期恢复原状，可以并处500元以上1000元以下罚款。
责令事项及前提核对
-/
def check_bb2e60a752e5_34 : Rule :=
  ⟨"违反本条例规定，擅自移动或者损坏河湖岸线界桩、公告牌等标识的", "由水行政主管部门责令停止违法行为，限期恢复原状，可以并处500元以上1000元以下罚款", .rectify⟩
theorem rule_bb2e60a752e5_34 (e : Evidence) :
    inspectCase check_bb2e60a752e5_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb2e60a752e5_34.situation = .yes ∧ e.responseScope check_bb2e60a752e5_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb2e60a752e5_34.branch e = .yes ∧
    e.record check_bb2e60a752e5_34.branch check_bb2e60a752e5_34.response = .yes :=
  documented_iff check_bb2e60a752e5_34 e
example : tests check_bb2e60a752e5_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_bb2e60a752e5_35 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_bb2e60a752e5_35 (e : Evidence) :
    inspectCase check_bb2e60a752e5_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb2e60a752e5_35.situation = .yes ∧ e.responseScope check_bb2e60a752e5_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb2e60a752e5_35.branch e = .yes ∧
    e.record check_bb2e60a752e5_35.branch check_bb2e60a752e5_35.response = .yes :=
  documented_iff check_bb2e60a752e5_35 e
example : tests check_bb2e60a752e5_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
