import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第七十条（节选）　各级人民政府及有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处理依据转引核对
-/
def check_c19e42ea53c4_70 : Rule :=
  ⟨"各级人民政府及有关部门在乡村振兴促进工作中不履行或者不正确履行职责的", "依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分", .refer⟩
theorem rule_c19e42ea53c4_70 (e : Evidence) :
    inspectCase check_c19e42ea53c4_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c19e42ea53c4_70.situation = .yes ∧ e.responseScope check_c19e42ea53c4_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c19e42ea53c4_70.branch e = .yes ∧
    e.record check_c19e42ea53c4_70.branch check_c19e42ea53c4_70.response = .yes :=
  documented_iff check_c19e42ea53c4_70 e
example : tests check_c19e42ea53c4_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_8c9d85b768dd_38 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_8c9d85b768dd_38 (e : Evidence) :
    inspectCase check_8c9d85b768dd_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c9d85b768dd_38.situation = .yes ∧ e.responseScope check_8c9d85b768dd_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c9d85b768dd_38.branch e = .yes ∧
    e.record check_8c9d85b768dd_38.branch check_8c9d85b768dd_38.response = .yes :=
  documented_iff check_8c9d85b768dd_38 e
example : tests check_8c9d85b768dd_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三十九条（节选）　违反本条例规定，交通运输主管部门、交通运输综合行政执法机构及其执法人员不履行或者不正确履行职责造成不良影响或者严重后果的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8c9d85b768dd_39 : Rule :=
  ⟨"违反本条例规定，交通运输主管部门、交通运输综合行政执法机构及其执法人员不履行或者不正确履行职责造成不良影响或者严重后果的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_8c9d85b768dd_39 (e : Evidence) :
    inspectCase check_8c9d85b768dd_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c9d85b768dd_39.situation = .yes ∧ e.responseScope check_8c9d85b768dd_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c9d85b768dd_39.branch e = .yes ∧
    e.record check_8c9d85b768dd_39.branch check_8c9d85b768dd_39.response = .yes :=
  documented_iff check_8c9d85b768dd_39 e
example : tests check_8c9d85b768dd_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五十八条（节选）　单位违反本条例规定，不履行协助人口与计划生育管理义务的，由本级人民政府责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_d5e54530b5b8_58 : Rule :=
  ⟨"单位违反本条例规定，不履行协助人口与计划生育管理义务的", "由本级人民政府责令改正", .rectify⟩
theorem rule_d5e54530b5b8_58 (e : Evidence) :
    inspectCase check_d5e54530b5b8_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e54530b5b8_58.situation = .yes ∧ e.responseScope check_d5e54530b5b8_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e54530b5b8_58.branch e = .yes ∧
    e.record check_d5e54530b5b8_58.branch check_d5e54530b5b8_58.response = .yes :=
  documented_iff check_d5e54530b5b8_58 e
example : tests check_d5e54530b5b8_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三十九条（节选）　广告经营者、广告发布者违反本条例第二十五条规定，发布虚假广告，致使应聘人员的合法权益受到损害的，应当依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_16809ba9a83b_39 : Rule :=
  ⟨"广告经营者、广告发布者违反本条例第二十五条规定，发布虚假广告，致使应聘人员的合法权益受到损害的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_16809ba9a83b_39 (e : Evidence) :
    inspectCase check_16809ba9a83b_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16809ba9a83b_39.situation = .yes ∧ e.responseScope check_16809ba9a83b_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16809ba9a83b_39.branch e = .yes ∧
    e.record check_16809ba9a83b_39.branch check_16809ba9a83b_39.response = .yes :=
  documented_iff check_16809ba9a83b_39 e
example : tests check_16809ba9a83b_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第四十条（节选）　因欺诈行为，给应聘人员造成损失的，应当依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_16809ba9a83b_40 : Rule :=
  ⟨"因欺诈行为，给应聘人员造成损失的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_16809ba9a83b_40 (e : Evidence) :
    inspectCase check_16809ba9a83b_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16809ba9a83b_40.situation = .yes ∧ e.responseScope check_16809ba9a83b_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16809ba9a83b_40.branch e = .yes ∧
    e.record check_16809ba9a83b_40.branch check_16809ba9a83b_40.response = .yes :=
  documented_iff check_16809ba9a83b_40 e
example : tests check_16809ba9a83b_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第四十三条（节选）　人力资源社会保障行政部门的工作人员在人才市场服务管理工作中滥用职权、徇私舞弊、玩忽职守，侵犯人才、用人单位和人才中介服务机构合法权益的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_16809ba9a83b_43 : Rule :=
  ⟨"人力资源社会保障行政部门的工作人员在人才市场服务管理工作中滥用职权、徇私舞弊、玩忽职守，侵犯人才、用人单位和人才中介服务机构合法权益的", "依法给予处分", .discipline⟩
theorem rule_16809ba9a83b_43 (e : Evidence) :
    inspectCase check_16809ba9a83b_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16809ba9a83b_43.situation = .yes ∧ e.responseScope check_16809ba9a83b_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16809ba9a83b_43.branch e = .yes ∧
    e.record check_16809ba9a83b_43.branch check_16809ba9a83b_43.response = .yes :=
  documented_iff check_16809ba9a83b_43 e
example : tests check_16809ba9a83b_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第三十一条（节选）　人才工作主管部门和其他国家机关及其工作人员，在人才资源开发工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_6375452b8989_31 : Rule :=
  ⟨"人才工作主管部门和其他国家机关及其工作人员，在人才资源开发工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_6375452b8989_31 (e : Evidence) :
    inspectCase check_6375452b8989_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6375452b8989_31.situation = .yes ∧ e.responseScope check_6375452b8989_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6375452b8989_31.branch e = .yes ∧
    e.record check_6375452b8989_31.branch check_6375452b8989_31.response = .yes :=
  documented_iff check_6375452b8989_31 e
example : tests check_6375452b8989_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第二十四条（节选）　常务委员会组成人员违法违纪的，依照法律和有关规定作出处理。
处理依据转引核对
-/
def check_f1655069e720_24 : Rule :=
  ⟨"常务委员会组成人员违法违纪的", "依照法律和有关规定作出处理", .refer⟩
theorem rule_f1655069e720_24 (e : Evidence) :
    inspectCase check_f1655069e720_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1655069e720_24.situation = .yes ∧ e.responseScope check_f1655069e720_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1655069e720_24.branch e = .yes ∧
    e.record check_f1655069e720_24.branch check_f1655069e720_24.response = .yes :=
  documented_iff check_f1655069e720_24 e
example : tests check_f1655069e720_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十四条（节选）　违反本条例规定的行为，相关法律、法规另有规定的，依照其规定处罚。
处理依据转引核对
-/
def check_3496d91579d0_34 : Rule :=
  ⟨"违反本条例规定的行为，相关法律、法规另有规定的", "依照其规定处罚", .refer⟩
theorem rule_3496d91579d0_34 (e : Evidence) :
    inspectCase check_3496d91579d0_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3496d91579d0_34.situation = .yes ∧ e.responseScope check_3496d91579d0_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3496d91579d0_34.branch e = .yes ∧
    e.record check_3496d91579d0_34.branch check_3496d91579d0_34.response = .yes :=
  documented_iff check_3496d91579d0_34 e
example : tests check_3496d91579d0_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十八条（节选）　企业法定代表人、经营管理者违反本条例规定，对依法行使企业民主管理职权的职工代表、职工工资协商代表、职工董事、职工监事和工会工作人员无正当理由调动工作岗位、解除劳动合同的，由县级以上人民政府人力资源和社会保障行政主管部门责令改正,依法处理；给职工造成损害的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_aa984d44aca1_38 : Rule :=
  ⟨"企业法定代表人、经营管理者违反本条例规定，对依法行使企业民主管理职权的职工代表、职工工资协商代表、职工董事、职工监事和工会工作人员无正当理由调动工作岗位、解除劳动合同的", "由县级以上人民政府人力资源和社会保障行政主管部门责令改正,依法处理", .rectify⟩
theorem rule_aa984d44aca1_38 (e : Evidence) :
    inspectCase check_aa984d44aca1_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa984d44aca1_38.situation = .yes ∧ e.responseScope check_aa984d44aca1_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa984d44aca1_38.branch e = .yes ∧
    e.record check_aa984d44aca1_38.branch check_aa984d44aca1_38.response = .yes :=
  documented_iff check_aa984d44aca1_38 e
example : tests check_aa984d44aca1_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第四十条（节选）　违反本条例规定，人力资源和社会保障等有关部门及其工作人员滥用职权、玩忽职守、失职渎职、徇私舞弊的，由其所在单位或者上级主管部门对直接负责的主管人员及其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_aa984d44aca1_40 : Rule :=
  ⟨"违反本条例规定，人力资源和社会保障等有关部门及其工作人员滥用职权、玩忽职守、失职渎职、徇私舞弊的", "由其所在单位或者上级主管部门对直接负责的主管人员及其他责任人员依法给予处分", .discipline⟩
theorem rule_aa984d44aca1_40 (e : Evidence) :
    inspectCase check_aa984d44aca1_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa984d44aca1_40.situation = .yes ∧ e.responseScope check_aa984d44aca1_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa984d44aca1_40.branch e = .yes ∧
    e.record check_aa984d44aca1_40.branch check_aa984d44aca1_40.response = .yes :=
  documented_iff check_aa984d44aca1_40 e
example : tests check_aa984d44aca1_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六十八条（节选）　公用企事业单位、中介机构和行业协会商会违反本条例规定，损害营商环境的，依照有关法律、法规规定，追究法律责任。
处理依据转引核对
-/
def check_5c38f80eb4a8_68 : Rule :=
  ⟨"公用企事业单位、中介机构和行业协会商会违反本条例规定，损害营商环境的", "依照有关法律、法规规定，追究法律责任", .refer⟩
theorem rule_5c38f80eb4a8_68 (e : Evidence) :
    inspectCase check_5c38f80eb4a8_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c38f80eb4a8_68.situation = .yes ∧ e.responseScope check_5c38f80eb4a8_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c38f80eb4a8_68.branch e = .yes ∧
    e.record check_5c38f80eb4a8_68.branch check_5c38f80eb4a8_68.response = .yes :=
  documented_iff check_5c38f80eb4a8_68 e
example : tests check_5c38f80eb4a8_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十八条（节选）　国家工作人员在体育工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d998ad322815_58 : Rule :=
  ⟨"国家工作人员在体育工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_d998ad322815_58 (e : Evidence) :
    inspectCase check_d998ad322815_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d998ad322815_58.situation = .yes ∧ e.responseScope check_d998ad322815_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d998ad322815_58.branch e = .yes ∧
    e.record check_d998ad322815_58.branch check_d998ad322815_58.response = .yes :=
  documented_iff check_d998ad322815_58 e
example : tests check_d998ad322815_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十九条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_d998ad322815_59 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_d998ad322815_59 (e : Evidence) :
    inspectCase check_d998ad322815_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d998ad322815_59.situation = .yes ∧ e.responseScope check_d998ad322815_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d998ad322815_59.branch e = .yes ∧
    e.record check_d998ad322815_59.branch check_d998ad322815_59.response = .yes :=
  documented_iff check_d998ad322815_59 e
example : tests check_d998ad322815_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_99fc5d1f9424_50 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_99fc5d1f9424_50 (e : Evidence) :
    inspectCase check_99fc5d1f9424_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99fc5d1f9424_50.situation = .yes ∧ e.responseScope check_99fc5d1f9424_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99fc5d1f9424_50.branch e = .yes ∧
    e.record check_99fc5d1f9424_50.branch check_99fc5d1f9424_50.response = .yes :=
  documented_iff check_99fc5d1f9424_50 e
example : tests check_99fc5d1f9424_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十一条（节选）　未取得供热经营许可证从事供热经营活动的，由供热主管部门责令停止违法行为，处以五万元以上十万元以下罚款；有违法所得的，没收违法所得。
责令事项及前提核对
-/
def check_99fc5d1f9424_51 : Rule :=
  ⟨"未取得供热经营许可证从事供热经营活动的", "由供热主管部门责令停止违法行为，处以五万元以上十万元以下罚款", .rectify⟩
theorem rule_99fc5d1f9424_51 (e : Evidence) :
    inspectCase check_99fc5d1f9424_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99fc5d1f9424_51.situation = .yes ∧ e.responseScope check_99fc5d1f9424_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99fc5d1f9424_51.branch e = .yes ∧
    e.record check_99fc5d1f9424_51.branch check_99fc5d1f9424_51.response = .yes :=
  documented_iff check_99fc5d1f9424_51 e
example : tests check_99fc5d1f9424_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十二条（节选）　供热单位擅自退出或者部分退出供热经营活动的，由供热主管部门责令停止违法行为，处以十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_99fc5d1f9424_52 : Rule :=
  ⟨"供热单位擅自退出或者部分退出供热经营活动的", "由供热主管部门责令停止违法行为，处以十万元以上五十万元以下罚款", .rectify⟩
theorem rule_99fc5d1f9424_52 (e : Evidence) :
    inspectCase check_99fc5d1f9424_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99fc5d1f9424_52.situation = .yes ∧ e.responseScope check_99fc5d1f9424_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99fc5d1f9424_52.branch e = .yes ∧
    e.record check_99fc5d1f9424_52.branch check_99fc5d1f9424_52.response = .yes :=
  documented_iff check_99fc5d1f9424_52 e
example : tests check_99fc5d1f9424_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十三条（节选）　热源单位向供热单位提供的热源负荷不符合供热质量要求，造成供热质量不合格的，由供热主管部门责令限期改正，处以一万元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_99fc5d1f9424_53 : Rule :=
  ⟨"热源单位向供热单位提供的热源负荷不符合供热质量要求，造成供热质量不合格的", "由供热主管部门责令限期改正，处以一万元以上三万元以下罚款", .rectify⟩
theorem rule_99fc5d1f9424_53 (e : Evidence) :
    inspectCase check_99fc5d1f9424_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99fc5d1f9424_53.situation = .yes ∧ e.responseScope check_99fc5d1f9424_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99fc5d1f9424_53.branch e = .yes ∧
    e.record check_99fc5d1f9424_53.branch check_99fc5d1f9424_53.response = .yes :=
  documented_iff check_99fc5d1f9424_53 e
example : tests check_99fc5d1f9424_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十六条（节选）　热用户取用供热系统内热水，连接、隔断供热设施，擅自改动供热管线、增设散热器或者改变用热性质，擅自安装、修改、更换热水循环装置或者放水装置，擅自移动、关闭、拆除用热计量装置、铅封，以及有其他损害供热设施或者影响供热质量行为的，由供热主管部门责令改正；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_99fc5d1f9424_56 : Rule :=
  ⟨"热用户取用供热系统内热水，连接、隔断供热设施，擅自改动供热管线、增设散热器或者改变用热性质，擅自安装、修改、更换热水循环装置或者放水装置，擅自移动、关闭、拆除用热计量装置、铅封，以及有其他损害供热设施或者影响供热质量行为的", "由供热主管部门责令改正", .rectify⟩
theorem rule_99fc5d1f9424_56 (e : Evidence) :
    inspectCase check_99fc5d1f9424_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99fc5d1f9424_56.situation = .yes ∧ e.responseScope check_99fc5d1f9424_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99fc5d1f9424_56.branch e = .yes ∧
    e.record check_99fc5d1f9424_56.branch check_99fc5d1f9424_56.response = .yes :=
  documented_iff check_99fc5d1f9424_56 e
example : tests check_99fc5d1f9424_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十七条（节选）　建设单位在供热设施保修期内未履行维护、管理义务影响供热的，由供热主管部门责令限期改正；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_99fc5d1f9424_57 : Rule :=
  ⟨"建设单位在供热设施保修期内未履行维护、管理义务影响供热的", "由供热主管部门责令限期改正", .rectify⟩
theorem rule_99fc5d1f9424_57 (e : Evidence) :
    inspectCase check_99fc5d1f9424_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99fc5d1f9424_57.situation = .yes ∧ e.responseScope check_99fc5d1f9424_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99fc5d1f9424_57.branch e = .yes ∧
    e.record check_99fc5d1f9424_57.branch check_99fc5d1f9424_57.response = .yes :=
  documented_iff check_99fc5d1f9424_57 e
example : tests check_99fc5d1f9424_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十二条（节选）　违反本条例第十三条第二款规定的，由相关有权机关责令改正，对直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_83a6481c4672_42 : Rule :=
  ⟨"违反本条例第十三条第二款规定的", "由相关有权机关责令改正，对直接负责的主管人员和其他责任人员依法给予处分", .rectify⟩
theorem rule_83a6481c4672_42 (e : Evidence) :
    inspectCase check_83a6481c4672_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83a6481c4672_42.situation = .yes ∧ e.responseScope check_83a6481c4672_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83a6481c4672_42.branch e = .yes ∧
    e.record check_83a6481c4672_42.branch check_83a6481c4672_42.response = .yes :=
  documented_iff check_83a6481c4672_42 e
example : tests check_83a6481c4672_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十四条（节选）　违反本条例第十九条第二款规定的，由县级以上人民政府电力行政主管部门责令改正，并处供电电费五倍罚款。
责令事项及前提核对
-/
def check_83a6481c4672_44 : Rule :=
  ⟨"违反本条例第十九条第二款规定的", "由县级以上人民政府电力行政主管部门责令改正，并处供电电费五倍罚款", .rectify⟩
theorem rule_83a6481c4672_44 (e : Evidence) :
    inspectCase check_83a6481c4672_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83a6481c4672_44.situation = .yes ∧ e.responseScope check_83a6481c4672_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83a6481c4672_44.branch e = .yes ∧
    e.record check_83a6481c4672_44.branch check_83a6481c4672_44.response = .yes :=
  documented_iff check_83a6481c4672_44 e
example : tests check_83a6481c4672_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十五条（节选）　违反本条例第二十八条第四项规定的，由县级以上人民政府电力行政主管部门责令限期改正；拒不改正的，处以一万元以上两万元以下罚款。
责令事项及前提核对
-/
def check_83a6481c4672_45 : Rule :=
  ⟨"违反本条例第二十八条第四项规定的", "由县级以上人民政府电力行政主管部门责令限期改正", .rectify⟩
theorem rule_83a6481c4672_45 (e : Evidence) :
    inspectCase check_83a6481c4672_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83a6481c4672_45.situation = .yes ∧ e.responseScope check_83a6481c4672_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83a6481c4672_45.branch e = .yes ∧
    e.record check_83a6481c4672_45.branch check_83a6481c4672_45.response = .yes :=
  documented_iff check_83a6481c4672_45 e
example : tests check_83a6481c4672_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十七条（节选）　违反本条例第三十三条第一项规定的，由县级以上人民政府电力行政主管部门责令改正；拒不改正的，处以五千元以上三万元以下罚款。
责令事项及前提核对
-/
def check_83a6481c4672_47 : Rule :=
  ⟨"违反本条例第三十三条第一项规定的", "由县级以上人民政府电力行政主管部门责令改正", .rectify⟩
theorem rule_83a6481c4672_47 (e : Evidence) :
    inspectCase check_83a6481c4672_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83a6481c4672_47.situation = .yes ∧ e.responseScope check_83a6481c4672_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83a6481c4672_47.branch e = .yes ∧
    e.record check_83a6481c4672_47.branch check_83a6481c4672_47.response = .yes :=
  documented_iff check_83a6481c4672_47 e
example : tests check_83a6481c4672_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十八条（节选）　违反本条例第三十四条第二款规定的，由县级以上人民政府市场监督管理部门责令改正，没收违法所得，并处违法所得一倍以上五倍以下罚款。
责令事项及前提核对
-/
def check_83a6481c4672_48 : Rule :=
  ⟨"违反本条例第三十四条第二款规定的", "由县级以上人民政府市场监督管理部门责令改正，没收违法所得，并处违法所得一倍以上五倍以下罚款", .rectify⟩
theorem rule_83a6481c4672_48 (e : Evidence) :
    inspectCase check_83a6481c4672_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83a6481c4672_48.situation = .yes ∧ e.responseScope check_83a6481c4672_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83a6481c4672_48.branch e = .yes ∧
    e.record check_83a6481c4672_48.branch check_83a6481c4672_48.response = .yes :=
  documented_iff check_83a6481c4672_48 e
example : tests check_83a6481c4672_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十九条（节选）　电力行政主管部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，由相关有权机关给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_83a6481c4672_49 : Rule :=
  ⟨"电力行政主管部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", "由相关有权机关给予处分", .discipline⟩
theorem rule_83a6481c4672_49 (e : Evidence) :
    inspectCase check_83a6481c4672_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83a6481c4672_49.situation = .yes ∧ e.responseScope check_83a6481c4672_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83a6481c4672_49.branch e = .yes ∧
    e.record check_83a6481c4672_49.branch check_83a6481c4672_49.response = .yes :=
  documented_iff check_83a6481c4672_49 e
example : tests check_83a6481c4672_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_5b27dbb86639_39 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_5b27dbb86639_39 (e : Evidence) :
    inspectCase check_5b27dbb86639_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5b27dbb86639_39.situation = .yes ∧ e.responseScope check_5b27dbb86639_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5b27dbb86639_39.branch e = .yes ∧
    e.record check_5b27dbb86639_39.branch check_5b27dbb86639_39.response = .yes :=
  documented_iff check_5b27dbb86639_39 e
example : tests check_5b27dbb86639_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_5b27dbb86639_43 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5b27dbb86639_43 (e : Evidence) :
    inspectCase check_5b27dbb86639_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5b27dbb86639_43.situation = .yes ∧ e.responseScope check_5b27dbb86639_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5b27dbb86639_43.branch e = .yes ∧
    e.record check_5b27dbb86639_43.branch check_5b27dbb86639_43.response = .yes :=
  documented_iff check_5b27dbb86639_43 e
example : tests check_5b27dbb86639_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第三十条（节选）　经营者违反本条例，损害消费者权益，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_3bcca7453f14_30 : Rule :=
  ⟨"经营者违反本条例，损害消费者权益，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_3bcca7453f14_30 (e : Evidence) :
    inspectCase check_3bcca7453f14_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bcca7453f14_30.situation = .yes ∧ e.responseScope check_3bcca7453f14_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bcca7453f14_30.branch e = .yes ∧
    e.record check_3bcca7453f14_30.branch check_3bcca7453f14_30.response = .yes :=
  documented_iff check_3bcca7453f14_30 e
example : tests check_3bcca7453f14_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_c500cf2f13d9_53 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_c500cf2f13d9_53 (e : Evidence) :
    inspectCase check_c500cf2f13d9_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c500cf2f13d9_53.situation = .yes ∧ e.responseScope check_c500cf2f13d9_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c500cf2f13d9_53.branch e = .yes ∧
    e.record check_c500cf2f13d9_53.branch check_c500cf2f13d9_53.response = .yes :=
  documented_iff check_c500cf2f13d9_53 e
example : tests check_c500cf2f13d9_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第四十条（节选）　违反本条例规定，法律、行政法规已有处罚的，从其规定。
处理依据转引核对
-/
def check_84a55c1379d8_40 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有处罚的", "从其规定", .refer⟩
theorem rule_84a55c1379d8_40 (e : Evidence) :
    inspectCase check_84a55c1379d8_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84a55c1379d8_40.situation = .yes ∧ e.responseScope check_84a55c1379d8_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84a55c1379d8_40.branch e = .yes ∧
    e.record check_84a55c1379d8_40.branch check_84a55c1379d8_40.response = .yes :=
  documented_iff check_84a55c1379d8_40 e
example : tests check_84a55c1379d8_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第四十一条（节选）　公证机构及其公证员因过错给当事人、公证事项的利害关系人造成损失的，由公证机构承担相应的赔偿责任；公证机构赔偿后，可以向有故意或者重大过失的公证员追偿。
赔偿和致损归属核对
-/
def check_84a55c1379d8_41 : Rule :=
  ⟨"公证机构及其公证员因过错给当事人、公证事项的利害关系人造成损失的", "由公证机构承担相应的赔偿责任", .compensate⟩
theorem rule_84a55c1379d8_41 (e : Evidence) :
    inspectCase check_84a55c1379d8_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84a55c1379d8_41.situation = .yes ∧ e.responseScope check_84a55c1379d8_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84a55c1379d8_41.branch e = .yes ∧
    e.record check_84a55c1379d8_41.branch check_84a55c1379d8_41.response = .yes :=
  documented_iff check_84a55c1379d8_41 e
example : tests check_84a55c1379d8_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第四十二条（节选）　县级以上人民政府司法行政部门及其工作人员在公证监督管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_84a55c1379d8_42 : Rule :=
  ⟨"县级以上人民政府司法行政部门及其工作人员在公证监督管理工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_84a55c1379d8_42 (e : Evidence) :
    inspectCase check_84a55c1379d8_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84a55c1379d8_42.situation = .yes ∧ e.responseScope check_84a55c1379d8_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84a55c1379d8_42.branch e = .yes ∧
    e.record check_84a55c1379d8_42.branch check_84a55c1379d8_42.response = .yes :=
  documented_iff check_84a55c1379d8_42 e
example : tests check_84a55c1379d8_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第三十九条（节选）　违反本条例第二十二条规定，在公路用地范围内，设置公路标志以外的其他标志的，由交通运输综合执法机构责令限期拆除，可以处二万元以下的罚款；逾期不拆除的，由交通运输综合执法机构拆除，有关费用由设置者负担。
责令事项及前提核对
-/
def check_1db3dfbe6d54_39 : Rule :=
  ⟨"违反本条例第二十二条规定，在公路用地范围内，设置公路标志以外的其他标志的", "由交通运输综合执法机构责令限期拆除，可以处二万元以下的罚款", .rectify⟩
theorem rule_1db3dfbe6d54_39 (e : Evidence) :
    inspectCase check_1db3dfbe6d54_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1db3dfbe6d54_39.situation = .yes ∧ e.responseScope check_1db3dfbe6d54_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1db3dfbe6d54_39.branch e = .yes ∧
    e.record check_1db3dfbe6d54_39.branch check_1db3dfbe6d54_39.response = .yes :=
  documented_iff check_1db3dfbe6d54_39 e
example : tests check_1db3dfbe6d54_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十条（节选）　违反本条例第二十三条规定，未经批准在公路上增设平面交叉道口的，由交通运输综合执法机构责令恢复原状，处五万元以下的罚款。
责令事项及前提核对
-/
def check_1db3dfbe6d54_40 : Rule :=
  ⟨"违反本条例第二十三条规定，未经批准在公路上增设平面交叉道口的", "由交通运输综合执法机构责令恢复原状，处五万元以下的罚款", .rectify⟩
theorem rule_1db3dfbe6d54_40 (e : Evidence) :
    inspectCase check_1db3dfbe6d54_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1db3dfbe6d54_40.situation = .yes ∧ e.responseScope check_1db3dfbe6d54_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1db3dfbe6d54_40.branch e = .yes ∧
    e.record check_1db3dfbe6d54_40.branch check_1db3dfbe6d54_40.response = .yes :=
  documented_iff check_1db3dfbe6d54_40 e
example : tests check_1db3dfbe6d54_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十一条（节选）　违反本条例第二十五条规定，造成公路损坏未报告的，由交通运输综合执法机构处一千元以下的罚款。
处罚条件及认定核对
-/
def check_1db3dfbe6d54_41 : Rule :=
  ⟨"违反本条例第二十五条规定，造成公路损坏未报告的", "由交通运输综合执法机构处一千元以下的罚款", .impose⟩
theorem rule_1db3dfbe6d54_41 (e : Evidence) :
    inspectCase check_1db3dfbe6d54_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1db3dfbe6d54_41.situation = .yes ∧ e.responseScope check_1db3dfbe6d54_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1db3dfbe6d54_41.branch e = .yes ∧
    e.record check_1db3dfbe6d54_41.branch check_1db3dfbe6d54_41.response = .yes :=
  documented_iff check_1db3dfbe6d54_41 e
example : tests check_1db3dfbe6d54_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十二条（节选）　违反本条例第二十九条规定，在公路建筑控制区内修建建筑物、地面构筑物或者其他工程设施的，由交通运输综合执法机构责令限期拆除，并可以处五万元以下的罚款。
责令事项及前提核对
-/
def check_1db3dfbe6d54_42 : Rule :=
  ⟨"违反本条例第二十九条规定，在公路建筑控制区内修建建筑物、地面构筑物或者其他工程设施的", "由交通运输综合执法机构责令限期拆除，并可以处五万元以下的罚款", .rectify⟩
theorem rule_1db3dfbe6d54_42 (e : Evidence) :
    inspectCase check_1db3dfbe6d54_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1db3dfbe6d54_42.situation = .yes ∧ e.responseScope check_1db3dfbe6d54_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1db3dfbe6d54_42.branch e = .yes ∧
    e.record check_1db3dfbe6d54_42.branch check_1db3dfbe6d54_42.response = .yes :=
  documented_iff check_1db3dfbe6d54_42 e
example : tests check_1db3dfbe6d54_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十五条（节选）　违反本条例，构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_1db3dfbe6d54_45 : Rule :=
  ⟨"违反本条例，构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_1db3dfbe6d54_45 (e : Evidence) :
    inspectCase check_1db3dfbe6d54_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1db3dfbe6d54_45.situation = .yes ∧ e.responseScope check_1db3dfbe6d54_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1db3dfbe6d54_45.branch e = .yes ∧
    e.record check_1db3dfbe6d54_45.branch check_1db3dfbe6d54_45.response = .yes :=
  documented_iff check_1db3dfbe6d54_45 e
example : tests check_1db3dfbe6d54_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十七条（节选）　交通运输主管部门、公路管理机构、交通运输综合执法机构的工作人员执行职务时，玩忽职守，徇私舞弊，滥用职权，尚未构成犯罪的，由其所在单位或者上级主管部门依法给予处分；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_1db3dfbe6d54_47 : Rule :=
  ⟨"交通运输主管部门、公路管理机构、交通运输综合执法机构的工作人员执行职务时，玩忽职守，徇私舞弊，滥用职权，尚未构成犯罪的", "由其所在单位或者上级主管部门依法给予处分", .discipline⟩
theorem rule_1db3dfbe6d54_47 (e : Evidence) :
    inspectCase check_1db3dfbe6d54_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1db3dfbe6d54_47.situation = .yes ∧ e.responseScope check_1db3dfbe6d54_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1db3dfbe6d54_47.branch e = .yes ∧
    e.record check_1db3dfbe6d54_47.branch check_1db3dfbe6d54_47.response = .yes :=
  documented_iff check_1db3dfbe6d54_47 e
example : tests check_1db3dfbe6d54_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第十五条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_e8e069265bd5_15 : Rule :=
  ⟨"违反本条例规定，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_e8e069265bd5_15 (e : Evidence) :
    inspectCase check_e8e069265bd5_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8e069265bd5_15.situation = .yes ∧ e.responseScope check_e8e069265bd5_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8e069265bd5_15.branch e = .yes ∧
    e.record check_e8e069265bd5_15.branch check_e8e069265bd5_15.response = .yes :=
  documented_iff check_e8e069265bd5_15 e
example : tests check_e8e069265bd5_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第十八条（节选）　县级以上人民政府及其有关部门、自然保护区管理机构工作人员在自然保护区保护和管理等工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
处分对象及认定核对
-/
def check_e8e069265bd5_18 : Rule :=
  ⟨"县级以上人民政府及其有关部门、自然保护区管理机构工作人员在自然保护区保护和管理等工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_e8e069265bd5_18 (e : Evidence) :
    inspectCase check_e8e069265bd5_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8e069265bd5_18.situation = .yes ∧ e.responseScope check_e8e069265bd5_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8e069265bd5_18.branch e = .yes ∧
    e.record check_e8e069265bd5_18.branch check_e8e069265bd5_18.response = .yes :=
  documented_iff check_e8e069265bd5_18 e
example : tests check_e8e069265bd5_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十六条（节选）　对养老机构负有管理和监督职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_89febef5e369_46 : Rule :=
  ⟨"对养老机构负有管理和监督职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_89febef5e369_46 (e : Evidence) :
    inspectCase check_89febef5e369_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89febef5e369_46.situation = .yes ∧ e.responseScope check_89febef5e369_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89febef5e369_46.branch e = .yes ∧
    e.record check_89febef5e369_46.branch check_89febef5e369_46.response = .yes :=
  documented_iff check_89febef5e369_46 e
example : tests check_89febef5e369_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十七条（节选）　擅自改变养老服务设施使用性质的，由民政部门责令限期改正；逾期拒不改正的，责令退回政府建设补贴资金，处以一万元以上三万元以下的罚款。
责令事项及前提核对
-/
def check_89febef5e369_47 : Rule :=
  ⟨"擅自改变养老服务设施使用性质的", "由民政部门责令限期改正", .rectify⟩
theorem rule_89febef5e369_47 (e : Evidence) :
    inspectCase check_89febef5e369_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89febef5e369_47.situation = .yes ∧ e.responseScope check_89febef5e369_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89febef5e369_47.branch e = .yes ∧
    e.record check_89febef5e369_47.branch check_89febef5e369_47.response = .yes :=
  documented_iff check_89febef5e369_47 e
example : tests check_89febef5e369_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十八条（节选）　单位或者个人骗取养老服务补贴的，由民政部门责令退回，并处骗取养老服务补贴数额二倍的罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_89febef5e369_48 : Rule :=
  ⟨"单位或者个人骗取养老服务补贴的", "由民政部门责令退回，并处骗取养老服务补贴数额二倍的罚款", .rectify⟩
theorem rule_89febef5e369_48 (e : Evidence) :
    inspectCase check_89febef5e369_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89febef5e369_48.situation = .yes ∧ e.responseScope check_89febef5e369_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89febef5e369_48.branch e = .yes ∧
    e.record check_89febef5e369_48.branch check_89febef5e369_48.response = .yes :=
  documented_iff check_89febef5e369_48 e
example : tests check_89febef5e369_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十四条（节选）　从事农业机械维修经营不符合本条例第十五条规定的，由县级以上人民政府农业机械行政主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_7e82613b92be_34 : Rule :=
  ⟨"从事农业机械维修经营不符合本条例第十五条规定的", "由县级以上人民政府农业机械行政主管部门责令改正", .rectify⟩
theorem rule_7e82613b92be_34 (e : Evidence) :
    inspectCase check_7e82613b92be_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7e82613b92be_34.situation = .yes ∧ e.responseScope check_7e82613b92be_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7e82613b92be_34.branch e = .yes ∧
    e.record check_7e82613b92be_34.branch check_7e82613b92be_34.response = .yes :=
  documented_iff check_7e82613b92be_34 e
example : tests check_7e82613b92be_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十七条（节选）　农业机械行政主管部门或者其他行政主管部门工作人员玩忽职守、滥用职权、徇私舞弊的，由相关有权机关给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_7e82613b92be_37 : Rule :=
  ⟨"农业机械行政主管部门或者其他行政主管部门工作人员玩忽职守、滥用职权、徇私舞弊的", "由相关有权机关给予处分", .discipline⟩
theorem rule_7e82613b92be_37 (e : Evidence) :
    inspectCase check_7e82613b92be_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7e82613b92be_37.situation = .yes ∧ e.responseScope check_7e82613b92be_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7e82613b92be_37.branch e = .yes ∧
    e.record check_7e82613b92be_37.branch check_7e82613b92be_37.response = .yes :=
  documented_iff check_7e82613b92be_37 e
example : tests check_7e82613b92be_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三十条（节选）　违反本条例规定，未按照规定办理登记手续并取得相应的证书、牌照，擅自将拖拉机、联合收割机投入使用，或者未按照规定办理变更登记手续的，由县级以上人民政府农业机械化主管部门责令限期补办手续；逾期不补办的，责令停止使用；拒不停止使用的，扣押拖拉机、联合收割机，并处二百元以上二千元以下罚款。
责令事项及前提核对
-/
def check_d56eaefacec4_30 : Rule :=
  ⟨"违反本条例规定，未按照规定办理登记手续并取得相应的证书、牌照，擅自将拖拉机、联合收割机投入使用，或者未按照规定办理变更登记手续的", "由县级以上人民政府农业机械化主管部门责令限期补办手续", .rectify⟩
theorem rule_d56eaefacec4_30 (e : Evidence) :
    inspectCase check_d56eaefacec4_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d56eaefacec4_30.situation = .yes ∧ e.responseScope check_d56eaefacec4_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d56eaefacec4_30.branch e = .yes ∧
    e.record check_d56eaefacec4_30.branch check_d56eaefacec4_30.response = .yes :=
  documented_iff check_d56eaefacec4_30 e
example : tests check_d56eaefacec4_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三十六条（节选）　农业机械安全监督管理执法人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者监察机关给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d56eaefacec4_36 : Rule :=
  ⟨"农业机械安全监督管理执法人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者监察机关给予处分", .discipline⟩
theorem rule_d56eaefacec4_36 (e : Evidence) :
    inspectCase check_d56eaefacec4_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d56eaefacec4_36.situation = .yes ∧ e.responseScope check_d56eaefacec4_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d56eaefacec4_36.branch e = .yes ∧
    e.record check_d56eaefacec4_36.branch check_d56eaefacec4_36.response = .yes :=
  documented_iff check_d56eaefacec4_36 e
example : tests check_d56eaefacec4_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十五条（节选）　违反本条例规定，涉及县道、乡道的，依照《中华人民共和国公路法》和《公路安全保护条例》等法律、行政法规的规定处理。
处理依据转引核对
-/
def check_3fc55f51e8dd_35 : Rule :=
  ⟨"违反本条例规定，涉及县道、乡道的", "依照《中华人民共和国公路法》和《公路安全保护条例》等法律、行政法规的规定处理", .refer⟩
theorem rule_3fc55f51e8dd_35 (e : Evidence) :
    inspectCase check_3fc55f51e8dd_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3fc55f51e8dd_35.situation = .yes ∧ e.responseScope check_3fc55f51e8dd_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3fc55f51e8dd_35.branch e = .yes ∧
    e.record check_3fc55f51e8dd_35.branch check_3fc55f51e8dd_35.response = .yes :=
  documented_iff check_3fc55f51e8dd_35 e
example : tests check_3fc55f51e8dd_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十七条（节选）　县级以上人民政府交通运输主管部门、农村公路管理机构、乡（镇）人民政府的工作人员，在农村公路工作中，玩忽职守、徇私舞弊、滥用职权，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_3fc55f51e8dd_37 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门、农村公路管理机构、乡（镇）人民政府的工作人员，在农村公路工作中，玩忽职守、徇私舞弊、滥用职权，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3fc55f51e8dd_37 (e : Evidence) :
    inspectCase check_3fc55f51e8dd_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3fc55f51e8dd_37.situation = .yes ∧ e.responseScope check_3fc55f51e8dd_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3fc55f51e8dd_37.branch e = .yes ∧
    e.record check_3fc55f51e8dd_37.branch check_3fc55f51e8dd_37.response = .yes :=
  documented_iff check_3fc55f51e8dd_37 e
example : tests check_3fc55f51e8dd_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第五十条（节选）　监督检查部门工作人员违反本条例规定，滥用职权，徇私舞弊，玩忽职守的，由其所在单位或者上级主管机关给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_3d6bc906a97c_50 : Rule :=
  ⟨"监督检查部门工作人员违反本条例规定，滥用职权，徇私舞弊，玩忽职守的", "由其所在单位或者上级主管机关给予行政处分", .discipline⟩
theorem rule_3d6bc906a97c_50 (e : Evidence) :
    inspectCase check_3d6bc906a97c_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d6bc906a97c_50.situation = .yes ∧ e.responseScope check_3d6bc906a97c_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d6bc906a97c_50.branch e = .yes ∧
    e.record check_3d6bc906a97c_50.branch check_3d6bc906a97c_50.response = .yes :=
  documented_iff check_3d6bc906a97c_50 e
example : tests check_3d6bc906a97c_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_9325cd749710_42 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_9325cd749710_42 (e : Evidence) :
    inspectCase check_9325cd749710_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9325cd749710_42.situation = .yes ∧ e.responseScope check_9325cd749710_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9325cd749710_42.branch e = .yes ∧
    e.record check_9325cd749710_42.branch check_9325cd749710_42.response = .yes :=
  documented_iff check_9325cd749710_42 e
example : tests check_9325cd749710_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四十五条（节选）　司法鉴定人因过错给当事人造成损失的，由所在司法鉴定机构依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_9325cd749710_45 : Rule :=
  ⟨"司法鉴定人因过错给当事人造成损失的", "由所在司法鉴定机构依法承担赔偿责任", .compensate⟩
theorem rule_9325cd749710_45 (e : Evidence) :
    inspectCase check_9325cd749710_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9325cd749710_45.situation = .yes ∧ e.responseScope check_9325cd749710_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9325cd749710_45.branch e = .yes ∧
    e.record check_9325cd749710_45.branch check_9325cd749710_45.response = .yes :=
  documented_iff check_9325cd749710_45 e
example : tests check_9325cd749710_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第四十六条（节选）　司法行政部门或者其他管理部门及有关工作人员在司法鉴定管理、监督工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9325cd749710_46 : Rule :=
  ⟨"司法行政部门或者其他管理部门及有关工作人员在司法鉴定管理、监督工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_9325cd749710_46 (e : Evidence) :
    inspectCase check_9325cd749710_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9325cd749710_46.situation = .yes ∧ e.responseScope check_9325cd749710_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9325cd749710_46.branch e = .yes ∧
    e.record check_9325cd749710_46.branch check_9325cd749710_46.response = .yes :=
  documented_iff check_9325cd749710_46 e
example : tests check_9325cd749710_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十七条（节选）　各级人民政府及生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门未履行本条例规定职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_81eb94a0b204_57 : Rule :=
  ⟨"各级人民政府及生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门未履行本条例规定职责的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_81eb94a0b204_57 (e : Evidence) :
    inspectCase check_81eb94a0b204_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81eb94a0b204_57.situation = .yes ∧ e.responseScope check_81eb94a0b204_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81eb94a0b204_57.branch e = .yes ∧
    e.record check_81eb94a0b204_57.branch check_81eb94a0b204_57.response = .yes :=
  documented_iff check_81eb94a0b204_57 e
example : tests check_81eb94a0b204_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_81eb94a0b204_58 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_81eb94a0b204_58 (e : Evidence) :
    inspectCase check_81eb94a0b204_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81eb94a0b204_58.situation = .yes ∧ e.responseScope check_81eb94a0b204_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81eb94a0b204_58.branch e = .yes ∧
    e.record check_81eb94a0b204_58.branch check_81eb94a0b204_58.response = .yes :=
  documented_iff check_81eb94a0b204_58 e
example : tests check_81eb94a0b204_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十八条（节选）　县级以上人民政府有关部门对未依法办理选址意见书的建设项目核发建设项目批准文件的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_2621b1950e60_68 : Rule :=
  ⟨"县级以上人民政府有关部门对未依法办理选址意见书的建设项目核发建设项目批准文件的", "由本级人民政府或者上级人民政府有关部门责令改正，通报批评", .rectify⟩
theorem rule_2621b1950e60_68 (e : Evidence) :
    inspectCase check_2621b1950e60_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2621b1950e60_68.situation = .yes ∧ e.responseScope check_2621b1950e60_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2621b1950e60_68.branch e = .yes ∧
    e.record check_2621b1950e60_68.branch check_2621b1950e60_68.response = .yes :=
  documented_iff check_2621b1950e60_68 e
example : tests check_2621b1950e60_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十九条（节选）　国土空间规划编制单位超越资质等级许可的范围承揽国土空间规划编制工作或者违反国家有关标准编制国土空间规划的，由所在地设区的市、县（市）人民政府自然资源主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款；情节严重的，责令停业整顿，由原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_2621b1950e60_69 : Rule :=
  ⟨"国土空间规划编制单位超越资质等级许可的范围承揽国土空间规划编制工作或者违反国家有关标准编制国土空间规划的", "由所在地设区的市、县（市）人民政府自然资源主管部门责令限期改正，处合同约定的规划编制费一倍以上二倍以下的罚款", .rectify⟩
theorem rule_2621b1950e60_69 (e : Evidence) :
    inspectCase check_2621b1950e60_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2621b1950e60_69.situation = .yes ∧ e.responseScope check_2621b1950e60_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2621b1950e60_69.branch e = .yes ∧
    e.record check_2621b1950e60_69.branch check_2621b1950e60_69.response = .yes :=
  documented_iff check_2621b1950e60_69 e
example : tests check_2621b1950e60_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第七十三条（节选）　建设单位或者个人未取得验线确认手续，擅自开工或者继续施工的，由设区的市、县（市、区）人民政府自然资源主管部门责令停止建设，限期改正；逾期不改正的，处二千元以上一万元以下的罚款。
责令事项及前提核对
-/
def check_2621b1950e60_73 : Rule :=
  ⟨"建设单位或者个人未取得验线确认手续，擅自开工或者继续施工的", "由设区的市、县（市、区）人民政府自然资源主管部门责令停止建设，限期改正", .rectify⟩
theorem rule_2621b1950e60_73 (e : Evidence) :
    inspectCase check_2621b1950e60_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2621b1950e60_73.situation = .yes ∧ e.responseScope check_2621b1950e60_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2621b1950e60_73.branch e = .yes ∧
    e.record check_2621b1950e60_73.branch check_2621b1950e60_73.response = .yes :=
  documented_iff check_2621b1950e60_73 e
example : tests check_2621b1950e60_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第七十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_2621b1950e60_75 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_2621b1950e60_75 (e : Evidence) :
    inspectCase check_2621b1950e60_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2621b1950e60_75.situation = .yes ∧ e.responseScope check_2621b1950e60_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2621b1950e60_75.branch e = .yes ∧
    e.record check_2621b1950e60_75.branch check_2621b1950e60_75.response = .yes :=
  documented_iff check_2621b1950e60_75 e
example : tests check_2621b1950e60_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六十五条（节选）　非法批准征收、使用土地，对当事人造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_ff1f1d0a0ad6_65 : Rule :=
  ⟨"非法批准征收、使用土地，对当事人造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_ff1f1d0a0ad6_65 (e : Evidence) :
    inspectCase check_ff1f1d0a0ad6_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff1f1d0a0ad6_65.situation = .yes ∧ e.responseScope check_ff1f1d0a0ad6_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff1f1d0a0ad6_65.branch e = .yes ∧
    e.record check_ff1f1d0a0ad6_65.branch check_ff1f1d0a0ad6_65.response = .yes :=
  documented_iff check_ff1f1d0a0ad6_65 e
example : tests check_ff1f1d0a0ad6_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_ff1f1d0a0ad6_66 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_ff1f1d0a0ad6_66 (e : Evidence) :
    inspectCase check_ff1f1d0a0ad6_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff1f1d0a0ad6_66.situation = .yes ∧ e.responseScope check_ff1f1d0a0ad6_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff1f1d0a0ad6_66.branch e = .yes ∧
    e.record check_ff1f1d0a0ad6_66.branch check_ff1f1d0a0ad6_66.response = .yes :=
  documented_iff check_ff1f1d0a0ad6_66 e
example : tests check_ff1f1d0a0ad6_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十六条（节选）　各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门，未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_92d345c53998_46 : Rule :=
  ⟨"各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门，未依照本条例规定履行职责的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_92d345c53998_46 (e : Evidence) :
    inspectCase check_92d345c53998_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92d345c53998_46.situation = .yes ∧ e.responseScope check_92d345c53998_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92d345c53998_46.branch e = .yes ∧
    e.record check_92d345c53998_46.branch check_92d345c53998_46.response = .yes :=
  documented_iff check_92d345c53998_46 e
example : tests check_92d345c53998_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十九条（节选）　违反本条例规定，实施风险管控、修复活动对土壤和周边环境造成新的污染，或者转运污染土壤，未将运输时间、方式、线路和污染土壤数量、去向、最终处置措施等提前报所在地和接收地生态环境主管部门的，由生态环境主管部门责令改正，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下的罚款。
责令事项及前提核对
-/
def check_92d345c53998_49 : Rule :=
  ⟨"违反本条例规定，实施风险管控、修复活动对土壤和周边环境造成新的污染，或者转运污染土壤，未将运输时间、方式、线路和污染土壤数量、去向、最终处置措施等提前报所在地和接收地生态环境主管部门的", "由生态环境主管部门责令改正，处十万元以上五十万元以下的罚款", .rectify⟩
theorem rule_92d345c53998_49 (e : Evidence) :
    inspectCase check_92d345c53998_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92d345c53998_49.situation = .yes ∧ e.responseScope check_92d345c53998_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92d345c53998_49.branch e = .yes ∧
    e.record check_92d345c53998_49.branch check_92d345c53998_49.response = .yes :=
  documented_iff check_92d345c53998_49 e
example : tests check_92d345c53998_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四十四条（节选）　粮食和储备行政管理部门和其他有关部门违反本条例规定，不依法履行储备粮管理和监督职责的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_1fdda9137c3d_44 : Rule :=
  ⟨"粮食和储备行政管理部门和其他有关部门违反本条例规定，不依法履行储备粮管理和监督职责的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_1fdda9137c3d_44 (e : Evidence) :
    inspectCase check_1fdda9137c3d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1fdda9137c3d_44.situation = .yes ∧ e.responseScope check_1fdda9137c3d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1fdda9137c3d_44.branch e = .yes ∧
    e.record check_1fdda9137c3d_44.branch check_1fdda9137c3d_44.response = .yes :=
  documented_iff check_1fdda9137c3d_44 e
example : tests check_1fdda9137c3d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三十九条（节选）　保修期内，因房地产开发企业对商品房进行维修，造成房屋原有功能的损害，给购买人造成损失的，应当依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_e556c6cd0450_39 : Rule :=
  ⟨"保修期内，因房地产开发企业对商品房进行维修，造成房屋原有功能的损害，给购买人造成损失的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_e556c6cd0450_39 (e : Evidence) :
    inspectCase check_e556c6cd0450_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e556c6cd0450_39.situation = .yes ∧ e.responseScope check_e556c6cd0450_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e556c6cd0450_39.branch e = .yes ∧
    e.record check_e556c6cd0450_39.branch check_e556c6cd0450_39.response = .yes :=
  documented_iff check_e556c6cd0450_39 e
example : tests check_e556c6cd0450_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四十一条（节选）　违反本条例规定，未取得营业执照，擅自从事房地产开发经营的，由市场监督管理部门责令其停止房地产开发经营活动，没收违法所得，可以并处违法所得五倍以下的罚款。
责令事项及前提核对
-/
def check_e556c6cd0450_41 : Rule :=
  ⟨"违反本条例规定，未取得营业执照，擅自从事房地产开发经营的", "由市场监督管理部门责令其停止房地产开发经营活动，没收违法所得，可以并处违法所得五倍以下的罚款", .rectify⟩
theorem rule_e556c6cd0450_41 (e : Evidence) :
    inspectCase check_e556c6cd0450_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e556c6cd0450_41.situation = .yes ∧ e.responseScope check_e556c6cd0450_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e556c6cd0450_41.branch e = .yes ∧
    e.record check_e556c6cd0450_41.branch check_e556c6cd0450_41.response = .yes :=
  documented_iff check_e556c6cd0450_41 e
example : tests check_e556c6cd0450_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四十二条（节选）　违反本条例规定，未取得资质证书或者超越资质等级从事房地产开发经营的，由县级以上人民政府房地产开发主管部门责令限期改正，处五万元以上十万元以下的罚款；逾期不改正的，由市场监督管理部门依照国务院《城市房地产开发经营管理条例》的规定，吊销营业执照。
责令事项及前提核对
-/
def check_e556c6cd0450_42 : Rule :=
  ⟨"违反本条例规定，未取得资质证书或者超越资质等级从事房地产开发经营的", "由县级以上人民政府房地产开发主管部门责令限期改正，处五万元以上十万元以下的罚款", .rectify⟩
theorem rule_e556c6cd0450_42 (e : Evidence) :
    inspectCase check_e556c6cd0450_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e556c6cd0450_42.situation = .yes ∧ e.responseScope check_e556c6cd0450_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e556c6cd0450_42.branch e = .yes ∧
    e.record check_e556c6cd0450_42.branch check_e556c6cd0450_42.response = .yes :=
  documented_iff check_e556c6cd0450_42 e
example : tests check_e556c6cd0450_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四十三条（节选）　违反本条例规定，擅自转让房地产开发项目的，由县级以上人民政府负责土地管理工作的部门责令停止违法行为，没收违法所得，可以并处违法所得五倍以下的罚款。
责令事项及前提核对
-/
def check_e556c6cd0450_43 : Rule :=
  ⟨"违反本条例规定，擅自转让房地产开发项目的", "由县级以上人民政府负责土地管理工作的部门责令停止违法行为，没收违法所得，可以并处违法所得五倍以下的罚款", .rectify⟩
theorem rule_e556c6cd0450_43 (e : Evidence) :
    inspectCase check_e556c6cd0450_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e556c6cd0450_43.situation = .yes ∧ e.responseScope check_e556c6cd0450_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e556c6cd0450_43.branch e = .yes ∧
    e.record check_e556c6cd0450_43.branch check_e556c6cd0450_43.response = .yes :=
  documented_iff check_e556c6cd0450_43 e
example : tests check_e556c6cd0450_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四十五条（节选）　违反本条例规定，擅自预售商品房的，由县级以上人民政府房地产开发主管部门责令停止违法行为，没收违法所得，可以并处已收取的预付款百分之一以下的罚款。
责令事项及前提核对
-/
def check_e556c6cd0450_45 : Rule :=
  ⟨"违反本条例规定，擅自预售商品房的", "由县级以上人民政府房地产开发主管部门责令停止违法行为，没收违法所得，可以并处已收取的预付款百分之一以下的罚款", .rectify⟩
theorem rule_e556c6cd0450_45 (e : Evidence) :
    inspectCase check_e556c6cd0450_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e556c6cd0450_45.situation = .yes ∧ e.responseScope check_e556c6cd0450_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e556c6cd0450_45.branch e = .yes ∧
    e.record check_e556c6cd0450_45.branch check_e556c6cd0450_45.response = .yes :=
  documented_iff check_e556c6cd0450_45 e
example : tests check_e556c6cd0450_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四十六条（节选）　违反本条例规定，房地产开发企业不履行保修义务或者拖延履行保修义务的，由县级以上人民政府房地产开发主管部门责令限期改正，处五千元以上一万元以下的罚款。
责令事项及前提核对
-/
def check_e556c6cd0450_46 : Rule :=
  ⟨"违反本条例规定，房地产开发企业不履行保修义务或者拖延履行保修义务的", "由县级以上人民政府房地产开发主管部门责令限期改正，处五千元以上一万元以下的罚款", .rectify⟩
theorem rule_e556c6cd0450_46 (e : Evidence) :
    inspectCase check_e556c6cd0450_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e556c6cd0450_46.situation = .yes ∧ e.responseScope check_e556c6cd0450_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e556c6cd0450_46.branch e = .yes ∧
    e.record check_e556c6cd0450_46.branch check_e556c6cd0450_46.response = .yes :=
  documented_iff check_e556c6cd0450_46 e
example : tests check_e556c6cd0450_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四十七条（节选）　当事人逾期不申请行政复议，也不提起行政诉讼，又不履行处罚决定的，由作出行政处罚决定的机关依照《中华人民共和国行政处罚法》的规定执行。
处罚条件及认定核对
-/
def check_e556c6cd0450_47 : Rule :=
  ⟨"当事人逾期不申请行政复议，也不提起行政诉讼，又不履行处罚决定的", "由作出行政处罚决定的机关依照《中华人民共和国行政处罚法》的规定执行", .impose⟩
theorem rule_e556c6cd0450_47 (e : Evidence) :
    inspectCase check_e556c6cd0450_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e556c6cd0450_47.situation = .yes ∧ e.responseScope check_e556c6cd0450_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e556c6cd0450_47.branch e = .yes ∧
    e.record check_e556c6cd0450_47.branch check_e556c6cd0450_47.response = .yes :=
  documented_iff check_e556c6cd0450_47 e
example : tests check_e556c6cd0450_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第四十八条（节选）　国家工作人员在房地产开发经营管理工作中，玩忽职守，滥用职权，徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_e556c6cd0450_48 : Rule :=
  ⟨"国家工作人员在房地产开发经营管理工作中，玩忽职守，滥用职权，徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e556c6cd0450_48 (e : Evidence) :
    inspectCase check_e556c6cd0450_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e556c6cd0450_48.situation = .yes ∧ e.responseScope check_e556c6cd0450_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e556c6cd0450_48.branch e = .yes ∧
    e.record check_e556c6cd0450_48.branch check_e556c6cd0450_48.response = .yes :=
  documented_iff check_e556c6cd0450_48 e
example : tests check_e556c6cd0450_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十九条（节选）　违反本条例第八条规定，建设工程绿化用地面积达不到规定标准的，由城市绿化行政主管部门责令限期改正。
责令事项及前提核对
-/
def check_b31bf001f97b_29 : Rule :=
  ⟨"违反本条例第八条规定，建设工程绿化用地面积达不到规定标准的", "由城市绿化行政主管部门责令限期改正", .rectify⟩
theorem rule_b31bf001f97b_29 (e : Evidence) :
    inspectCase check_b31bf001f97b_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b31bf001f97b_29.situation = .yes ∧ e.responseScope check_b31bf001f97b_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b31bf001f97b_29.branch e = .yes ∧
    e.record check_b31bf001f97b_29.branch check_b31bf001f97b_29.response = .yes :=
  documented_iff check_b31bf001f97b_29 e
example : tests check_b31bf001f97b_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三十条（节选）　违反本条例规定，工程建设项目的附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的，由城市绿化行政主管部门责令停止施工，限期改正或者采取其他补救措施。
责令事项及前提核对
-/
def check_b31bf001f97b_30 : Rule :=
  ⟨"违反本条例规定，工程建设项目的附属绿化工程设计方案，未经批准或者未按照批准的设计方案施工的", "由城市绿化行政主管部门责令停止施工，限期改正或者采取其他补救措施", .rectify⟩
theorem rule_b31bf001f97b_30 (e : Evidence) :
    inspectCase check_b31bf001f97b_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b31bf001f97b_30.situation = .yes ∧ e.responseScope check_b31bf001f97b_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b31bf001f97b_30.branch e = .yes ∧
    e.record check_b31bf001f97b_30.branch check_b31bf001f97b_30.response = .yes :=
  documented_iff check_b31bf001f97b_30 e
example : tests check_b31bf001f97b_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三十一条（节选）　违反本条例第十五条规定，工程建设项目在主体工程投入使用后的第二个绿化季节尚未完成附属绿化工程的，由城市绿化行政主管部门责令限期完成。
责令事项及前提核对
-/
def check_b31bf001f97b_31 : Rule :=
  ⟨"违反本条例第十五条规定，工程建设项目在主体工程投入使用后的第二个绿化季节尚未完成附属绿化工程的", "由城市绿化行政主管部门责令限期完成", .rectify⟩
theorem rule_b31bf001f97b_31 (e : Evidence) :
    inspectCase check_b31bf001f97b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b31bf001f97b_31.situation = .yes ∧ e.responseScope check_b31bf001f97b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b31bf001f97b_31.branch e = .yes ∧
    e.record check_b31bf001f97b_31.branch check_b31bf001f97b_31.response = .yes :=
  documented_iff check_b31bf001f97b_31 e
example : tests check_b31bf001f97b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三十三条（节选）　违反本条例第二十条规定，临时占用城市绿地期满后未及时按原样恢复城市绿地的，由城市绿化行政主管部门责令限期恢复。
责令事项及前提核对
-/
def check_b31bf001f97b_33 : Rule :=
  ⟨"违反本条例第二十条规定，临时占用城市绿地期满后未及时按原样恢复城市绿地的", "由城市绿化行政主管部门责令限期恢复", .rectify⟩
theorem rule_b31bf001f97b_33 (e : Evidence) :
    inspectCase check_b31bf001f97b_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b31bf001f97b_33.situation = .yes ∧ e.responseScope check_b31bf001f97b_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b31bf001f97b_33.branch e = .yes ∧
    e.record check_b31bf001f97b_33.branch check_b31bf001f97b_33.response = .yes :=
  documented_iff check_b31bf001f97b_33 e
example : tests check_b31bf001f97b_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三十五条（节选）　对违反本条例的直接责任人员或者单位负责人，由相关有权机关给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_b31bf001f97b_35 : Rule :=
  ⟨"对违反本条例的直接责任人员或者单位负责人", "由相关有权机关给予处分", .discipline⟩
theorem rule_b31bf001f97b_35 (e : Evidence) :
    inspectCase check_b31bf001f97b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b31bf001f97b_35.situation = .yes ∧ e.responseScope check_b31bf001f97b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b31bf001f97b_35.branch e = .yes ∧
    e.record check_b31bf001f97b_35.branch check_b31bf001f97b_35.response = .yes :=
  documented_iff check_b31bf001f97b_35 e
example : tests check_b31bf001f97b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三十六条（节选）　城市绿化行政主管部门和绿地管理单位的工作人员违反本条例规定，玩忽职守、滥用职权，徇私舞弊的，由相关有权机关给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_b31bf001f97b_36 : Rule :=
  ⟨"城市绿化行政主管部门和绿地管理单位的工作人员违反本条例规定，玩忽职守、滥用职权，徇私舞弊的", "由相关有权机关给予处分", .discipline⟩
theorem rule_b31bf001f97b_36 (e : Evidence) :
    inspectCase check_b31bf001f97b_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b31bf001f97b_36.situation = .yes ∧ e.responseScope check_b31bf001f97b_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b31bf001f97b_36.branch e = .yes ∧
    e.record check_b31bf001f97b_36.branch check_b31bf001f97b_36.response = .yes :=
  documented_iff check_b31bf001f97b_36 e
example : tests check_b31bf001f97b_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三十七条（节选）　逾期不申请复议或者不向人民法院起诉，又不履行处罚决定的，由作出处罚决定的机关依照《中华人民共和国行政处罚法》的规定执行。
处罚条件及认定核对
-/
def check_b31bf001f97b_37 : Rule :=
  ⟨"逾期不申请复议或者不向人民法院起诉，又不履行处罚决定的", "由作出处罚决定的机关依照《中华人民共和国行政处罚法》的规定执行", .impose⟩
theorem rule_b31bf001f97b_37 (e : Evidence) :
    inspectCase check_b31bf001f97b_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b31bf001f97b_37.situation = .yes ∧ e.responseScope check_b31bf001f97b_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b31bf001f97b_37.branch e = .yes ∧
    e.record check_b31bf001f97b_37.branch check_b31bf001f97b_37.response = .yes :=
  documented_iff check_b31bf001f97b_37 e
example : tests check_b31bf001f97b_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_b31bf001f97b_38 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_b31bf001f97b_38 (e : Evidence) :
    inspectCase check_b31bf001f97b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b31bf001f97b_38.situation = .yes ∧ e.responseScope check_b31bf001f97b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b31bf001f97b_38.branch e = .yes ∧
    e.record check_b31bf001f97b_38.branch check_b31bf001f97b_38.response = .yes :=
  documented_iff check_b31bf001f97b_38 e
example : tests check_b31bf001f97b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第四十条（节选）　地下管线工程施工单位有违反本条例第十八条规定行为之一的，由地下管线综合管理部门责令限期改正，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_fbf0b50c0bdb_40 : Rule :=
  ⟨"地下管线工程施工单位有违反本条例第十八条规定行为之一的", "由地下管线综合管理部门责令限期改正，处一万元以上五万元以下罚款", .rectify⟩
theorem rule_fbf0b50c0bdb_40 (e : Evidence) :
    inspectCase check_fbf0b50c0bdb_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbf0b50c0bdb_40.situation = .yes ∧ e.responseScope check_fbf0b50c0bdb_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbf0b50c0bdb_40.branch e = .yes ∧
    e.record check_fbf0b50c0bdb_40.branch check_fbf0b50c0bdb_40.response = .yes :=
  documented_iff check_fbf0b50c0bdb_40 e
example : tests check_fbf0b50c0bdb_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第四十三条（节选）　违反本条例规定，擅自迁移、变更地下管线的，由城乡规划主管部门责令限期改正，处一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_fbf0b50c0bdb_43 : Rule :=
  ⟨"违反本条例规定，擅自迁移、变更地下管线的", "由城乡规划主管部门责令限期改正，处一万元以上五万元以下罚款", .rectify⟩
theorem rule_fbf0b50c0bdb_43 (e : Evidence) :
    inspectCase check_fbf0b50c0bdb_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbf0b50c0bdb_43.situation = .yes ∧ e.responseScope check_fbf0b50c0bdb_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbf0b50c0bdb_43.branch e = .yes ∧
    e.record check_fbf0b50c0bdb_43.branch check_fbf0b50c0bdb_43.response = .yes :=
  documented_iff check_fbf0b50c0bdb_43 e
example : tests check_fbf0b50c0bdb_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第四十四条（节选）　地下管线相关部门及其工作人员在地下管线的规划、建设和管理工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_fbf0b50c0bdb_44 : Rule :=
  ⟨"地下管线相关部门及其工作人员在地下管线的规划、建设和管理工作中，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_fbf0b50c0bdb_44 (e : Evidence) :
    inspectCase check_fbf0b50c0bdb_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbf0b50c0bdb_44.situation = .yes ∧ e.responseScope check_fbf0b50c0bdb_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbf0b50c0bdb_44.branch e = .yes ∧
    e.record check_fbf0b50c0bdb_44.branch check_fbf0b50c0bdb_44.response = .yes :=
  documented_iff check_fbf0b50c0bdb_44 e
example : tests check_fbf0b50c0bdb_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第四十四条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_693667c12bda_44 : Rule :=
  ⟨"违反本条例规定，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_693667c12bda_44 (e : Evidence) :
    inspectCase check_693667c12bda_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_693667c12bda_44.situation = .yes ∧ e.responseScope check_693667c12bda_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_693667c12bda_44.branch e = .yes ∧
    e.record check_693667c12bda_44.branch check_693667c12bda_44.response = .yes :=
  documented_iff check_693667c12bda_44 e
example : tests check_693667c12bda_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第四十六条（节选）　各级人民政府、县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_693667c12bda_46 : Rule :=
  ⟨"各级人民政府、县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", "依法给予处分", .discipline⟩
theorem rule_693667c12bda_46 (e : Evidence) :
    inspectCase check_693667c12bda_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_693667c12bda_46.situation = .yes ∧ e.responseScope check_693667c12bda_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_693667c12bda_46.branch e = .yes ∧
    e.record check_693667c12bda_46.branch check_693667c12bda_46.response = .yes :=
  documented_iff check_693667c12bda_46 e
example : tests check_693667c12bda_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第五十五条（节选）　县级以上人民政府及其有关部门在奶产业发展工作中未履行本条例规定职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_ebafe9aca48f_55 : Rule :=
  ⟨"县级以上人民政府及其有关部门在奶产业发展工作中未履行本条例规定职责的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ebafe9aca48f_55 (e : Evidence) :
    inspectCase check_ebafe9aca48f_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ebafe9aca48f_55.situation = .yes ∧ e.responseScope check_ebafe9aca48f_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ebafe9aca48f_55.branch e = .yes ∧
    e.record check_ebafe9aca48f_55.branch check_ebafe9aca48f_55.response = .yes :=
  documented_iff check_ebafe9aca48f_55 e
example : tests check_ebafe9aca48f_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第五十六条（节选）　在奶牛养殖、生鲜乳收购与销售、乳制品生产经营等活动中，有违反本条例规定行为的，依据有关法律、行政法规予以处罚；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_ebafe9aca48f_56 : Rule :=
  ⟨"在奶牛养殖、生鲜乳收购与销售、乳制品生产经营等活动中，有违反本条例规定行为的", "依据有关法律、行政法规予以处罚", .refer⟩
theorem rule_ebafe9aca48f_56 (e : Evidence) :
    inspectCase check_ebafe9aca48f_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ebafe9aca48f_56.situation = .yes ∧ e.responseScope check_ebafe9aca48f_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ebafe9aca48f_56.branch e = .yes ∧
    e.record check_ebafe9aca48f_56.branch check_ebafe9aca48f_56.response = .yes :=
  documented_iff check_ebafe9aca48f_56 e
example : tests check_ebafe9aca48f_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十七条（节选）　违反本条例第二十七条规定的，由县级以上人民政府人力资源和社会保障部门依法给予处罚。
处罚条件及认定核对
-/
def check_16696bd43dac_57 : Rule :=
  ⟨"违反本条例第二十七条规定的", "由县级以上人民政府人力资源和社会保障部门依法给予处罚", .impose⟩
theorem rule_16696bd43dac_57 (e : Evidence) :
    inspectCase check_16696bd43dac_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16696bd43dac_57.situation = .yes ∧ e.responseScope check_16696bd43dac_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16696bd43dac_57.branch e = .yes ∧
    e.record check_16696bd43dac_57.branch check_16696bd43dac_57.response = .yes :=
  documented_iff check_16696bd43dac_57 e
example : tests check_16696bd43dac_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十八条（节选）　违反本条例第三十七条第二款、第三十八条规定的，由乡（镇）人民政府依法调解，并由县级以上人民政府自然资源、农业农村等部门依法给予处罚。
处罚条件及认定核对
-/
def check_16696bd43dac_58 : Rule :=
  ⟨"违反本条例第三十七条第二款、第三十八条规定的", "由乡（镇）人民政府依法调解，并由县级以上人民政府自然资源、农业农村等部门依法给予处罚", .impose⟩
theorem rule_16696bd43dac_58 (e : Evidence) :
    inspectCase check_16696bd43dac_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16696bd43dac_58.situation = .yes ∧ e.responseScope check_16696bd43dac_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16696bd43dac_58.branch e = .yes ∧
    e.record check_16696bd43dac_58.branch check_16696bd43dac_58.response = .yes :=
  documented_iff check_16696bd43dac_58 e
example : tests check_16696bd43dac_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第六十一条（节选）　违反本条例第四十五条规定的，由县级以上人民政府行业主管部门或者市场监督管理等部门按照各自职责责令改正，并依法给予处罚。
责令事项及前提核对
-/
def check_16696bd43dac_61 : Rule :=
  ⟨"违反本条例第四十五条规定的", "由县级以上人民政府行业主管部门或者市场监督管理等部门按照各自职责责令改正，并依法给予处罚", .rectify⟩
theorem rule_16696bd43dac_61 (e : Evidence) :
    inspectCase check_16696bd43dac_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16696bd43dac_61.situation = .yes ∧ e.responseScope check_16696bd43dac_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16696bd43dac_61.branch e = .yes ∧
    e.record check_16696bd43dac_61.branch check_16696bd43dac_61.response = .yes :=
  documented_iff check_16696bd43dac_61 e
example : tests check_16696bd43dac_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第六十二条（节选）　违反本条例第四十七条第一项至第三项规定的，由行为人所在单位或者居住地的村民委员会、居民委员会批评教育，责令改正。
责令事项及前提核对
-/
def check_16696bd43dac_62 : Rule :=
  ⟨"违反本条例第四十七条第一项至第三项规定的", "由行为人所在单位或者居住地的村民委员会、居民委员会批评教育，责令改正", .rectify⟩
theorem rule_16696bd43dac_62 (e : Evidence) :
    inspectCase check_16696bd43dac_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16696bd43dac_62.situation = .yes ∧ e.responseScope check_16696bd43dac_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16696bd43dac_62.branch e = .yes ∧
    e.record check_16696bd43dac_62.branch check_16696bd43dac_62.response = .yes :=
  documented_iff check_16696bd43dac_62 e
example : tests check_16696bd43dac_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第六十四条（节选）　负有妇女权益保障职责的国家机关及其工作人员在妇女权益保障工作中，玩忽职守、徇私舞弊、滥用职权的，由其所在单位或者上级机关对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_16696bd43dac_64 : Rule :=
  ⟨"负有妇女权益保障职责的国家机关及其工作人员在妇女权益保障工作中，玩忽职守、徇私舞弊、滥用职权的", "由其所在单位或者上级机关对直接负责的主管人员和其他直接责任人员给予处分", .discipline⟩
theorem rule_16696bd43dac_64 (e : Evidence) :
    inspectCase check_16696bd43dac_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16696bd43dac_64.situation = .yes ∧ e.responseScope check_16696bd43dac_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16696bd43dac_64.branch e = .yes ∧
    e.record check_16696bd43dac_64.branch check_16696bd43dac_64.response = .yes :=
  documented_iff check_16696bd43dac_64 e
example : tests check_16696bd43dac_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第六十一条（节选）　负有安全生产监督管理职责的部门的工作人员在安全生产监督管理工作中，玩忽职守、徇私舞弊、滥用职权的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8f7023be3ad0_61 : Rule :=
  ⟨"负有安全生产监督管理职责的部门的工作人员在安全生产监督管理工作中，玩忽职守、徇私舞弊、滥用职权的", "依法给予处分", .discipline⟩
theorem rule_8f7023be3ad0_61 (e : Evidence) :
    inspectCase check_8f7023be3ad0_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f7023be3ad0_61.situation = .yes ∧ e.responseScope check_8f7023be3ad0_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f7023be3ad0_61.branch e = .yes ∧
    e.record check_8f7023be3ad0_61.branch check_8f7023be3ad0_61.response = .yes :=
  documented_iff check_8f7023be3ad0_61 e
example : tests check_8f7023be3ad0_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第六十三条（节选）　违反本条例规定，生产经营单位未向承包、承租单位书面告知项目、场所、设备的安全生产基本情况、现场风险因素、注意事项的，责令限期改正，处三万元以下罚款，对其直接负责的主管人员和其他直接责任人员处五千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_8f7023be3ad0_63 : Rule :=
  ⟨"违反本条例规定，生产经营单位未向承包、承租单位书面告知项目、场所、设备的安全生产基本情况、现场风险因素、注意事项的", "责令限期改正，处三万元以下罚款，对其直接负责的主管人员和其他直接责任人员处五千元以上一万元以下罚款", .rectify⟩
theorem rule_8f7023be3ad0_63 (e : Evidence) :
    inspectCase check_8f7023be3ad0_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f7023be3ad0_63.situation = .yes ∧ e.responseScope check_8f7023be3ad0_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f7023be3ad0_63.branch e = .yes ∧
    e.record check_8f7023be3ad0_63.branch check_8f7023be3ad0_63.response = .yes :=
  documented_iff check_8f7023be3ad0_63 e
example : tests check_8f7023be3ad0_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第七十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_cb084507879e_70 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_cb084507879e_70 (e : Evidence) :
    inspectCase check_cb084507879e_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb084507879e_70.situation = .yes ∧ e.responseScope check_cb084507879e_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb084507879e_70.branch e = .yes ∧
    e.record check_cb084507879e_70.branch check_cb084507879e_70.response = .yes :=
  documented_iff check_cb084507879e_70 e
example : tests check_cb084507879e_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第七十二条（节选）　违反本条例规定，未经批准擅自新建、改建、扩建、异地重建宗教活动场所，擅自在宗教活动场所内改建、新建建筑物，或者未按照规划进行建设的，由宗教事务、自然资源、住房城乡建设等部门依法予以行政处罚。
处罚条件及认定核对
-/
def check_cb084507879e_72 : Rule :=
  ⟨"违反本条例规定，未经批准擅自新建、改建、扩建、异地重建宗教活动场所，擅自在宗教活动场所内改建、新建建筑物，或者未按照规划进行建设的", "由宗教事务、自然资源、住房城乡建设等部门依法予以行政处罚", .impose⟩
theorem rule_cb084507879e_72 (e : Evidence) :
    inspectCase check_cb084507879e_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb084507879e_72.situation = .yes ∧ e.responseScope check_cb084507879e_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb084507879e_72.branch e = .yes ∧
    e.record check_cb084507879e_72.branch check_cb084507879e_72.response = .yes :=
  documented_iff check_cb084507879e_72 e
example : tests check_cb084507879e_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第七十三条（节选）　违反本条例规定，指派宗教活动场所主要教职的，由宗教事务部门责令改正，建议有关宗教团体取消涉事宗教教职人员资格。
责令事项及前提核对
-/
def check_cb084507879e_73 : Rule :=
  ⟨"违反本条例规定，指派宗教活动场所主要教职的", "由宗教事务部门责令改正，建议有关宗教团体取消涉事宗教教职人员资格", .rectify⟩
theorem rule_cb084507879e_73 (e : Evidence) :
    inspectCase check_cb084507879e_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb084507879e_73.situation = .yes ∧ e.responseScope check_cb084507879e_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb084507879e_73.branch e = .yes ∧
    e.record check_cb084507879e_73.branch check_cb084507879e_73.response = .yes :=
  documented_iff check_cb084507879e_73 e
example : tests check_cb084507879e_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第四十二条（节选）　对违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_06422e514f3a_42 : Rule :=
  ⟨"对违反本办法规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_06422e514f3a_42 (e : Evidence) :
    inspectCase check_06422e514f3a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06422e514f3a_42.situation = .yes ∧ e.responseScope check_06422e514f3a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06422e514f3a_42.branch e = .yes ∧
    e.record check_06422e514f3a_42.branch check_06422e514f3a_42.response = .yes :=
  documented_iff check_06422e514f3a_42 e
example : tests check_06422e514f3a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
