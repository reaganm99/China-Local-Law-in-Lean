import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第七十一条（节选）　擅自闯入校园，寻衅滋事、结伙斗殴，侵犯师生人身权利，或者侵占、哄抢、损毁校舍、教育教学设施设备和场地，扰乱学校教育教学秩序，造成损害的，依法承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_98ff8c4e68c3_71 : Rule :=
  ⟨"擅自闯入校园，寻衅滋事、结伙斗殴，侵犯师生人身权利，或者侵占、哄抢、损毁校舍、教育教学设施设备和场地，扰乱学校教育教学秩序，造成损害的", "依法承担民事责任", .liability⟩
theorem rule_98ff8c4e68c3_71 (e : Evidence) :
    inspectCase check_98ff8c4e68c3_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98ff8c4e68c3_71.situation = .yes ∧ e.responseScope check_98ff8c4e68c3_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98ff8c4e68c3_71.branch e = .yes ∧
    e.record check_98ff8c4e68c3_71.branch check_98ff8c4e68c3_71.response = .yes :=
  documented_iff check_98ff8c4e68c3_71 e
example : tests check_98ff8c4e68c3_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第二十二条（节选）　对应当报请省人民代表大会常务委员会讨论、决定的重大事项不报告或者越权作出决定的，省人民代表大会常务委员会可以依法向有关机关提出询问、质询，必要时可以依法组织特定问题调查委员会进行调查，并根据具体情况责令变更、依法撤销有关机关越权作出的决定，或者在职权范围内依法作出决议、决定。
明示条件分句·责令事项及前提核对
-/
def check_015d39ae1895_22 : Rule :=
  ⟨"对应当报请省人民代表大会常务委员会讨论、决定的重大事项不报告或者越权作出决定的", "省人民代表大会常务委员会可以依法向有关机关提出询问、质询，必要时可以依法组织特定问题调查委员会进行调查，并根据具体情况责令变更、依法撤销有关机关越权作出的决定，或者在职权范围内依法作出决议、决定", .rectify⟩
theorem rule_015d39ae1895_22 (e : Evidence) :
    inspectCase check_015d39ae1895_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_015d39ae1895_22.situation = .yes ∧ e.responseScope check_015d39ae1895_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_015d39ae1895_22.branch e = .yes ∧
    e.record check_015d39ae1895_22.branch check_015d39ae1895_22.response = .yes :=
  documented_iff check_015d39ae1895_22 e
example : tests check_015d39ae1895_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第四十九条（节选）　违反本条例规定，供热企业对具备分户用热计量条件的用户不按照用热量收费的，由供热主管部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_a01acc47c94e_49 : Rule :=
  ⟨"违反本条例规定，供热企业对具备分户用热计量条件的用户不按照用热量收费的", "由供热主管部门给予警告，责令限期改正", .impose⟩
theorem rule_a01acc47c94e_49 (e : Evidence) :
    inspectCase check_a01acc47c94e_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a01acc47c94e_49.situation = .yes ∧ e.responseScope check_a01acc47c94e_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a01acc47c94e_49.branch e = .yes ∧
    e.record check_a01acc47c94e_49.branch check_a01acc47c94e_49.response = .yes :=
  documented_iff check_a01acc47c94e_49 e
example : tests check_a01acc47c94e_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第六十七条（节选）　违反本条例规定，生产、销售国家明令禁止的农用薄膜或者不符合国家有关强制性标准的农用薄膜的，由县级以上人民政府市场监督管理部门依照《中华人民共和国产品质量法》的规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f1aa2e44d4e4_67 : Rule :=
  ⟨"违反本条例规定，生产、销售国家明令禁止的农用薄膜或者不符合国家有关强制性标准的农用薄膜的", "由县级以上人民政府市场监督管理部门依照《中华人民共和国产品质量法》的规定进行处罚", .impose⟩
theorem rule_f1aa2e44d4e4_67 (e : Evidence) :
    inspectCase check_f1aa2e44d4e4_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1aa2e44d4e4_67.situation = .yes ∧ e.responseScope check_f1aa2e44d4e4_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1aa2e44d4e4_67.branch e = .yes ∧
    e.record check_f1aa2e44d4e4_67.branch check_f1aa2e44d4e4_67.response = .yes :=
  documented_iff check_f1aa2e44d4e4_67 e
example : tests check_f1aa2e44d4e4_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第七十一条（节选）　食品安全法律、法规对食用农产品进入批发、零售市场或者生产加工企业后的违法行为和法律责任有规定的，由县级以上人民政府市场监督管理部门依照其规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f1aa2e44d4e4_71 : Rule :=
  ⟨"食品安全法律、法规对食用农产品进入批发、零售市场或者生产加工企业后的违法行为和法律责任有规定的", "由县级以上人民政府市场监督管理部门依照其规定进行处罚", .impose⟩
theorem rule_f1aa2e44d4e4_71 (e : Evidence) :
    inspectCase check_f1aa2e44d4e4_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1aa2e44d4e4_71.situation = .yes ∧ e.responseScope check_f1aa2e44d4e4_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1aa2e44d4e4_71.branch e = .yes ∧
    e.record check_f1aa2e44d4e4_71.branch check_f1aa2e44d4e4_71.response = .yes :=
  documented_iff check_f1aa2e44d4e4_71 e
example : tests check_f1aa2e44d4e4_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第五十条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员违反本条例规定未向公安机关报案，造成严重后果的，由有关机关或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_056e36bc6b07_50 : Rule :=
  ⟨"学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员违反本条例规定未向公安机关报案，造成严重后果的", "由有关机关或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_056e36bc6b07_50 (e : Evidence) :
    inspectCase check_056e36bc6b07_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_056e36bc6b07_50.situation = .yes ∧ e.responseScope check_056e36bc6b07_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_056e36bc6b07_50.branch e = .yes ∧
    e.record check_056e36bc6b07_50.branch check_056e36bc6b07_50.response = .yes :=
  documented_iff check_056e36bc6b07_50 e
example : tests check_056e36bc6b07_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第二十七条（节选）　没有法律、法规依据，向开发企业收费的，开发企业有权拒绝，并由有关主管部门责令其限期退回；
明示条件分句·责令事项及前提核对
-/
def check_3bf4cc48da8f_27 : Rule :=
  ⟨"没有法律、法规依据，向开发企业收费的", "开发企业有权拒绝，并由有关主管部门责令其限期退回", .rectify⟩
theorem rule_3bf4cc48da8f_27 (e : Evidence) :
    inspectCase check_3bf4cc48da8f_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bf4cc48da8f_27.situation = .yes ∧ e.responseScope check_3bf4cc48da8f_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bf4cc48da8f_27.branch e = .yes ∧
    e.record check_3bf4cc48da8f_27.branch check_3bf4cc48da8f_27.response = .yes :=
  documented_iff check_3bf4cc48da8f_27 e
example : tests check_3bf4cc48da8f_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第七十三条（节选）　违反本条例规定，未经批准停办公办幼儿园或者将公办幼儿园转为民办幼儿园的，由县级以上人民政府教育行政部门给予警告，责令限期改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处罚条件及认定核对
-/
def check_1aa457435d95_73 : Rule :=
  ⟨"违反本条例规定，未经批准停办公办幼儿园或者将公办幼儿园转为民办幼儿园的", "由县级以上人民政府教育行政部门给予警告，责令限期改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分", .impose⟩
theorem rule_1aa457435d95_73 (e : Evidence) :
    inspectCase check_1aa457435d95_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1aa457435d95_73.situation = .yes ∧ e.responseScope check_1aa457435d95_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1aa457435d95_73.branch e = .yes ∧
    e.record check_1aa457435d95_73.branch check_1aa457435d95_73.response = .yes :=
  documented_iff check_1aa457435d95_73 e
example : tests check_1aa457435d95_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五十八条（节选）　违反本条例规定，学校发生安全事故并且负有责任的，由县级以上人民政府教育、人力资源社会保障等部门按照各自职责对学校直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_a9a199b748f7_58 : Rule :=
  ⟨"违反本条例规定，学校发生安全事故并且负有责任的", "由县级以上人民政府教育、人力资源社会保障等部门按照各自职责对学校直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a9a199b748f7_58 (e : Evidence) :
    inspectCase check_a9a199b748f7_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a9a199b748f7_58.situation = .yes ∧ e.responseScope check_a9a199b748f7_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a9a199b748f7_58.branch e = .yes ∧
    e.record check_a9a199b748f7_58.branch check_a9a199b748f7_58.response = .yes :=
  documented_iff check_a9a199b748f7_58 e
example : tests check_a9a199b748f7_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第三十条（节选）　违反本办法第十七条规定，拒绝、干扰依法检查的，给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_cc2341f87d88_30 : Rule :=
  ⟨"违反本办法第十七条规定，拒绝、干扰依法检查的", "给予警告，责令改正", .impose⟩
theorem rule_cc2341f87d88_30 (e : Evidence) :
    inspectCase check_cc2341f87d88_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc2341f87d88_30.situation = .yes ∧ e.responseScope check_cc2341f87d88_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc2341f87d88_30.branch e = .yes ∧
    e.record check_cc2341f87d88_30.branch check_cc2341f87d88_30.response = .yes :=
  documented_iff check_cc2341f87d88_30 e
example : tests check_cc2341f87d88_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第十六条（节选）　对违反语言文字法律、法规，不按照国家通用语言文字规范和标准使用语言文字的，公民可以举报、提出批评，新闻舆论可以监督，政府有关部门应当责令改正。
明示条件分句·责令事项及前提核对
-/
def check_2bb3173de388_16 : Rule :=
  ⟨"对违反语言文字法律、法规，不按照国家通用语言文字规范和标准使用语言文字的", "公民可以举报、提出批评，新闻舆论可以监督，政府有关部门应当责令改正", .rectify⟩
theorem rule_2bb3173de388_16 (e : Evidence) :
    inspectCase check_2bb3173de388_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2bb3173de388_16.situation = .yes ∧ e.responseScope check_2bb3173de388_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2bb3173de388_16.branch e = .yes ∧
    e.record check_2bb3173de388_16.branch check_2bb3173de388_16.response = .yes :=
  documented_iff check_2bb3173de388_16 e
example : tests check_2bb3173de388_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第四十二条（节选）　违反本办法规定，用人单位对工会提出的安全生产意见建议等，未及时采取措施消除生产安全事故隐患，构成安全生产违法行为的，根据安全生产有关法律法规，依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_b99f33e7e036_42 : Rule :=
  ⟨"违反本办法规定，用人单位对工会提出的安全生产意见建议等，未及时采取措施消除生产安全事故隐患，构成安全生产违法行为的", "根据安全生产有关法律法规，依法追究法律责任", .liability⟩
theorem rule_b99f33e7e036_42 (e : Evidence) :
    inspectCase check_b99f33e7e036_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b99f33e7e036_42.situation = .yes ∧ e.responseScope check_b99f33e7e036_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b99f33e7e036_42.branch e = .yes ∧
    e.record check_b99f33e7e036_42.branch check_b99f33e7e036_42.response = .yes :=
  documented_iff check_b99f33e7e036_42 e
example : tests check_b99f33e7e036_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第五十一条（节选）　违反本办法规定，招标人或者招标代理机构使用招标文件中没有规定的评标方法和标准，或者评标委员会的组建和成员组成不符合法定要求的，由有关行政监督部门给予警告，责令改正，并处三万元以上十万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_6abcebca8cd5_51 : Rule :=
  ⟨"违反本办法规定，招标人或者招标代理机构使用招标文件中没有规定的评标方法和标准，或者评标委员会的组建和成员组成不符合法定要求的", "由有关行政监督部门给予警告，责令改正，并处三万元以上十万元以下罚款", .impose⟩
theorem rule_6abcebca8cd5_51 (e : Evidence) :
    inspectCase check_6abcebca8cd5_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6abcebca8cd5_51.situation = .yes ∧ e.responseScope check_6abcebca8cd5_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6abcebca8cd5_51.branch e = .yes ∧
    e.record check_6abcebca8cd5_51.branch check_6abcebca8cd5_51.response = .yes :=
  documented_iff check_6abcebca8cd5_51 e
example : tests check_6abcebca8cd5_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第六十三条（节选）　违反本办法，用人单位未按照规定缴纳残疾人就业保障金的，由财政部门给予警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_e6aa27b1e2a6_63 : Rule :=
  ⟨"违反本办法，用人单位未按照规定缴纳残疾人就业保障金的", "由财政部门给予警告，责令限期缴纳", .impose⟩
theorem rule_e6aa27b1e2a6_63 (e : Evidence) :
    inspectCase check_e6aa27b1e2a6_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e6aa27b1e2a6_63.situation = .yes ∧ e.responseScope check_e6aa27b1e2a6_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e6aa27b1e2a6_63.branch e = .yes ∧
    e.record check_e6aa27b1e2a6_63.branch check_e6aa27b1e2a6_63.response = .yes :=
  documented_iff check_e6aa27b1e2a6_63 e
example : tests check_e6aa27b1e2a6_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第三十六条（节选）　违反本办法规定，出售、收购、运输、携带、经营国家、省重点保护的水生野生动物及其产品的，由渔业行政主管部门、工商行政管理部门没收实物和违法所得，可以并处相当于实物价值十倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_18009cbf8e22_36 : Rule :=
  ⟨"违反本办法规定，出售、收购、运输、携带、经营国家、省重点保护的水生野生动物及其产品的", "由渔业行政主管部门、工商行政管理部门没收实物和违法所得，可以并处相当于实物价值十倍以下的罚款", .impose⟩
theorem rule_18009cbf8e22_36 (e : Evidence) :
    inspectCase check_18009cbf8e22_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18009cbf8e22_36.situation = .yes ∧ e.responseScope check_18009cbf8e22_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18009cbf8e22_36.branch e = .yes ∧
    e.record check_18009cbf8e22_36.branch check_18009cbf8e22_36.response = .yes :=
  documented_iff check_18009cbf8e22_36 e
example : tests check_18009cbf8e22_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第三十八条（节选）　违反本办法规定，拒绝、阻碍渔业执法人员执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_18009cbf8e22_38 : Rule :=
  ⟨"违反本办法规定，拒绝、阻碍渔业执法人员执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚", .impose⟩
theorem rule_18009cbf8e22_38 (e : Evidence) :
    inspectCase check_18009cbf8e22_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18009cbf8e22_38.situation = .yes ∧ e.responseScope check_18009cbf8e22_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18009cbf8e22_38.branch e = .yes ∧
    e.record check_18009cbf8e22_38.branch check_18009cbf8e22_38.response = .yes :=
  documented_iff check_18009cbf8e22_38 e
example : tests check_18009cbf8e22_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第三十九条（节选）　违反本办法其他规定的，分别依照《中华人民共和国渔业法》、《中华人民共和国海洋环境保护法》、《中华人民共和国野生动物保护法》、《中华人民共和国水污染防治法》等法律法规的有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_18009cbf8e22_39 : Rule :=
  ⟨"违反本办法其他规定的", "分别依照《中华人民共和国渔业法》、《中华人民共和国海洋环境保护法》、《中华人民共和国野生动物保护法》、《中华人民共和国水污染防治法》等法律法规的有关规定处理", .refer⟩
theorem rule_18009cbf8e22_39 (e : Evidence) :
    inspectCase check_18009cbf8e22_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18009cbf8e22_39.situation = .yes ∧ e.responseScope check_18009cbf8e22_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18009cbf8e22_39.branch e = .yes ∧
    e.record check_18009cbf8e22_39.branch check_18009cbf8e22_39.response = .yes :=
  documented_iff check_18009cbf8e22_39 e
example : tests check_18009cbf8e22_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第三十二条（节选）　对乡镇、个体矿山生产工人的技术水平抽查不合格的，由发证机关吊销其资格证书。
明示条件分句·处罚条件及认定核对
-/
def check_79f283f17670_32 : Rule :=
  ⟨"对乡镇、个体矿山生产工人的技术水平抽查不合格的", "由发证机关吊销其资格证书", .impose⟩
theorem rule_79f283f17670_32 (e : Evidence) :
    inspectCase check_79f283f17670_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79f283f17670_32.situation = .yes ∧ e.responseScope check_79f283f17670_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79f283f17670_32.branch e = .yes ∧
    e.record check_79f283f17670_32.branch check_79f283f17670_32.response = .yes :=
  documented_iff check_79f283f17670_32 e
example : tests check_79f283f17670_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十四条（节选）　违反本办法第三十五条设置、撤除、占用停车泊位的，由公安机关交通管理部门责令限期改正，处五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f8d99323e4e3_74 : Rule :=
  ⟨"违反本办法第三十五条设置、撤除、占用停车泊位的", "由公安机关交通管理部门责令限期改正，处五百元罚款", .impose⟩
theorem rule_f8d99323e4e3_74 (e : Evidence) :
    inspectCase check_f8d99323e4e3_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8d99323e4e3_74.situation = .yes ∧ e.responseScope check_f8d99323e4e3_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8d99323e4e3_74.branch e = .yes ∧
    e.record check_f8d99323e4e3_74.branch check_f8d99323e4e3_74.response = .yes :=
  documented_iff check_f8d99323e4e3_74 e
example : tests check_f8d99323e4e3_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第二十一条（节选）　举行集会、游行、示威，违反本实施办法应当追究法律责任的，依照《集会游行示威法》的相应条款予以处理。
明示条件分句·处理依据转引核对
-/
def check_97c81e100efc_21 : Rule :=
  ⟨"举行集会、游行、示威，违反本实施办法应当追究法律责任的", "依照《集会游行示威法》的相应条款予以处理", .refer⟩
theorem rule_97c81e100efc_21 (e : Evidence) :
    inspectCase check_97c81e100efc_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97c81e100efc_21.situation = .yes ∧ e.responseScope check_97c81e100efc_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97c81e100efc_21.branch e = .yes ∧
    e.record check_97c81e100efc_21.branch check_97c81e100efc_21.response = .yes :=
  documented_iff check_97c81e100efc_21 e
example : tests check_97c81e100efc_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第四十六条（节选）　违反本条例规定，被审计单位不执行审计决定的，审计机关应当责令限期执行；
明示条件分句·责令事项及前提核对
-/
def check_a35c85e95ada_46 : Rule :=
  ⟨"违反本条例规定，被审计单位不执行审计决定的", "审计机关应当责令限期执行", .rectify⟩
theorem rule_a35c85e95ada_46 (e : Evidence) :
    inspectCase check_a35c85e95ada_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a35c85e95ada_46.situation = .yes ∧ e.responseScope check_a35c85e95ada_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a35c85e95ada_46.branch e = .yes ∧
    e.record check_a35c85e95ada_46.branch check_a35c85e95ada_46.response = .yes :=
  documented_iff check_a35c85e95ada_46 e
example : tests check_a35c85e95ada_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第六十六条（节选）　违反本条例规定，职业院校、技工院校、职业技能培训机构组织学生实习期限和用人单位使用实习生数量超过限制的，由人力资源社会保障部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_b44000a27e24_66 : Rule :=
  ⟨"违反本条例规定，职业院校、技工院校、职业技能培训机构组织学生实习期限和用人单位使用实习生数量超过限制的", "由人力资源社会保障部门给予警告，责令限期改正", .impose⟩
theorem rule_b44000a27e24_66 (e : Evidence) :
    inspectCase check_b44000a27e24_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b44000a27e24_66.situation = .yes ∧ e.responseScope check_b44000a27e24_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b44000a27e24_66.branch e = .yes ∧
    e.record check_b44000a27e24_66.branch check_b44000a27e24_66.response = .yes :=
  documented_iff check_b44000a27e24_66 e
example : tests check_b44000a27e24_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第六十七条（节选）　违反本条例规定，用人单位招用未取得相应职业资格证书的人员从事国家规定实行职业资格证书制度的工作的，由人力资源社会保障部门给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_b44000a27e24_67 : Rule :=
  ⟨"违反本条例规定，用人单位招用未取得相应职业资格证书的人员从事国家规定实行职业资格证书制度的工作的", "由人力资源社会保障部门给予警告", .impose⟩
theorem rule_b44000a27e24_67 (e : Evidence) :
    inspectCase check_b44000a27e24_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b44000a27e24_67.situation = .yes ∧ e.responseScope check_b44000a27e24_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b44000a27e24_67.branch e = .yes ∧
    e.record check_b44000a27e24_67.branch check_b44000a27e24_67.response = .yes :=
  documented_iff check_b44000a27e24_67 e
example : tests check_b44000a27e24_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第五十一条（节选）　违反本条例规定，建设工程勘察设计注册执业人员和其他专业技术人员伪造、出借、转让、出卖注册执业证书或者注册执业专用章的，由住房城乡建设主管部门责令停止违法行为，没收违法所得，并处以违法所得五倍以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_a1f0a083c243_51 : Rule :=
  ⟨"违反本条例规定，建设工程勘察设计注册执业人员和其他专业技术人员伪造、出借、转让、出卖注册执业证书或者注册执业专用章的", "由住房城乡建设主管部门责令停止违法行为，没收违法所得，并处以违法所得五倍以下罚款", .impose⟩
theorem rule_a1f0a083c243_51 (e : Evidence) :
    inspectCase check_a1f0a083c243_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a1f0a083c243_51.situation = .yes ∧ e.responseScope check_a1f0a083c243_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a1f0a083c243_51.branch e = .yes ∧
    e.record check_a1f0a083c243_51.branch check_a1f0a083c243_51.response = .yes :=
  documented_iff check_a1f0a083c243_51 e
example : tests check_a1f0a083c243_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十五条（节选）　对阻挠应征公民服兵役，阻碍征兵工作人员依法执行公务，违反《中华人民共和国治安管理处罚法》的，由公安机关予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_75da99fbd1ba_15 : Rule :=
  ⟨"对阻挠应征公民服兵役，阻碍征兵工作人员依法执行公务，违反《中华人民共和国治安管理处罚法》的", "由公安机关予以处罚", .impose⟩
theorem rule_75da99fbd1ba_15 (e : Evidence) :
    inspectCase check_75da99fbd1ba_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75da99fbd1ba_15.situation = .yes ∧ e.responseScope check_75da99fbd1ba_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75da99fbd1ba_15.branch e = .yes ∧
    e.record check_75da99fbd1ba_15.branch check_75da99fbd1ba_15.response = .yes :=
  documented_iff check_75da99fbd1ba_15 e
example : tests check_75da99fbd1ba_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第五十二条（节选）　违反本条例规定，机场、港口、车站、公园、商店、学校等公共场所的经营管理单位，未设置生活垃圾分类收集设施的，由县级以上人民政府环境卫生主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_9a5819594652_52 : Rule :=
  ⟨"违反本条例规定，机场、港口、车站、公园、商店、学校等公共场所的经营管理单位，未设置生活垃圾分类收集设施的", "由县级以上人民政府环境卫生主管部门责令限期改正", .rectify⟩
theorem rule_9a5819594652_52 (e : Evidence) :
    inspectCase check_9a5819594652_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a5819594652_52.situation = .yes ∧ e.responseScope check_9a5819594652_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a5819594652_52.branch e = .yes ∧
    e.record check_9a5819594652_52.branch check_9a5819594652_52.response = .yes :=
  documented_iff check_9a5819594652_52 e
example : tests check_9a5819594652_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第三十条（节选）　在技术交易活动中，当事人有违反工商行政管理、税收管理法律、法规行为的，分别由工商行政管理部门、税务机关按照各自的职责，依照有关法律、法规给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_65ecae6791f3_30 : Rule :=
  ⟨"在技术交易活动中，当事人有违反工商行政管理、税收管理法律、法规行为的", "分别由工商行政管理部门、税务机关按照各自的职责，依照有关法律、法规给予处罚", .impose⟩
theorem rule_65ecae6791f3_30 (e : Evidence) :
    inspectCase check_65ecae6791f3_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65ecae6791f3_30.situation = .yes ∧ e.responseScope check_65ecae6791f3_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65ecae6791f3_30.branch e = .yes ∧
    e.record check_65ecae6791f3_30.branch check_65ecae6791f3_30.response = .yes :=
  documented_iff check_65ecae6791f3_30 e
example : tests check_65ecae6791f3_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第七十五条（节选）　学校、幼儿园、婴幼儿照护服务等机构及其教职员工违反本条例第十五条、第十六条、第十八条、第二十四条规定的，由公安、教育、卫生健康、市场监督管理等部门按照职责分工责令改正；
明示条件分句·责令事项及前提核对
-/
def check_bb709dcc5de3_75 : Rule :=
  ⟨"学校、幼儿园、婴幼儿照护服务等机构及其教职员工违反本条例第十五条、第十六条、第十八条、第二十四条规定的", "由公安、教育、卫生健康、市场监督管理等部门按照职责分工责令改正", .rectify⟩
theorem rule_bb709dcc5de3_75 (e : Evidence) :
    inspectCase check_bb709dcc5de3_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb709dcc5de3_75.situation = .yes ∧ e.responseScope check_bb709dcc5de3_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb709dcc5de3_75.branch e = .yes ∧
    e.record check_bb709dcc5de3_75.branch check_bb709dcc5de3_75.response = .yes :=
  documented_iff check_bb709dcc5de3_75 e
example : tests check_bb709dcc5de3_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第三十一条（节选）　违反本条例规定，上道路行驶的机动车排放目视可见黑烟等排气污染物的，由公安机关交通管理部门处二百元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_8020718a9deb_31 : Rule :=
  ⟨"违反本条例规定，上道路行驶的机动车排放目视可见黑烟等排气污染物的", "由公安机关交通管理部门处二百元的罚款", .impose⟩
theorem rule_8020718a9deb_31 (e : Evidence) :
    inspectCase check_8020718a9deb_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8020718a9deb_31.situation = .yes ∧ e.responseScope check_8020718a9deb_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8020718a9deb_31.branch e = .yes ∧
    e.record check_8020718a9deb_31.branch check_8020718a9deb_31.response = .yes :=
  documented_iff check_8020718a9deb_31 e
example : tests check_8020718a9deb_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第五十八条（节选）　违反本条例规定，对具备分户用热计量条件的用户，供热企业不按照用热量收费的，由供热主管部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_0962f592862f_58 : Rule :=
  ⟨"违反本条例规定，对具备分户用热计量条件的用户，供热企业不按照用热量收费的", "由供热主管部门给予警告，责令限期改正", .impose⟩
theorem rule_0962f592862f_58 (e : Evidence) :
    inspectCase check_0962f592862f_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0962f592862f_58.situation = .yes ∧ e.responseScope check_0962f592862f_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0962f592862f_58.branch e = .yes ∧
    e.record check_0962f592862f_58.branch check_0962f592862f_58.response = .yes :=
  documented_iff check_0962f592862f_58 e
example : tests check_0962f592862f_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第二十六条（节选）　非法占用气象专用频率、干扰依法设立的气象无线电台（站）的，依照无线电管理相关法律法规的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_ccd185ade6df_26 : Rule :=
  ⟨"非法占用气象专用频率、干扰依法设立的气象无线电台（站）的", "依照无线电管理相关法律法规的规定处罚", .refer⟩
theorem rule_ccd185ade6df_26 (e : Evidence) :
    inspectCase check_ccd185ade6df_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ccd185ade6df_26.situation = .yes ∧ e.responseScope check_ccd185ade6df_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ccd185ade6df_26.branch e = .yes ∧
    e.record check_ccd185ade6df_26.branch check_ccd185ade6df_26.response = .yes :=
  documented_iff check_ccd185ade6df_26 e
example : tests check_ccd185ade6df_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第五十三条（节选）　违反本条例规定，单位或者个人妨碍现场指挥的协调和指挥，构成违反治安管理行为的，由公安机关或者海警部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b778c354ebb3_53 : Rule :=
  ⟨"违反本条例规定，单位或者个人妨碍现场指挥的协调和指挥，构成违反治安管理行为的", "由公安机关或者海警部门依法予以处罚", .impose⟩
theorem rule_b778c354ebb3_53 (e : Evidence) :
    inspectCase check_b778c354ebb3_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b778c354ebb3_53.situation = .yes ∧ e.responseScope check_b778c354ebb3_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b778c354ebb3_53.branch e = .yes ∧
    e.record check_b778c354ebb3_53.branch check_b778c354ebb3_53.response = .yes :=
  documented_iff check_b778c354ebb3_53 e
example : tests check_b778c354ebb3_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第七十五条（节选）　违反本条例规定，各级人民政府和有关部门及其工作人员未履行消防安全职责造成严重后果的，由上级人民政府予以通报批评，责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_ca9dd422bfcd_75 : Rule :=
  ⟨"违反本条例规定，各级人民政府和有关部门及其工作人员未履行消防安全职责造成严重后果的", "由上级人民政府予以通报批评，责令限期改正", .rectify⟩
theorem rule_ca9dd422bfcd_75 (e : Evidence) :
    inspectCase check_ca9dd422bfcd_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ca9dd422bfcd_75.situation = .yes ∧ e.responseScope check_ca9dd422bfcd_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ca9dd422bfcd_75.branch e = .yes ∧
    e.record check_ca9dd422bfcd_75.branch check_ca9dd422bfcd_75.response = .yes :=
  documented_iff check_ca9dd422bfcd_75 e
example : tests check_ca9dd422bfcd_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第二十三条（节选）　价格认定提出机关及其工作人员违反本条例规定，提供虚假情况和资料，造成价格认定结论失实的，已作出的价格认定结论无效，并依法追究其法律责任。
明示条件分句·追责前提及认定核对
-/
def check_34e1f9b0d3fe_23 : Rule :=
  ⟨"价格认定提出机关及其工作人员违反本条例规定，提供虚假情况和资料，造成价格认定结论失实的", "已作出的价格认定结论无效，并依法追究其法律责任", .liability⟩
theorem rule_34e1f9b0d3fe_23 (e : Evidence) :
    inspectCase check_34e1f9b0d3fe_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34e1f9b0d3fe_23.situation = .yes ∧ e.responseScope check_34e1f9b0d3fe_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34e1f9b0d3fe_23.branch e = .yes ∧
    e.record check_34e1f9b0d3fe_23.branch check_34e1f9b0d3fe_23.response = .yes :=
  documented_iff check_34e1f9b0d3fe_23 e
example : tests check_34e1f9b0d3fe_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第六十条（节选）　违反本条例规定，旅客、车辆携带或者夹带国家禁止乘船的危险物品乘船，拒不听从劝阻的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_4d5da570eeed_60 : Rule :=
  ⟨"违反本条例规定，旅客、车辆携带或者夹带国家禁止乘船的危险物品乘船，拒不听从劝阻的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚", .impose⟩
theorem rule_4d5da570eeed_60 (e : Evidence) :
    inspectCase check_4d5da570eeed_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d5da570eeed_60.situation = .yes ∧ e.responseScope check_4d5da570eeed_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d5da570eeed_60.branch e = .yes ∧
    e.record check_4d5da570eeed_60.branch check_4d5da570eeed_60.response = .yes :=
  documented_iff check_4d5da570eeed_60 e
example : tests check_4d5da570eeed_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第三十二条（节选）　拒绝、阻碍爱国卫生执法人员执行公务或者打击报复举报人员，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_ed99be269c28_32 : Rule :=
  ⟨"拒绝、阻碍爱国卫生执法人员执行公务或者打击报复举报人员，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_ed99be269c28_32 (e : Evidence) :
    inspectCase check_ed99be269c28_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed99be269c28_32.situation = .yes ∧ e.responseScope check_ed99be269c28_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed99be269c28_32.branch e = .yes ∧
    e.record check_ed99be269c28_32.branch check_ed99be269c28_32.response = .yes :=
  documented_iff check_ed99be269c28_32 e
example : tests check_ed99be269c28_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第三十一条（节选）　违反国家规定破坏生物多样性，造成生态环境损害的，国家规定的机关或者法律规定的组织有权请求侵权人承担修复责任、赔偿损失和相关费用。
明示条件分句·赔偿和致损归属核对
-/
def check_94236d90bf1d_31 : Rule :=
  ⟨"违反国家规定破坏生物多样性，造成生态环境损害的", "国家规定的机关或者法律规定的组织有权请求侵权人承担修复责任、赔偿损失和相关费用", .compensate⟩
theorem rule_94236d90bf1d_31 (e : Evidence) :
    inspectCase check_94236d90bf1d_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_94236d90bf1d_31.situation = .yes ∧ e.responseScope check_94236d90bf1d_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_94236d90bf1d_31.branch e = .yes ∧
    e.record check_94236d90bf1d_31.branch check_94236d90bf1d_31.response = .yes :=
  documented_iff check_94236d90bf1d_31 e
example : tests check_94236d90bf1d_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第五十二条（节选）　因检测结果错误给当事人造成损失的，依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_d9e5e12fe0d8_52 : Rule :=
  ⟨"因检测结果错误给当事人造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_d9e5e12fe0d8_52 (e : Evidence) :
    inspectCase check_d9e5e12fe0d8_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9e5e12fe0d8_52.situation = .yes ∧ e.responseScope check_d9e5e12fe0d8_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9e5e12fe0d8_52.branch e = .yes ∧
    e.record check_d9e5e12fe0d8_52.branch check_d9e5e12fe0d8_52.response = .yes :=
  documented_iff check_d9e5e12fe0d8_52 e
example : tests check_d9e5e12fe0d8_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第五十七条（节选）　违反本条例规定，销售超过质量保证期的农作物种子的，由县级以上人民政府农业农村主管部门责令停止销售，处违法销售产品货值金额二倍以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_d9e5e12fe0d8_57 : Rule :=
  ⟨"违反本条例规定，销售超过质量保证期的农作物种子的", "由县级以上人民政府农业农村主管部门责令停止销售，处违法销售产品货值金额二倍以下罚款", .impose⟩
theorem rule_d9e5e12fe0d8_57 (e : Evidence) :
    inspectCase check_d9e5e12fe0d8_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9e5e12fe0d8_57.situation = .yes ∧ e.responseScope check_d9e5e12fe0d8_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9e5e12fe0d8_57.branch e = .yes ∧
    e.record check_d9e5e12fe0d8_57.branch check_d9e5e12fe0d8_57.response = .yes :=
  documented_iff check_d9e5e12fe0d8_57 e
example : tests check_d9e5e12fe0d8_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第九十一条（节选）　违反本条例规定，单位或者个人侵占、截留、挪用突发事件应急保障资金、物资的，由财政部门、审计机关在各自职责范围内责令改正，追回被侵占、截留、挪用的资金、物资；
明示条件分句·责令事项及前提核对
-/
def check_b3e14f148fa0_91 : Rule :=
  ⟨"违反本条例规定，单位或者个人侵占、截留、挪用突发事件应急保障资金、物资的", "由财政部门、审计机关在各自职责范围内责令改正，追回被侵占、截留、挪用的资金、物资", .rectify⟩
theorem rule_b3e14f148fa0_91 (e : Evidence) :
    inspectCase check_b3e14f148fa0_91 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b3e14f148fa0_91.situation = .yes ∧ e.responseScope check_b3e14f148fa0_91.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b3e14f148fa0_91.branch e = .yes ∧
    e.record check_b3e14f148fa0_91.branch check_b3e14f148fa0_91.response = .yes :=
  documented_iff check_b3e14f148fa0_91 e
example : tests check_b3e14f148fa0_91 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第五十九条（节选）　县级以上人民政府卫生健康主管部门和其他有关部门未依照本条例规定履行精神卫生工作职责，或者滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上一级人民政府有关部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_2ea357cf28ea_59 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门和其他有关部门未依照本条例规定履行精神卫生工作职责，或者滥用职权、玩忽职守、徇私舞弊的", "由本级人民政府或者上一级人民政府有关部门责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_2ea357cf28ea_59 (e : Evidence) :
    inspectCase check_2ea357cf28ea_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ea357cf28ea_59.situation = .yes ∧ e.responseScope check_2ea357cf28ea_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ea357cf28ea_59.branch e = .yes ∧
    e.record check_2ea357cf28ea_59.branch check_2ea357cf28ea_59.response = .yes :=
  documented_iff check_2ea357cf28ea_59 e
example : tests check_2ea357cf28ea_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第三十五条（节选）　违反本条例规定，医疗机构使用假药、劣药的，依照《中华人民共和国药品管理法》及其实施条例的规定处理。
明示条件分句·处理依据转引核对
-/
def check_e5fa8420741b_35 : Rule :=
  ⟨"违反本条例规定，医疗机构使用假药、劣药的", "依照《中华人民共和国药品管理法》及其实施条例的规定处理", .refer⟩
theorem rule_e5fa8420741b_35 (e : Evidence) :
    inspectCase check_e5fa8420741b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5fa8420741b_35.situation = .yes ∧ e.responseScope check_e5fa8420741b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5fa8420741b_35.branch e = .yes ∧
    e.record check_e5fa8420741b_35.branch check_e5fa8420741b_35.response = .yes :=
  documented_iff check_e5fa8420741b_35 e
example : tests check_e5fa8420741b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第六十八条（节选）　违反本条例，制造、散布和传播地震谣言，或者在地震灾后过渡性安置、恢复重建中扰乱社会秩序，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b9015641e74c_68 : Rule :=
  ⟨"违反本条例，制造、散布和传播地震谣言，或者在地震灾后过渡性安置、恢复重建中扰乱社会秩序，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_b9015641e74c_68 (e : Evidence) :
    inspectCase check_b9015641e74c_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9015641e74c_68.situation = .yes ∧ e.responseScope check_b9015641e74c_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9015641e74c_68.branch e = .yes ∧
    e.record check_b9015641e74c_68.branch check_b9015641e74c_68.response = .yes :=
  documented_iff check_b9015641e74c_68 e
example : tests check_b9015641e74c_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第六十二条（节选）　教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，构成违反治安管理行为的，由公安机关依法予以治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0384efc776c0_62 : Rule :=
  ⟨"教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，构成违反治安管理行为的", "由公安机关依法予以治安管理处罚", .impose⟩
theorem rule_0384efc776c0_62 (e : Evidence) :
    inspectCase check_0384efc776c0_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0384efc776c0_62.situation = .yes ∧ e.responseScope check_0384efc776c0_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0384efc776c0_62.branch e = .yes ∧
    e.record check_0384efc776c0_62.branch check_0384efc776c0_62.response = .yes :=
  documented_iff check_0384efc776c0_62 e
example : tests check_0384efc776c0_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第四十六条（节选）　食品小作坊、小餐饮和食品摊点未按照规定张贴或者悬挂登记证、信息公示卡、从业人员健康证明，未按照规定公示食品添加剂使用情况和食品安全承诺等信息的，由县（市、区）人民政府食品药品监督管理部门处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9ca261700e48_46 : Rule :=
  ⟨"食品小作坊、小餐饮和食品摊点未按照规定张贴或者悬挂登记证、信息公示卡、从业人员健康证明，未按照规定公示食品添加剂使用情况和食品安全承诺等信息的", "由县（市、区）人民政府食品药品监督管理部门处五十元罚款", .impose⟩
theorem rule_9ca261700e48_46 (e : Evidence) :
    inspectCase check_9ca261700e48_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ca261700e48_46.situation = .yes ∧ e.responseScope check_9ca261700e48_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ca261700e48_46.branch e = .yes ∧
    e.record check_9ca261700e48_46.branch check_9ca261700e48_46.response = .yes :=
  documented_iff check_9ca261700e48_46 e
example : tests check_9ca261700e48_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第五十一条（节选）　县级以上人民政府未依照本条例规定履行职责，本行政区域发生重大食品安全事故、造成严重社会影响的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_9ca261700e48_51 : Rule :=
  ⟨"县级以上人民政府未依照本条例规定履行职责，本行政区域发生重大食品安全事故、造成严重社会影响的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_9ca261700e48_51 (e : Evidence) :
    inspectCase check_9ca261700e48_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ca261700e48_51.situation = .yes ∧ e.responseScope check_9ca261700e48_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ca261700e48_51.branch e = .yes ∧
    e.record check_9ca261700e48_51.branch check_9ca261700e48_51.response = .yes :=
  documented_iff check_9ca261700e48_51 e
example : tests check_9ca261700e48_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
