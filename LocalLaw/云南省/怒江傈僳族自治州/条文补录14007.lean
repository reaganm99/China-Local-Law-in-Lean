import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二十九条（节选）　违反本条例第十四条第二款规定的，由县（市）人民政府住房和城乡建设行政主管部门责令限期改正，对个人处200元以下罚款，对单位处5000元以上5万元以下罚款。
责令事项及前提核对
-/
def check_6b0da92686d8_29 : Rule :=
  ⟨"违反本条例第十四条第二款规定的", "由县（市）人民政府住房和城乡建设行政主管部门责令限期改正，对个人处200元以下罚款，对单位处5000元以上5万元以下罚款", .rectify⟩
theorem rule_6b0da92686d8_29 (e : Evidence) :
    inspectCase check_6b0da92686d8_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b0da92686d8_29.situation = .yes ∧ e.responseScope check_6b0da92686d8_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b0da92686d8_29.branch e = .yes ∧
    e.record check_6b0da92686d8_29.branch check_6b0da92686d8_29.response = .yes :=
  documented_iff check_6b0da92686d8_29 e
example : tests check_6b0da92686d8_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第三十条（节选）　违反本条例第十五条第一项至第三项规定的，由县（市）人民政府住房和城乡建设行政主管部门责令清除，并可处50元以上200元以下罚款；违反第四项、第五项规定的，由县（市）人民政府住房和城乡建设行政主管部门责令停止违法行为，立即清除，并对个人处200元以上1000元以下罚款，对单位处2000元以上1万元以下罚款。
责令事项及前提核对
-/
def check_6b0da92686d8_30 : Rule :=
  ⟨"违反本条例第十五条第一项至第三项规定的", "由县（市）人民政府住房和城乡建设行政主管部门责令清除，并可处50元以上200元以下罚款", .rectify⟩
theorem rule_6b0da92686d8_30 (e : Evidence) :
    inspectCase check_6b0da92686d8_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b0da92686d8_30.situation = .yes ∧ e.responseScope check_6b0da92686d8_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b0da92686d8_30.branch e = .yes ∧
    e.record check_6b0da92686d8_30.branch check_6b0da92686d8_30.response = .yes :=
  documented_iff check_6b0da92686d8_30 e
example : tests check_6b0da92686d8_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第三十二条（节选）　违反本条例第十八条第二款规定的，由县（市）人民政府住房和城乡建设行政主管部门责令立即清除，并可对个人处200元以下罚款，对单位处5000元以上5万元以下罚款。
责令事项及前提核对
-/
def check_6b0da92686d8_32 : Rule :=
  ⟨"违反本条例第十八条第二款规定的", "由县（市）人民政府住房和城乡建设行政主管部门责令立即清除，并可对个人处200元以下罚款，对单位处5000元以上5万元以下罚款", .rectify⟩
theorem rule_6b0da92686d8_32 (e : Evidence) :
    inspectCase check_6b0da92686d8_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b0da92686d8_32.situation = .yes ∧ e.responseScope check_6b0da92686d8_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b0da92686d8_32.branch e = .yes ∧
    e.record check_6b0da92686d8_32.branch check_6b0da92686d8_32.response = .yes :=
  documented_iff check_6b0da92686d8_32 e
example : tests check_6b0da92686d8_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第三十五条（节选）　违反本条例第二十七条第一项至第三项规定的，由乡（镇）人民政府责令立即清除，并对个人处20元以上200元以下罚款，对单位处200元以上2000元以下罚款；违反第四项规定的，对个人处200元以上500元以下罚款，对单位处500元以上2000元以下罚款。
责令事项及前提核对
-/
def check_6b0da92686d8_35 : Rule :=
  ⟨"违反本条例第二十七条第一项至第三项规定的", "由乡（镇）人民政府责令立即清除，并对个人处20元以上200元以下罚款，对单位处200元以上2000元以下罚款", .rectify⟩
theorem rule_6b0da92686d8_35 (e : Evidence) :
    inspectCase check_6b0da92686d8_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b0da92686d8_35.situation = .yes ∧ e.responseScope check_6b0da92686d8_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b0da92686d8_35.branch e = .yes ∧
    e.record check_6b0da92686d8_35.branch check_6b0da92686d8_35.response = .yes :=
  documented_iff check_6b0da92686d8_35 e
example : tests check_6b0da92686d8_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第三十六条（节选）　国家机关工作人员，在城乡环境卫生管理工作中玩忽职守、滥用职权、徇私舞弊的，由上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_6b0da92686d8_36 : Rule :=
  ⟨"国家机关工作人员，在城乡环境卫生管理工作中玩忽职守、滥用职权、徇私舞弊的", "由上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_6b0da92686d8_36 (e : Evidence) :
    inspectCase check_6b0da92686d8_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b0da92686d8_36.situation = .yes ∧ e.responseScope check_6b0da92686d8_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b0da92686d8_36.branch e = .yes ∧
    e.record check_6b0da92686d8_36.branch check_6b0da92686d8_36.response = .yes :=
  documented_iff check_6b0da92686d8_36 e
example : tests check_6b0da92686d8_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第十四条（节选）　违反本条例第九条第二款规定的，由市场监督管理部门没收违法所得，并处3万元以下罚款。
处罚条件及认定核对
-/
def check_c75d590da3b6_14 : Rule :=
  ⟨"违反本条例第九条第二款规定的", "由市场监督管理部门没收违法所得，并处3万元以下罚款", .impose⟩
theorem rule_c75d590da3b6_14 (e : Evidence) :
    inspectCase check_c75d590da3b6_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c75d590da3b6_14.situation = .yes ∧ e.responseScope check_c75d590da3b6_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c75d590da3b6_14.branch e = .yes ∧
    e.record check_c75d590da3b6_14.branch check_c75d590da3b6_14.response = .yes :=
  documented_iff check_c75d590da3b6_14 e
example : tests check_c75d590da3b6_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第十七条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_c75d590da3b6_17 : Rule :=
  ⟨"违反本条例规定的其他行为，法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_c75d590da3b6_17 (e : Evidence) :
    inspectCase check_c75d590da3b6_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c75d590da3b6_17.situation = .yes ∧ e.responseScope check_c75d590da3b6_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c75d590da3b6_17.branch e = .yes ∧
    e.record check_c75d590da3b6_17.branch check_c75d590da3b6_17.response = .yes :=
  documented_iff check_c75d590da3b6_17 e
example : tests check_c75d590da3b6_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第十九条（节选）　国家机关及其工作人员在怒江美丽公路路域环境管理工作中玩忽职守、滥用职权、徇私舞弊的，由具有处分权限的机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_c75d590da3b6_19 : Rule :=
  ⟨"国家机关及其工作人员在怒江美丽公路路域环境管理工作中玩忽职守、滥用职权、徇私舞弊的", "由具有处分权限的机关依法给予处分", .discipline⟩
theorem rule_c75d590da3b6_19 (e : Evidence) :
    inspectCase check_c75d590da3b6_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c75d590da3b6_19.situation = .yes ∧ e.responseScope check_c75d590da3b6_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c75d590da3b6_19.branch e = .yes ∧
    e.record check_c75d590da3b6_19.branch check_c75d590da3b6_19.response = .yes :=
  documented_iff check_c75d590da3b6_19 e
example : tests check_c75d590da3b6_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_52b1ad72c27d_29 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_52b1ad72c27d_29 (e : Evidence) :
    inspectCase check_52b1ad72c27d_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_52b1ad72c27d_29.situation = .yes ∧ e.responseScope check_52b1ad72c27d_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_52b1ad72c27d_29.branch e = .yes ∧
    e.record check_52b1ad72c27d_29.branch check_52b1ad72c27d_29.response = .yes :=
  documented_iff check_52b1ad72c27d_29 e
example : tests check_52b1ad72c27d_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文节选
第三十一条（节选）　国家机关及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_52b1ad72c27d_31 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_52b1ad72c27d_31 (e : Evidence) :
    inspectCase check_52b1ad72c27d_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_52b1ad72c27d_31.situation = .yes ∧ e.responseScope check_52b1ad72c27d_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_52b1ad72c27d_31.branch e = .yes ∧
    e.record check_52b1ad72c27d_31.branch check_52b1ad72c27d_31.response = .yes :=
  documented_iff check_52b1ad72c27d_31 e
example : tests check_52b1ad72c27d_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第四十五条（节选）　违反本条例规定的行为，《中华人民共和国非物质文化遗产法》及其他有关法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_008e04bcb31b_45 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国非物质文化遗产法》及其他有关法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_008e04bcb31b_45 (e : Evidence) :
    inspectCase check_008e04bcb31b_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_008e04bcb31b_45.situation = .yes ∧ e.responseScope check_008e04bcb31b_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_008e04bcb31b_45.branch e = .yes ∧
    e.record check_008e04bcb31b_45.branch check_008e04bcb31b_45.response = .yes :=
  documented_iff check_008e04bcb31b_45 e
example : tests check_008e04bcb31b_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
