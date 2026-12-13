import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第二十八条（节选）　因学校和学生以外的第三人造成学生人身伤害事故的，由第三人承担责任；
明示条件分句·追责前提及认定核对
-/
def check_328fb01f80c8_28 : Rule :=
  ⟨"因学校和学生以外的第三人造成学生人身伤害事故的", "由第三人承担责任", .liability⟩
theorem rule_328fb01f80c8_28 (e : Evidence) :
    inspectCase check_328fb01f80c8_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_328fb01f80c8_28.situation = .yes ∧ e.responseScope check_328fb01f80c8_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_328fb01f80c8_28.branch e = .yes ∧
    e.record check_328fb01f80c8_28.branch check_328fb01f80c8_28.response = .yes :=
  documented_iff check_328fb01f80c8_28 e
example : tests check_328fb01f80c8_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第二十九条（节选）　物业服务合同终止时，原物业服务企业应当将物业服务用房和物业共用部位、共用设施设备以及相关资料移交业主委员会、决定自行管理的业主或者其指定的人，交接各方应当对物业管理区域内共用设施设备的使用维护现状进行确认，因原物业服务企业管理、使用不当造成无法正常使用的，应当由其组织修复或者承担相应责任。
明示条件分句·追责前提及认定核对
-/
def check_07db8bafcc31_29 : Rule :=
  ⟨"物业服务合同终止时，原物业服务企业应当将物业服务用房和物业共用部位、共用设施设备以及相关资料移交业主委员会、决定自行管理的业主或者其指定的人，交接各方应当对物业管理区域内共用设施设备的使用维护现状进行确认，因原物业服务企业管理、使用不当造成无法正常使用的", "应当由其组织修复或者承担相应责任", .liability⟩
theorem rule_07db8bafcc31_29 (e : Evidence) :
    inspectCase check_07db8bafcc31_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07db8bafcc31_29.situation = .yes ∧ e.responseScope check_07db8bafcc31_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07db8bafcc31_29.branch e = .yes ∧
    e.record check_07db8bafcc31_29.branch check_07db8bafcc31_29.response = .yes :=
  documented_iff check_07db8bafcc31_29 e
example : tests check_07db8bafcc31_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第三十条（节选）　违反本条例第十一条第二款规定，擅自停止停车场使用或者改作他用的，由公安机关交通管理部门责令限期改正，恢复停车功能。
明示条件分句·责令事项及前提核对
-/
def check_6c355f97f29f_30 : Rule :=
  ⟨"违反本条例第十一条第二款规定，擅自停止停车场使用或者改作他用的", "由公安机关交通管理部门责令限期改正，恢复停车功能", .rectify⟩
theorem rule_6c355f97f29f_30 (e : Evidence) :
    inspectCase check_6c355f97f29f_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c355f97f29f_30.situation = .yes ∧ e.responseScope check_6c355f97f29f_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c355f97f29f_30.branch e = .yes ∧
    e.record check_6c355f97f29f_30.branch check_6c355f97f29f_30.response = .yes :=
  documented_iff check_6c355f97f29f_30 e
example : tests check_6c355f97f29f_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第三十五条（节选）　违反本条例第二十七条第二款、第三款规定，涂改、污损、遮挡、覆盖或者擅自移动、拆除地名标志的，由地名主管部门责令限期恢复原状；
明示条件分句·责令事项及前提核对
-/
def check_d817c29c4d9b_35 : Rule :=
  ⟨"违反本条例第二十七条第二款、第三款规定，涂改、污损、遮挡、覆盖或者擅自移动、拆除地名标志的", "由地名主管部门责令限期恢复原状", .rectify⟩
theorem rule_d817c29c4d9b_35 (e : Evidence) :
    inspectCase check_d817c29c4d9b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d817c29c4d9b_35.situation = .yes ∧ e.responseScope check_d817c29c4d9b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d817c29c4d9b_35.branch e = .yes ∧
    e.record check_d817c29c4d9b_35.branch check_d817c29c4d9b_35.response = .yes :=
  documented_iff check_d817c29c4d9b_35 e
example : tests check_d817c29c4d9b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第二十八条（节选）　供水企业违反特许经营规定的，由公用事业行政主管部门按照《淮南市公用事业特许经营条例》进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_62594e7cd1ca_28 : Rule :=
  ⟨"供水企业违反特许经营规定的", "由公用事业行政主管部门按照《淮南市公用事业特许经营条例》进行处罚", .impose⟩
theorem rule_62594e7cd1ca_28 (e : Evidence) :
    inspectCase check_62594e7cd1ca_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62594e7cd1ca_28.situation = .yes ∧ e.responseScope check_62594e7cd1ca_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62594e7cd1ca_28.branch e = .yes ∧
    e.record check_62594e7cd1ca_28.branch check_62594e7cd1ca_28.response = .yes :=
  documented_iff check_62594e7cd1ca_28 e
example : tests check_62594e7cd1ca_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第二十三条（节选）　违反本条例第十一条第四款规定，机动车和非道路移动机械所有人或者使用人拒绝配合监督抽测的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f7d4b1485ddf_23 : Rule :=
  ⟨"违反本条例第十一条第四款规定，机动车和非道路移动机械所有人或者使用人拒绝配合监督抽测的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚", .impose⟩
theorem rule_f7d4b1485ddf_23 (e : Evidence) :
    inspectCase check_f7d4b1485ddf_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7d4b1485ddf_23.situation = .yes ∧ e.responseScope check_f7d4b1485ddf_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7d4b1485ddf_23.branch e = .yes ∧
    e.record check_f7d4b1485ddf_23.branch check_f7d4b1485ddf_23.response = .yes :=
  documented_iff check_f7d4b1485ddf_23 e
example : tests check_f7d4b1485ddf_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第二十四条（节选）　违反本条例第十二条第一款规定，拖拉机、低速汽车和其他高污染车辆在禁行时间进入禁行区域、道路的，由公安机关交通管理部门按照违反禁令标志依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f7d4b1485ddf_24 : Rule :=
  ⟨"违反本条例第十二条第一款规定，拖拉机、低速汽车和其他高污染车辆在禁行时间进入禁行区域、道路的", "由公安机关交通管理部门按照违反禁令标志依法予以处罚", .impose⟩
theorem rule_f7d4b1485ddf_24 (e : Evidence) :
    inspectCase check_f7d4b1485ddf_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7d4b1485ddf_24.situation = .yes ∧ e.responseScope check_f7d4b1485ddf_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7d4b1485ddf_24.branch e = .yes ∧
    e.record check_f7d4b1485ddf_24.branch check_f7d4b1485ddf_24.response = .yes :=
  documented_iff check_f7d4b1485ddf_24 e
example : tests check_f7d4b1485ddf_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第五十八条（节选）　公安机关交通管理部门等有关部门及其工作人员，不履行本条例规定职责的，由上级主管部门和所在单位责令其限期履行职责，对直接负责的主管人员和直接责任人员依法给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_1310f342a142_58 : Rule :=
  ⟨"公安机关交通管理部门等有关部门及其工作人员，不履行本条例规定职责的", "由上级主管部门和所在单位责令其限期履行职责，对直接负责的主管人员和直接责任人员依法给予行政处分", .discipline⟩
theorem rule_1310f342a142_58 (e : Evidence) :
    inspectCase check_1310f342a142_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1310f342a142_58.situation = .yes ∧ e.responseScope check_1310f342a142_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1310f342a142_58.branch e = .yes ∧
    e.record check_1310f342a142_58.branch check_1310f342a142_58.response = .yes :=
  documented_iff check_1310f342a142_58 e
example : tests check_1310f342a142_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
