import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第二十四条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_235a1e614333_24 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_235a1e614333_24 (e : Evidence) :
    inspectCase check_235a1e614333_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_235a1e614333_24.situation = .yes ∧ e.responseScope check_235a1e614333_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_235a1e614333_24.branch e = .yes ∧
    e.record check_235a1e614333_24.branch check_235a1e614333_24.response = .yes :=
  documented_iff check_235a1e614333_24 e
example : tests check_235a1e614333_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第四十条（节选）　违反本条例规定，各级人民政府、有关部门不履行优化营商环境职责，损害营商环境的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_d487ee24f5d7_40 : Rule :=
  ⟨"违反本条例规定，各级人民政府、有关部门不履行优化营商环境职责，损害营商环境的", "由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分", .rectify⟩
theorem rule_d487ee24f5d7_40 (e : Evidence) :
    inspectCase check_d487ee24f5d7_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d487ee24f5d7_40.situation = .yes ∧ e.responseScope check_d487ee24f5d7_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d487ee24f5d7_40.branch e = .yes ∧
    e.record check_d487ee24f5d7_40.branch check_d487ee24f5d7_40.response = .yes :=
  documented_iff check_d487ee24f5d7_40 e
example : tests check_d487ee24f5d7_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第六十七条（节选）　县（区）自然资源行政主管部门违反《中华人民共和国城乡规划法》和本条例规定作出行政许可的，市自然资源行政主管部门应责令其撤销或者直接撤销该行政许可。
责令事项及前提核对
-/
def check_e7117aa80d4e_67 : Rule :=
  ⟨"县（区）自然资源行政主管部门违反《中华人民共和国城乡规划法》和本条例规定作出行政许可的", "市自然资源行政主管部门应责令其撤销或者直接撤销该行政许可", .rectify⟩
theorem rule_e7117aa80d4e_67 (e : Evidence) :
    inspectCase check_e7117aa80d4e_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7117aa80d4e_67.situation = .yes ∧ e.responseScope check_e7117aa80d4e_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7117aa80d4e_67.branch e = .yes ∧
    e.record check_e7117aa80d4e_67.branch check_e7117aa80d4e_67.response = .yes :=
  documented_iff check_e7117aa80d4e_67 e
example : tests check_e7117aa80d4e_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第四十条（节选）　违反本条例规定的行为，依照有关法律、法规进行处罚。
处理依据转引核对
-/
def check_5dca7e863091_40 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规进行处罚", .refer⟩
theorem rule_5dca7e863091_40 (e : Evidence) :
    inspectCase check_5dca7e863091_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5dca7e863091_40.situation = .yes ∧ e.responseScope check_5dca7e863091_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5dca7e863091_40.branch e = .yes ∧
    e.record check_5dca7e863091_40.branch check_5dca7e863091_40.response = .yes :=
  documented_iff check_5dca7e863091_40 e
example : tests check_5dca7e863091_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第三十九条（节选）　违反本条例规定，本条例未规定处罚的行为，相关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_4cba56d63f79_39 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，相关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_4cba56d63f79_39 (e : Evidence) :
    inspectCase check_4cba56d63f79_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4cba56d63f79_39.situation = .yes ∧ e.responseScope check_4cba56d63f79_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4cba56d63f79_39.branch e = .yes ∧
    e.record check_4cba56d63f79_39.branch check_4cba56d63f79_39.response = .yes :=
  documented_iff check_4cba56d63f79_39 e
example : tests check_4cba56d63f79_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第三十二条（节选）　违反本条例规定，本条例未规定处罚的行为，相关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_d62f32ccbf35_32 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，相关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_d62f32ccbf35_32 (e : Evidence) :
    inspectCase check_d62f32ccbf35_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d62f32ccbf35_32.situation = .yes ∧ e.responseScope check_d62f32ccbf35_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d62f32ccbf35_32.branch e = .yes ∧
    e.record check_d62f32ccbf35_32.branch check_d62f32ccbf35_32.response = .yes :=
  documented_iff check_d62f32ccbf35_32 e
example : tests check_d62f32ccbf35_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第二十八条（节选）　违反本条例规定，单位和个人擅自损坏停车设施的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_a19eb95e29a2_28 : Rule :=
  ⟨"违反本条例规定，单位和个人擅自损坏停车设施的", "依法承担赔偿责任", .compensate⟩
theorem rule_a19eb95e29a2_28 (e : Evidence) :
    inspectCase check_a19eb95e29a2_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a19eb95e29a2_28.situation = .yes ∧ e.responseScope check_a19eb95e29a2_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a19eb95e29a2_28.branch e = .yes ∧
    e.record check_a19eb95e29a2_28.branch check_a19eb95e29a2_28.response = .yes :=
  documented_iff check_a19eb95e29a2_28 e
example : tests check_a19eb95e29a2_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第三十条（节选）　违反本条例规定，本条例未规定处罚的行为，相关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_a19eb95e29a2_30 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，相关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_a19eb95e29a2_30 (e : Evidence) :
    inspectCase check_a19eb95e29a2_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a19eb95e29a2_30.situation = .yes ∧ e.responseScope check_a19eb95e29a2_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a19eb95e29a2_30.branch e = .yes ∧
    e.record check_a19eb95e29a2_30.branch check_a19eb95e29a2_30.response = .yes :=
  documented_iff check_a19eb95e29a2_30 e
example : tests check_a19eb95e29a2_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第三十三条（节选）　违反本条例规定，依照有关法律、法规进行处罚。
处理依据转引核对
-/
def check_f4b7430b8971_33 : Rule :=
  ⟨"违反本条例规定", "依照有关法律、法规进行处罚", .refer⟩
theorem rule_f4b7430b8971_33 (e : Evidence) :
    inspectCase check_f4b7430b8971_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f4b7430b8971_33.situation = .yes ∧ e.responseScope check_f4b7430b8971_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f4b7430b8971_33.branch e = .yes ∧
    e.record check_f4b7430b8971_33.branch check_f4b7430b8971_33.response = .yes :=
  documented_iff check_f4b7430b8971_33 e
example : tests check_f4b7430b8971_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第三十条（节选）　违反本条例规定，依照有关法律、法规进行处罚。
处理依据转引核对
-/
def check_89b5bd1e1f8d_30 : Rule :=
  ⟨"违反本条例规定", "依照有关法律、法规进行处罚", .refer⟩
theorem rule_89b5bd1e1f8d_30 (e : Evidence) :
    inspectCase check_89b5bd1e1f8d_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89b5bd1e1f8d_30.situation = .yes ∧ e.responseScope check_89b5bd1e1f8d_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89b5bd1e1f8d_30.branch e = .yes ∧
    e.record check_89b5bd1e1f8d_30.branch check_89b5bd1e1f8d_30.response = .yes :=
  documented_iff check_89b5bd1e1f8d_30 e
example : tests check_89b5bd1e1f8d_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第七十五条（节选）　违反本条例规定，本条例未规定处罚的行为，相关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_6ce3c5d2fad8_75 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，相关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_6ce3c5d2fad8_75 (e : Evidence) :
    inspectCase check_6ce3c5d2fad8_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ce3c5d2fad8_75.situation = .yes ∧ e.responseScope check_6ce3c5d2fad8_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ce3c5d2fad8_75.branch e = .yes ∧
    e.record check_6ce3c5d2fad8_75.branch check_6ce3c5d2fad8_75.response = .yes :=
  documented_iff check_6ce3c5d2fad8_75 e
example : tests check_6ce3c5d2fad8_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第四十三条（节选）　违反本条例规定，盗伐、滥伐林木的，依照《中华人民共和国森林法》的有关规定处罚。
处理依据转引核对
-/
def check_e4e2300e5ea0_43 : Rule :=
  ⟨"违反本条例规定，盗伐、滥伐林木的", "依照《中华人民共和国森林法》的有关规定处罚", .refer⟩
theorem rule_e4e2300e5ea0_43 (e : Evidence) :
    inspectCase check_e4e2300e5ea0_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4e2300e5ea0_43.situation = .yes ∧ e.responseScope check_e4e2300e5ea0_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4e2300e5ea0_43.branch e = .yes ∧
    e.record check_e4e2300e5ea0_43.branch check_e4e2300e5ea0_43.response = .yes :=
  documented_iff check_e4e2300e5ea0_43 e
example : tests check_e4e2300e5ea0_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
