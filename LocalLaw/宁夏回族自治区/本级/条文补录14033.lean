import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第五十一条（节选）　各级人民政府、生态环境主管部门和其他负有生态环境保护监督管理职责的部门及其工作人员，在生态环境监督管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9caedf8acae3_51 : Rule :=
  ⟨"各级人民政府、生态环境主管部门和其他负有生态环境保护监督管理职责的部门及其工作人员，在生态环境监督管理工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_9caedf8acae3_51 (e : Evidence) :
    inspectCase check_9caedf8acae3_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9caedf8acae3_51.situation = .yes ∧ e.responseScope check_9caedf8acae3_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9caedf8acae3_51.branch e = .yes ∧
    e.record check_9caedf8acae3_51.branch check_9caedf8acae3_51.response = .yes :=
  documented_iff check_9caedf8acae3_51 e
example : tests check_9caedf8acae3_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_ab2880f1a728_35 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_ab2880f1a728_35 (e : Evidence) :
    inspectCase check_ab2880f1a728_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab2880f1a728_35.situation = .yes ∧ e.responseScope check_ab2880f1a728_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab2880f1a728_35.branch e = .yes ∧
    e.record check_ab2880f1a728_35.branch check_ab2880f1a728_35.response = .yes :=
  documented_iff check_ab2880f1a728_35 e
example : tests check_ab2880f1a728_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门工作人员，在饮用水卫生监督管理工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_ab2880f1a728_36 : Rule :=
  ⟨"县级以上人民政府及其有关部门工作人员，在饮用水卫生监督管理工作中，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ab2880f1a728_36 (e : Evidence) :
    inspectCase check_ab2880f1a728_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab2880f1a728_36.situation = .yes ∧ e.responseScope check_ab2880f1a728_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab2880f1a728_36.branch e = .yes ∧
    e.record check_ab2880f1a728_36.branch check_ab2880f1a728_36.response = .yes :=
  documented_iff check_ab2880f1a728_36 e
example : tests check_ab2880f1a728_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四十条（节选）　违反本条例第十八条、第三十五条、第三十六条第二款规定的，由县级以上人民政府电力管理部门责令停止违法行为，对个人处以五百元以上五千元以下罚款，对单位处以三千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_cde6c0e0527e_40 : Rule :=
  ⟨"违反本条例第十八条、第三十五条、第三十六条第二款规定的", "由县级以上人民政府电力管理部门责令停止违法行为，对个人处以五百元以上五千元以下罚款，对单位处以三千元以上一万元以下罚款", .rectify⟩
theorem rule_cde6c0e0527e_40 (e : Evidence) :
    inspectCase check_cde6c0e0527e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cde6c0e0527e_40.situation = .yes ∧ e.responseScope check_cde6c0e0527e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cde6c0e0527e_40.branch e = .yes ∧
    e.record check_cde6c0e0527e_40.branch check_cde6c0e0527e_40.response = .yes :=
  documented_iff check_cde6c0e0527e_40 e
example : tests check_cde6c0e0527e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四十四条（节选）　损毁电力设施，造成停电，影响电力用户生产、生活秩序的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_cde6c0e0527e_44 : Rule :=
  ⟨"损毁电力设施，造成停电，影响电力用户生产、生活秩序的", "依法承担赔偿责任", .compensate⟩
theorem rule_cde6c0e0527e_44 (e : Evidence) :
    inspectCase check_cde6c0e0527e_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cde6c0e0527e_44.situation = .yes ∧ e.responseScope check_cde6c0e0527e_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cde6c0e0527e_44.branch e = .yes ∧
    e.record check_cde6c0e0527e_44.branch check_cde6c0e0527e_44.response = .yes :=
  documented_iff check_cde6c0e0527e_44 e
example : tests check_cde6c0e0527e_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四十八条（节选）　电力管理部门和其他有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，由所在单位或者上级主管部门、监察机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_cde6c0e0527e_48 : Rule :=
  ⟨"电力管理部门和其他有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", "由所在单位或者上级主管部门、监察机关责令改正", .rectify⟩
theorem rule_cde6c0e0527e_48 (e : Evidence) :
    inspectCase check_cde6c0e0527e_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cde6c0e0527e_48.situation = .yes ∧ e.responseScope check_cde6c0e0527e_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cde6c0e0527e_48.branch e = .yes ∧
    e.record check_cde6c0e0527e_48.branch check_cde6c0e0527e_48.response = .yes :=
  documented_iff check_cde6c0e0527e_48 e
example : tests check_cde6c0e0527e_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二十四条（节选）　违反本规定，从事电动自行车拼装、改装、加装经营活动的，由市场监督管理部门责令改正，处三千元以上三万元以下罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_780393bb079a_24 : Rule :=
  ⟨"违反本规定，从事电动自行车拼装、改装、加装经营活动的", "由市场监督管理部门责令改正，处三千元以上三万元以下罚款", .rectify⟩
theorem rule_780393bb079a_24 (e : Evidence) :
    inspectCase check_780393bb079a_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_780393bb079a_24.situation = .yes ∧ e.responseScope check_780393bb079a_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_780393bb079a_24.branch e = .yes ∧
    e.record check_780393bb079a_24.branch check_780393bb079a_24.response = .yes :=
  documented_iff check_780393bb079a_24 e
example : tests check_780393bb079a_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十八条（节选）　违反本条例规定，参与眼角膜捐献工作的组织和个人泄露捐献人、接受眼角膜移植人的隐私和个人信息或者擅自公开病历资料的，由有关主管部门责令停止违法行为，对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法承担民事责任;构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_e5bb3bfddc0f_18 : Rule :=
  ⟨"违反本条例规定，参与眼角膜捐献工作的组织和个人泄露捐献人、接受眼角膜移植人的隐私和个人信息或者擅自公开病历资料的", "由有关主管部门责令停止违法行为，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_e5bb3bfddc0f_18 (e : Evidence) :
    inspectCase check_e5bb3bfddc0f_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5bb3bfddc0f_18.situation = .yes ∧ e.responseScope check_e5bb3bfddc0f_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5bb3bfddc0f_18.branch e = .yes ∧
    e.record check_e5bb3bfddc0f_18.branch check_e5bb3bfddc0f_18.response = .yes :=
  documented_iff check_e5bb3bfddc0f_18 e
example : tests check_e5bb3bfddc0f_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第十九条（节选）　在眼角膜捐献工作中玩忽职守、徇私舞弊、滥用职权的，对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e5bb3bfddc0f_19 : Rule :=
  ⟨"在眼角膜捐献工作中玩忽职守、徇私舞弊、滥用职权的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_e5bb3bfddc0f_19 (e : Evidence) :
    inspectCase check_e5bb3bfddc0f_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5bb3bfddc0f_19.situation = .yes ∧ e.responseScope check_e5bb3bfddc0f_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5bb3bfddc0f_19.branch e = .yes ∧
    e.record check_e5bb3bfddc0f_19.branch check_e5bb3bfddc0f_19.response = .yes :=
  documented_iff check_e5bb3bfddc0f_19 e
example : tests check_e5bb3bfddc0f_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第二十条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_e5bb3bfddc0f_20 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_e5bb3bfddc0f_20 (e : Evidence) :
    inspectCase check_e5bb3bfddc0f_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5bb3bfddc0f_20.situation = .yes ∧ e.responseScope check_e5bb3bfddc0f_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5bb3bfddc0f_20.branch e = .yes ∧
    e.record check_e5bb3bfddc0f_20.branch check_e5bb3bfddc0f_20.response = .yes :=
  documented_iff check_e5bb3bfddc0f_20 e
example : tests check_e5bb3bfddc0f_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_34823ee79c50_56 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_34823ee79c50_56 (e : Evidence) :
    inspectCase check_34823ee79c50_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34823ee79c50_56.situation = .yes ∧ e.responseScope check_34823ee79c50_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34823ee79c50_56.branch e = .yes ∧
    e.record check_34823ee79c50_56.branch check_34823ee79c50_56.response = .yes :=
  documented_iff check_34823ee79c50_56 e
example : tests check_34823ee79c50_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五十八条（节选）　电子商务平台经营者违反本条例第三十条第二款规定，对平台内经营者实施侵犯知识产权行为未依法采取必要措施的，由有关负有知识产权管理职责的部门责令限期改正；逾期不改正的，处五万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款。
责令事项及前提核对
-/
def check_34823ee79c50_58 : Rule :=
  ⟨"电子商务平台经营者违反本条例第三十条第二款规定，对平台内经营者实施侵犯知识产权行为未依法采取必要措施的", "由有关负有知识产权管理职责的部门责令限期改正", .rectify⟩
theorem rule_34823ee79c50_58 (e : Evidence) :
    inspectCase check_34823ee79c50_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34823ee79c50_58.situation = .yes ∧ e.responseScope check_34823ee79c50_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34823ee79c50_58.branch e = .yes ∧
    e.record check_34823ee79c50_58.branch check_34823ee79c50_58.response = .yes :=
  documented_iff check_34823ee79c50_58 e
example : tests check_34823ee79c50_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五十九条（节选）　负有知识产权管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_34823ee79c50_59 : Rule :=
  ⟨"负有知识产权管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_34823ee79c50_59 (e : Evidence) :
    inspectCase check_34823ee79c50_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34823ee79c50_59.situation = .yes ∧ e.responseScope check_34823ee79c50_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34823ee79c50_59.branch e = .yes ∧
    e.record check_34823ee79c50_59.branch check_34823ee79c50_59.response = .yes :=
  documented_iff check_34823ee79c50_59 e
example : tests check_34823ee79c50_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第三十条（节选）　违反本条例规定，未取得探矿权勘查矿产资源的，由县级以上人民政府自然资源主管部门责令停止违法行为，没收违法所得以及直接用于违法勘查的工具、设备，并处十万元以上一百万元以下罚款；拒不停止违法行为的，可以责令停业整顿。
责令事项及前提核对
-/
def check_c3bf56cf6a9a_30 : Rule :=
  ⟨"违反本条例规定，未取得探矿权勘查矿产资源的", "由县级以上人民政府自然资源主管部门责令停止违法行为，没收违法所得以及直接用于违法勘查的工具、设备，并处十万元以上一百万元以下罚款", .rectify⟩
theorem rule_c3bf56cf6a9a_30 (e : Evidence) :
    inspectCase check_c3bf56cf6a9a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3bf56cf6a9a_30.situation = .yes ∧ e.responseScope check_c3bf56cf6a9a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3bf56cf6a9a_30.branch e = .yes ∧
    e.record check_c3bf56cf6a9a_30.branch check_c3bf56cf6a9a_30.response = .yes :=
  documented_iff check_c3bf56cf6a9a_30 e
example : tests check_c3bf56cf6a9a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第三十一条（节选）　未按照规定汇交地质资料的，由县级以上人民政府自然资源主管部门责令改正，处二万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款。
责令事项及前提核对
-/
def check_c3bf56cf6a9a_31 : Rule :=
  ⟨"未按照规定汇交地质资料的", "由县级以上人民政府自然资源主管部门责令改正，处二万元以上十万元以下罚款", .rectify⟩
theorem rule_c3bf56cf6a9a_31 (e : Evidence) :
    inspectCase check_c3bf56cf6a9a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3bf56cf6a9a_31.situation = .yes ∧ e.responseScope check_c3bf56cf6a9a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3bf56cf6a9a_31.branch e = .yes ∧
    e.record check_c3bf56cf6a9a_31.branch check_c3bf56cf6a9a_31.response = .yes :=
  documented_iff check_c3bf56cf6a9a_31 e
example : tests check_c3bf56cf6a9a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第三十二条（节选）　违反本条例规定，未取得采矿权开采矿产资源的，由县级以上人民政府自然资源主管部门责令停止违法行为，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下罚款；没有采出矿产品或者违法采出的矿产品市场价值不足十万元的，并处十万元以上一百万元以下罚款；拒不停止违法行为的，可以责令停业整顿。
责令事项及前提核对
-/
def check_c3bf56cf6a9a_32 : Rule :=
  ⟨"违反本条例规定，未取得采矿权开采矿产资源的", "由县级以上人民政府自然资源主管部门责令停止违法行为，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下罚款", .rectify⟩
theorem rule_c3bf56cf6a9a_32 (e : Evidence) :
    inspectCase check_c3bf56cf6a9a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3bf56cf6a9a_32.situation = .yes ∧ e.responseScope check_c3bf56cf6a9a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3bf56cf6a9a_32.branch e = .yes ∧
    e.record check_c3bf56cf6a9a_32.branch check_c3bf56cf6a9a_32.response = .yes :=
  documented_iff check_c3bf56cf6a9a_32 e
example : tests check_c3bf56cf6a9a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第三十三条（节选）　违反本条例规定，未按照经批准的开采方案进行矿产资源开采作业，或者采取不合理的开采顺序、开采方法开采矿产资源，或者矿产资源开采回采率、选矿回收率和综合利用率未达到有关国家标准的要求，造成矿产资源破坏的，由县级以上人民政府自然资源主管部门责令改正，处十万元以上五十万元以下罚款；拒不改正的，可以责令停业整顿；情节严重的，原采矿权出让部门可以吊销其采矿许可证。
责令事项及前提核对
-/
def check_c3bf56cf6a9a_33 : Rule :=
  ⟨"违反本条例规定，未按照经批准的开采方案进行矿产资源开采作业，或者采取不合理的开采顺序、开采方法开采矿产资源，或者矿产资源开采回采率、选矿回收率和综合利用率未达到有关国家标准的要求，造成矿产资源破坏的", "由县级以上人民政府自然资源主管部门责令改正，处十万元以上五十万元以下罚款", .rectify⟩
theorem rule_c3bf56cf6a9a_33 (e : Evidence) :
    inspectCase check_c3bf56cf6a9a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3bf56cf6a9a_33.situation = .yes ∧ e.responseScope check_c3bf56cf6a9a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3bf56cf6a9a_33.branch e = .yes ∧
    e.record check_c3bf56cf6a9a_33.branch check_c3bf56cf6a9a_33.response = .yes :=
  documented_iff check_c3bf56cf6a9a_33 e
example : tests check_c3bf56cf6a9a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第三十五条（节选）　当事人逾期不申请复议，也不向人民法院起诉，又不履行处罚决定的，由作出处罚决定的机关依照《中华人民共和国行政处罚法》的规定执行。
处罚条件及认定核对
-/
def check_c3bf56cf6a9a_35 : Rule :=
  ⟨"当事人逾期不申请复议，也不向人民法院起诉，又不履行处罚决定的", "由作出处罚决定的机关依照《中华人民共和国行政处罚法》的规定执行", .impose⟩
theorem rule_c3bf56cf6a9a_35 (e : Evidence) :
    inspectCase check_c3bf56cf6a9a_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3bf56cf6a9a_35.situation = .yes ∧ e.responseScope check_c3bf56cf6a9a_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3bf56cf6a9a_35.branch e = .yes ∧
    e.record check_c3bf56cf6a9a_35.branch check_c3bf56cf6a9a_35.response = .yes :=
  documented_iff check_c3bf56cf6a9a_35 e
example : tests check_c3bf56cf6a9a_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_c3bf56cf6a9a_37 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_c3bf56cf6a9a_37 (e : Evidence) :
    inspectCase check_c3bf56cf6a9a_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3bf56cf6a9a_37.situation = .yes ∧ e.responseScope check_c3bf56cf6a9a_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3bf56cf6a9a_37.branch e = .yes ∧
    e.record check_c3bf56cf6a9a_37.branch check_c3bf56cf6a9a_37.response = .yes :=
  documented_iff check_c3bf56cf6a9a_37 e
example : tests check_c3bf56cf6a9a_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二十九条（节选）　审计人员在社会保障资金审计中，滥用职权、徇私舞弊、玩忽职守的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_4cfc2a16b61d_29 : Rule :=
  ⟨"审计人员在社会保障资金审计中，滥用职权、徇私舞弊、玩忽职守的", "依法给予处分", .discipline⟩
theorem rule_4cfc2a16b61d_29 (e : Evidence) :
    inspectCase check_4cfc2a16b61d_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4cfc2a16b61d_29.situation = .yes ∧ e.responseScope check_4cfc2a16b61d_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4cfc2a16b61d_29.branch e = .yes ∧
    e.record check_4cfc2a16b61d_29.branch check_4cfc2a16b61d_29.response = .yes :=
  documented_iff check_4cfc2a16b61d_29 e
example : tests check_4cfc2a16b61d_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_54615066a49c_65 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_54615066a49c_65 (e : Evidence) :
    inspectCase check_54615066a49c_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_54615066a49c_65.situation = .yes ∧ e.responseScope check_54615066a49c_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_54615066a49c_65.branch e = .yes ∧
    e.record check_54615066a49c_65.branch check_54615066a49c_65.response = .yes :=
  documented_iff check_54615066a49c_65 e
example : tests check_54615066a49c_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第二十二条（节选）　违反本条例规定，挪用、挤占、截留社会科学普及经费和捐赠款物的，由其上级主管部门责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_5f8f937f020a_22 : Rule :=
  ⟨"违反本条例规定，挪用、挤占、截留社会科学普及经费和捐赠款物的", "由其上级主管部门责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_5f8f937f020a_22 (e : Evidence) :
    inspectCase check_5f8f937f020a_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f8f937f020a_22.situation = .yes ∧ e.responseScope check_5f8f937f020a_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f8f937f020a_22.branch e = .yes ∧
    e.record check_5f8f937f020a_22.branch check_5f8f937f020a_22.response = .yes :=
  documented_iff check_5f8f937f020a_22 e
example : tests check_5f8f937f020a_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第二十四条（节选）　国家工作人员在社会科学普及活动中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_5f8f937f020a_24 : Rule :=
  ⟨"国家工作人员在社会科学普及活动中，滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_5f8f937f020a_24 (e : Evidence) :
    inspectCase check_5f8f937f020a_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f8f937f020a_24.situation = .yes ∧ e.responseScope check_5f8f937f020a_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f8f937f020a_24.branch e = .yes ∧
    e.record check_5f8f937f020a_24.branch check_5f8f937f020a_24.response = .yes :=
  documented_iff check_5f8f937f020a_24 e
example : tests check_5f8f937f020a_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第二十四条（节选）　农牧、林业主管部门和乡（镇）人民政府工作人员在禁牧封育管理过程中，对在禁牧区域内放牧的行为不依法查处或者玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
处分对象及认定核对
-/
def check_bc0cb4762cbd_24 : Rule :=
  ⟨"农牧、林业主管部门和乡（镇）人民政府工作人员在禁牧封育管理过程中，对在禁牧区域内放牧的行为不依法查处或者玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_bc0cb4762cbd_24 (e : Evidence) :
    inspectCase check_bc0cb4762cbd_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc0cb4762cbd_24.situation = .yes ∧ e.responseScope check_bc0cb4762cbd_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc0cb4762cbd_24.branch e = .yes ∧
    e.record check_bc0cb4762cbd_24.branch check_bc0cb4762cbd_24.response = .yes :=
  documented_iff check_bc0cb4762cbd_24 e
example : tests check_bc0cb4762cbd_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_01dabb1abfae_48 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_01dabb1abfae_48 (e : Evidence) :
    inspectCase check_01dabb1abfae_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01dabb1abfae_48.situation = .yes ∧ e.responseScope check_01dabb1abfae_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01dabb1abfae_48.branch e = .yes ∧
    e.record check_01dabb1abfae_48.branch check_01dabb1abfae_48.response = .yes :=
  documented_iff check_01dabb1abfae_48 e
example : tests check_01dabb1abfae_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第六十四条（节选）　科学技术行政等有关部门及其工作人员，以及其他依法履行公职的人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_898d4aa30c8c_64 : Rule :=
  ⟨"科学技术行政等有关部门及其工作人员，以及其他依法履行公职的人员滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_898d4aa30c8c_64 (e : Evidence) :
    inspectCase check_898d4aa30c8c_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_898d4aa30c8c_64.situation = .yes ∧ e.responseScope check_898d4aa30c8c_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_898d4aa30c8c_64.branch e = .yes ∧
    e.record check_898d4aa30c8c_64.branch check_898d4aa30c8c_64.response = .yes :=
  documented_iff check_898d4aa30c8c_64 e
example : tests check_898d4aa30c8c_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律、行政法规已经规定行政处罚的，依照其规定处理。
处理依据转引核对
-/
def check_92ca26063da8_39 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定行政处罚的", "依照其规定处理", .refer⟩
theorem rule_92ca26063da8_39 (e : Evidence) :
    inspectCase check_92ca26063da8_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92ca26063da8_39.situation = .yes ∧ e.responseScope check_92ca26063da8_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92ca26063da8_39.branch e = .yes ∧
    e.record check_92ca26063da8_39.branch check_92ca26063da8_39.response = .yes :=
  documented_iff check_92ca26063da8_39 e
example : tests check_92ca26063da8_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第四十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_92ca26063da8_41 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_92ca26063da8_41 (e : Evidence) :
    inspectCase check_92ca26063da8_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92ca26063da8_41.situation = .yes ∧ e.responseScope check_92ca26063da8_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92ca26063da8_41.branch e = .yes ∧
    e.record check_92ca26063da8_41.branch check_92ca26063da8_41.response = .yes :=
  documented_iff check_92ca26063da8_41 e
example : tests check_92ca26063da8_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_35c773aaf66f_33 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_35c773aaf66f_33 (e : Evidence) :
    inspectCase check_35c773aaf66f_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_35c773aaf66f_33.situation = .yes ∧ e.responseScope check_35c773aaf66f_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_35c773aaf66f_33.branch e = .yes ∧
    e.record check_35c773aaf66f_33.branch check_35c773aaf66f_33.response = .yes :=
  documented_iff check_35c773aaf66f_33 e
example : tests check_35c773aaf66f_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_375cf2a653a3_31 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_375cf2a653a3_31 (e : Evidence) :
    inspectCase check_375cf2a653a3_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_375cf2a653a3_31.situation = .yes ∧ e.responseScope check_375cf2a653a3_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_375cf2a653a3_31.branch e = .yes ∧
    e.record check_375cf2a653a3_31.branch check_375cf2a653a3_31.response = .yes :=
  documented_iff check_375cf2a653a3_31 e
example : tests check_375cf2a653a3_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十三条（节选）　建设单位未按照绿色建筑相关强制性标准验收的，县级以上人民政府住房城乡建设主管部门应当责令重新组织验收。
责令事项及前提核对
-/
def check_91cf92da8b5d_13 : Rule :=
  ⟨"建设单位未按照绿色建筑相关强制性标准验收的", "县级以上人民政府住房城乡建设主管部门应当责令重新组织验收", .rectify⟩
theorem rule_91cf92da8b5d_13 (e : Evidence) :
    inspectCase check_91cf92da8b5d_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_91cf92da8b5d_13.situation = .yes ∧ e.responseScope check_91cf92da8b5d_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_91cf92da8b5d_13.branch e = .yes ∧
    e.record check_91cf92da8b5d_13.branch check_91cf92da8b5d_13.response = .yes :=
  documented_iff check_91cf92da8b5d_13 e
example : tests check_91cf92da8b5d_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_91cf92da8b5d_39 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_91cf92da8b5d_39 (e : Evidence) :
    inspectCase check_91cf92da8b5d_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_91cf92da8b5d_39.situation = .yes ∧ e.responseScope check_91cf92da8b5d_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_91cf92da8b5d_39.branch e = .yes ∧
    e.record check_91cf92da8b5d_39.branch check_91cf92da8b5d_39.response = .yes :=
  documented_iff check_91cf92da8b5d_39 e
example : tests check_91cf92da8b5d_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第四十一条（节选）　违反本条例规定，设计单位未按照规定的绿色建筑相关强制性标准设计的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，处十万元以上三十万元以下罚款。
责令事项及前提核对
-/
def check_91cf92da8b5d_41 : Rule :=
  ⟨"违反本条例规定，设计单位未按照规定的绿色建筑相关强制性标准设计的", "由县级以上人民政府住房城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_91cf92da8b5d_41 (e : Evidence) :
    inspectCase check_91cf92da8b5d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_91cf92da8b5d_41.situation = .yes ∧ e.responseScope check_91cf92da8b5d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_91cf92da8b5d_41.branch e = .yes ∧
    e.record check_91cf92da8b5d_41.branch check_91cf92da8b5d_41.response = .yes :=
  documented_iff check_91cf92da8b5d_41 e
example : tests check_91cf92da8b5d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第四十三条（节选）　违反本条例规定，监理单位未按照绿色建筑相关强制性标准实施监理的，由县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，处十万元以上三十万元以下罚款。
责令事项及前提核对
-/
def check_91cf92da8b5d_43 : Rule :=
  ⟨"违反本条例规定，监理单位未按照绿色建筑相关强制性标准实施监理的", "由县级以上人民政府住房城乡建设主管部门责令限期改正", .rectify⟩
theorem rule_91cf92da8b5d_43 (e : Evidence) :
    inspectCase check_91cf92da8b5d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_91cf92da8b5d_43.situation = .yes ∧ e.responseScope check_91cf92da8b5d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_91cf92da8b5d_43.branch e = .yes ∧
    e.record check_91cf92da8b5d_43.branch check_91cf92da8b5d_43.response = .yes :=
  documented_iff check_91cf92da8b5d_43 e
example : tests check_91cf92da8b5d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第四十四条（节选）　县级以上人民政府住房城乡建设主管部门以及其他有关部门的工作人员，在绿色建筑发展工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_91cf92da8b5d_44 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门以及其他有关部门的工作人员，在绿色建筑发展工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_91cf92da8b5d_44 (e : Evidence) :
    inspectCase check_91cf92da8b5d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_91cf92da8b5d_44.situation = .yes ∧ e.responseScope check_91cf92da8b5d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_91cf92da8b5d_44.branch e = .yes ∧
    e.record check_91cf92da8b5d_44.branch check_91cf92da8b5d_44.response = .yes :=
  documented_iff check_91cf92da8b5d_44 e
example : tests check_91cf92da8b5d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四十四条（节选）　违反本条例规定，有关部门或者组织未依法履行保护老年人合法权益职责的，由其上级主管部门给予批评教育，责令改正。
责令事项及前提核对
-/
def check_3a8c87355fcf_44 : Rule :=
  ⟨"违反本条例规定，有关部门或者组织未依法履行保护老年人合法权益职责的", "由其上级主管部门给予批评教育，责令改正", .rectify⟩
theorem rule_3a8c87355fcf_44 (e : Evidence) :
    inspectCase check_3a8c87355fcf_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a8c87355fcf_44.situation = .yes ∧ e.responseScope check_3a8c87355fcf_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a8c87355fcf_44.branch e = .yes ∧
    e.record check_3a8c87355fcf_44.branch check_3a8c87355fcf_44.response = .yes :=
  documented_iff check_3a8c87355fcf_44 e
example : tests check_3a8c87355fcf_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四十七条（节选）　违反本条例规定的其他行为，依照《中华人民共和国老年人权益保障法》等有关法律、法规规定处罚。
处理依据转引核对
-/
def check_3a8c87355fcf_47 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照《中华人民共和国老年人权益保障法》等有关法律、法规规定处罚", .refer⟩
theorem rule_3a8c87355fcf_47 (e : Evidence) :
    inspectCase check_3a8c87355fcf_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a8c87355fcf_47.situation = .yes ∧ e.responseScope check_3a8c87355fcf_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a8c87355fcf_47.branch e = .yes ∧
    e.record check_3a8c87355fcf_47.branch check_3a8c87355fcf_47.response = .yes :=
  documented_iff check_3a8c87355fcf_47 e
example : tests check_3a8c87355fcf_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四十四条（节选）　违反本条例规定，工业企业、高耗水服务企业未采取节水措施或者未兴建节水设施的，责令限期改正，处以二万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_fb7cbc8ec7c5_44 : Rule :=
  ⟨"违反本条例规定，工业企业、高耗水服务企业未采取节水措施或者未兴建节水设施的", "责令限期改正，处以二万元以上五万元以下罚款", .rectify⟩
theorem rule_fb7cbc8ec7c5_44 (e : Evidence) :
    inspectCase check_fb7cbc8ec7c5_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb7cbc8ec7c5_44.situation = .yes ∧ e.responseScope check_fb7cbc8ec7c5_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb7cbc8ec7c5_44.branch e = .yes ∧
    e.record check_fb7cbc8ec7c5_44.branch check_fb7cbc8ec7c5_44.response = .yes :=
  documented_iff check_fb7cbc8ec7c5_44 e
example : tests check_fb7cbc8ec7c5_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四十五条（节选）　违反本条例规定，建设施工单位施工损坏供用水设施，造成水泄漏、流失的，处以一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
处罚条件及认定核对
-/
def check_fb7cbc8ec7c5_45 : Rule :=
  ⟨"违反本条例规定，建设施工单位施工损坏供用水设施，造成水泄漏、流失的", "处以一千元以上一万元以下罚款", .impose⟩
theorem rule_fb7cbc8ec7c5_45 (e : Evidence) :
    inspectCase check_fb7cbc8ec7c5_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb7cbc8ec7c5_45.situation = .yes ∧ e.responseScope check_fb7cbc8ec7c5_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb7cbc8ec7c5_45.branch e = .yes ∧
    e.record check_fb7cbc8ec7c5_45.branch check_fb7cbc8ec7c5_45.response = .yes :=
  documented_iff check_fb7cbc8ec7c5_45 e
example : tests check_fb7cbc8ec7c5_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门的工作人员在节水工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_fb7cbc8ec7c5_46 : Rule :=
  ⟨"县级以上人民政府及其有关部门的工作人员在节水工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_fb7cbc8ec7c5_46 (e : Evidence) :
    inspectCase check_fb7cbc8ec7c5_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb7cbc8ec7c5_46.situation = .yes ∧ e.responseScope check_fb7cbc8ec7c5_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb7cbc8ec7c5_46.branch e = .yes ∧
    e.record check_fb7cbc8ec7c5_46.branch check_fb7cbc8ec7c5_46.response = .yes :=
  documented_iff check_fb7cbc8ec7c5_46 e
example : tests check_fb7cbc8ec7c5_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_fb7cbc8ec7c5_47 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_fb7cbc8ec7c5_47 (e : Evidence) :
    inspectCase check_fb7cbc8ec7c5_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb7cbc8ec7c5_47.situation = .yes ∧ e.responseScope check_fb7cbc8ec7c5_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb7cbc8ec7c5_47.branch e = .yes ∧
    e.record check_fb7cbc8ec7c5_47.branch check_fb7cbc8ec7c5_47.response = .yes :=
  documented_iff check_fb7cbc8ec7c5_47 e
example : tests check_fb7cbc8ec7c5_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十六条（节选）　行政复议机关在办理行政复议案件过程中，发现被申请人或者其他下级行政机关的有关行政行为违法或者不当的，可以向其制发行政复议意见书，责令其予以纠正。
责令事项及前提核对
-/
def check_df8f935d28cb_46 : Rule :=
  ⟨"行政复议机关在办理行政复议案件过程中，发现被申请人或者其他下级行政机关的有关行政行为违法或者不当的", "可以向其制发行政复议意见书，责令其予以纠正", .rectify⟩
theorem rule_df8f935d28cb_46 (e : Evidence) :
    inspectCase check_df8f935d28cb_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df8f935d28cb_46.situation = .yes ∧ e.responseScope check_df8f935d28cb_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df8f935d28cb_46.branch e = .yes ∧
    e.record check_df8f935d28cb_46.branch check_df8f935d28cb_46.response = .yes :=
  documented_iff check_df8f935d28cb_46 e
example : tests check_df8f935d28cb_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十七条（节选）　被申请人不履行或者无正当理由拖延履行行政复议决定书、调解书、意见书的，行政复议机关或者有关上级行政机关应当责令其限期履行，并可以约谈被申请人的有关负责人或者予以通报批评，被申请人应当在被责令履行的期限内履行并及时报告履行情况。
责令事项及前提核对
-/
def check_df8f935d28cb_47 : Rule :=
  ⟨"被申请人不履行或者无正当理由拖延履行行政复议决定书、调解书、意见书的", "行政复议机关或者有关上级行政机关应当责令其限期履行，并可以约谈被申请人的有关负责人或者予以通报批评，被申请人应当在被责令履行的期限内履行并及时报告履行情况", .rectify⟩
theorem rule_df8f935d28cb_47 (e : Evidence) :
    inspectCase check_df8f935d28cb_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df8f935d28cb_47.situation = .yes ∧ e.responseScope check_df8f935d28cb_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df8f935d28cb_47.branch e = .yes ∧
    e.record check_df8f935d28cb_47.branch check_df8f935d28cb_47.response = .yes :=
  documented_iff check_df8f935d28cb_47 e
example : tests check_df8f935d28cb_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
处理依据转引核对
-/
def check_df8f935d28cb_66 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处理规定的", "从其规定", .refer⟩
theorem rule_df8f935d28cb_66 (e : Evidence) :
    inspectCase check_df8f935d28cb_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df8f935d28cb_66.situation = .yes ∧ e.responseScope check_df8f935d28cb_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df8f935d28cb_66.branch e = .yes ∧
    e.record check_df8f935d28cb_66.branch check_df8f935d28cb_66.response = .yes :=
  documented_iff check_df8f935d28cb_66 e
example : tests check_df8f935d28cb_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_d13b2347e786_34 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_d13b2347e786_34 (e : Evidence) :
    inspectCase check_d13b2347e786_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d13b2347e786_34.situation = .yes ∧ e.responseScope check_d13b2347e786_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d13b2347e786_34.branch e = .yes ∧
    e.record check_d13b2347e786_34.branch check_d13b2347e786_34.response = .yes :=
  documented_iff check_d13b2347e786_34 e
example : tests check_d13b2347e786_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十六条（节选）　违反本条例规定，有关部门、单位及其工作人员截留、挤占和挪用见义勇为工作经费，或者私分、侵占、挪用见义勇为基金会的财产及其他收入，以及有其他滥用职权、玩忽职守、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d13b2347e786_36 : Rule :=
  ⟨"违反本条例规定，有关部门、单位及其工作人员截留、挤占和挪用见义勇为工作经费，或者私分、侵占、挪用见义勇为基金会的财产及其他收入，以及有其他滥用职权、玩忽职守、徇私舞弊行为的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_d13b2347e786_36 (e : Evidence) :
    inspectCase check_d13b2347e786_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d13b2347e786_36.situation = .yes ∧ e.responseScope check_d13b2347e786_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d13b2347e786_36.branch e = .yes ∧
    e.record check_d13b2347e786_36.branch check_d13b2347e786_36.response = .yes :=
  documented_iff check_d13b2347e786_36 e
example : tests check_d13b2347e786_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第三十七条（节选）　见义勇为受益人、知情人、有关单位拒绝提供、未如实提供见义勇为证明材料，或者隐瞒、歪曲事实的，由有关部门依法追究责任。
追责前提及认定核对
-/
def check_d13b2347e786_37 : Rule :=
  ⟨"见义勇为受益人、知情人、有关单位拒绝提供、未如实提供见义勇为证明材料，或者隐瞒、歪曲事实的", "由有关部门依法追究责任", .liability⟩
theorem rule_d13b2347e786_37 (e : Evidence) :
    inspectCase check_d13b2347e786_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d13b2347e786_37.situation = .yes ∧ e.responseScope check_d13b2347e786_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d13b2347e786_37.branch e = .yes ∧
    e.record check_d13b2347e786_37.branch check_d13b2347e786_37.response = .yes :=
  documented_iff check_d13b2347e786_37 e
example : tests check_d13b2347e786_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第十七条（节选）　财政监督结束后，财政部门对有财政、财务、会计违法行为的，应当依法作出处理、处罚决定；对不属于财政部门职权范围的事项，应当按照法定程序移送有关机关处理。
处罚条件及认定核对
-/
def check_19302e142b0f_17 : Rule :=
  ⟨"财政监督结束后，财政部门对有财政、财务、会计违法行为的", "应当依法作出处理、处罚决定", .impose⟩
theorem rule_19302e142b0f_17 (e : Evidence) :
    inspectCase check_19302e142b0f_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19302e142b0f_17.situation = .yes ∧ e.responseScope check_19302e142b0f_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19302e142b0f_17.branch e = .yes ∧
    e.record check_19302e142b0f_17.branch check_19302e142b0f_17.response = .yes :=
  documented_iff check_19302e142b0f_17 e
example : tests check_19302e142b0f_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_c53e3c463fea_49 : Rule :=
  ⟨"违反本条例规定，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_c53e3c463fea_49 (e : Evidence) :
    inspectCase check_c53e3c463fea_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c53e3c463fea_49.situation = .yes ∧ e.responseScope check_c53e3c463fea_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c53e3c463fea_49.branch e = .yes ∧
    e.record check_c53e3c463fea_49.branch check_c53e3c463fea_49.response = .yes :=
  documented_iff check_c53e3c463fea_49 e
example : tests check_c53e3c463fea_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第五十条（节选）　违反本条例规定，未建立、保存酿酒葡萄种植生产记录，或者伪造、变造酿酒葡萄种植生产记录的，由县级以上人民政府农业农村主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_c53e3c463fea_50 : Rule :=
  ⟨"违反本条例规定，未建立、保存酿酒葡萄种植生产记录，或者伪造、变造酿酒葡萄种植生产记录的", "由县级以上人民政府农业农村主管部门责令限期改正", .rectify⟩
theorem rule_c53e3c463fea_50 (e : Evidence) :
    inspectCase check_c53e3c463fea_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c53e3c463fea_50.situation = .yes ∧ e.responseScope check_c53e3c463fea_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c53e3c463fea_50.branch e = .yes ∧
    e.record check_c53e3c463fea_50.branch check_c53e3c463fea_50.response = .yes :=
  documented_iff check_c53e3c463fea_50 e
example : tests check_c53e3c463fea_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第五十三条（节选）　产区管理机构和其他有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_c53e3c463fea_53 : Rule :=
  ⟨"产区管理机构和其他有关部门的工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_c53e3c463fea_53 (e : Evidence) :
    inspectCase check_c53e3c463fea_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c53e3c463fea_53.situation = .yes ∧ e.responseScope check_c53e3c463fea_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c53e3c463fea_53.branch e = .yes ∧
    e.record check_c53e3c463fea_53.branch check_c53e3c463fea_53.response = .yes :=
  documented_iff check_c53e3c463fea_53 e
example : tests check_c53e3c463fea_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第一百零二条（节选）　未按规定配建停车场(库)的，由规划部门依法处罚，责令其补建。
责令事项及前提核对
-/
def check_50e39f718b2e_102 : Rule :=
  ⟨"未按规定配建停车场(库)的", "由规划部门依法处罚，责令其补建", .rectify⟩
theorem rule_50e39f718b2e_102 (e : Evidence) :
    inspectCase check_50e39f718b2e_102 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50e39f718b2e_102.situation = .yes ∧ e.responseScope check_50e39f718b2e_102.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50e39f718b2e_102.branch e = .yes ∧
    e.record check_50e39f718b2e_102.branch check_50e39f718b2e_102.response = .yes :=
  documented_iff check_50e39f718b2e_102 e
example : tests check_50e39f718b2e_102 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第一百零三条（节选）　违反规定在道路上摆摊设点、买卖交易、推销商品、碾晒粮食、堆物作业，影响交通安全畅通的，责令改正，并处一百元罚款。
责令事项及前提核对
-/
def check_50e39f718b2e_103 : Rule :=
  ⟨"违反规定在道路上摆摊设点、买卖交易、推销商品、碾晒粮食、堆物作业，影响交通安全畅通的", "责令改正，并处一百元罚款", .rectify⟩
theorem rule_50e39f718b2e_103 (e : Evidence) :
    inspectCase check_50e39f718b2e_103 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50e39f718b2e_103.situation = .yes ∧ e.responseScope check_50e39f718b2e_103.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50e39f718b2e_103.branch e = .yes ∧
    e.record check_50e39f718b2e_103.branch check_50e39f718b2e_103.response = .yes :=
  documented_iff check_50e39f718b2e_103 e
example : tests check_50e39f718b2e_103 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十九条（节选）　因搬运装卸造成货物损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_3e211e1dfab8_39 : Rule :=
  ⟨"因搬运装卸造成货物损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_3e211e1dfab8_39 (e : Evidence) :
    inspectCase check_3e211e1dfab8_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e211e1dfab8_39.situation = .yes ∧ e.responseScope check_3e211e1dfab8_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e211e1dfab8_39.branch e = .yes ∧
    e.record check_3e211e1dfab8_39.branch check_3e211e1dfab8_39.response = .yes :=
  documented_iff check_3e211e1dfab8_39 e
example : tests check_3e211e1dfab8_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十四条（节选）　造成车辆或者物品遗失、损坏的，应当依法赔偿。
赔偿和致损归属核对
-/
def check_3e211e1dfab8_44 : Rule :=
  ⟨"造成车辆或者物品遗失、损坏的", "应当依法赔偿", .compensate⟩
theorem rule_3e211e1dfab8_44 (e : Evidence) :
    inspectCase check_3e211e1dfab8_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e211e1dfab8_44.situation = .yes ∧ e.responseScope check_3e211e1dfab8_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e211e1dfab8_44.branch e = .yes ∧
    e.record check_3e211e1dfab8_44.branch check_3e211e1dfab8_44.response = .yes :=
  documented_iff check_3e211e1dfab8_44 e
example : tests check_3e211e1dfab8_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_3e211e1dfab8_46 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_3e211e1dfab8_46 (e : Evidence) :
    inspectCase check_3e211e1dfab8_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e211e1dfab8_46.situation = .yes ∧ e.responseScope check_3e211e1dfab8_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e211e1dfab8_46.branch e = .yes ∧
    e.record check_3e211e1dfab8_46.branch check_3e211e1dfab8_46.response = .yes :=
  documented_iff check_3e211e1dfab8_46 e
example : tests check_3e211e1dfab8_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十七条（节选）　违反本条例规定，未取得经营许可，擅自从事城市公共汽车客运、出租汽车客运活动的，由县级以上人民政府交通运输主管部门处三千元以上二万元以下的罚款。
处罚条件及认定核对
-/
def check_3e211e1dfab8_47 : Rule :=
  ⟨"违反本条例规定，未取得经营许可，擅自从事城市公共汽车客运、出租汽车客运活动的", "由县级以上人民政府交通运输主管部门处三千元以上二万元以下的罚款", .impose⟩
theorem rule_3e211e1dfab8_47 (e : Evidence) :
    inspectCase check_3e211e1dfab8_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e211e1dfab8_47.situation = .yes ∧ e.responseScope check_3e211e1dfab8_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e211e1dfab8_47.branch e = .yes ∧
    e.record check_3e211e1dfab8_47.branch check_3e211e1dfab8_47.response = .yes :=
  documented_iff check_3e211e1dfab8_47 e
example : tests check_3e211e1dfab8_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十八条（节选）　违反本条例规定，倒卖、擅自转让城市公共汽车客运经营权、出租汽车经营权或者客运班线经营权的，由县级以上人民政府交通运输主管部门责令停止经营，处二千元以上一万元以下的罚款；有违法所得的，没收违法所得。
责令事项及前提核对
-/
def check_3e211e1dfab8_48 : Rule :=
  ⟨"违反本条例规定，倒卖、擅自转让城市公共汽车客运经营权、出租汽车经营权或者客运班线经营权的", "由县级以上人民政府交通运输主管部门责令停止经营，处二千元以上一万元以下的罚款", .rectify⟩
theorem rule_3e211e1dfab8_48 (e : Evidence) :
    inspectCase check_3e211e1dfab8_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e211e1dfab8_48.situation = .yes ∧ e.responseScope check_3e211e1dfab8_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e211e1dfab8_48.branch e = .yes ∧
    e.record check_3e211e1dfab8_48.branch check_3e211e1dfab8_48.response = .yes :=
  documented_iff check_3e211e1dfab8_48 e
example : tests check_3e211e1dfab8_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第五十一条（节选）　交通运输主管部门执法人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_3e211e1dfab8_51 : Rule :=
  ⟨"交通运输主管部门执法人员滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_3e211e1dfab8_51 (e : Evidence) :
    inspectCase check_3e211e1dfab8_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3e211e1dfab8_51.situation = .yes ∧ e.responseScope check_3e211e1dfab8_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3e211e1dfab8_51.branch e = .yes ∧
    e.record check_3e211e1dfab8_51.branch check_3e211e1dfab8_51.response = .yes :=
  documented_iff check_3e211e1dfab8_51 e
example : tests check_3e211e1dfab8_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十二条（节选）　邮政企业造成给据邮件丢失、损毁、内件短少、延误的，应当依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_4014c059d9c5_22 : Rule :=
  ⟨"邮政企业造成给据邮件丢失、损毁、内件短少、延误的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_4014c059d9c5_22 (e : Evidence) :
    inspectCase check_4014c059d9c5_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4014c059d9c5_22.situation = .yes ∧ e.responseScope check_4014c059d9c5_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4014c059d9c5_22.branch e = .yes ∧
    e.record check_4014c059d9c5_22.branch check_4014c059d9c5_22.response = .yes :=
  documented_iff check_4014c059d9c5_22 e
example : tests check_4014c059d9c5_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十七条（节选）　被加盟、被代理企业在运营安全、服务标准、服务流程、服务形象、服务用品、用户投诉等方面，对加盟企业、代理企业实施监督管理，对加盟企业、代理企业给用户造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_4014c059d9c5_27 : Rule :=
  ⟨"被加盟、被代理企业在运营安全、服务标准、服务流程、服务形象、服务用品、用户投诉等方面，对加盟企业、代理企业实施监督管理，对加盟企业、代理企业给用户造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_4014c059d9c5_27 (e : Evidence) :
    inspectCase check_4014c059d9c5_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4014c059d9c5_27.situation = .yes ∧ e.responseScope check_4014c059d9c5_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4014c059d9c5_27.branch e = .yes ∧
    e.record check_4014c059d9c5_27.branch check_4014c059d9c5_27.response = .yes :=
  documented_iff check_4014c059d9c5_27 e
example : tests check_4014c059d9c5_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三十七条（节选）　攀登长城造成长城损毁的，依据《中华人民共和国文物保护法》等相关规定，承担法律责任。
处理依据转引核对
-/
def check_0653c7d0b8f3_37 : Rule :=
  ⟨"攀登长城造成长城损毁的", "依据《中华人民共和国文物保护法》等相关规定，承担法律责任", .refer⟩
theorem rule_0653c7d0b8f3_37 (e : Evidence) :
    inspectCase check_0653c7d0b8f3_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0653c7d0b8f3_37.situation = .yes ∧ e.responseScope check_0653c7d0b8f3_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0653c7d0b8f3_37.branch e = .yes ∧
    e.record check_0653c7d0b8f3_37.branch check_0653c7d0b8f3_37.response = .yes :=
  documented_iff check_0653c7d0b8f3_37 e
example : tests check_0653c7d0b8f3_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_0653c7d0b8f3_39 : Rule :=
  ⟨"违反本条例规定，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_0653c7d0b8f3_39 (e : Evidence) :
    inspectCase check_0653c7d0b8f3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0653c7d0b8f3_39.situation = .yes ∧ e.responseScope check_0653c7d0b8f3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0653c7d0b8f3_39.branch e = .yes ∧
    e.record check_0653c7d0b8f3_39.branch check_0653c7d0b8f3_39.response = .yes :=
  documented_iff check_0653c7d0b8f3_39 e
example : tests check_0653c7d0b8f3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十八条（节选）　违反本条例第十二条第二款、第十三条第一款、第十四条规定的，由县级以上人民政府有关行政管理部门按照各自职责，责令停止违法行为，没收违法所得，限期恢复植被；情节严重的，处以被破坏沙化土地植被面积每平方米五元以上十元以下的罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_e821804081ee_38 : Rule :=
  ⟨"违反本条例第十二条第二款、第十三条第一款、第十四条规定的", "由县级以上人民政府有关行政管理部门按照各自职责，责令停止违法行为，没收违法所得，限期恢复植被", .rectify⟩
theorem rule_e821804081ee_38 (e : Evidence) :
    inspectCase check_e821804081ee_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e821804081ee_38.situation = .yes ∧ e.responseScope check_e821804081ee_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e821804081ee_38.branch e = .yes ∧
    e.record check_e821804081ee_38.branch check_e821804081ee_38.response = .yes :=
  documented_iff check_e821804081ee_38 e
example : tests check_e821804081ee_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十九条（节选）　违反本条例第十六条规定，批准在沙漠边缘地带和林地、草原开垦耕地的，对直接负责的主管人员和其他直接责任人员，由相关有权机关依法给予处分。
处分对象及认定核对
-/
def check_e821804081ee_39 : Rule :=
  ⟨"违反本条例第十六条规定，批准在沙漠边缘地带和林地、草原开垦耕地的", "对直接负责的主管人员和其他直接责任人员，由相关有权机关依法给予处分", .discipline⟩
theorem rule_e821804081ee_39 (e : Evidence) :
    inspectCase check_e821804081ee_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e821804081ee_39.situation = .yes ∧ e.responseScope check_e821804081ee_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e821804081ee_39.branch e = .yes ∧
    e.record check_e821804081ee_39.branch check_e821804081ee_39.response = .yes :=
  documented_iff check_e821804081ee_39 e
example : tests check_e821804081ee_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第四十一条（节选）　违反本条例第三十一条第一款、第二款规定，不按照治理方案进行治理，或者经验收不合格又不按要求继续治理的，由县级以上人民政府有关行政管理部门责令限期改正；情节严重的，可以处相当于治理费用一倍以上三倍以下的罚款。
责令事项及前提核对
-/
def check_e821804081ee_41 : Rule :=
  ⟨"违反本条例第三十一条第一款、第二款规定，不按照治理方案进行治理，或者经验收不合格又不按要求继续治理的", "由县级以上人民政府有关行政管理部门责令限期改正", .rectify⟩
theorem rule_e821804081ee_41 (e : Evidence) :
    inspectCase check_e821804081ee_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e821804081ee_41.situation = .yes ∧ e.responseScope check_e821804081ee_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e821804081ee_41.branch e = .yes ∧
    e.record check_e821804081ee_41.branch check_e821804081ee_41.response = .yes :=
  documented_iff check_e821804081ee_41 e
example : tests check_e821804081ee_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第四十三条（节选）　防沙治沙监督管理人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e821804081ee_43 : Rule :=
  ⟨"防沙治沙监督管理人员滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_e821804081ee_43 (e : Evidence) :
    inspectCase check_e821804081ee_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e821804081ee_43.situation = .yes ∧ e.responseScope check_e821804081ee_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e821804081ee_43.branch e = .yes ∧
    e.record check_e821804081ee_43.branch check_e821804081ee_43.response = .yes :=
  documented_iff check_e821804081ee_43 e
example : tests check_e821804081ee_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十三条（节选）　未按照法律、法规和国家有关标准进行地震监测台网建设的，由地震工作主管部门责令改正，采取相应的补救措施；对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_32d46db29ecb_43 : Rule :=
  ⟨"未按照法律、法规和国家有关标准进行地震监测台网建设的", "由地震工作主管部门责令改正，采取相应的补救措施", .rectify⟩
theorem rule_32d46db29ecb_43 (e : Evidence) :
    inspectCase check_32d46db29ecb_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32d46db29ecb_43.situation = .yes ∧ e.responseScope check_32d46db29ecb_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32d46db29ecb_43.branch e = .yes ∧
    e.record check_32d46db29ecb_43.branch check_32d46db29ecb_43.response = .yes :=
  documented_iff check_32d46db29ecb_43 e
example : tests check_32d46db29ecb_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十四条（节选）　未依法进行地震安全性评价，或者未按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由地震工作主管部门责令限期改正；逾期不改正的，处三万元以上三十万元以下的罚款。
责令事项及前提核对
-/
def check_32d46db29ecb_44 : Rule :=
  ⟨"未依法进行地震安全性评价，或者未按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防的", "由地震工作主管部门责令限期改正", .rectify⟩
theorem rule_32d46db29ecb_44 (e : Evidence) :
    inspectCase check_32d46db29ecb_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32d46db29ecb_44.situation = .yes ∧ e.responseScope check_32d46db29ecb_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32d46db29ecb_44.branch e = .yes ∧
    e.record check_32d46db29ecb_44.branch check_32d46db29ecb_44.response = .yes :=
  documented_iff check_32d46db29ecb_44 e
example : tests check_32d46db29ecb_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十八条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_32d46db29ecb_48 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_32d46db29ecb_48 (e : Evidence) :
    inspectCase check_32d46db29ecb_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32d46db29ecb_48.situation = .yes ∧ e.responseScope check_32d46db29ecb_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32d46db29ecb_48.branch e = .yes ∧
    e.record check_32d46db29ecb_48.branch check_32d46db29ecb_48.response = .yes :=
  documented_iff check_32d46db29ecb_48 e
example : tests check_32d46db29ecb_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第五十二条（节选）　文化和旅游主管部门和其他有关部门的工作人员，在非物质文化遗产保护、保存工作中，玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_a37e4e8b3cfc_52 : Rule :=
  ⟨"文化和旅游主管部门和其他有关部门的工作人员，在非物质文化遗产保护、保存工作中，玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_a37e4e8b3cfc_52 (e : Evidence) :
    inspectCase check_a37e4e8b3cfc_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a37e4e8b3cfc_52.situation = .yes ∧ e.responseScope check_a37e4e8b3cfc_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a37e4e8b3cfc_52.branch e = .yes ∧
    e.record check_a37e4e8b3cfc_52.branch check_a37e4e8b3cfc_52.response = .yes :=
  documented_iff check_a37e4e8b3cfc_52 e
example : tests check_a37e4e8b3cfc_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第五十三条（节选）　违反本条例规定，开发利用非物质文化遗产，有歪曲、贬损、滥用等行为的，由县级以上人民政府文化和旅游主管部门责令停止违法行为，并按照有关法律、法规的规定处罚。
责令事项及前提核对
-/
def check_a37e4e8b3cfc_53 : Rule :=
  ⟨"违反本条例规定，开发利用非物质文化遗产，有歪曲、贬损、滥用等行为的", "由县级以上人民政府文化和旅游主管部门责令停止违法行为，并按照有关法律、法规的规定处罚", .rectify⟩
theorem rule_a37e4e8b3cfc_53 (e : Evidence) :
    inspectCase check_a37e4e8b3cfc_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a37e4e8b3cfc_53.situation = .yes ∧ e.responseScope check_a37e4e8b3cfc_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a37e4e8b3cfc_53.branch e = .yes ∧
    e.record check_a37e4e8b3cfc_53.branch check_a37e4e8b3cfc_53.response = .yes :=
  documented_iff check_a37e4e8b3cfc_53 e
example : tests check_a37e4e8b3cfc_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门违反本条例规定，法律、行政法规有处理规定的，依照规定处理。
处理依据转引核对
-/
def check_8df3b1e7bbc7_42 : Rule :=
  ⟨"县级以上人民政府及其有关部门违反本条例规定，法律、行政法规有处理规定的", "依照规定处理", .refer⟩
theorem rule_8df3b1e7bbc7_42 (e : Evidence) :
    inspectCase check_8df3b1e7bbc7_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8df3b1e7bbc7_42.situation = .yes ∧ e.responseScope check_8df3b1e7bbc7_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8df3b1e7bbc7_42.branch e = .yes ∧
    e.record check_8df3b1e7bbc7_42.branch check_8df3b1e7bbc7_42.response = .yes :=
  documented_iff check_8df3b1e7bbc7_42 e
example : tests check_8df3b1e7bbc7_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门未依照本条例规定报送或者提交预算草案、预算调整方案、决算草案和部门预算、决算等相关材料的，责令改正，对负有直接责任的主管人员和其他直接责任人员依法追究行政责任。
责令事项及前提核对
-/
def check_8df3b1e7bbc7_43 : Rule :=
  ⟨"县级以上人民政府及其有关部门未依照本条例规定报送或者提交预算草案、预算调整方案、决算草案和部门预算、决算等相关材料的", "责令改正，对负有直接责任的主管人员和其他直接责任人员依法追究行政责任", .rectify⟩
theorem rule_8df3b1e7bbc7_43 (e : Evidence) :
    inspectCase check_8df3b1e7bbc7_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8df3b1e7bbc7_43.situation = .yes ∧ e.responseScope check_8df3b1e7bbc7_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8df3b1e7bbc7_43.branch e = .yes ∧
    e.record check_8df3b1e7bbc7_43.branch check_8df3b1e7bbc7_43.response = .yes :=
  documented_iff check_8df3b1e7bbc7_43 e
example : tests check_8df3b1e7bbc7_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十四条（节选）　违反本条例规定，食品小摊点未进行备案的，由县级以上人民政府食品安全监督管理部门或者其他相关部门处以一百元以上三百元以下罚款。
处罚条件及认定核对
-/
def check_a1ca83c44c25_34 : Rule :=
  ⟨"违反本条例规定，食品小摊点未进行备案的", "由县级以上人民政府食品安全监督管理部门或者其他相关部门处以一百元以上三百元以下罚款", .impose⟩
theorem rule_a1ca83c44c25_34 (e : Evidence) :
    inspectCase check_a1ca83c44c25_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1ca83c44c25_34.situation = .yes ∧ e.responseScope check_a1ca83c44c25_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1ca83c44c25_34.branch e = .yes ∧
    e.record check_a1ca83c44c25_34.branch check_a1ca83c44c25_34.response = .yes :=
  documented_iff check_a1ca83c44c25_34 e
example : tests check_a1ca83c44c25_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十五条（节选）　违反本条例规定，伪造、变造、冒用登记证或者备案卡的，由县级以上人民政府食品安全监督管理部门处以五百元以上五千元以下罚款；情节严重的，没收违法所得和用于违法生产经营的工具、设备、原料。
处罚条件及认定核对
-/
def check_a1ca83c44c25_35 : Rule :=
  ⟨"违反本条例规定，伪造、变造、冒用登记证或者备案卡的", "由县级以上人民政府食品安全监督管理部门处以五百元以上五千元以下罚款", .impose⟩
theorem rule_a1ca83c44c25_35 (e : Evidence) :
    inspectCase check_a1ca83c44c25_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1ca83c44c25_35.situation = .yes ∧ e.responseScope check_a1ca83c44c25_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1ca83c44c25_35.branch e = .yes ∧
    e.record check_a1ca83c44c25_35.branch check_a1ca83c44c25_35.response = .yes :=
  documented_iff check_a1ca83c44c25_35 e
example : tests check_a1ca83c44c25_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
