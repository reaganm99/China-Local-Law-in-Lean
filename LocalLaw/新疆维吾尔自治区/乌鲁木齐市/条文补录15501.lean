import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第十六条（节选）　违反本条例第八条第十三项的，公共设施行政管理部门责令其停止损坏行为，进行批评教育，依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_e38a1a1b5c30_16 : Rule :=
  ⟨"违反本条例第八条第十三项的", "公共设施行政管理部门责令其停止损坏行为，进行批评教育，依法予以处罚", .impose⟩
theorem rule_e38a1a1b5c30_16 (e : Evidence) :
    inspectCase check_e38a1a1b5c30_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38a1a1b5c30_16.situation = .yes ∧ e.responseScope check_e38a1a1b5c30_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38a1a1b5c30_16.branch e = .yes ∧
    e.record check_e38a1a1b5c30_16.branch check_e38a1a1b5c30_16.response = .yes :=
  documented_iff check_e38a1a1b5c30_16 e
example : tests check_e38a1a1b5c30_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第二十条（节选）　违反本条例规定，情节严重且行为人拒不改正的，行政执法部门应当将处罚决定告知行为人所在单位或者社区工作委员会（居民委员会）、村民委员会。
明示条件分句·处罚条件及认定核对
-/
def check_e38a1a1b5c30_20 : Rule :=
  ⟨"违反本条例规定，情节严重且行为人拒不改正的", "行政执法部门应当将处罚决定告知行为人所在单位或者社区工作委员会（居民委员会）、村民委员会", .impose⟩
theorem rule_e38a1a1b5c30_20 (e : Evidence) :
    inspectCase check_e38a1a1b5c30_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38a1a1b5c30_20.situation = .yes ∧ e.responseScope check_e38a1a1b5c30_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38a1a1b5c30_20.branch e = .yes ∧
    e.record check_e38a1a1b5c30_20.branch check_e38a1a1b5c30_20.response = .yes :=
  documented_iff check_e38a1a1b5c30_20 e
example : tests check_e38a1a1b5c30_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第三十三条（节选）　违反本条例规定的其他行为，应当追究法律责任的，依照有关法律法规执行。
明示条件分句·处理依据转引核对
-/
def check_34e5a026d9a4_33 : Rule :=
  ⟨"违反本条例规定的其他行为，应当追究法律责任的", "依照有关法律法规执行", .refer⟩
theorem rule_34e5a026d9a4_33 (e : Evidence) :
    inspectCase check_34e5a026d9a4_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34e5a026d9a4_33.situation = .yes ∧ e.responseScope check_34e5a026d9a4_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34e5a026d9a4_33.branch e = .yes ∧
    e.record check_34e5a026d9a4_33.branch check_34e5a026d9a4_33.response = .yes :=
  documented_iff check_34e5a026d9a4_33 e
example : tests check_34e5a026d9a4_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第三十三条（节选）　违反本条例规定的其他行为，应当追究法律责任的，依照有关法律、法规执行。
明示条件分句·处理依据转引核对
-/
def check_ac4ce39fa7fc_33 : Rule :=
  ⟨"违反本条例规定的其他行为，应当追究法律责任的", "依照有关法律、法规执行", .refer⟩
theorem rule_ac4ce39fa7fc_33 (e : Evidence) :
    inspectCase check_ac4ce39fa7fc_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ac4ce39fa7fc_33.situation = .yes ∧ e.responseScope check_ac4ce39fa7fc_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ac4ce39fa7fc_33.branch e = .yes ∧
    e.record check_ac4ce39fa7fc_33.branch check_ac4ce39fa7fc_33.response = .yes :=
  documented_iff check_ac4ce39fa7fc_33 e
example : tests check_ac4ce39fa7fc_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十九条（节选）　侵占、损害城市道路照明设施，造成损失的，依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_8486c41c8afe_19 : Rule :=
  ⟨"侵占、损害城市道路照明设施，造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_8486c41c8afe_19 (e : Evidence) :
    inspectCase check_8486c41c8afe_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8486c41c8afe_19.situation = .yes ∧ e.responseScope check_8486c41c8afe_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8486c41c8afe_19.branch e = .yes ∧
    e.record check_8486c41c8afe_19.branch check_8486c41c8afe_19.response = .yes :=
  documented_iff check_8486c41c8afe_19 e
example : tests check_8486c41c8afe_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第三十二条（节选）　违反本条例规定的其他行为，应当追究法律责任的，依照有关法律法规执行。
明示条件分句·处理依据转引核对
-/
def check_1750f1c76530_32 : Rule :=
  ⟨"违反本条例规定的其他行为，应当追究法律责任的", "依照有关法律法规执行", .refer⟩
theorem rule_1750f1c76530_32 (e : Evidence) :
    inspectCase check_1750f1c76530_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1750f1c76530_32.situation = .yes ∧ e.responseScope check_1750f1c76530_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1750f1c76530_32.branch e = .yes ∧
    e.record check_1750f1c76530_32.branch check_1750f1c76530_32.response = .yes :=
  documented_iff check_1750f1c76530_32 e
example : tests check_1750f1c76530_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第六十四条（节选）　违反本条例规定，挪用专项维修资金的，由房产行政管理部门追回挪用的专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_5a700e25ed78_64 : Rule :=
  ⟨"违反本条例规定，挪用专项维修资金的", "由房产行政管理部门追回挪用的专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款", .impose⟩
theorem rule_5a700e25ed78_64 (e : Evidence) :
    inspectCase check_5a700e25ed78_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a700e25ed78_64.situation = .yes ∧ e.responseScope check_5a700e25ed78_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a700e25ed78_64.branch e = .yes ∧
    e.record check_5a700e25ed78_64.branch check_5a700e25ed78_64.response = .yes :=
  documented_iff check_5a700e25ed78_64 e
example : tests check_5a700e25ed78_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第三十四条（节选）　违反本条例规定的其他行为，应当追究法律责任的，依照有关法律、法规执行。
明示条件分句·处理依据转引核对
-/
def check_5c8ff840c3c6_34 : Rule :=
  ⟨"违反本条例规定的其他行为，应当追究法律责任的", "依照有关法律、法规执行", .refer⟩
theorem rule_5c8ff840c3c6_34 (e : Evidence) :
    inspectCase check_5c8ff840c3c6_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c8ff840c3c6_34.situation = .yes ∧ e.responseScope check_5c8ff840c3c6_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c8ff840c3c6_34.branch e = .yes ∧
    e.record check_5c8ff840c3c6_34.branch check_5c8ff840c3c6_34.response = .yes :=
  documented_iff check_5c8ff840c3c6_34 e
example : tests check_5c8ff840c3c6_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
