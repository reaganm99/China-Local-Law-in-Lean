import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第三十一条（节选）　举行集会、游行、示威，有犯罪行为的，依照刑法有关规定追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_8fdd60fcc0de_31 : Rule :=
  ⟨"举行集会、游行、示威，有犯罪行为的", "依照刑法有关规定追究刑事责任", .liability⟩
theorem rule_8fdd60fcc0de_31 (e : Evidence) :
    inspectCase check_8fdd60fcc0de_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8fdd60fcc0de_31.situation = .yes ∧ e.responseScope check_8fdd60fcc0de_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8fdd60fcc0de_31.branch e = .yes ∧
    e.record check_8fdd60fcc0de_31.branch check_8fdd60fcc0de_31.response = .yes :=
  documented_iff check_8fdd60fcc0de_31 e
example : tests check_8fdd60fcc0de_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第四十三条（节选）　监督检查不正当竞争行为的国家机关工作人员徇私舞弊，对明知有违反本条例规定构成犯罪的经营者故意包庇使其不受追诉的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_3f887d66067d_43 : Rule :=
  ⟨"监督检查不正当竞争行为的国家机关工作人员徇私舞弊，对明知有违反本条例规定构成犯罪的经营者故意包庇使其不受追诉的", "依法追究刑事责任", .liability⟩
theorem rule_3f887d66067d_43 (e : Evidence) :
    inspectCase check_3f887d66067d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f887d66067d_43.situation = .yes ∧ e.responseScope check_3f887d66067d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f887d66067d_43.branch e = .yes ∧
    e.record check_3f887d66067d_43.branch check_3f887d66067d_43.response = .yes :=
  documented_iff check_3f887d66067d_43 e
example : tests check_3f887d66067d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第十七条（节选）　国家安全机关及其工作人员违反本条例，在国家安全技术保卫工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明列前提下的处分对象及认定核对
-/
def check_5dacc0773899_17 : Rule :=
  ⟨"国家安全机关及其工作人员违反本条例，在国家安全技术保卫工作中，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_5dacc0773899_17 (e : Evidence) :
    inspectCase check_5dacc0773899_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5dacc0773899_17.situation = .yes ∧ e.responseScope check_5dacc0773899_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5dacc0773899_17.branch e = .yes ∧
    e.record check_5dacc0773899_17.branch check_5dacc0773899_17.response = .yes :=
  documented_iff check_5dacc0773899_17 e
example : tests check_5dacc0773899_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第二十三条（节选）　对查处整改不力的，依法追究相关责任。
明列前提下的追责前提及认定核对
-/
def check_770015c23e98_23 : Rule :=
  ⟨"对查处整改不力的", "依法追究相关责任", .liability⟩
theorem rule_770015c23e98_23 (e : Evidence) :
    inspectCase check_770015c23e98_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_770015c23e98_23.situation = .yes ∧ e.responseScope check_770015c23e98_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_770015c23e98_23.branch e = .yes ∧
    e.record check_770015c23e98_23.branch check_770015c23e98_23.response = .yes :=
  documented_iff check_770015c23e98_23 e
example : tests check_770015c23e98_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第四十九条（节选）　矿山企业主管人员违章指挥、强令工人冒险作业，因而发生重大伤亡事故或造成重大经济损失，构成犯罪的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_6ecc53321c72_49 : Rule :=
  ⟨"矿山企业主管人员违章指挥、强令工人冒险作业，因而发生重大伤亡事故或造成重大经济损失，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6ecc53321c72_49 (e : Evidence) :
    inspectCase check_6ecc53321c72_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ecc53321c72_49.situation = .yes ∧ e.responseScope check_6ecc53321c72_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ecc53321c72_49.branch e = .yes ∧
    e.record check_6ecc53321c72_49.branch check_6ecc53321c72_49.response = .yes :=
  documented_iff check_6ecc53321c72_49 e
example : tests check_6ecc53321c72_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第五十九条（节选）　依照本办法应当给予行政处罚而不给予行政处罚的，上级地质矿产管理部门有权责令改正或者直接给予行政处罚。
明列前提下的责令事项及前提核对
-/
def check_82a48a07c49f_59 : Rule :=
  ⟨"依照本办法应当给予行政处罚而不给予行政处罚的", "上级地质矿产管理部门有权责令改正或者直接给予行政处罚", .rectify⟩
theorem rule_82a48a07c49f_59 (e : Evidence) :
    inspectCase check_82a48a07c49f_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_82a48a07c49f_59.situation = .yes ∧ e.responseScope check_82a48a07c49f_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_82a48a07c49f_59.branch e = .yes ∧
    e.record check_82a48a07c49f_59.branch check_82a48a07c49f_59.response = .yes :=
  documented_iff check_82a48a07c49f_59 e
example : tests check_82a48a07c49f_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第三十四条（节选）　邮政企业、快递企业应当遵守禁止寄递或者限制寄递物品的规定，发现邮件、快件内夹带禁止或者限制寄递物品的，应当按照国家有关规定处理。
明列前提下的处理依据转引核对
-/
def check_4bce119aadf3_34 : Rule :=
  ⟨"邮政企业、快递企业应当遵守禁止寄递或者限制寄递物品的规定，发现邮件、快件内夹带禁止或者限制寄递物品的", "应当按照国家有关规定处理", .refer⟩
theorem rule_4bce119aadf3_34 (e : Evidence) :
    inspectCase check_4bce119aadf3_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bce119aadf3_34.situation = .yes ∧ e.responseScope check_4bce119aadf3_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bce119aadf3_34.branch e = .yes ∧
    e.record check_4bce119aadf3_34.branch check_4bce119aadf3_34.response = .yes :=
  documented_iff check_4bce119aadf3_34 e
example : tests check_4bce119aadf3_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
