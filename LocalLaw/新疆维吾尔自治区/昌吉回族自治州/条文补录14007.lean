import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第二十三条（节选）　违反本条例规定，应当给予处罚的行为，依照《中华人民共和国农产品质量安全法》等相关法律法规执行。
处罚条件及认定核对
-/
def check_bc943311556c_23 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的行为，依照《中华人民共和国农产品质量安全法》等相关法律法规执行", .impose⟩
theorem rule_bc943311556c_23 (e : Evidence) :
    inspectCase check_bc943311556c_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc943311556c_23.situation = .yes ∧ e.responseScope check_bc943311556c_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc943311556c_23.branch e = .yes ∧
    e.record check_bc943311556c_23.branch check_bc943311556c_23.response = .yes :=
  documented_iff check_bc943311556c_23 e
example : tests check_bc943311556c_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第五十六条（节选）　违反本条例规定，应当给予处罚的行为，依照《中华人民共和国旅游法》及相关法律法规规定执行。
处罚条件及认定核对
-/
def check_a4761baa7bf7_56 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的行为，依照《中华人民共和国旅游法》及相关法律法规规定执行", .impose⟩
theorem rule_a4761baa7bf7_56 (e : Evidence) :
    inspectCase check_a4761baa7bf7_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a4761baa7bf7_56.situation = .yes ∧ e.responseScope check_a4761baa7bf7_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a4761baa7bf7_56.branch e = .yes ∧
    e.record check_a4761baa7bf7_56.branch check_a4761baa7bf7_56.response = .yes :=
  documented_iff check_a4761baa7bf7_56 e
example : tests check_a4761baa7bf7_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第二十一条（节选）　违反本条例第十七条规定的，由县（市）人民政府水行政主管部门责令限期更换或者修复，并按照日最大取水能力计算的取水量计征相关费用；逾期不更换或者不修复的，按照日最大取水能力计算的取水量计征相关费用，处十万元以上五十万元以下罚款；情节严重的，吊销取水许可证。
责令事项及前提核对
-/
def check_775e4a0c3ed5_21 : Rule :=
  ⟨"违反本条例第十七条规定的", "由县（市）人民政府水行政主管部门责令限期更换或者修复，并按照日最大取水能力计算的取水量计征相关费用", .rectify⟩
theorem rule_775e4a0c3ed5_21 (e : Evidence) :
    inspectCase check_775e4a0c3ed5_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_775e4a0c3ed5_21.situation = .yes ∧ e.responseScope check_775e4a0c3ed5_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_775e4a0c3ed5_21.branch e = .yes ∧
    e.record check_775e4a0c3ed5_21.branch check_775e4a0c3ed5_21.response = .yes :=
  documented_iff check_775e4a0c3ed5_21 e
example : tests check_775e4a0c3ed5_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第二十二条（节选）　行政机关及其工作人员，滥用职权、玩忽职守、徇私舞弊的，对负有直接责任的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_775e4a0c3ed5_22 : Rule :=
  ⟨"行政机关及其工作人员，滥用职权、玩忽职守、徇私舞弊的", "对负有直接责任的主管人员和其他责任人员依法给予处分", .discipline⟩
theorem rule_775e4a0c3ed5_22 (e : Evidence) :
    inspectCase check_775e4a0c3ed5_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_775e4a0c3ed5_22.situation = .yes ∧ e.responseScope check_775e4a0c3ed5_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_775e4a0c3ed5_22.branch e = .yes ∧
    e.record check_775e4a0c3ed5_22.branch check_775e4a0c3ed5_22.response = .yes :=
  documented_iff check_775e4a0c3ed5_22 e
example : tests check_775e4a0c3ed5_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第三十九条（节选）　违反本条例第十六条规定，未对闲置土地进行临时绿化的，由城市绿化主管部门责令限期改正；逾期未改的，按照临时绿化面积处每平方米五十元以上一百元以下罚款。
责令事项及前提核对
-/
def check_858cca8d8c7f_39 : Rule :=
  ⟨"违反本条例第十六条规定，未对闲置土地进行临时绿化的", "由城市绿化主管部门责令限期改正", .rectify⟩
theorem rule_858cca8d8c7f_39 (e : Evidence) :
    inspectCase check_858cca8d8c7f_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_858cca8d8c7f_39.situation = .yes ∧ e.responseScope check_858cca8d8c7f_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_858cca8d8c7f_39.branch e = .yes ∧
    e.record check_858cca8d8c7f_39.branch check_858cca8d8c7f_39.response = .yes :=
  documented_iff check_858cca8d8c7f_39 e
example : tests check_858cca8d8c7f_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第四十一条（节选）　履行城乡人居环境绿化工作职责的人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的，由其主管部门或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_858cca8d8c7f_41 : Rule :=
  ⟨"履行城乡人居环境绿化工作职责的人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的", "由其主管部门或者监察机关依法给予处分", .discipline⟩
theorem rule_858cca8d8c7f_41 (e : Evidence) :
    inspectCase check_858cca8d8c7f_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_858cca8d8c7f_41.situation = .yes ∧ e.responseScope check_858cca8d8c7f_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_858cca8d8c7f_41.branch e = .yes ∧
    e.record check_858cca8d8c7f_41.branch check_858cca8d8c7f_41.response = .yes :=
  documented_iff check_858cca8d8c7f_41 e
example : tests check_858cca8d8c7f_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第四十一条（节选）　违反本条例第十九条规定的，由城乡容貌和环境卫生主管部门或者其委托的组织责令改正；拒不改正的，对个人处以五十元以上两百元以下罚款，对单位处以五百元以上三千元以下罚款。
责令事项及前提核对
-/
def check_9c2b5acbd204_41 : Rule :=
  ⟨"违反本条例第十九条规定的", "由城乡容貌和环境卫生主管部门或者其委托的组织责令改正", .rectify⟩
theorem rule_9c2b5acbd204_41 (e : Evidence) :
    inspectCase check_9c2b5acbd204_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c2b5acbd204_41.situation = .yes ∧ e.responseScope check_9c2b5acbd204_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c2b5acbd204_41.branch e = .yes ∧
    e.record check_9c2b5acbd204_41.branch check_9c2b5acbd204_41.response = .yes :=
  documented_iff check_9c2b5acbd204_41 e
example : tests check_9c2b5acbd204_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第四十二条（节选）　违反本条例第二十三条第二款规定的，由城乡容貌和环境卫生主管部门或者其委托的组织责令改正，对个人处以一百元以上五百元以下罚款，对单位处以五千元以上三万元以下罚款。
责令事项及前提核对
-/
def check_9c2b5acbd204_42 : Rule :=
  ⟨"违反本条例第二十三条第二款规定的", "由城乡容貌和环境卫生主管部门或者其委托的组织责令改正，对个人处以一百元以上五百元以下罚款，对单位处以五千元以上三万元以下罚款", .rectify⟩
theorem rule_9c2b5acbd204_42 (e : Evidence) :
    inspectCase check_9c2b5acbd204_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c2b5acbd204_42.situation = .yes ∧ e.responseScope check_9c2b5acbd204_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c2b5acbd204_42.branch e = .yes ∧
    e.record check_9c2b5acbd204_42.branch check_9c2b5acbd204_42.response = .yes :=
  documented_iff check_9c2b5acbd204_42 e
example : tests check_9c2b5acbd204_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第四十五条（节选）　违反本条例规定，应当给予处罚的其他行为，依照相关法律法规规定执行。
处罚条件及认定核对
-/
def check_9c2b5acbd204_45 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照相关法律法规规定执行", .impose⟩
theorem rule_9c2b5acbd204_45 (e : Evidence) :
    inspectCase check_9c2b5acbd204_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c2b5acbd204_45.situation = .yes ∧ e.responseScope check_9c2b5acbd204_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c2b5acbd204_45.branch e = .yes ∧
    e.record check_9c2b5acbd204_45.branch check_9c2b5acbd204_45.response = .yes :=
  documented_iff check_9c2b5acbd204_45 e
example : tests check_9c2b5acbd204_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第二十三条（节选）　负有居家养老服务工作职责的行政机关违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9e806c429d3f_23 : Rule :=
  ⟨"负有居家养老服务工作职责的行政机关违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_9e806c429d3f_23 (e : Evidence) :
    inspectCase check_9e806c429d3f_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9e806c429d3f_23.situation = .yes ∧ e.responseScope check_9e806c429d3f_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9e806c429d3f_23.branch e = .yes ∧
    e.record check_9e806c429d3f_23.branch check_9e806c429d3f_23.response = .yes :=
  documented_iff check_9e806c429d3f_23 e
example : tests check_9e806c429d3f_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第二十五条（节选）　违反本条例第十三条第二款规定，擅自改变居家养老服务用房用途的，由住房和城乡建设部门责令限期改正；逾期未改正，有违法所得的，没收违法所得，对个人处二千元以上二万元以下罚款，对单位处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_9e806c429d3f_25 : Rule :=
  ⟨"违反本条例第十三条第二款规定，擅自改变居家养老服务用房用途的", "由住房和城乡建设部门责令限期改正", .rectify⟩
theorem rule_9e806c429d3f_25 (e : Evidence) :
    inspectCase check_9e806c429d3f_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9e806c429d3f_25.situation = .yes ∧ e.responseScope check_9e806c429d3f_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9e806c429d3f_25.branch e = .yes ∧
    e.record check_9e806c429d3f_25.branch check_9e806c429d3f_25.response = .yes :=
  documented_iff check_9e806c429d3f_25 e
example : tests check_9e806c429d3f_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第二十条（节选）　负有燃气管理职责的行政机关违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_2604c7f7ecb3_20 : Rule :=
  ⟨"负有燃气管理职责的行政机关违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_2604c7f7ecb3_20 (e : Evidence) :
    inspectCase check_2604c7f7ecb3_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2604c7f7ecb3_20.situation = .yes ∧ e.responseScope check_2604c7f7ecb3_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2604c7f7ecb3_20.branch e = .yes ∧
    e.record check_2604c7f7ecb3_20.branch check_2604c7f7ecb3_20.response = .yes :=
  documented_iff check_2604c7f7ecb3_20 e
example : tests check_2604c7f7ecb3_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第二十一条（节选）　违反本条例第八条第（二）（三）项规定的，责令改正，处二万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_2604c7f7ecb3_21 : Rule :=
  ⟨"违反本条例第八条第（二）（三）项规定的", "责令改正，处二万元以上十万元以下罚款", .rectify⟩
theorem rule_2604c7f7ecb3_21 (e : Evidence) :
    inspectCase check_2604c7f7ecb3_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2604c7f7ecb3_21.situation = .yes ∧ e.responseScope check_2604c7f7ecb3_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2604c7f7ecb3_21.branch e = .yes ∧
    e.record check_2604c7f7ecb3_21.branch check_2604c7f7ecb3_21.response = .yes :=
  documented_iff check_2604c7f7ecb3_21 e
example : tests check_2604c7f7ecb3_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第二十三条（节选）　负有平安建设职责的国家机关及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_81200a7c2e1b_23 : Rule :=
  ⟨"负有平安建设职责的国家机关及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_81200a7c2e1b_23 (e : Evidence) :
    inspectCase check_81200a7c2e1b_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81200a7c2e1b_23.situation = .yes ∧ e.responseScope check_81200a7c2e1b_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81200a7c2e1b_23.branch e = .yes ∧
    e.record check_81200a7c2e1b_23.branch check_81200a7c2e1b_23.response = .yes :=
  documented_iff check_81200a7c2e1b_23 e
example : tests check_81200a7c2e1b_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第二十六条（节选）　国家机关及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_99fc2cf806ac_26 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_99fc2cf806ac_26 (e : Evidence) :
    inspectCase check_99fc2cf806ac_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99fc2cf806ac_26.situation = .yes ∧ e.responseScope check_99fc2cf806ac_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99fc2cf806ac_26.branch e = .yes ∧
    e.record check_99fc2cf806ac_26.branch check_99fc2cf806ac_26.response = .yes :=
  documented_iff check_99fc2cf806ac_26 e
example : tests check_99fc2cf806ac_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第二十七条（节选）　违反本条例规定，应当追究法律责任的其他行为，依照有关法律、法规规定执行。
追责前提及认定核对
-/
def check_99fc2cf806ac_27 : Rule :=
  ⟨"违反本条例规定", "应当追究法律责任的其他行为，依照有关法律、法规规定执行", .liability⟩
theorem rule_99fc2cf806ac_27 (e : Evidence) :
    inspectCase check_99fc2cf806ac_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99fc2cf806ac_27.situation = .yes ∧ e.responseScope check_99fc2cf806ac_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99fc2cf806ac_27.branch e = .yes ∧
    e.record check_99fc2cf806ac_27.branch check_99fc2cf806ac_27.response = .yes :=
  documented_iff check_99fc2cf806ac_27 e
example : tests check_99fc2cf806ac_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第十五条（节选）　负有煤炭安全智能化建设监管职责的行政机关及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_72517a167d62_15 : Rule :=
  ⟨"负有煤炭安全智能化建设监管职责的行政机关及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_72517a167d62_15 (e : Evidence) :
    inspectCase check_72517a167d62_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_72517a167d62_15.situation = .yes ∧ e.responseScope check_72517a167d62_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_72517a167d62_15.branch e = .yes ∧
    e.record check_72517a167d62_15.branch check_72517a167d62_15.response = .yes :=
  documented_iff check_72517a167d62_15 e
example : tests check_72517a167d62_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第二十二条（节选）　违反本条例第十九条规定的，由景区管委会责令停止实施相关活动，限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下的罚款；情节严重的，并处十万元以上二十万元以下的罚款。
责令事项及前提核对
-/
def check_aa508585ef3c_22 : Rule :=
  ⟨"违反本条例第十九条规定的", "由景区管委会责令停止实施相关活动，限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下的罚款", .rectify⟩
theorem rule_aa508585ef3c_22 (e : Evidence) :
    inspectCase check_aa508585ef3c_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa508585ef3c_22.situation = .yes ∧ e.responseScope check_aa508585ef3c_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa508585ef3c_22.branch e = .yes ∧
    e.record check_aa508585ef3c_22.branch check_aa508585ef3c_22.response = .yes :=
  documented_iff check_aa508585ef3c_22 e
example : tests check_aa508585ef3c_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第二十四条（节选）　景区管委会和负有景区管理职责的有关部门工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，由其所在单位或者上级主管部门给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_aa508585ef3c_24 : Rule :=
  ⟨"景区管委会和负有景区管理职责的有关部门工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "由其所在单位或者上级主管部门给予处分", .discipline⟩
theorem rule_aa508585ef3c_24 (e : Evidence) :
    inspectCase check_aa508585ef3c_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa508585ef3c_24.situation = .yes ∧ e.responseScope check_aa508585ef3c_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa508585ef3c_24.branch e = .yes ∧
    e.record check_aa508585ef3c_24.branch check_aa508585ef3c_24.response = .yes :=
  documented_iff check_aa508585ef3c_24 e
example : tests check_aa508585ef3c_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
