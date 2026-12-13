import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_594403bd1123_36 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_594403bd1123_36 (e : Evidence) :
    inspectCase check_594403bd1123_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_594403bd1123_36.situation = .yes ∧ e.responseScope check_594403bd1123_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_594403bd1123_36.branch e = .yes ∧
    e.record check_594403bd1123_36.branch check_594403bd1123_36.response = .yes :=
  documented_iff check_594403bd1123_36 e
example : tests check_594403bd1123_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_0d34c929c5ad_43 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "从其规定", .refer⟩
theorem rule_0d34c929c5ad_43 (e : Evidence) :
    inspectCase check_0d34c929c5ad_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d34c929c5ad_43.situation = .yes ∧ e.responseScope check_0d34c929c5ad_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d34c929c5ad_43.branch e = .yes ∧
    e.record check_0d34c929c5ad_43.branch check_0d34c929c5ad_43.response = .yes :=
  documented_iff check_0d34c929c5ad_43 e
example : tests check_0d34c929c5ad_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二十五条（节选）　违反本条例规定，未经自治州、合作市人民政府林业和草原主管部门审核同意，擅自改变林地用途的，依照《中华人民共和国森林法》的有关规定，责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
责令事项及前提核对
-/
def check_7ff6ed31e8b0_25 : Rule :=
  ⟨"违反本条例规定，未经自治州、合作市人民政府林业和草原主管部门审核同意，擅自改变林地用途的", "依照《中华人民共和国森林法》的有关规定，责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款", .rectify⟩
theorem rule_7ff6ed31e8b0_25 (e : Evidence) :
    inspectCase check_7ff6ed31e8b0_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ff6ed31e8b0_25.situation = .yes ∧ e.responseScope check_7ff6ed31e8b0_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ff6ed31e8b0_25.branch e = .yes ∧
    e.record check_7ff6ed31e8b0_25.branch check_7ff6ed31e8b0_25.response = .yes :=
  documented_iff check_7ff6ed31e8b0_25 e
example : tests check_7ff6ed31e8b0_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二十六条（节选）　违反本条例规定，在面山绿化区域内的幼林地砍柴、毁苗、放牧造成林木毁坏的，依照《中华人民共和国森林法》的有关规定，由合作市林业和草原主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木。
责令事项及前提核对
-/
def check_7ff6ed31e8b0_26 : Rule :=
  ⟨"违反本条例规定，在面山绿化区域内的幼林地砍柴、毁苗、放牧造成林木毁坏的", "依照《中华人民共和国森林法》的有关规定，由合作市林业和草原主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木", .rectify⟩
theorem rule_7ff6ed31e8b0_26 (e : Evidence) :
    inspectCase check_7ff6ed31e8b0_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ff6ed31e8b0_26.situation = .yes ∧ e.responseScope check_7ff6ed31e8b0_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ff6ed31e8b0_26.branch e = .yes ∧
    e.record check_7ff6ed31e8b0_26.branch check_7ff6ed31e8b0_26.response = .yes :=
  documented_iff check_7ff6ed31e8b0_26 e
example : tests check_7ff6ed31e8b0_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二十七条（节选）　违反本条例规定，进行开垦、采石、采砂、采土或者其他活动，造成森林、林木受到损坏的，依照《中华人民共和国森林法》的有关规定，由合作市人民政府林业和草原主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值五倍以下的罚款；造成林地毁坏的，由自治州、合作市人民政府林业和草原主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
责令事项及前提核对
-/
def check_7ff6ed31e8b0_27 : Rule :=
  ⟨"违反本条例规定，进行开垦、采石、采砂、采土或者其他活动，造成森林、林木受到损坏的", "依照《中华人民共和国森林法》的有关规定，由合作市人民政府林业和草原主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值五倍以下的罚款", .rectify⟩
theorem rule_7ff6ed31e8b0_27 (e : Evidence) :
    inspectCase check_7ff6ed31e8b0_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ff6ed31e8b0_27.situation = .yes ∧ e.responseScope check_7ff6ed31e8b0_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ff6ed31e8b0_27.branch e = .yes ∧
    e.record check_7ff6ed31e8b0_27.branch check_7ff6ed31e8b0_27.response = .yes :=
  documented_iff check_7ff6ed31e8b0_27 e
example : tests check_7ff6ed31e8b0_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二十八条（节选）　违反本条例规定，擅自在面山绿地内搭建建筑物、构筑物的，由合作市人民政府相关主管部门责令停止违法建设，限期改正，并依据有关法律法规予以处罚。
责令事项及前提核对
-/
def check_7ff6ed31e8b0_28 : Rule :=
  ⟨"违反本条例规定，擅自在面山绿地内搭建建筑物、构筑物的", "由合作市人民政府相关主管部门责令停止违法建设，限期改正，并依据有关法律法规予以处罚", .rectify⟩
theorem rule_7ff6ed31e8b0_28 (e : Evidence) :
    inspectCase check_7ff6ed31e8b0_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ff6ed31e8b0_28.situation = .yes ∧ e.responseScope check_7ff6ed31e8b0_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ff6ed31e8b0_28.branch e = .yes ∧
    e.record check_7ff6ed31e8b0_28.branch check_7ff6ed31e8b0_28.response = .yes :=
  documented_iff check_7ff6ed31e8b0_28 e
example : tests check_7ff6ed31e8b0_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_7ff6ed31e8b0_31 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_7ff6ed31e8b0_31 (e : Evidence) :
    inspectCase check_7ff6ed31e8b0_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ff6ed31e8b0_31.situation = .yes ∧ e.responseScope check_7ff6ed31e8b0_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ff6ed31e8b0_31.branch e = .yes ∧
    e.record check_7ff6ed31e8b0_31.branch check_7ff6ed31e8b0_31.response = .yes :=
  documented_iff check_7ff6ed31e8b0_31 e
example : tests check_7ff6ed31e8b0_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第三十条（节选）　违反本条例第八条规定，城镇供热工程未经验收或者验收不合格擅自投入使用的，由自治州、县（市）人民政府住房和城乡建设主管部门责令限期改正，处工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_8b75c0677101_30 : Rule :=
  ⟨"违反本条例第八条规定，城镇供热工程未经验收或者验收不合格擅自投入使用的", "由自治州、县（市）人民政府住房和城乡建设主管部门责令限期改正，处工程合同价款百分之二以上百分之四以下的罚款", .rectify⟩
theorem rule_8b75c0677101_30 (e : Evidence) :
    inspectCase check_8b75c0677101_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b75c0677101_30.situation = .yes ∧ e.responseScope check_8b75c0677101_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b75c0677101_30.branch e = .yes ∧
    e.record check_8b75c0677101_30.branch check_8b75c0677101_30.response = .yes :=
  documented_iff check_8b75c0677101_30 e
example : tests check_8b75c0677101_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第三十一条（节选）　违反本条例第十一条规定，擅自停业、歇业、弃管，推迟、终止供热或者提前结束供热，擅自退出或者部分退出供热的，由县（市）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，处以十万元以上二十万元以下罚款。
责令事项及前提核对
-/
def check_8b75c0677101_31 : Rule :=
  ⟨"违反本条例第十一条规定，擅自停业、歇业、弃管，推迟、终止供热或者提前结束供热，擅自退出或者部分退出供热的", "由县（市）人民政府住房和城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_8b75c0677101_31 (e : Evidence) :
    inspectCase check_8b75c0677101_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b75c0677101_31.situation = .yes ∧ e.responseScope check_8b75c0677101_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b75c0677101_31.branch e = .yes ∧
    e.record check_8b75c0677101_31.branch check_8b75c0677101_31.response = .yes :=
  documented_iff check_8b75c0677101_31 e
example : tests check_8b75c0677101_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第三十二条（节选）　违反本条例第二十三条第一款规定的，由县（市）人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，对单位热用户处以三万元以上五万元以下罚款，对个人热用户处以五百元以上三千元以下罚款。
责令事项及前提核对
-/
def check_8b75c0677101_32 : Rule :=
  ⟨"违反本条例第二十三条第一款规定的", "由县（市）人民政府住房和城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_8b75c0677101_32 (e : Evidence) :
    inspectCase check_8b75c0677101_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b75c0677101_32.situation = .yes ∧ e.responseScope check_8b75c0677101_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b75c0677101_32.branch e = .yes ∧
    e.record check_8b75c0677101_32.branch check_8b75c0677101_32.response = .yes :=
  documented_iff check_8b75c0677101_32 e
example : tests check_8b75c0677101_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第三十三条（节选）　违反本条例第二十六条第二款、第二十七条规定的，由县（市）人民政府住房和城乡建设主管部门责令停止违法行为，限期改正；逾期未改正的，对个人处以五百元以上两千元以下罚款，对单位处以一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_8b75c0677101_33 : Rule :=
  ⟨"违反本条例第二十六条第二款、第二十七条规定的", "由县（市）人民政府住房和城乡建设主管部门责令停止违法行为，限期改正", .rectify⟩
theorem rule_8b75c0677101_33 (e : Evidence) :
    inspectCase check_8b75c0677101_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b75c0677101_33.situation = .yes ∧ e.responseScope check_8b75c0677101_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b75c0677101_33.branch e = .yes ∧
    e.record check_8b75c0677101_33.branch check_8b75c0677101_33.response = .yes :=
  documented_iff check_8b75c0677101_33 e
example : tests check_8b75c0677101_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第三十四条（节选）　自治州、县（市）人民政府住房和城乡建设主管部门、相关主管部门及其工作人员在供热管理工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8b75c0677101_34 : Rule :=
  ⟨"自治州、县（市）人民政府住房和城乡建设主管部门、相关主管部门及其工作人员在供热管理工作中玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级机关依法给予处分", .discipline⟩
theorem rule_8b75c0677101_34 (e : Evidence) :
    inspectCase check_8b75c0677101_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b75c0677101_34.situation = .yes ∧ e.responseScope check_8b75c0677101_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b75c0677101_34.branch e = .yes ∧
    e.record check_8b75c0677101_34.branch check_8b75c0677101_34.response = .yes :=
  documented_iff check_8b75c0677101_34 e
example : tests check_8b75c0677101_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第三十五条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_8b75c0677101_35 : Rule :=
  ⟨"违反本条例规定，法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_8b75c0677101_35 (e : Evidence) :
    inspectCase check_8b75c0677101_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b75c0677101_35.situation = .yes ∧ e.responseScope check_8b75c0677101_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b75c0677101_35.branch e = .yes ∧
    e.record check_8b75c0677101_35.branch check_8b75c0677101_35.response = .yes :=
  documented_iff check_8b75c0677101_35 e
example : tests check_8b75c0677101_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第五十五条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，依照其规定执行。
处理依据转引核对
-/
def check_276f5d20afaa_55 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有处罚规定的", "依照其规定执行", .refer⟩
theorem rule_276f5d20afaa_55 (e : Evidence) :
    inspectCase check_276f5d20afaa_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_276f5d20afaa_55.situation = .yes ∧ e.responseScope check_276f5d20afaa_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_276f5d20afaa_55.branch e = .yes ∧
    e.record check_276f5d20afaa_55.branch check_276f5d20afaa_55.response = .yes :=
  documented_iff check_276f5d20afaa_55 e
example : tests check_276f5d20afaa_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第二十二条（节选）　违反草畜平衡规定，造成草原生态环境破坏的，由有关部门依法追究相应法律责任。
追责前提及认定核对
-/
def check_5d437548f3d9_22 : Rule :=
  ⟨"违反草畜平衡规定，造成草原生态环境破坏的", "由有关部门依法追究相应法律责任", .liability⟩
theorem rule_5d437548f3d9_22 (e : Evidence) :
    inspectCase check_5d437548f3d9_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d437548f3d9_22.situation = .yes ∧ e.responseScope check_5d437548f3d9_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d437548f3d9_22.branch e = .yes ∧
    e.record check_5d437548f3d9_22.branch check_5d437548f3d9_22.response = .yes :=
  documented_iff check_5d437548f3d9_22 e
example : tests check_5d437548f3d9_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第二十四条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_5d437548f3d9_24 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_5d437548f3d9_24 (e : Evidence) :
    inspectCase check_5d437548f3d9_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d437548f3d9_24.situation = .yes ∧ e.responseScope check_5d437548f3d9_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d437548f3d9_24.branch e = .yes ∧
    e.record check_5d437548f3d9_24.branch check_5d437548f3d9_24.response = .yes :=
  documented_iff check_5d437548f3d9_24 e
example : tests check_5d437548f3d9_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第五十三条（节选）　违反本条例规定的行为，依照法律、法规的规定，予以处罚。
处理依据转引核对
-/
def check_730c99375a64_53 : Rule :=
  ⟨"违反本条例规定的行为", "依照法律、法规的规定，予以处罚", .refer⟩
theorem rule_730c99375a64_53 (e : Evidence) :
    inspectCase check_730c99375a64_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_730c99375a64_53.situation = .yes ∧ e.responseScope check_730c99375a64_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_730c99375a64_53.branch e = .yes ∧
    e.record check_730c99375a64_53.branch check_730c99375a64_53.response = .yes :=
  documented_iff check_730c99375a64_53 e
example : tests check_730c99375a64_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第五十四条（节选）　国家工作人员在黄河文化保护工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_730c99375a64_54 : Rule :=
  ⟨"国家工作人员在黄河文化保护工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_730c99375a64_54 (e : Evidence) :
    inspectCase check_730c99375a64_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_730c99375a64_54.situation = .yes ∧ e.responseScope check_730c99375a64_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_730c99375a64_54.branch e = .yes ∧
    e.record check_730c99375a64_54.branch check_730c99375a64_54.response = .yes :=
  documented_iff check_730c99375a64_54 e
example : tests check_730c99375a64_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
