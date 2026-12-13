import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第三十条（节选）　违反本条例第十条规定，供热用热工程和设施未经验收或者验收不合格投入使用的，由县（市）人民政府住房和城乡建设行政主管部门依据国务院《建设工程质量管理条例》的规定予以处罚。
处罚条件及认定核对
-/
def check_81004d15fdac_30 : Rule :=
  ⟨"违反本条例第十条规定，供热用热工程和设施未经验收或者验收不合格投入使用的", "由县（市）人民政府住房和城乡建设行政主管部门依据国务院《建设工程质量管理条例》的规定予以处罚", .impose⟩
theorem rule_81004d15fdac_30 (e : Evidence) :
    inspectCase check_81004d15fdac_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81004d15fdac_30.situation = .yes ∧ e.responseScope check_81004d15fdac_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81004d15fdac_30.branch e = .yes ∧
    e.record check_81004d15fdac_30.branch check_81004d15fdac_30.response = .yes :=
  documented_iff check_81004d15fdac_30 e
example : tests check_81004d15fdac_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第三十二条（节选）　自治州、县（市）人民政府住房和城乡建设行政主管部门和其他有关部门工作人员在供热管理工作中有滥用职权、玩忽职守、徇私舞弊等行为的，对其直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_81004d15fdac_32 : Rule :=
  ⟨"自治州、县（市）人民政府住房和城乡建设行政主管部门和其他有关部门工作人员在供热管理工作中有滥用职权、玩忽职守、徇私舞弊等行为的", "对其直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_81004d15fdac_32 (e : Evidence) :
    inspectCase check_81004d15fdac_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81004d15fdac_32.situation = .yes ∧ e.responseScope check_81004d15fdac_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81004d15fdac_32.branch e = .yes ∧
    e.record check_81004d15fdac_32.branch check_81004d15fdac_32.response = .yes :=
  documented_iff check_81004d15fdac_32 e
example : tests check_81004d15fdac_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第三十三条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_81004d15fdac_33 : Rule :=
  ⟨"违反本条例规定的其他行为，法律法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_81004d15fdac_33 (e : Evidence) :
    inspectCase check_81004d15fdac_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81004d15fdac_33.situation = .yes ∧ e.responseScope check_81004d15fdac_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81004d15fdac_33.branch e = .yes ∧
    e.record check_81004d15fdac_33.branch check_81004d15fdac_33.response = .yes :=
  documented_iff check_81004d15fdac_33 e
example : tests check_81004d15fdac_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第四十二条（节选）　（四）违反本条例第十四条第一款、第十五条、第二十七条第二项规定的，责令限期改正；逾期不改正的，处以每只二百元以上五百元以下罚款，并收容犬只。
责令事项及前提核对
-/
def check_3ff74e0b5e16_42 : Rule :=
  ⟨"（四）违反本条例第十四条第一款、第十五条、第二十七条第二项规定的", "责令限期改正", .rectify⟩
theorem rule_3ff74e0b5e16_42 (e : Evidence) :
    inspectCase check_3ff74e0b5e16_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ff74e0b5e16_42.situation = .yes ∧ e.responseScope check_3ff74e0b5e16_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ff74e0b5e16_42.branch e = .yes ∧
    e.record check_3ff74e0b5e16_42.branch check_3ff74e0b5e16_42.response = .yes :=
  documented_iff check_3ff74e0b5e16_42 e
example : tests check_3ff74e0b5e16_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第四十四条（节选）　（三）违反本条例第三十八条第二款、第三十九条规定的，责令限期改正；逾期不改正的，处以五百元以上一千元以下罚款。
责令事项及前提核对
-/
def check_3ff74e0b5e16_44 : Rule :=
  ⟨"（三）违反本条例第三十八条第二款、第三十九条规定的", "责令限期改正", .rectify⟩
theorem rule_3ff74e0b5e16_44 (e : Evidence) :
    inspectCase check_3ff74e0b5e16_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ff74e0b5e16_44.situation = .yes ∧ e.responseScope check_3ff74e0b5e16_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ff74e0b5e16_44.branch e = .yes ∧
    e.record check_3ff74e0b5e16_44.branch check_3ff74e0b5e16_44.response = .yes :=
  documented_iff check_3ff74e0b5e16_44 e
example : tests check_3ff74e0b5e16_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第四十七条（节选）　养犬管理部门工作人员未按照本条例规定履行职责，滥用职权、玩忽职守、徇私舞弊的，由上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_3ff74e0b5e16_47 : Rule :=
  ⟨"养犬管理部门工作人员未按照本条例规定履行职责，滥用职权、玩忽职守、徇私舞弊的", "由上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人依法给予处分", .discipline⟩
theorem rule_3ff74e0b5e16_47 (e : Evidence) :
    inspectCase check_3ff74e0b5e16_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ff74e0b5e16_47.situation = .yes ∧ e.responseScope check_3ff74e0b5e16_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ff74e0b5e16_47.branch e = .yes ∧
    e.record check_3ff74e0b5e16_47.branch check_3ff74e0b5e16_47.response = .yes :=
  documented_iff check_3ff74e0b5e16_47 e
example : tests check_3ff74e0b5e16_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第二十九条（节选）　违反本条例第十九条规定，没有提出避让方案、保护措施的，由县（市）古树名木行政主管部门责令改正。
责令事项及前提核对
-/
def check_c4951651c347_29 : Rule :=
  ⟨"违反本条例第十九条规定，没有提出避让方案、保护措施的", "由县（市）古树名木行政主管部门责令改正", .rectify⟩
theorem rule_c4951651c347_29 (e : Evidence) :
    inspectCase check_c4951651c347_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4951651c347_29.situation = .yes ∧ e.responseScope check_c4951651c347_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4951651c347_29.branch e = .yes ∧
    e.record check_c4951651c347_29.branch check_c4951651c347_29.response = .yes :=
  documented_iff check_c4951651c347_29 e
example : tests check_c4951651c347_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十条（节选）　违反本条例第二十条规定，擅自移植古树名木的，由县（市）古树名木行政主管部门没收移植的古树名木，并处以每株十万元以上二十万元以下罚款；有违法所得的，没收违法所得，并处以违法所得三倍以上五倍以下罚款。
处罚条件及认定核对
-/
def check_c4951651c347_30 : Rule :=
  ⟨"违反本条例第二十条规定，擅自移植古树名木的", "由县（市）古树名木行政主管部门没收移植的古树名木，并处以每株十万元以上二十万元以下罚款", .impose⟩
theorem rule_c4951651c347_30 (e : Evidence) :
    inspectCase check_c4951651c347_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4951651c347_30.situation = .yes ∧ e.responseScope check_c4951651c347_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4951651c347_30.branch e = .yes ∧
    e.record check_c4951651c347_30.branch check_c4951651c347_30.response = .yes :=
  documented_iff check_c4951651c347_30 e
example : tests check_c4951651c347_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十一条（节选）　违反本条例第二十一条第一项规定的，由县（市）古树名木行政主管部门没收砍伐的古树名木，并处以每株二十万元以上三十万元以下罚款；有违法所得的，没收违法所得，并处以违法所得三倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_c4951651c347_31 : Rule :=
  ⟨"违反本条例第二十一条第一项规定的", "由县（市）古树名木行政主管部门没收砍伐的古树名木，并处以每株二十万元以上三十万元以下罚款", .impose⟩
theorem rule_c4951651c347_31 (e : Evidence) :
    inspectCase check_c4951651c347_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4951651c347_31.situation = .yes ∧ e.responseScope check_c4951651c347_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4951651c347_31.branch e = .yes ∧
    e.record check_c4951651c347_31.branch check_c4951651c347_31.response = .yes :=
  documented_iff check_c4951651c347_31 e
example : tests check_c4951651c347_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十二条（节选）　违反本条例第二十一条第二项、第三项规定的，由县（市）古树名木行政主管部门责令停止违法行为，并处以五百元以上两千元以下罚款；情节严重的，处以两千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_c4951651c347_32 : Rule :=
  ⟨"违反本条例第二十一条第二项、第三项规定的", "由县（市）古树名木行政主管部门责令停止违法行为，并处以五百元以上两千元以下罚款", .rectify⟩
theorem rule_c4951651c347_32 (e : Evidence) :
    inspectCase check_c4951651c347_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4951651c347_32.situation = .yes ∧ e.responseScope check_c4951651c347_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4951651c347_32.branch e = .yes ∧
    e.record check_c4951651c347_32.branch check_c4951651c347_32.response = .yes :=
  documented_iff check_c4951651c347_32 e
example : tests check_c4951651c347_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十三条（节选）　违反本条例第二十一条第四项规定的，由县（市）古树名木行政主管部门责令停止违法行为，并处以五百元以上两千元以下罚款。
责令事项及前提核对
-/
def check_c4951651c347_33 : Rule :=
  ⟨"违反本条例第二十一条第四项规定的", "由县（市）古树名木行政主管部门责令停止违法行为，并处以五百元以上两千元以下罚款", .rectify⟩
theorem rule_c4951651c347_33 (e : Evidence) :
    inspectCase check_c4951651c347_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4951651c347_33.situation = .yes ∧ e.responseScope check_c4951651c347_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4951651c347_33.branch e = .yes ∧
    e.record check_c4951651c347_33.branch check_c4951651c347_33.response = .yes :=
  documented_iff check_c4951651c347_33 e
example : tests check_c4951651c347_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十四条（节选）　违反本条例第二十一条第二、三、四、五项规定，造成古树名木死亡的，按照第三十一条规定进行处罚。
处理依据转引核对
-/
def check_c4951651c347_34 : Rule :=
  ⟨"违反本条例第二十一条第二、三、四、五项规定，造成古树名木死亡的", "按照第三十一条规定进行处罚", .refer⟩
theorem rule_c4951651c347_34 (e : Evidence) :
    inspectCase check_c4951651c347_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4951651c347_34.situation = .yes ∧ e.responseScope check_c4951651c347_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4951651c347_34.branch e = .yes ∧
    e.record check_c4951651c347_34.branch check_c4951651c347_34.response = .yes :=
  documented_iff check_c4951651c347_34 e
example : tests check_c4951651c347_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十六条（节选）　没有违法所得的，处以两千元以上两万元以下罚款。
处罚条件及认定核对
-/
def check_c4951651c347_36 : Rule :=
  ⟨"没有违法所得的", "处以两千元以上两万元以下罚款", .impose⟩
theorem rule_c4951651c347_36 (e : Evidence) :
    inspectCase check_c4951651c347_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4951651c347_36.situation = .yes ∧ e.responseScope check_c4951651c347_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4951651c347_36.branch e = .yes ∧
    e.record check_c4951651c347_36.branch check_c4951651c347_36.response = .yes :=
  documented_iff check_c4951651c347_36 e
example : tests check_c4951651c347_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三十七条（节选）　自治州、县（市）古树名木行政主管部门和其他有关部门未依法履行古树名木保护与监督职责，滥用职权、玩忽职守、徇私舞弊致使古树名木损伤、死亡的，对其直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_c4951651c347_37 : Rule :=
  ⟨"自治州、县（市）古树名木行政主管部门和其他有关部门未依法履行古树名木保护与监督职责，滥用职权、玩忽职守、徇私舞弊致使古树名木损伤、死亡的", "对其直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_c4951651c347_37 (e : Evidence) :
    inspectCase check_c4951651c347_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4951651c347_37.situation = .yes ∧ e.responseScope check_c4951651c347_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4951651c347_37.branch e = .yes ∧
    e.record check_c4951651c347_37.branch check_c4951651c347_37.response = .yes :=
  documented_iff check_c4951651c347_37 e
example : tests check_c4951651c347_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三十四条（节选）　违反本条例第十六条第一款规定，建设单位将未出售或者未附赠的停车泊位、车库不优先出租给业主的，由县（市）人民政府住房和城乡建设主管部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_2801b7164ddf_34 : Rule :=
  ⟨"违反本条例第十六条第一款规定，建设单位将未出售或者未附赠的停车泊位、车库不优先出租给业主的", "由县（市）人民政府住房和城乡建设主管部门责令限期改正，没收违法所得", .rectify⟩
theorem rule_2801b7164ddf_34 (e : Evidence) :
    inspectCase check_2801b7164ddf_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2801b7164ddf_34.situation = .yes ∧ e.responseScope check_2801b7164ddf_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2801b7164ddf_34.branch e = .yes ∧
    e.record check_2801b7164ddf_34.branch check_2801b7164ddf_34.response = .yes :=
  documented_iff check_2801b7164ddf_34 e
example : tests check_2801b7164ddf_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三十六条（节选）　违反本条例第二十四条第一款第一项或者第四项规定，未在出入口显著位置明示收费标准、计费方式等内容或者未按照明示的收费标准收费的，由县（市）人民政府市场监管主管部门责令改正，没收违法所得，可以并处五千元以下罚款。
责令事项及前提核对
-/
def check_2801b7164ddf_36 : Rule :=
  ⟨"违反本条例第二十四条第一款第一项或者第四项规定，未在出入口显著位置明示收费标准、计费方式等内容或者未按照明示的收费标准收费的", "由县（市）人民政府市场监管主管部门责令改正，没收违法所得，可以并处五千元以下罚款", .rectify⟩
theorem rule_2801b7164ddf_36 (e : Evidence) :
    inspectCase check_2801b7164ddf_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2801b7164ddf_36.situation = .yes ∧ e.responseScope check_2801b7164ddf_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2801b7164ddf_36.branch e = .yes ∧
    e.record check_2801b7164ddf_36.branch check_2801b7164ddf_36.response = .yes :=
  documented_iff check_2801b7164ddf_36 e
example : tests check_2801b7164ddf_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三十九条（节选）　自治州、县（市）人民政府相关部门的工作人员，在机动车停车管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_2801b7164ddf_39 : Rule :=
  ⟨"自治州、县（市）人民政府相关部门的工作人员，在机动车停车管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_2801b7164ddf_39 (e : Evidence) :
    inspectCase check_2801b7164ddf_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2801b7164ddf_39.situation = .yes ∧ e.responseScope check_2801b7164ddf_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2801b7164ddf_39.branch e = .yes ∧
    e.record check_2801b7164ddf_39.branch check_2801b7164ddf_39.response = .yes :=
  documented_iff check_2801b7164ddf_39 e
example : tests check_2801b7164ddf_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_2801b7164ddf_40 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_2801b7164ddf_40 (e : Evidence) :
    inspectCase check_2801b7164ddf_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2801b7164ddf_40.situation = .yes ∧ e.responseScope check_2801b7164ddf_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2801b7164ddf_40.branch e = .yes ∧
    e.record check_2801b7164ddf_40.branch check_2801b7164ddf_40.response = .yes :=
  documented_iff check_2801b7164ddf_40 e
example : tests check_2801b7164ddf_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第五十三条（节选）　违反本条例规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_0ad06c494d1c_53 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_0ad06c494d1c_53 (e : Evidence) :
    inspectCase check_0ad06c494d1c_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ad06c494d1c_53.situation = .yes ∧ e.responseScope check_0ad06c494d1c_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ad06c494d1c_53.branch e = .yes ∧
    e.record check_0ad06c494d1c_53.branch check_0ad06c494d1c_53.response = .yes :=
  documented_iff check_0ad06c494d1c_53 e
example : tests check_0ad06c494d1c_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第五十四条（节选）　国家工作人员在黄河文化保护工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0ad06c494d1c_54 : Rule :=
  ⟨"国家工作人员在黄河文化保护工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_0ad06c494d1c_54 (e : Evidence) :
    inspectCase check_0ad06c494d1c_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ad06c494d1c_54.situation = .yes ∧ e.responseScope check_0ad06c494d1c_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ad06c494d1c_54.branch e = .yes ∧
    e.record check_0ad06c494d1c_54.branch check_0ad06c494d1c_54.response = .yes :=
  documented_iff check_0ad06c494d1c_54 e
example : tests check_0ad06c494d1c_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
