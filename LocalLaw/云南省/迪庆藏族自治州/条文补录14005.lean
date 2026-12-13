import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第二十四条（节选）　各级人民政府、有关部门及其工作人员在乡村清洁工作中不履行或者不正确履行乡村清洁管理职责的，依照法律、法规追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处理依据转引核对
-/
def check_9c91266d1792_24 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员在乡村清洁工作中不履行或者不正确履行乡村清洁管理职责的", "依照法律、法规追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分", .refer⟩
theorem rule_9c91266d1792_24 (e : Evidence) :
    inspectCase check_9c91266d1792_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c91266d1792_24.situation = .yes ∧ e.responseScope check_9c91266d1792_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c91266d1792_24.branch e = .yes ∧
    e.record check_9c91266d1792_24.branch check_9c91266d1792_24.response = .yes :=
  documented_iff check_9c91266d1792_24 e
example : tests check_9c91266d1792_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第二十五条（节选）　违反本条例规定的行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_9c91266d1792_25 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_9c91266d1792_25 (e : Evidence) :
    inspectCase check_9c91266d1792_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c91266d1792_25.situation = .yes ∧ e.responseScope check_9c91266d1792_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c91266d1792_25.branch e = .yes ∧
    e.record check_9c91266d1792_25.branch check_9c91266d1792_25.response = .yes :=
  documented_iff check_9c91266d1792_25 e
example : tests check_9c91266d1792_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第二十三条（节选）　违反本条例第二十条第一款规定的，由古树名木行政主管部门没收违法所得，并处违法所得3倍以上5倍以下罚款；没有违法所得的，每株处2000元以上1万元以下罚款。
处罚条件及认定核对
-/
def check_20a2868f4a04_23 : Rule :=
  ⟨"违反本条例第二十条第一款规定的", "由古树名木行政主管部门没收违法所得，并处违法所得3倍以上5倍以下罚款", .impose⟩
theorem rule_20a2868f4a04_23 (e : Evidence) :
    inspectCase check_20a2868f4a04_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_20a2868f4a04_23.situation = .yes ∧ e.responseScope check_20a2868f4a04_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_20a2868f4a04_23.branch e = .yes ∧
    e.record check_20a2868f4a04_23.branch check_20a2868f4a04_23.response = .yes :=
  documented_iff check_20a2868f4a04_23 e
example : tests check_20a2868f4a04_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第二十四条（节选）　古树名木行政主管部门工作人员和其他部门工作人员在古树名木保护管理中，玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管部门或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_20a2868f4a04_24 : Rule :=
  ⟨"古树名木行政主管部门工作人员和其他部门工作人员在古树名木保护管理中，玩忽职守、滥用职权、徇私舞弊的", "由其所在单位、上级主管部门或者监察机关依法给予处分", .discipline⟩
theorem rule_20a2868f4a04_24 (e : Evidence) :
    inspectCase check_20a2868f4a04_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_20a2868f4a04_24.situation = .yes ∧ e.responseScope check_20a2868f4a04_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_20a2868f4a04_24.branch e = .yes ∧
    e.record check_20a2868f4a04_24.branch check_20a2868f4a04_24.response = .yes :=
  documented_iff check_20a2868f4a04_24 e
example : tests check_20a2868f4a04_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第三十五条（节选）　自治州、县（市）文化主管部门和其他有关部门的工作人员在非物质文化遗产保护工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_5ec0b2def8e8_35 : Rule :=
  ⟨"自治州、县（市）文化主管部门和其他有关部门的工作人员在非物质文化遗产保护工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_5ec0b2def8e8_35 (e : Evidence) :
    inspectCase check_5ec0b2def8e8_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ec0b2def8e8_35.situation = .yes ∧ e.responseScope check_5ec0b2def8e8_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ec0b2def8e8_35.branch e = .yes ∧
    e.record check_5ec0b2def8e8_35.branch check_5ec0b2def8e8_35.response = .yes :=
  documented_iff check_5ec0b2def8e8_35 e
example : tests check_5ec0b2def8e8_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第四十四条（节选）　（二）违反第十六条第二款规定的，由市环境保护主管部门责令限期拆除，处2万元以上10万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处10万元以上50万元以下罚款；有其他严重情节的，市环境保护主管部门可以提请市人民政府责令停产整顿。
责令事项及前提核对
-/
def check_1d9ccb0f1607_44 : Rule :=
  ⟨"（二）违反第十六条第二款规定的", "由市环境保护主管部门责令限期拆除，处2万元以上10万元以下罚款", .rectify⟩
theorem rule_1d9ccb0f1607_44 (e : Evidence) :
    inspectCase check_1d9ccb0f1607_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d9ccb0f1607_44.situation = .yes ∧ e.responseScope check_1d9ccb0f1607_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d9ccb0f1607_44.branch e = .yes ∧
    e.record check_1d9ccb0f1607_44.branch check_1d9ccb0f1607_44.response = .yes :=
  documented_iff check_1d9ccb0f1607_44 e
example : tests check_1d9ccb0f1607_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
