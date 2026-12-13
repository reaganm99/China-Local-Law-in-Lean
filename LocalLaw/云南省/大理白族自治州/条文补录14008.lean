import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第二十五条（节选）　违反本条例规定的行为，其他法律法规有专门规定处罚的，从其规定。
处理依据转引核对
-/
def check_aa0fa60bb8b3_25 : Rule :=
  ⟨"违反本条例规定的行为，其他法律法规有专门规定处罚的", "从其规定", .refer⟩
theorem rule_aa0fa60bb8b3_25 (e : Evidence) :
    inspectCase check_aa0fa60bb8b3_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa0fa60bb8b3_25.situation = .yes ∧ e.responseScope check_aa0fa60bb8b3_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa0fa60bb8b3_25.branch e = .yes ∧
    e.record check_aa0fa60bb8b3_25.branch check_aa0fa60bb8b3_25.response = .yes :=
  documented_iff check_aa0fa60bb8b3_25 e
example : tests check_aa0fa60bb8b3_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第二十六条（节选）　国家工作人员在乡村清洁工作中，玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管部门或者行政监察部门依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_aa0fa60bb8b3_26 : Rule :=
  ⟨"国家工作人员在乡村清洁工作中，玩忽职守、滥用职权、徇私舞弊的", "由其所在单位、上级主管部门或者行政监察部门依法给予处分", .discipline⟩
theorem rule_aa0fa60bb8b3_26 (e : Evidence) :
    inspectCase check_aa0fa60bb8b3_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa0fa60bb8b3_26.situation = .yes ∧ e.responseScope check_aa0fa60bb8b3_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa0fa60bb8b3_26.branch e = .yes ∧
    e.record check_aa0fa60bb8b3_26.branch check_aa0fa60bb8b3_26.response = .yes :=
  documented_iff check_aa0fa60bb8b3_26 e
example : tests check_aa0fa60bb8b3_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十七条（节选）　（三）违反第十六条第五项规定的，由县人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处20万元以上50万元以下的罚款，对个人并处10万元以上20万元以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_5fc6dee5a2ec_27 : Rule :=
  ⟨"（三）违反第十六条第五项规定的", "由县人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_5fc6dee5a2ec_27 (e : Evidence) :
    inspectCase check_5fc6dee5a2ec_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5fc6dee5a2ec_27.situation = .yes ∧ e.responseScope check_5fc6dee5a2ec_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5fc6dee5a2ec_27.branch e = .yes ∧
    e.record check_5fc6dee5a2ec_27.branch check_5fc6dee5a2ec_27.response = .yes :=
  documented_iff check_5fc6dee5a2ec_27 e
example : tests check_5fc6dee5a2ec_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_5fc6dee5a2ec_28 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_5fc6dee5a2ec_28 (e : Evidence) :
    inspectCase check_5fc6dee5a2ec_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5fc6dee5a2ec_28.situation = .yes ∧ e.responseScope check_5fc6dee5a2ec_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5fc6dee5a2ec_28.branch e = .yes ∧
    e.record check_5fc6dee5a2ec_28.branch check_5fc6dee5a2ec_28.response = .yes :=
  documented_iff check_5fc6dee5a2ec_28 e
example : tests check_5fc6dee5a2ec_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第三十三条（节选）　国家机关及其工作人员在民宿监督管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_49f3d306932f_33 : Rule :=
  ⟨"国家机关及其工作人员在民宿监督管理工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_49f3d306932f_33 (e : Evidence) :
    inspectCase check_49f3d306932f_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_49f3d306932f_33.situation = .yes ∧ e.responseScope check_49f3d306932f_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_49f3d306932f_33.branch e = .yes ∧
    e.record check_49f3d306932f_33.branch check_49f3d306932f_33.response = .yes :=
  documented_iff check_49f3d306932f_33 e
example : tests check_49f3d306932f_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《大理白族自治州民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_49f3d306932f_34 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_49f3d306932f_34 (e : Evidence) :
    inspectCase check_49f3d306932f_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_49f3d306932f_34.situation = .yes ∧ e.responseScope check_49f3d306932f_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_49f3d306932f_34.branch e = .yes ∧
    e.record check_49f3d306932f_34.branch check_49f3d306932f_34.response = .yes :=
  documented_iff check_49f3d306932f_34 e
example : tests check_49f3d306932f_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
