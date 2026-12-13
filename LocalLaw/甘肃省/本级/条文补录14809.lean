import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_a8fc664d59d5_45 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_a8fc664d59d5_45 (e : Evidence) :
    inspectCase check_a8fc664d59d5_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a8fc664d59d5_45.situation = .yes ∧ e.responseScope check_a8fc664d59d5_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a8fc664d59d5_45.branch e = .yes ∧
    e.record check_a8fc664d59d5_45.branch check_a8fc664d59d5_45.response = .yes :=
  documented_iff check_a8fc664d59d5_45 e
example : tests check_a8fc664d59d5_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_27fb002d2d23_63 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_27fb002d2d23_63 (e : Evidence) :
    inspectCase check_27fb002d2d23_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27fb002d2d23_63.situation = .yes ∧ e.responseScope check_27fb002d2d23_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27fb002d2d23_63.branch e = .yes ∧
    e.record check_27fb002d2d23_63.branch check_27fb002d2d23_63.response = .yes :=
  documented_iff check_27fb002d2d23_63 e
example : tests check_27fb002d2d23_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_1773282985a8_45 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_1773282985a8_45 (e : Evidence) :
    inspectCase check_1773282985a8_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1773282985a8_45.situation = .yes ∧ e.responseScope check_1773282985a8_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1773282985a8_45.branch e = .yes ∧
    e.record check_1773282985a8_45.branch check_1773282985a8_45.response = .yes :=
  documented_iff check_1773282985a8_45 e
example : tests check_1773282985a8_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_099eb5788a1e_48 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_099eb5788a1e_48 (e : Evidence) :
    inspectCase check_099eb5788a1e_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_099eb5788a1e_48.situation = .yes ∧ e.responseScope check_099eb5788a1e_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_099eb5788a1e_48.branch e = .yes ∧
    e.record check_099eb5788a1e_48.branch check_099eb5788a1e_48.response = .yes :=
  documented_iff check_099eb5788a1e_48 e
example : tests check_099eb5788a1e_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，依照其规定执行。
处理依据转引核对
-/
def check_0038ef84349d_39 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "依照其规定执行", .refer⟩
theorem rule_0038ef84349d_39 (e : Evidence) :
    inspectCase check_0038ef84349d_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0038ef84349d_39.situation = .yes ∧ e.responseScope check_0038ef84349d_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0038ef84349d_39.branch e = .yes ∧
    e.record check_0038ef84349d_39.branch check_0038ef84349d_39.response = .yes :=
  documented_iff check_0038ef84349d_39 e
example : tests check_0038ef84349d_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第六十六条（节选）　违反本办法规定，《中华人民共和国森林法》等法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_f705b04fed9c_66 : Rule :=
  ⟨"违反本办法规定，《中华人民共和国森林法》等法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_f705b04fed9c_66 (e : Evidence) :
    inspectCase check_f705b04fed9c_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f705b04fed9c_66.situation = .yes ∧ e.responseScope check_f705b04fed9c_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f705b04fed9c_66.branch e = .yes ∧
    e.record check_f705b04fed9c_66.branch check_f705b04fed9c_66.response = .yes :=
  documented_iff check_f705b04fed9c_66 e
example : tests check_f705b04fed9c_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第七十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_00a1e21648f1_70 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_00a1e21648f1_70 (e : Evidence) :
    inspectCase check_00a1e21648f1_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00a1e21648f1_70.situation = .yes ∧ e.responseScope check_00a1e21648f1_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00a1e21648f1_70.branch e = .yes ∧
    e.record check_00a1e21648f1_70.branch check_00a1e21648f1_70.response = .yes :=
  documented_iff check_00a1e21648f1_70 e
example : tests check_00a1e21648f1_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_b3cc62ac21d0_44 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_b3cc62ac21d0_44 (e : Evidence) :
    inspectCase check_b3cc62ac21d0_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b3cc62ac21d0_44.situation = .yes ∧ e.responseScope check_b3cc62ac21d0_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b3cc62ac21d0_44.branch e = .yes ∧
    e.record check_b3cc62ac21d0_44.branch check_b3cc62ac21d0_44.response = .yes :=
  documented_iff check_b3cc62ac21d0_44 e
example : tests check_b3cc62ac21d0_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_fbe069d32dbf_39 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_fbe069d32dbf_39 (e : Evidence) :
    inspectCase check_fbe069d32dbf_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbe069d32dbf_39.situation = .yes ∧ e.responseScope check_fbe069d32dbf_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbe069d32dbf_39.branch e = .yes ∧
    e.record check_fbe069d32dbf_39.branch check_fbe069d32dbf_39.response = .yes :=
  documented_iff check_fbe069d32dbf_39 e
example : tests check_fbe069d32dbf_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第二十三条（节选）　法律、行政法规对水利工程设施管理、保护和利用违法行为已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_a3309b8c371f_23 : Rule :=
  ⟨"法律、行政法规对水利工程设施管理、保护和利用违法行为已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_a3309b8c371f_23 (e : Evidence) :
    inspectCase check_a3309b8c371f_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3309b8c371f_23.situation = .yes ∧ e.responseScope check_a3309b8c371f_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3309b8c371f_23.branch e = .yes ∧
    e.record check_a3309b8c371f_23.branch check_a3309b8c371f_23.response = .yes :=
  documented_iff check_a3309b8c371f_23 e
example : tests check_a3309b8c371f_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第七十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_94c68ecf1065_73 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_94c68ecf1065_73 (e : Evidence) :
    inspectCase check_94c68ecf1065_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94c68ecf1065_73.situation = .yes ∧ e.responseScope check_94c68ecf1065_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94c68ecf1065_73.branch e = .yes ∧
    e.record check_94c68ecf1065_73.branch check_94c68ecf1065_73.response = .yes :=
  documented_iff check_94c68ecf1065_73 e
example : tests check_94c68ecf1065_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第六十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_8569de9331d4_67 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_8569de9331d4_67 (e : Evidence) :
    inspectCase check_8569de9331d4_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8569de9331d4_67.situation = .yes ∧ e.responseScope check_8569de9331d4_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8569de9331d4_67.branch e = .yes ∧
    e.record check_8569de9331d4_67.branch check_8569de9331d4_67.response = .yes :=
  documented_iff check_8569de9331d4_67 e
example : tests check_8569de9331d4_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第三十三条（节选）　各级人民政府有关部门及其工作人员在实施监督管理中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_1fd4b000f950_33 : Rule :=
  ⟨"各级人民政府有关部门及其工作人员在实施监督管理中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_1fd4b000f950_33 (e : Evidence) :
    inspectCase check_1fd4b000f950_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1fd4b000f950_33.situation = .yes ∧ e.responseScope check_1fd4b000f950_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1fd4b000f950_33.branch e = .yes ∧
    e.record check_1fd4b000f950_33.branch check_1fd4b000f950_33.response = .yes :=
  documented_iff check_1fd4b000f950_33 e
example : tests check_1fd4b000f950_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_7f384622ee36_53 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_7f384622ee36_53 (e : Evidence) :
    inspectCase check_7f384622ee36_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f384622ee36_53.situation = .yes ∧ e.responseScope check_7f384622ee36_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f384622ee36_53.branch e = .yes ∧
    e.record check_7f384622ee36_53.branch check_7f384622ee36_53.response = .yes :=
  documented_iff check_7f384622ee36_53 e
example : tests check_7f384622ee36_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第六十七条（节选）　法律、行政法规对道路运输违法行为已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_1e792596ecdc_67 : Rule :=
  ⟨"法律、行政法规对道路运输违法行为已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_1e792596ecdc_67 (e : Evidence) :
    inspectCase check_1e792596ecdc_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e792596ecdc_67.situation = .yes ∧ e.responseScope check_1e792596ecdc_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e792596ecdc_67.branch e = .yes ∧
    e.record check_1e792596ecdc_67.branch check_1e792596ecdc_67.response = .yes :=
  documented_iff check_1e792596ecdc_67 e
example : tests check_1e792596ecdc_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
