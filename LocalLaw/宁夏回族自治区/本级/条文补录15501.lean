import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第四十条（节选）　拒绝接受依法进行的产品质量监督检查的，给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_1b117e7da3da_40 : Rule :=
  ⟨"拒绝接受依法进行的产品质量监督检查的", "给予警告，责令改正", .impose⟩
theorem rule_1b117e7da3da_40 (e : Evidence) :
    inspectCase check_1b117e7da3da_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b117e7da3da_40.situation = .yes ∧ e.responseScope check_1b117e7da3da_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b117e7da3da_40.branch e = .yes ∧
    e.record check_1b117e7da3da_40.branch check_1b117e7da3da_40.response = .yes :=
  documented_iff check_1b117e7da3da_40 e
example : tests check_1b117e7da3da_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三十七条（节选）　因施行计划生育手术造成医疗事故的，按照国务院《医疗事故处理条例》的有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_d5e54530b5b8_37 : Rule :=
  ⟨"因施行计划生育手术造成医疗事故的", "按照国务院《医疗事故处理条例》的有关规定处理", .refer⟩
theorem rule_d5e54530b5b8_37 (e : Evidence) :
    inspectCase check_d5e54530b5b8_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e54530b5b8_37.situation = .yes ∧ e.responseScope check_d5e54530b5b8_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e54530b5b8_37.branch e = .yes ∧
    e.record check_d5e54530b5b8_37.branch check_d5e54530b5b8_37.response = .yes :=
  documented_iff check_d5e54530b5b8_37 e
example : tests check_d5e54530b5b8_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五十五条（节选）　药品生产、批发、零售企业非法销售终止妊娠药品、促排卵药品的，由药品监督管理部门责令改正，没收药品和违法所得，并处违法所得二倍以上五倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d5e54530b5b8_55 : Rule :=
  ⟨"药品生产、批发、零售企业非法销售终止妊娠药品、促排卵药品的", "由药品监督管理部门责令改正，没收药品和违法所得，并处违法所得二倍以上五倍以下的罚款", .impose⟩
theorem rule_d5e54530b5b8_55 (e : Evidence) :
    inspectCase check_d5e54530b5b8_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e54530b5b8_55.situation = .yes ∧ e.responseScope check_d5e54530b5b8_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e54530b5b8_55.branch e = .yes ∧
    e.record check_d5e54530b5b8_55.branch check_d5e54530b5b8_55.response = .yes :=
  documented_iff check_d5e54530b5b8_55 e
example : tests check_d5e54530b5b8_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三十五条（节选）　人才中介服务机构违反本条例第十一条第二款规定，不依法办理注册登记手续，而从事人才中介服务活动的，由有关部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_16809ba9a83b_35 : Rule :=
  ⟨"人才中介服务机构违反本条例第十一条第二款规定，不依法办理注册登记手续，而从事人才中介服务活动的", "由有关部门依法处罚", .impose⟩
theorem rule_16809ba9a83b_35 (e : Evidence) :
    inspectCase check_16809ba9a83b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16809ba9a83b_35.situation = .yes ∧ e.responseScope check_16809ba9a83b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16809ba9a83b_35.branch e = .yes ∧
    e.record check_16809ba9a83b_35.branch check_16809ba9a83b_35.response = .yes :=
  documented_iff check_16809ba9a83b_35 e
example : tests check_16809ba9a83b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三十六条（节选）　违反本条例第十一条第三款规定，未取得许可证，擅自从事人才中介服务活动的，由人力资源社会保障行政部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_16809ba9a83b_36 : Rule :=
  ⟨"违反本条例第十一条第三款规定，未取得许可证，擅自从事人才中介服务活动的", "由人力资源社会保障行政部门给予警告，责令限期改正", .impose⟩
theorem rule_16809ba9a83b_36 (e : Evidence) :
    inspectCase check_16809ba9a83b_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16809ba9a83b_36.situation = .yes ∧ e.responseScope check_16809ba9a83b_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16809ba9a83b_36.branch e = .yes ∧
    e.record check_16809ba9a83b_36.branch check_16809ba9a83b_36.response = .yes :=
  documented_iff check_16809ba9a83b_36 e
example : tests check_16809ba9a83b_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三十七条（节选）　人才中介服务机构违反本条例，有第十五条第一项禁止行为的，由市场监督管理部门依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_16809ba9a83b_37 : Rule :=
  ⟨"人才中介服务机构违反本条例，有第十五条第一项禁止行为的", "由市场监督管理部门依法予以处罚", .impose⟩
theorem rule_16809ba9a83b_37 (e : Evidence) :
    inspectCase check_16809ba9a83b_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16809ba9a83b_37.situation = .yes ∧ e.responseScope check_16809ba9a83b_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16809ba9a83b_37.branch e = .yes ∧
    e.record check_16809ba9a83b_37.branch check_16809ba9a83b_37.response = .yes :=
  documented_iff check_16809ba9a83b_37 e
example : tests check_16809ba9a83b_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第三十八条（节选）　违反本条例第十七条第二款规定，人才中介服务机构未经授权或者委托开展人事代理业务的，由人力资源社会保障行政部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_16809ba9a83b_38 : Rule :=
  ⟨"违反本条例第十七条第二款规定，人才中介服务机构未经授权或者委托开展人事代理业务的", "由人力资源社会保障行政部门给予警告，责令限期改正", .impose⟩
theorem rule_16809ba9a83b_38 (e : Evidence) :
    inspectCase check_16809ba9a83b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16809ba9a83b_38.situation = .yes ∧ e.responseScope check_16809ba9a83b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16809ba9a83b_38.branch e = .yes ∧
    e.record check_16809ba9a83b_38.branch check_16809ba9a83b_38.response = .yes :=
  documented_iff check_16809ba9a83b_38 e
example : tests check_16809ba9a83b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第四十一条（节选）　单位和个人违反本条例第三十条第二款规定，故意刁难、阻挠人才合理流动的，由人力资源社会保障行政部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_16809ba9a83b_41 : Rule :=
  ⟨"单位和个人违反本条例第三十条第二款规定，故意刁难、阻挠人才合理流动的", "由人力资源社会保障行政部门责令限期改正", .rectify⟩
theorem rule_16809ba9a83b_41 (e : Evidence) :
    inspectCase check_16809ba9a83b_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16809ba9a83b_41.situation = .yes ∧ e.responseScope check_16809ba9a83b_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16809ba9a83b_41.branch e = .yes ∧
    e.record check_16809ba9a83b_41.branch check_16809ba9a83b_41.response = .yes :=
  documented_iff check_16809ba9a83b_41 e
example : tests check_16809ba9a83b_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十七条（节选）　企业对法律、法规规定应当经过职工（代表）大会审议、决定的事项（制度），未经过职工（代表）大会审议、决定，给职工造成经济损失的，企业和有关责任人应当承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_aa984d44aca1_37 : Rule :=
  ⟨"企业对法律、法规规定应当经过职工（代表）大会审议、决定的事项（制度），未经过职工（代表）大会审议、决定，给职工造成经济损失的", "企业和有关责任人应当承担相应的法律责任", .liability⟩
theorem rule_aa984d44aca1_37 (e : Evidence) :
    inspectCase check_aa984d44aca1_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa984d44aca1_37.situation = .yes ∧ e.responseScope check_aa984d44aca1_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa984d44aca1_37.branch e = .yes ∧
    e.record check_aa984d44aca1_37.branch check_aa984d44aca1_37.response = .yes :=
  documented_iff check_aa984d44aca1_37 e
example : tests check_aa984d44aca1_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十三条（节选）　违反本条例第十七条、第十八条规定，供电企业中止供电不符合规定条件或者中止供电未按要求履行事先告知义务的，由县级以上人民政府电力行政主管部门给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_83a6481c4672_43 : Rule :=
  ⟨"违反本条例第十七条、第十八条规定，供电企业中止供电不符合规定条件或者中止供电未按要求履行事先告知义务的", "由县级以上人民政府电力行政主管部门给予警告，责令改正", .impose⟩
theorem rule_83a6481c4672_43 (e : Evidence) :
    inspectCase check_83a6481c4672_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83a6481c4672_43.situation = .yes ∧ e.responseScope check_83a6481c4672_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83a6481c4672_43.branch e = .yes ∧
    e.record check_83a6481c4672_43.branch check_83a6481c4672_43.response = .yes :=
  documented_iff check_83a6481c4672_43 e
example : tests check_83a6481c4672_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第四十六条（节选）　违反本条例第二十九条第一款规定的，由有关部门予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_83a6481c4672_46 : Rule :=
  ⟨"违反本条例第二十九条第一款规定的", "由有关部门予以处罚", .impose⟩
theorem rule_83a6481c4672_46 (e : Evidence) :
    inspectCase check_83a6481c4672_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83a6481c4672_46.situation = .yes ∧ e.responseScope check_83a6481c4672_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83a6481c4672_46.branch e = .yes ∧
    e.record check_83a6481c4672_46.branch check_83a6481c4672_46.response = .yes :=
  documented_iff check_83a6481c4672_46 e
example : tests check_83a6481c4672_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第十七条（节选）　因使用不合格药品、不合格医疗器械或者违反诊疗护理规程，造成人身伤害的，应当依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_3bcca7453f14_17 : Rule :=
  ⟨"因使用不合格药品、不合格医疗器械或者违反诊疗护理规程，造成人身伤害的", "应当依法承担民事责任", .liability⟩
theorem rule_3bcca7453f14_17 (e : Evidence) :
    inspectCase check_3bcca7453f14_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bcca7453f14_17.situation = .yes ∧ e.responseScope check_3bcca7453f14_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bcca7453f14_17.branch e = .yes ∧
    e.record check_3bcca7453f14_17.branch check_3bcca7453f14_17.response = .yes :=
  documented_iff check_3bcca7453f14_17 e
example : tests check_3bcca7453f14_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十七条（节选）　辅警在履行工作职责时，给公民、法人和其他组织合法权益造成损害的，由公安机关依法承担相应责任。
明示条件分句·追责前提及认定核对
-/
def check_d35b3c504bec_27 : Rule :=
  ⟨"辅警在履行工作职责时，给公民、法人和其他组织合法权益造成损害的", "由公安机关依法承担相应责任", .liability⟩
theorem rule_d35b3c504bec_27 (e : Evidence) :
    inspectCase check_d35b3c504bec_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d35b3c504bec_27.situation = .yes ∧ e.responseScope check_d35b3c504bec_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d35b3c504bec_27.branch e = .yes ∧
    e.record check_d35b3c504bec_27.branch check_d35b3c504bec_27.response = .yes :=
  documented_iff check_d35b3c504bec_27 e
example : tests check_d35b3c504bec_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二十八条（节选）　阻碍辅警依法履行职责或者对辅警实施不法侵害的，依法追究阻碍人或者侵害人的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_d35b3c504bec_28 : Rule :=
  ⟨"阻碍辅警依法履行职责或者对辅警实施不法侵害的", "依法追究阻碍人或者侵害人的法律责任", .liability⟩
theorem rule_d35b3c504bec_28 (e : Evidence) :
    inspectCase check_d35b3c504bec_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d35b3c504bec_28.situation = .yes ∧ e.responseScope check_d35b3c504bec_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d35b3c504bec_28.branch e = .yes ∧
    e.record check_d35b3c504bec_28.branch check_d35b3c504bec_28.response = .yes :=
  documented_iff check_d35b3c504bec_28 e
example : tests check_d35b3c504bec_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第四十五条（节选）　违反本条例第三十五条规定，未经指定通道运载动物、动物产品进入本自治区的，由县级以上人民政府农业农村主管部门对运输人处五千元以上一万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_4a2c796ccf81_45 : Rule :=
  ⟨"违反本条例第三十五条规定，未经指定通道运载动物、动物产品进入本自治区的", "由县级以上人民政府农业农村主管部门对运输人处五千元以上一万元以下罚款", .impose⟩
theorem rule_4a2c796ccf81_45 (e : Evidence) :
    inspectCase check_4a2c796ccf81_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a2c796ccf81_45.situation = .yes ∧ e.responseScope check_4a2c796ccf81_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a2c796ccf81_45.branch e = .yes ∧
    e.record check_4a2c796ccf81_45.branch check_4a2c796ccf81_45.response = .yes :=
  documented_iff check_4a2c796ccf81_45 e
example : tests check_4a2c796ccf81_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十八条（节选）　用人单位违反本条例有关试用期的规定使用劳动者的，由劳动保障行政部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_99e644f36e45_48 : Rule :=
  ⟨"用人单位违反本条例有关试用期的规定使用劳动者的", "由劳动保障行政部门给予警告，责令限期改正", .impose⟩
theorem rule_99e644f36e45_48 (e : Evidence) :
    inspectCase check_99e644f36e45_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e644f36e45_48.situation = .yes ∧ e.responseScope check_99e644f36e45_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e644f36e45_48.branch e = .yes ∧
    e.record check_99e644f36e45_48.branch check_99e644f36e45_48.response = .yes :=
  documented_iff check_99e644f36e45_48 e
example : tests check_99e644f36e45_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第五十三条（节选）　劳动者违反本条例规定解除劳动合同或者违反劳动合同中约定的保密事项、竞业限制事项，给用人单位生产、经营和工作造成损失的，应当依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_99e644f36e45_53 : Rule :=
  ⟨"劳动者违反本条例规定解除劳动合同或者违反劳动合同中约定的保密事项、竞业限制事项，给用人单位生产、经营和工作造成损失的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_99e644f36e45_53 (e : Evidence) :
    inspectCase check_99e644f36e45_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99e644f36e45_53.situation = .yes ∧ e.responseScope check_99e644f36e45_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99e644f36e45_53.branch e = .yes ∧
    e.record check_99e644f36e45_53.branch check_99e644f36e45_53.response = .yes :=
  documented_iff check_99e644f36e45_53 e
example : tests check_99e644f36e45_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三十五条（节选）　违反本条例第十一条规定的，监督检查部门应当责令停止违法活动，没收违法所得，监督销毁其侵权的包装、装潢以及与侵权的包装、装潢难以分离的物品，并处以违法所得一倍至三倍的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_3d6bc906a97c_35 : Rule :=
  ⟨"违反本条例第十一条规定的", "监督检查部门应当责令停止违法活动，没收违法所得，监督销毁其侵权的包装、装潢以及与侵权的包装、装潢难以分离的物品，并处以违法所得一倍至三倍的罚款", .impose⟩
theorem rule_3d6bc906a97c_35 (e : Evidence) :
    inspectCase check_3d6bc906a97c_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d6bc906a97c_35.situation = .yes ∧ e.responseScope check_3d6bc906a97c_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d6bc906a97c_35.branch e = .yes ∧
    e.record check_3d6bc906a97c_35.branch check_3d6bc906a97c_35.response = .yes :=
  documented_iff check_3d6bc906a97c_35 e
example : tests check_3d6bc906a97c_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十八条（节选）　拒绝、阻碍监督检查部门执行职务的，由公安机关依照《中华人民共和国治安管理处罚条例》予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_3d6bc906a97c_48 : Rule :=
  ⟨"拒绝、阻碍监督检查部门执行职务的", "由公安机关依照《中华人民共和国治安管理处罚条例》予以处罚", .impose⟩
theorem rule_3d6bc906a97c_48 (e : Evidence) :
    inspectCase check_3d6bc906a97c_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d6bc906a97c_48.situation = .yes ∧ e.responseScope check_3d6bc906a97c_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d6bc906a97c_48.branch e = .yes ∧
    e.record check_3d6bc906a97c_48.branch check_3d6bc906a97c_48.response = .yes :=
  documented_iff check_3d6bc906a97c_48 e
example : tests check_3d6bc906a97c_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三十五条（节选）　违反本条例第十七条第一款、第十九条规定，未经批准开办中医医疗机构或者非法行医的，由县级以上人民政府卫生行政部门予以取缔，没收其违法所得及药品、器械，并处十万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_b10012f1c9bd_35 : Rule :=
  ⟨"违反本条例第十七条第一款、第十九条规定，未经批准开办中医医疗机构或者非法行医的", "由县级以上人民政府卫生行政部门予以取缔，没收其违法所得及药品、器械，并处十万元以下的罚款", .impose⟩
theorem rule_b10012f1c9bd_35 (e : Evidence) :
    inspectCase check_b10012f1c9bd_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b10012f1c9bd_35.situation = .yes ∧ e.responseScope check_b10012f1c9bd_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b10012f1c9bd_35.branch e = .yes ∧
    e.record check_b10012f1c9bd_35.branch check_b10012f1c9bd_35.response = .yes :=
  documented_iff check_b10012f1c9bd_35 e
example : tests check_b10012f1c9bd_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十五条（节选）　对依法应当编制国土空间规划而未组织编制，或者未按照法定程序编制、审批、修改国土空间规划的，由上级人民政府责令改正，通报批评；
明示条件分句·责令事项及前提核对
-/
def check_2621b1950e60_65 : Rule :=
  ⟨"对依法应当编制国土空间规划而未组织编制，或者未按照法定程序编制、审批、修改国土空间规划的", "由上级人民政府责令改正，通报批评", .rectify⟩
theorem rule_2621b1950e60_65 (e : Evidence) :
    inspectCase check_2621b1950e60_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2621b1950e60_65.situation = .yes ∧ e.responseScope check_2621b1950e60_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2621b1950e60_65.branch e = .yes ∧
    e.record check_2621b1950e60_65.branch check_2621b1950e60_65.response = .yes :=
  documented_iff check_2621b1950e60_65 e
example : tests check_2621b1950e60_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十九条（节选）　违反本条例第四十一条第二项至第六项、第四十二条规定，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_16696bd43dac_59 : Rule :=
  ⟨"违反本条例第四十一条第二项至第六项、第四十二条规定，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_16696bd43dac_59 (e : Evidence) :
    inspectCase check_16696bd43dac_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16696bd43dac_59.situation = .yes ∧ e.responseScope check_16696bd43dac_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16696bd43dac_59.branch e = .yes ∧
    e.record check_16696bd43dac_59.branch check_16696bd43dac_59.response = .yes :=
  documented_iff check_16696bd43dac_59 e
example : tests check_16696bd43dac_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第六十三条（节选）　违反本条例第四十九条第一款规定的，由行为人所在单位或者居住地的村民委员会、居民委员会批评教育，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_16696bd43dac_63 : Rule :=
  ⟨"违反本条例第四十九条第一款规定的", "由行为人所在单位或者居住地的村民委员会、居民委员会批评教育，责令改正", .rectify⟩
theorem rule_16696bd43dac_63 (e : Evidence) :
    inspectCase check_16696bd43dac_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16696bd43dac_63.situation = .yes ∧ e.responseScope check_16696bd43dac_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16696bd43dac_63.branch e = .yes ∧
    e.record check_16696bd43dac_63.branch check_16696bd43dac_63.response = .yes :=
  documented_iff check_16696bd43dac_63 e
example : tests check_16696bd43dac_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第六十六条（节选）　违反本条例规定，法律、行政法规另有规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_8f7023be3ad0_66 : Rule :=
  ⟨"违反本条例规定，法律、行政法规另有规定的", "从其规定", .refer⟩
theorem rule_8f7023be3ad0_66 (e : Evidence) :
    inspectCase check_8f7023be3ad0_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f7023be3ad0_66.situation = .yes ∧ e.responseScope check_8f7023be3ad0_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f7023be3ad0_66.branch e = .yes ∧
    e.record check_8f7023be3ad0_66.branch check_8f7023be3ad0_66.response = .yes :=
  documented_iff check_8f7023be3ad0_66 e
example : tests check_8f7023be3ad0_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第三十三条（节选）　违反本办法，有第十四条规定行为之一的，由公安、自然资源、生态环境、林业和草原等部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c16c85cf3155_33 : Rule :=
  ⟨"违反本办法，有第十四条规定行为之一的", "由公安、自然资源、生态环境、林业和草原等部门依法予以处罚", .impose⟩
theorem rule_c16c85cf3155_33 (e : Evidence) :
    inspectCase check_c16c85cf3155_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c16c85cf3155_33.situation = .yes ∧ e.responseScope check_c16c85cf3155_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c16c85cf3155_33.branch e = .yes ∧
    e.record check_c16c85cf3155_33.branch check_c16c85cf3155_33.response = .yes :=
  documented_iff check_c16c85cf3155_33 e
example : tests check_c16c85cf3155_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第二十五条（节选）　违反本规定，向未成年人提供文身服务或者引诱、教唆、胁迫未成年人文身的，由县级以上人民政府市场监管、卫生健康等部门按照职责分工责令改正，给予警告，并处五千元以上二万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_8c3e7e9b926d_25 : Rule :=
  ⟨"违反本规定，向未成年人提供文身服务或者引诱、教唆、胁迫未成年人文身的", "由县级以上人民政府市场监管、卫生健康等部门按照职责分工责令改正，给予警告，并处五千元以上二万元以下罚款", .impose⟩
theorem rule_8c3e7e9b926d_25 (e : Evidence) :
    inspectCase check_8c3e7e9b926d_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c3e7e9b926d_25.situation = .yes ∧ e.responseScope check_8c3e7e9b926d_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c3e7e9b926d_25.branch e = .yes ∧
    e.record check_8c3e7e9b926d_25.branch check_8c3e7e9b926d_25.response = .yes :=
  documented_iff check_8c3e7e9b926d_25 e
example : tests check_8c3e7e9b926d_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十八条（节选）　企业无标准依据生产产品或不按照所登记、备案的产品标准组织生产和检验的，由县级以上地方人民政府标准化行政主管部门责令其限期改正；
明示条件分句·责令事项及前提核对
-/
def check_f50ca03f939c_28 : Rule :=
  ⟨"企业无标准依据生产产品或不按照所登记、备案的产品标准组织生产和检验的", "由县级以上地方人民政府标准化行政主管部门责令其限期改正", .rectify⟩
theorem rule_f50ca03f939c_28 (e : Evidence) :
    inspectCase check_f50ca03f939c_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f50ca03f939c_28.situation = .yes ∧ e.responseScope check_f50ca03f939c_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f50ca03f939c_28.branch e = .yes ∧
    e.record check_f50ca03f939c_28.branch check_f50ca03f939c_28.response = .yes :=
  documented_iff check_f50ca03f939c_28 e
example : tests check_f50ca03f939c_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第二十一条（节选）　违反本办法规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石等可能造成水土流失活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，对个人处一千元以上一万元以下的罚款，对单位处二万元以上二十万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_3d1da0e2e8d2_21 : Rule :=
  ⟨"违反本办法规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石等可能造成水土流失活动的", "由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，对个人处一千元以上一万元以下的罚款，对单位处二万元以上二十万元以下的罚款", .impose⟩
theorem rule_3d1da0e2e8d2_21 (e : Evidence) :
    inspectCase check_3d1da0e2e8d2_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d1da0e2e8d2_21.situation = .yes ∧ e.responseScope check_3d1da0e2e8d2_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d1da0e2e8d2_21.branch e = .yes ∧
    e.record check_3d1da0e2e8d2_21.branch check_3d1da0e2e8d2_21.response = .yes :=
  documented_iff check_3d1da0e2e8d2_21 e
example : tests check_3d1da0e2e8d2_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十七条（节选）　违反本办法第十五条规定的，由消防救援机构责令改正，处五千元以上五万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c603a37ff111_37 : Rule :=
  ⟨"违反本办法第十五条规定的", "由消防救援机构责令改正，处五千元以上五万元以下罚款", .impose⟩
theorem rule_c603a37ff111_37 (e : Evidence) :
    inspectCase check_c603a37ff111_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c603a37ff111_37.situation = .yes ∧ e.responseScope check_c603a37ff111_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c603a37ff111_37.branch e = .yes ∧
    e.record check_c603a37ff111_37.branch check_c603a37ff111_37.response = .yes :=
  documented_iff check_c603a37ff111_37 e
example : tests check_c603a37ff111_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十五条（节选）　违反本办法规定，开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的，由县级以上人民政府节能行政主管部门责令停止建设或者停止生产、使用，限期改造；
明示条件分句·责令事项及前提核对
-/
def check_cc38368cd389_45 : Rule :=
  ⟨"违反本办法规定，开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的", "由县级以上人民政府节能行政主管部门责令停止建设或者停止生产、使用，限期改造", .rectify⟩
theorem rule_cc38368cd389_45 (e : Evidence) :
    inspectCase check_cc38368cd389_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc38368cd389_45.situation = .yes ∧ e.responseScope check_cc38368cd389_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc38368cd389_45.branch e = .yes ∧
    e.record check_cc38368cd389_45.branch check_cc38368cd389_45.response = .yes :=
  documented_iff check_cc38368cd389_45 e
example : tests check_cc38368cd389_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第三十一条（节选）　违反本规定的行为，法律法规已有法律责任规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_0892df52fbc2_31 : Rule :=
  ⟨"违反本规定的行为，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_0892df52fbc2_31 (e : Evidence) :
    inspectCase check_0892df52fbc2_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0892df52fbc2_31.situation = .yes ∧ e.responseScope check_0892df52fbc2_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0892df52fbc2_31.branch e = .yes ∧
    e.record check_0892df52fbc2_31.branch check_0892df52fbc2_31.response = .yes :=
  documented_iff check_0892df52fbc2_31 e
example : tests check_0892df52fbc2_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第三十一条（节选）　违反本条例第二十条第二项、第三项、第四项规定的，由国土、林业、民政、公安、环保等部门依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_67b64eb1b442_31 : Rule :=
  ⟨"违反本条例第二十条第二项、第三项、第四项规定的", "由国土、林业、民政、公安、环保等部门依法给予处罚", .impose⟩
theorem rule_67b64eb1b442_31 (e : Evidence) :
    inspectCase check_67b64eb1b442_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67b64eb1b442_31.situation = .yes ∧ e.responseScope check_67b64eb1b442_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67b64eb1b442_31.branch e = .yes ∧
    e.record check_67b64eb1b442_31.branch check_67b64eb1b442_31.response = .yes :=
  documented_iff check_67b64eb1b442_31 e
example : tests check_67b64eb1b442_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五十九条（节选）　工程监理、招标代理、质量检测等中介服务机构不履行职责，或与委托单位隶属于同一管理单位，或具有股份利益或其他利害关系进行中介服务活动的，依照有关法律、法规、规章处罚。
明示条件分句·处理依据转引核对
-/
def check_270a545e5fe5_59 : Rule :=
  ⟨"工程监理、招标代理、质量检测等中介服务机构不履行职责，或与委托单位隶属于同一管理单位，或具有股份利益或其他利害关系进行中介服务活动的", "依照有关法律、法规、规章处罚", .refer⟩
theorem rule_270a545e5fe5_59 (e : Evidence) :
    inspectCase check_270a545e5fe5_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_270a545e5fe5_59.situation = .yes ∧ e.responseScope check_270a545e5fe5_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_270a545e5fe5_59.branch e = .yes ∧
    e.record check_270a545e5fe5_59.branch check_270a545e5fe5_59.response = .yes :=
  documented_iff check_270a545e5fe5_59 e
example : tests check_270a545e5fe5_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三十七条（节选）　违反本条例规定，注册建筑师、注册结构工程师等注册执业人员，因过错造成工程质量事故的，责令停止执业一年；
明示条件分句·责令事项及前提核对
-/
def check_6ee58cbdb214_37 : Rule :=
  ⟨"违反本条例规定，注册建筑师、注册结构工程师等注册执业人员，因过错造成工程质量事故的", "责令停止执业一年", .rectify⟩
theorem rule_6ee58cbdb214_37 (e : Evidence) :
    inspectCase check_6ee58cbdb214_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ee58cbdb214_37.situation = .yes ∧ e.responseScope check_6ee58cbdb214_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ee58cbdb214_37.branch e = .yes ∧
    e.record check_6ee58cbdb214_37.branch check_6ee58cbdb214_37.response = .yes :=
  documented_iff check_6ee58cbdb214_37 e
example : tests check_6ee58cbdb214_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十五条（节选）　违反本条例的规定，拒交、逃交、少交车辆通行费故意堵塞收费道口、强行冲卡、殴打收费公路管理人员、破坏收费设施或者从事其他扰乱收费公路经营管理秩序活动，违反治安管理处罚行为的，由公安机关依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_7c328f5835db_35 : Rule :=
  ⟨"违反本条例的规定，拒交、逃交、少交车辆通行费故意堵塞收费道口、强行冲卡、殴打收费公路管理人员、破坏收费设施或者从事其他扰乱收费公路经营管理秩序活动，违反治安管理处罚行为的", "由公安机关依法予以处罚", .impose⟩
theorem rule_7c328f5835db_35 (e : Evidence) :
    inspectCase check_7c328f5835db_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c328f5835db_35.situation = .yes ∧ e.responseScope check_7c328f5835db_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c328f5835db_35.branch e = .yes ∧
    e.record check_7c328f5835db_35.branch check_7c328f5835db_35.response = .yes :=
  documented_iff check_7c328f5835db_35 e
example : tests check_7c328f5835db_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第二十三条（节选）　违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_5131b4984288_23 : Rule :=
  ⟨"违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_5131b4984288_23 (e : Evidence) :
    inspectCase check_5131b4984288_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5131b4984288_23.situation = .yes ∧ e.responseScope check_5131b4984288_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5131b4984288_23.branch e = .yes ∧
    e.record check_5131b4984288_23.branch check_5131b4984288_23.response = .yes :=
  documented_iff check_5131b4984288_23 e
example : tests check_5131b4984288_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第五十一条（节选）　村民选举委员会不主持村民委员会工作移交或者上一届村民委员会不办理移交手续的，由乡、镇人民政府责令改正；
明示条件分句·责令事项及前提核对
-/
def check_03e8974e4416_51 : Rule :=
  ⟨"村民选举委员会不主持村民委员会工作移交或者上一届村民委员会不办理移交手续的", "由乡、镇人民政府责令改正", .rectify⟩
theorem rule_03e8974e4416_51 (e : Evidence) :
    inspectCase check_03e8974e4416_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03e8974e4416_51.situation = .yes ∧ e.responseScope check_03e8974e4416_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03e8974e4416_51.branch e = .yes ∧
    e.record check_03e8974e4416_51.branch check_03e8974e4416_51.response = .yes :=
  documented_iff check_03e8974e4416_51 e
example : tests check_03e8974e4416_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十七条（节选）　违反本条例第十一条第二款、第十二条规定的，由县级以上气象主管机构按照权限责令改正，给予警告，可以并处五万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4f0ce48c8e81_27 : Rule :=
  ⟨"违反本条例第十一条第二款、第十二条规定的", "由县级以上气象主管机构按照权限责令改正，给予警告，可以并处五万元以下罚款", .impose⟩
theorem rule_4f0ce48c8e81_27 (e : Evidence) :
    inspectCase check_4f0ce48c8e81_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f0ce48c8e81_27.situation = .yes ∧ e.responseScope check_4f0ce48c8e81_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f0ce48c8e81_27.branch e = .yes ∧
    e.record check_4f0ce48c8e81_27.branch check_4f0ce48c8e81_27.response = .yes :=
  documented_iff check_4f0ce48c8e81_27 e
example : tests check_4f0ce48c8e81_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十九条（节选）　违反本条例第二十二条、第二十三条规定，安装不符合使用要求的雷电灾害防护装置的，由县级以上气象主管机构按照权限责令改正，给予警告。
明示条件分句·处罚条件及认定核对
-/
def check_4f0ce48c8e81_29 : Rule :=
  ⟨"违反本条例第二十二条、第二十三条规定，安装不符合使用要求的雷电灾害防护装置的", "由县级以上气象主管机构按照权限责令改正，给予警告", .impose⟩
theorem rule_4f0ce48c8e81_29 (e : Evidence) :
    inspectCase check_4f0ce48c8e81_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f0ce48c8e81_29.situation = .yes ∧ e.responseScope check_4f0ce48c8e81_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f0ce48c8e81_29.branch e = .yes ∧
    e.record check_4f0ce48c8e81_29.branch check_4f0ce48c8e81_29.response = .yes :=
  documented_iff check_4f0ce48c8e81_29 e
example : tests check_4f0ce48c8e81_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十一条（节选）　违反本条例规定，使用超过有效期的《清真食品准营证》的，由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门给予警告，责令限期办理延期手续；
明示条件分句·处罚条件及认定核对
-/
def check_90ce0cc03161_31 : Rule :=
  ⟨"违反本条例规定，使用超过有效期的《清真食品准营证》的", "由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门给予警告，责令限期办理延期手续", .impose⟩
theorem rule_90ce0cc03161_31 (e : Evidence) :
    inspectCase check_90ce0cc03161_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_31.situation = .yes ∧ e.responseScope check_90ce0cc03161_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_31.branch e = .yes ∧
    e.record check_90ce0cc03161_31.branch check_90ce0cc03161_31.response = .yes :=
  documented_iff check_90ce0cc03161_31 e
example : tests check_90ce0cc03161_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十四条（节选）　违反本条例规定，清真食品生产、经营企业和个体工商户未悬挂《清真食品准营证》的，由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_90ce0cc03161_34 : Rule :=
  ⟨"违反本条例规定，清真食品生产、经营企业和个体工商户未悬挂《清真食品准营证》的", "由市、县（市、区）民族事务工作部门、市场监督管理部门或者综合执法部门给予警告，责令改正", .impose⟩
theorem rule_90ce0cc03161_34 (e : Evidence) :
    inspectCase check_90ce0cc03161_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_34.situation = .yes ∧ e.responseScope check_90ce0cc03161_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_34.branch e = .yes ∧
    e.record check_90ce0cc03161_34.branch check_90ce0cc03161_34.response = .yes :=
  documented_iff check_90ce0cc03161_34 e
example : tests check_90ce0cc03161_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十六条（节选）　违反本条例规定，清真食品生产、经营企业和个体工商户将清真食品与不符合清真饮食习惯的食品混放，或者将供应清真餐饮的餐具与供应其他餐饮的餐具混放、混运、混合清洗的，由市、县（市、区）市场监督管理部门给予警告，责令改正，并处以一千元至五千元的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_90ce0cc03161_36 : Rule :=
  ⟨"违反本条例规定，清真食品生产、经营企业和个体工商户将清真食品与不符合清真饮食习惯的食品混放，或者将供应清真餐饮的餐具与供应其他餐饮的餐具混放、混运、混合清洗的", "由市、县（市、区）市场监督管理部门给予警告，责令改正，并处以一千元至五千元的罚款", .impose⟩
theorem rule_90ce0cc03161_36 (e : Evidence) :
    inspectCase check_90ce0cc03161_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ce0cc03161_36.situation = .yes ∧ e.responseScope check_90ce0cc03161_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ce0cc03161_36.branch e = .yes ∧
    e.record check_90ce0cc03161_36.branch check_90ce0cc03161_36.response = .yes :=
  documented_iff check_90ce0cc03161_36 e
example : tests check_90ce0cc03161_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十九条（节选）　违反本条例规定，建设单位在物业管理区域内不按照规定配置物业服务用房的，由设区的市、县（市、区）房地产行政主管部门依据职权责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_165598f092ac_49 : Rule :=
  ⟨"违反本条例规定，建设单位在物业管理区域内不按照规定配置物业服务用房的", "由设区的市、县（市、区）房地产行政主管部门依据职权责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款", .impose⟩
theorem rule_165598f092ac_49 (e : Evidence) :
    inspectCase check_165598f092ac_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_165598f092ac_49.situation = .yes ∧ e.responseScope check_165598f092ac_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_165598f092ac_49.branch e = .yes ∧
    e.record check_165598f092ac_49.branch check_165598f092ac_49.response = .yes :=
  documented_iff check_165598f092ac_49 e
example : tests check_165598f092ac_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十一条（节选）　违反本条例规定，建设单位擅自处分属于业主的物业共用部位、共用设施设备的所有权或者使用权的，由设区的市、县（市、区）房地产行政主管部门依据职权处以五万元以上二十万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_165598f092ac_51 : Rule :=
  ⟨"违反本条例规定，建设单位擅自处分属于业主的物业共用部位、共用设施设备的所有权或者使用权的", "由设区的市、县（市、区）房地产行政主管部门依据职权处以五万元以上二十万元以下罚款", .impose⟩
theorem rule_165598f092ac_51 (e : Evidence) :
    inspectCase check_165598f092ac_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_165598f092ac_51.situation = .yes ∧ e.responseScope check_165598f092ac_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_165598f092ac_51.branch e = .yes ∧
    e.record check_165598f092ac_51.branch check_165598f092ac_51.response = .yes :=
  documented_iff check_165598f092ac_51 e
example : tests check_165598f092ac_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三十七条（节选）　违反本条例规定，供水项目未经卫生健康主管部门参加选址、设计审查和竣工验收而擅自供水的，由卫生健康主管部门责令限期改正，并处以五千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ab2880f1a728_37 : Rule :=
  ⟨"违反本条例规定，供水项目未经卫生健康主管部门参加选址、设计审查和竣工验收而擅自供水的", "由卫生健康主管部门责令限期改正，并处以五千元罚款", .impose⟩
theorem rule_ab2880f1a728_37 (e : Evidence) :
    inspectCase check_ab2880f1a728_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab2880f1a728_37.situation = .yes ∧ e.responseScope check_ab2880f1a728_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab2880f1a728_37.branch e = .yes ∧
    e.record check_ab2880f1a728_37.branch check_ab2880f1a728_37.response = .yes :=
  documented_iff check_ab2880f1a728_37 e
example : tests check_ab2880f1a728_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第四十二条（节选）　购买、使用的涉水产品未取得卫生许可的，由卫生健康主管部门处以五千元以上二万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ab2880f1a728_42 : Rule :=
  ⟨"购买、使用的涉水产品未取得卫生许可的", "由卫生健康主管部门处以五千元以上二万元以下罚款", .impose⟩
theorem rule_ab2880f1a728_42 (e : Evidence) :
    inspectCase check_ab2880f1a728_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab2880f1a728_42.situation = .yes ∧ e.responseScope check_ab2880f1a728_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab2880f1a728_42.branch e = .yes ∧
    e.record check_ab2880f1a728_42.branch check_ab2880f1a728_42.response = .yes :=
  documented_iff check_ab2880f1a728_42 e
example : tests check_ab2880f1a728_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四十三条（节选）　违反本条例第三十一条规定，实施危害电力线路设施安全行为的，由县级以上人民政府电力管理部门责令停止违法行为，对个人处以二百元以上一千元以下罚款，对单位处以一千元以上五千元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_cde6c0e0527e_43 : Rule :=
  ⟨"违反本条例第三十一条规定，实施危害电力线路设施安全行为的", "由县级以上人民政府电力管理部门责令停止违法行为，对个人处以二百元以上一千元以下罚款，对单位处以一千元以上五千元以下罚款", .impose⟩
theorem rule_cde6c0e0527e_43 (e : Evidence) :
    inspectCase check_cde6c0e0527e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cde6c0e0527e_43.situation = .yes ∧ e.responseScope check_cde6c0e0527e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cde6c0e0527e_43.branch e = .yes ∧
    e.record check_cde6c0e0527e_43.branch check_cde6c0e0527e_43.response = .yes :=
  documented_iff check_cde6c0e0527e_43 e
example : tests check_cde6c0e0527e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二十五条（节选）　违反本规定，驾驶未登记、未悬挂号牌的电动自行车上道路行驶，或者故意遮挡、污损电动自行车号牌的，由公安机关交通管理部门责令改正，处三十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_780393bb079a_25 : Rule :=
  ⟨"违反本规定，驾驶未登记、未悬挂号牌的电动自行车上道路行驶，或者故意遮挡、污损电动自行车号牌的", "由公安机关交通管理部门责令改正，处三十元罚款", .impose⟩
theorem rule_780393bb079a_25 (e : Evidence) :
    inspectCase check_780393bb079a_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_780393bb079a_25.situation = .yes ∧ e.responseScope check_780393bb079a_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_780393bb079a_25.branch e = .yes ∧
    e.record check_780393bb079a_25.branch check_780393bb079a_25.response = .yes :=
  documented_iff check_780393bb079a_25 e
example : tests check_780393bb079a_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十七条（节选）　违反本条例规定，未经备案接收眼角膜的，由自治区人民政府卫生健康主管部门责令停止违法行为，并处五万元以上十万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_e5bb3bfddc0f_17 : Rule :=
  ⟨"违反本条例规定，未经备案接收眼角膜的", "由自治区人民政府卫生健康主管部门责令停止违法行为，并处五万元以上十万元以下罚款", .impose⟩
theorem rule_e5bb3bfddc0f_17 (e : Evidence) :
    inspectCase check_e5bb3bfddc0f_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5bb3bfddc0f_17.situation = .yes ∧ e.responseScope check_e5bb3bfddc0f_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5bb3bfddc0f_17.branch e = .yes ∧
    e.record check_e5bb3bfddc0f_17.branch check_e5bb3bfddc0f_17.response = .yes :=
  documented_iff check_e5bb3bfddc0f_17 e
example : tests check_e5bb3bfddc0f_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第十四条（节选）　对违反社会保障资金管理规定的行为，需要依法给予处理、处罚的，审计机关应当在法定职权范围内作出审计决定或者向有关主管部门提出处罚、处理意见。
明示条件分句·处罚条件及认定核对
-/
def check_4cfc2a16b61d_14 : Rule :=
  ⟨"对违反社会保障资金管理规定的行为，需要依法给予处理、处罚的", "审计机关应当在法定职权范围内作出审计决定或者向有关主管部门提出处罚、处理意见", .impose⟩
theorem rule_4cfc2a16b61d_14 (e : Evidence) :
    inspectCase check_4cfc2a16b61d_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4cfc2a16b61d_14.situation = .yes ∧ e.responseScope check_4cfc2a16b61d_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4cfc2a16b61d_14.branch e = .yes ∧
    e.record check_4cfc2a16b61d_14.branch check_4cfc2a16b61d_14.response = .yes :=
  documented_iff check_4cfc2a16b61d_14 e
example : tests check_4cfc2a16b61d_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第七十九条（节选）　采取虚报、隐瞒、伪造等手段骗取社会救助资金、物资或者服务的，由有关部门决定停止社会救助，责令退回非法获取的社会救助资金、物资，可以依法处以罚款；
明示条件分句·处罚条件及认定核对
-/
def check_719fa6e5c2d3_79 : Rule :=
  ⟨"采取虚报、隐瞒、伪造等手段骗取社会救助资金、物资或者服务的", "由有关部门决定停止社会救助，责令退回非法获取的社会救助资金、物资，可以依法处以罚款", .impose⟩
theorem rule_719fa6e5c2d3_79 (e : Evidence) :
    inspectCase check_719fa6e5c2d3_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_719fa6e5c2d3_79.situation = .yes ∧ e.responseScope check_719fa6e5c2d3_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_719fa6e5c2d3_79.branch e = .yes ∧
    e.record check_719fa6e5c2d3_79.branch check_719fa6e5c2d3_79.response = .yes :=
  documented_iff check_719fa6e5c2d3_79 e
example : tests check_719fa6e5c2d3_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第二十一条（节选）　违反本条例规定，以社会科学普及为名从事危害国家安全、损害社会公共利益或者他人合法权益活动的，依照有关法律、法规的规定，予以处罚。
明示条件分句·处理依据转引核对
-/
def check_5f8f937f020a_21 : Rule :=
  ⟨"违反本条例规定，以社会科学普及为名从事危害国家安全、损害社会公共利益或者他人合法权益活动的", "依照有关法律、法规的规定，予以处罚", .refer⟩
theorem rule_5f8f937f020a_21 (e : Evidence) :
    inspectCase check_5f8f937f020a_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f8f937f020a_21.situation = .yes ∧ e.responseScope check_5f8f937f020a_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f8f937f020a_21.branch e = .yes ∧
    e.record check_5f8f937f020a_21.branch check_5f8f937f020a_21.response = .yes :=
  documented_iff check_5f8f937f020a_21 e
example : tests check_5f8f937f020a_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十六条（节选）　违反本条例规定，非法采集、买卖、运输麻黄草的，由林业和草原、工业和信息化、公安等主管部门依据职责予以没收，并没收违法所得，处一万元以上十万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_031f7a523a6c_46 : Rule :=
  ⟨"违反本条例规定，非法采集、买卖、运输麻黄草的", "由林业和草原、工业和信息化、公安等主管部门依据职责予以没收，并没收违法所得，处一万元以上十万元以下罚款", .impose⟩
theorem rule_031f7a523a6c_46 (e : Evidence) :
    inspectCase check_031f7a523a6c_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_031f7a523a6c_46.situation = .yes ∧ e.responseScope check_031f7a523a6c_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_031f7a523a6c_46.branch e = .yes ∧
    e.record check_031f7a523a6c_46.branch check_031f7a523a6c_46.response = .yes :=
  documented_iff check_031f7a523a6c_46 e
example : tests check_031f7a523a6c_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第四十条（节选）　各级人民政府及有关部门专职从事突发事件应对工作或者专业监测工作的人员，不依法履行职责，玩忽职守，造成突发事件应对延误、事态扩大等后果的，由相关有权机关依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_92ca26063da8_40 : Rule :=
  ⟨"各级人民政府及有关部门专职从事突发事件应对工作或者专业监测工作的人员，不依法履行职责，玩忽职守，造成突发事件应对延误、事态扩大等后果的", "由相关有权机关依法给予处分", .discipline⟩
theorem rule_92ca26063da8_40 (e : Evidence) :
    inspectCase check_92ca26063da8_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92ca26063da8_40.situation = .yes ∧ e.responseScope check_92ca26063da8_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92ca26063da8_40.branch e = .yes ∧
    e.record check_92ca26063da8_40.branch check_92ca26063da8_40.response = .yes :=
  documented_iff check_92ca26063da8_40 e
example : tests check_92ca26063da8_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十九条（节选）　结核病防治机构在抗结核病药品的采购、销售中违反药品管理法律、法规的，由药品监督管理部门予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_2e395d601de4_29 : Rule :=
  ⟨"结核病防治机构在抗结核病药品的采购、销售中违反药品管理法律、法规的", "由药品监督管理部门予以处罚", .impose⟩
theorem rule_2e395d601de4_29 (e : Evidence) :
    inspectCase check_2e395d601de4_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e395d601de4_29.situation = .yes ∧ e.responseScope check_2e395d601de4_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e395d601de4_29.branch e = .yes ∧
    e.record check_2e395d601de4_29.branch check_2e395d601de4_29.response = .yes :=
  documented_iff check_2e395d601de4_29 e
example : tests check_2e395d601de4_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第三十条（节选）　结核病防治机构及其工作人员出售、侵占、私分免费药品的，由县级以上人民政府卫生行政部门追回药品，处以一千元至一万元的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_2e395d601de4_30 : Rule :=
  ⟨"结核病防治机构及其工作人员出售、侵占、私分免费药品的", "由县级以上人民政府卫生行政部门追回药品，处以一千元至一万元的罚款", .impose⟩
theorem rule_2e395d601de4_30 (e : Evidence) :
    inspectCase check_2e395d601de4_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e395d601de4_30.situation = .yes ∧ e.responseScope check_2e395d601de4_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e395d601de4_30.branch e = .yes ∧
    e.record check_2e395d601de4_30.branch check_2e395d601de4_30.response = .yes :=
  documented_iff check_2e395d601de4_30 e
example : tests check_2e395d601de4_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第三十一条（节选）　违反本条例第十二条第二款规定的，由县级以上人民政府卫生行政部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_2e395d601de4_31 : Rule :=
  ⟨"违反本条例第十二条第二款规定的", "由县级以上人民政府卫生行政部门给予警告，责令限期改正", .impose⟩
theorem rule_2e395d601de4_31 (e : Evidence) :
    inspectCase check_2e395d601de4_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e395d601de4_31.situation = .yes ∧ e.responseScope check_2e395d601de4_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e395d601de4_31.branch e = .yes ∧
    e.record check_2e395d601de4_31.branch check_2e395d601de4_31.response = .yes :=
  documented_iff check_2e395d601de4_31 e
example : tests check_2e395d601de4_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第二十六条（节选）　凡不符合法定程序的，被检查对象有权拒绝检查和处罚；
明示条件分句·处罚条件及认定核对
-/
def check_08ed4e88bc27_26 : Rule :=
  ⟨"凡不符合法定程序的", "被检查对象有权拒绝检查和处罚", .impose⟩
theorem rule_08ed4e88bc27_26 (e : Evidence) :
    inspectCase check_08ed4e88bc27_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08ed4e88bc27_26.situation = .yes ∧ e.responseScope check_08ed4e88bc27_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08ed4e88bc27_26.branch e = .yes ∧
    e.record check_08ed4e88bc27_26.branch check_08ed4e88bc27_26.response = .yes :=
  documented_iff check_08ed4e88bc27_26 e
example : tests check_08ed4e88bc27_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六十三条（节选）　被申请人不履行或者无正当理由拖延履行行政复议决定书、调解书、意见书的，对负有责任的领导人员和直接责任人员依法给予警告、记过、记大过的处分；
明示条件分句·处罚条件及认定核对
-/
def check_df8f935d28cb_63 : Rule :=
  ⟨"被申请人不履行或者无正当理由拖延履行行政复议决定书、调解书、意见书的", "对负有责任的领导人员和直接责任人员依法给予警告、记过、记大过的处分", .impose⟩
theorem rule_df8f935d28cb_63 (e : Evidence) :
    inspectCase check_df8f935d28cb_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df8f935d28cb_63.situation = .yes ∧ e.responseScope check_df8f935d28cb_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df8f935d28cb_63.branch e = .yes ∧
    e.record check_df8f935d28cb_63.branch check_df8f935d28cb_63.response = .yes :=
  documented_iff check_df8f935d28cb_63 e
example : tests check_df8f935d28cb_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三十二条（节选）　计算机信息系统运营、使用单位以及互联网服务提供者和联网使用单位有违反本条例第十条、第二十条第二款规定行为之一的，对单位的主管负责人和其他直接责任人员可以处五千元以下罚款，对单位可以处五千元以上一万五千元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_9eda0f7342eb_32 : Rule :=
  ⟨"计算机信息系统运营、使用单位以及互联网服务提供者和联网使用单位有违反本条例第十条、第二十条第二款规定行为之一的", "对单位的主管负责人和其他直接责任人员可以处五千元以下罚款，对单位可以处五千元以上一万五千元以下罚款", .impose⟩
theorem rule_9eda0f7342eb_32 (e : Evidence) :
    inspectCase check_9eda0f7342eb_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9eda0f7342eb_32.situation = .yes ∧ e.responseScope check_9eda0f7342eb_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9eda0f7342eb_32.branch e = .yes ∧
    e.record check_9eda0f7342eb_32.branch check_9eda0f7342eb_32.response = .yes :=
  documented_iff check_9eda0f7342eb_32 e
example : tests check_9eda0f7342eb_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第五十一条（节选）　违反本条例规定，在生产葡萄酒过程中使用不符合食品安全标准的酿酒葡萄做原料，违反规定使用食品添加剂、食品相关产品的，由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的葡萄酒，并可以没收用于违法生产的工具、设备、原料等物品；
明示条件分句·处罚条件及认定核对
-/
def check_c53e3c463fea_51 : Rule :=
  ⟨"违反本条例规定，在生产葡萄酒过程中使用不符合食品安全标准的酿酒葡萄做原料，违反规定使用食品添加剂、食品相关产品的", "由县级以上人民政府市场监督管理部门没收违法所得和违法生产经营的葡萄酒，并可以没收用于违法生产的工具、设备、原料等物品", .impose⟩
theorem rule_c53e3c463fea_51 (e : Evidence) :
    inspectCase check_c53e3c463fea_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c53e3c463fea_51.situation = .yes ∧ e.responseScope check_c53e3c463fea_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c53e3c463fea_51.branch e = .yes ∧
    e.record check_c53e3c463fea_51.branch check_c53e3c463fea_51.response = .yes :=
  documented_iff check_c53e3c463fea_51 e
example : tests check_c53e3c463fea_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第四十二条（节选）　未经国家商检部门及其授权的商检机构批准、指定或者认可，擅自进行有关进出口商品检验、鉴定业务的，由宁夏商检机构责令其停止检验、鉴定业务，并可对其处以非法所得3倍以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f48e19602511_42 : Rule :=
  ⟨"未经国家商检部门及其授权的商检机构批准、指定或者认可，擅自进行有关进出口商品检验、鉴定业务的", "由宁夏商检机构责令其停止检验、鉴定业务，并可对其处以非法所得3倍以下罚款", .impose⟩
theorem rule_f48e19602511_42 (e : Evidence) :
    inspectCase check_f48e19602511_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f48e19602511_42.situation = .yes ∧ e.responseScope check_f48e19602511_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f48e19602511_42.branch e = .yes ∧
    e.record check_f48e19602511_42.branch check_f48e19602511_42.response = .yes :=
  documented_iff check_f48e19602511_42 e
example : tests check_f48e19602511_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第四十四条（节选）　宁夏商检机构及其工作人员滥用职权，徇私舞弊，玩忽职守，伪造检验结果或者延误检验出证的，由其所在单位或者上级机关给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_f48e19602511_44 : Rule :=
  ⟨"宁夏商检机构及其工作人员滥用职权，徇私舞弊，玩忽职守，伪造检验结果或者延误检验出证的", "由其所在单位或者上级机关给予行政处分", .discipline⟩
theorem rule_f48e19602511_44 (e : Evidence) :
    inspectCase check_f48e19602511_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f48e19602511_44.situation = .yes ∧ e.responseScope check_f48e19602511_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f48e19602511_44.branch e = .yes ∧
    e.record check_f48e19602511_44.branch check_f48e19602511_44.response = .yes :=
  documented_iff check_f48e19602511_44 e
example : tests check_f48e19602511_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人员伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_50e39f718b2e_70 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人员伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_50e39f718b2e_70 (e : Evidence) :
    inspectCase check_50e39f718b2e_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50e39f718b2e_70.situation = .yes ∧ e.responseScope check_50e39f718b2e_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50e39f718b2e_70.branch e = .yes ∧
    e.record check_50e39f718b2e_70.branch check_50e39f718b2e_70.response = .yes :=
  documented_iff check_50e39f718b2e_70 e
example : tests check_50e39f718b2e_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十二条（节选）　本自治区行政区域内发生道路交通事故造成人身伤亡的，残疾赔偿金、死亡赔偿金按照自治区城镇居民上年度人均可支配收入标准计算。
明示条件分句·赔偿和致损归属核对
-/
def check_50e39f718b2e_72 : Rule :=
  ⟨"本自治区行政区域内发生道路交通事故造成人身伤亡的", "残疾赔偿金、死亡赔偿金按照自治区城镇居民上年度人均可支配收入标准计算", .compensate⟩
theorem rule_50e39f718b2e_72 (e : Evidence) :
    inspectCase check_50e39f718b2e_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50e39f718b2e_72.situation = .yes ∧ e.responseScope check_50e39f718b2e_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50e39f718b2e_72.branch e = .yes ∧
    e.record check_50e39f718b2e_72.branch check_50e39f718b2e_72.response = .yes :=
  documented_iff check_50e39f718b2e_72 e
example : tests check_50e39f718b2e_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十二条（节选）　其他客车违反规定载货或者其他机动车载人超过核定人数的，对机动车驾驶人处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_50e39f718b2e_92 : Rule :=
  ⟨"其他客车违反规定载货或者其他机动车载人超过核定人数的", "对机动车驾驶人处二百元罚款", .impose⟩
theorem rule_50e39f718b2e_92 (e : Evidence) :
    inspectCase check_50e39f718b2e_92 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50e39f718b2e_92.situation = .yes ∧ e.responseScope check_50e39f718b2e_92.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50e39f718b2e_92.branch e = .yes ∧
    e.record check_50e39f718b2e_92.branch check_50e39f718b2e_92.response = .yes :=
  documented_iff check_50e39f718b2e_92 e
example : tests check_50e39f718b2e_92 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二十六条（节选）　违反本实施办法规定，携带狩猎工具进入自然保护区、禁猎区的，由自然保护区、禁猎区管理机构没收其工具，并处以二百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0df778fd1941_26 : Rule :=
  ⟨"违反本实施办法规定，携带狩猎工具进入自然保护区、禁猎区的", "由自然保护区、禁猎区管理机构没收其工具，并处以二百元以下罚款", .impose⟩
theorem rule_0df778fd1941_26 (e : Evidence) :
    inspectCase check_0df778fd1941_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0df778fd1941_26.situation = .yes ∧ e.responseScope check_0df778fd1941_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0df778fd1941_26.branch e = .yes ∧
    e.record check_0df778fd1941_26.branch check_0df778fd1941_26.response = .yes :=
  documented_iff check_0df778fd1941_26 e
example : tests check_0df778fd1941_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二十七条（节选）　违反本实施办法规定，运输、携带受保护的野生动物或者其产品出自治区境的，由工商行政管理部门没收实物和违法所得，并处以相当于实物价值五倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0df778fd1941_27 : Rule :=
  ⟨"违反本实施办法规定，运输、携带受保护的野生动物或者其产品出自治区境的", "由工商行政管理部门没收实物和违法所得，并处以相当于实物价值五倍以下的罚款", .impose⟩
theorem rule_0df778fd1941_27 (e : Evidence) :
    inspectCase check_0df778fd1941_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0df778fd1941_27.situation = .yes ∧ e.responseScope check_0df778fd1941_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0df778fd1941_27.branch e = .yes ∧
    e.record check_0df778fd1941_27.branch check_0df778fd1941_27.response = .yes :=
  documented_iff check_0df778fd1941_27 e
example : tests check_0df778fd1941_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二十八条（节选）　违反本实施办法规定，出售、收购受保护的野生动物或其产品的，由工商行政管理部门没收实物和违法所得，并处以相当于实物价值五倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0df778fd1941_28 : Rule :=
  ⟨"违反本实施办法规定，出售、收购受保护的野生动物或其产品的", "由工商行政管理部门没收实物和违法所得，并处以相当于实物价值五倍以下的罚款", .impose⟩
theorem rule_0df778fd1941_28 (e : Evidence) :
    inspectCase check_0df778fd1941_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0df778fd1941_28.situation = .yes ∧ e.responseScope check_0df778fd1941_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0df778fd1941_28.branch e = .yes ∧
    e.record check_0df778fd1941_28.branch check_0df778fd1941_28.response = .yes :=
  documented_iff check_0df778fd1941_28 e
example : tests check_0df778fd1941_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十五条（节选）　违反本条例规定，制造、散布和传播地震谣言，或者在地震灾后过渡性安置、地震灾后恢复重建中扰乱社会秩序，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_32d46db29ecb_45 : Rule :=
  ⟨"违反本条例规定，制造、散布和传播地震谣言，或者在地震灾后过渡性安置、地震灾后恢复重建中扰乱社会秩序，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_32d46db29ecb_45 (e : Evidence) :
    inspectCase check_32d46db29ecb_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32d46db29ecb_45.situation = .yes ∧ e.responseScope check_32d46db29ecb_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32d46db29ecb_45.branch e = .yes ∧
    e.record check_32d46db29ecb_45.branch check_32d46db29ecb_45.response = .yes :=
  documented_iff check_32d46db29ecb_45 e
example : tests check_32d46db29ecb_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二十六条（节选）　接种单位违反预防接种工作规范、接种方案进行接种，给受种者造成损害的，依照国务院《医疗事故处理条例》的有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_e7c441122edf_26 : Rule :=
  ⟨"接种单位违反预防接种工作规范、接种方案进行接种，给受种者造成损害的", "依照国务院《医疗事故处理条例》的有关规定处理", .refer⟩
theorem rule_e7c441122edf_26 (e : Evidence) :
    inspectCase check_e7c441122edf_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7c441122edf_26.situation = .yes ∧ e.responseScope check_e7c441122edf_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7c441122edf_26.branch e = .yes ∧
    e.record check_e7c441122edf_26.branch check_e7c441122edf_26.response = .yes :=
  documented_iff check_e7c441122edf_26 e
example : tests check_e7c441122edf_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三十八条（节选）　设区的市、县（市、区）人民政府未履行预防接种保障职责有失职、渎职行为的，由上一级人民政府责令改正，通报批评；
明示条件分句·责令事项及前提核对
-/
def check_e7c441122edf_38 : Rule :=
  ⟨"设区的市、县（市、区）人民政府未履行预防接种保障职责有失职、渎职行为的", "由上一级人民政府责令改正，通报批评", .rectify⟩
theorem rule_e7c441122edf_38 (e : Evidence) :
    inspectCase check_e7c441122edf_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7c441122edf_38.situation = .yes ∧ e.responseScope check_e7c441122edf_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7c441122edf_38.branch e = .yes ∧
    e.record check_e7c441122edf_38.branch check_e7c441122edf_38.response = .yes :=
  documented_iff check_e7c441122edf_38 e
example : tests check_e7c441122edf_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三十九条（节选）　卫生行政主管部门、食品药品监督管理部门和其他有关部门，不履行预防接种监督管理职责有失职、渎职行为的，由本级人民政府或者上一级行政主管部门责令改正，通报批评；
明示条件分句·责令事项及前提核对
-/
def check_e7c441122edf_39 : Rule :=
  ⟨"卫生行政主管部门、食品药品监督管理部门和其他有关部门，不履行预防接种监督管理职责有失职、渎职行为的", "由本级人民政府或者上一级行政主管部门责令改正，通报批评", .rectify⟩
theorem rule_e7c441122edf_39 (e : Evidence) :
    inspectCase check_e7c441122edf_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7c441122edf_39.situation = .yes ∧ e.responseScope check_e7c441122edf_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7c441122edf_39.branch e = .yes ∧
    e.record check_e7c441122edf_39.branch check_e7c441122edf_39.response = .yes :=
  documented_iff check_e7c441122edf_39 e
example : tests check_e7c441122edf_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四十五条（节选）　未经卫生行政主管部门依法指定擅自从事预防接种工作的，由所在地或者行为发生地的县级人民政府卫生行政主管部门责令改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_e7c441122edf_45 : Rule :=
  ⟨"未经卫生行政主管部门依法指定擅自从事预防接种工作的", "由所在地或者行为发生地的县级人民政府卫生行政主管部门责令改正，给予警告", .impose⟩
theorem rule_e7c441122edf_45 (e : Evidence) :
    inspectCase check_e7c441122edf_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7c441122edf_45.situation = .yes ∧ e.responseScope check_e7c441122edf_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7c441122edf_45.branch e = .yes ∧
    e.record check_e7c441122edf_45.branch check_e7c441122edf_45.response = .yes :=
  documented_iff check_e7c441122edf_45 e
example : tests check_e7c441122edf_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四十六条（节选）　儿童入托、入园、入学时，托幼机构、学校未依照规定查验预防接种证或者发现未依照规定受种的儿童后，未向疾病预防控制机构或者接种单位报告的，由县级以上人民政府教育行政主管部门责令改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_e7c441122edf_46 : Rule :=
  ⟨"儿童入托、入园、入学时，托幼机构、学校未依照规定查验预防接种证或者发现未依照规定受种的儿童后，未向疾病预防控制机构或者接种单位报告的", "由县级以上人民政府教育行政主管部门责令改正，给予警告", .impose⟩
theorem rule_e7c441122edf_46 (e : Evidence) :
    inspectCase check_e7c441122edf_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7c441122edf_46.situation = .yes ∧ e.responseScope check_e7c441122edf_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7c441122edf_46.branch e = .yes ∧
    e.record check_e7c441122edf_46.branch check_e7c441122edf_46.response = .yes :=
  documented_iff check_e7c441122edf_46 e
example : tests check_e7c441122edf_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第四十条（节选）　违反本条例第二十三条第一款规定的，由文化行政部门给予警告，责令停业整顿，并处五千元以上二万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_73080d1649fa_40 : Rule :=
  ⟨"违反本条例第二十三条第一款规定的", "由文化行政部门给予警告，责令停业整顿，并处五千元以上二万元以下罚款", .impose⟩
theorem rule_73080d1649fa_40 (e : Evidence) :
    inspectCase check_73080d1649fa_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73080d1649fa_40.situation = .yes ∧ e.responseScope check_73080d1649fa_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73080d1649fa_40.branch e = .yes ∧
    e.record check_73080d1649fa_40.branch check_73080d1649fa_40.response = .yes :=
  documented_iff check_73080d1649fa_40 e
example : tests check_73080d1649fa_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第四十三条（节选）　违反本条例第二十六条规定的，由公安机关按照《中华人民共和国治安管理处罚法》给予治安处罚；
明示条件分句·处罚条件及认定核对
-/
def check_73080d1649fa_43 : Rule :=
  ⟨"违反本条例第二十六条规定的", "由公安机关按照《中华人民共和国治安管理处罚法》给予治安处罚", .impose⟩
theorem rule_73080d1649fa_43 (e : Evidence) :
    inspectCase check_73080d1649fa_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73080d1649fa_43.situation = .yes ∧ e.responseScope check_73080d1649fa_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73080d1649fa_43.branch e = .yes ∧
    e.record check_73080d1649fa_43.branch check_73080d1649fa_43.response = .yes :=
  documented_iff check_73080d1649fa_43 e
example : tests check_73080d1649fa_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第四十四条（节选）　违反本条例第二十七条第一款规定的，由公安机关对教唆、胁迫、引诱、指使的成年人按照《中华人民共和国治安管理处罚法》给予治安处罚；
明示条件分句·处罚条件及认定核对
-/
def check_73080d1649fa_44 : Rule :=
  ⟨"违反本条例第二十七条第一款规定的", "由公安机关对教唆、胁迫、引诱、指使的成年人按照《中华人民共和国治安管理处罚法》给予治安处罚", .impose⟩
theorem rule_73080d1649fa_44 (e : Evidence) :
    inspectCase check_73080d1649fa_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73080d1649fa_44.situation = .yes ∧ e.responseScope check_73080d1649fa_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73080d1649fa_44.branch e = .yes ∧
    e.record check_73080d1649fa_44.branch check_73080d1649fa_44.response = .yes :=
  documented_iff check_73080d1649fa_44 e
example : tests check_73080d1649fa_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
