import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十五条（节选）　给热用户造成损失的，依法予以赔偿。
赔偿和致损归属核对
-/
def check_787e04958ef7_25 : Rule :=
  ⟨"给热用户造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_787e04958ef7_25 (e : Evidence) :
    inspectCase check_787e04958ef7_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_787e04958ef7_25.situation = .yes ∧ e.responseScope check_787e04958ef7_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_787e04958ef7_25.branch e = .yes ∧
    e.record check_787e04958ef7_25.branch check_787e04958ef7_25.response = .yes :=
  documented_iff check_787e04958ef7_25 e
example : tests check_787e04958ef7_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三十六条（节选）　热用户违反本条例第三十四条第一项至第五项规定的，由县（市）人民政府住房和城乡建设主管部门责令限期改正，对公民处二百元以下罚款，对法人或者其他组织处一千元以下罚款；属于经营活动的，处一万元以上三万元以下罚款。
责令事项及前提核对
-/
def check_787e04958ef7_36 : Rule :=
  ⟨"热用户违反本条例第三十四条第一项至第五项规定的", "由县（市）人民政府住房和城乡建设主管部门责令限期改正，对公民处二百元以下罚款，对法人或者其他组织处一千元以下罚款", .rectify⟩
theorem rule_787e04958ef7_36 (e : Evidence) :
    inspectCase check_787e04958ef7_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_787e04958ef7_36.situation = .yes ∧ e.responseScope check_787e04958ef7_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_787e04958ef7_36.branch e = .yes ∧
    e.record check_787e04958ef7_36.branch check_787e04958ef7_36.response = .yes :=
  documented_iff check_787e04958ef7_36 e
example : tests check_787e04958ef7_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三十七条（节选）　违反本条例规定，住房和城乡建设主管部门及有关部门工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者有关主管部门依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_787e04958ef7_37 : Rule :=
  ⟨"违反本条例规定，住房和城乡建设主管部门及有关部门工作人员滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者有关主管部门依法给予处分", .discipline⟩
theorem rule_787e04958ef7_37 (e : Evidence) :
    inspectCase check_787e04958ef7_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_787e04958ef7_37.situation = .yes ∧ e.responseScope check_787e04958ef7_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_787e04958ef7_37.branch e = .yes ∧
    e.record check_787e04958ef7_37.branch check_787e04958ef7_37.response = .yes :=
  documented_iff check_787e04958ef7_37 e
example : tests check_787e04958ef7_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第十九条（节选）　州、县（市）人民政府有关部门在机动车停车场管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_f50eb2e5cae2_19 : Rule :=
  ⟨"州、县（市）人民政府有关部门在机动车停车场管理工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_f50eb2e5cae2_19 (e : Evidence) :
    inspectCase check_f50eb2e5cae2_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f50eb2e5cae2_19.situation = .yes ∧ e.responseScope check_f50eb2e5cae2_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f50eb2e5cae2_19.branch e = .yes ∧
    e.record check_f50eb2e5cae2_19.branch check_f50eb2e5cae2_19.response = .yes :=
  documented_iff check_f50eb2e5cae2_19 e
example : tests check_f50eb2e5cae2_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第二十一条（节选）　负有燃气管理职责的行政机关违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_3751c6989b44_21 : Rule :=
  ⟨"负有燃气管理职责的行政机关违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3751c6989b44_21 (e : Evidence) :
    inspectCase check_3751c6989b44_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3751c6989b44_21.situation = .yes ∧ e.responseScope check_3751c6989b44_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3751c6989b44_21.branch e = .yes ∧
    e.record check_3751c6989b44_21.branch check_3751c6989b44_21.response = .yes :=
  documented_iff check_3751c6989b44_21 e
example : tests check_3751c6989b44_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第二十四条（节选）　州、县（市）人民政府有关部门在绿色矿山建设促进工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_fd538ac1607f_24 : Rule :=
  ⟨"州、县（市）人民政府有关部门在绿色矿山建设促进工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_fd538ac1607f_24 (e : Evidence) :
    inspectCase check_fd538ac1607f_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd538ac1607f_24.situation = .yes ∧ e.responseScope check_fd538ac1607f_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd538ac1607f_24.branch e = .yes ∧
    e.record check_fd538ac1607f_24.branch check_fd538ac1607f_24.response = .yes :=
  documented_iff check_fd538ac1607f_24 e
example : tests check_fd538ac1607f_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第十九条（节选）　有关行政机关及其工作人员在无花果产业发展促进工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_db9752601df9_19 : Rule :=
  ⟨"有关行政机关及其工作人员在无花果产业发展促进工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_db9752601df9_19 (e : Evidence) :
    inspectCase check_db9752601df9_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db9752601df9_19.situation = .yes ∧ e.responseScope check_db9752601df9_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db9752601df9_19.branch e = .yes ∧
    e.record check_db9752601df9_19.branch check_db9752601df9_19.response = .yes :=
  documented_iff check_db9752601df9_19 e
example : tests check_db9752601df9_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第二十条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律法规执行。
处罚条件及认定核对
-/
def check_db9752601df9_20 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律法规执行", .impose⟩
theorem rule_db9752601df9_20 (e : Evidence) :
    inspectCase check_db9752601df9_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db9752601df9_20.situation = .yes ∧ e.responseScope check_db9752601df9_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db9752601df9_20.branch e = .yes ∧
    e.record check_db9752601df9_20.branch check_db9752601df9_20.response = .yes :=
  documented_iff check_db9752601df9_20 e
example : tests check_db9752601df9_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
