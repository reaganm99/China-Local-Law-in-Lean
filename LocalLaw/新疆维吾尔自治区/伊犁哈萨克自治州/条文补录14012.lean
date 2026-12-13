import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三十九条（节选）　村民委员会有关人员在乡村清洁工作中，损害公共利益、侵害村民合法权益的，应当依法予以赔偿；构成犯罪的，依法追究刑事责任。
赔偿和致损归属核对
-/
def check_d069bc92b48a_39 : Rule :=
  ⟨"村民委员会有关人员在乡村清洁工作中，损害公共利益、侵害村民合法权益的", "应当依法予以赔偿", .compensate⟩
theorem rule_d069bc92b48a_39 (e : Evidence) :
    inspectCase check_d069bc92b48a_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d069bc92b48a_39.situation = .yes ∧ e.responseScope check_d069bc92b48a_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d069bc92b48a_39.branch e = .yes ∧
    e.record check_d069bc92b48a_39.branch check_d069bc92b48a_39.response = .yes :=
  documented_iff check_d069bc92b48a_39 e
example : tests check_d069bc92b48a_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第二十四条（节选）　行政机关工作人员在伊犁马保护与利用工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9a4910c22a0c_24 : Rule :=
  ⟨"行政机关工作人员在伊犁马保护与利用工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_9a4910c22a0c_24 (e : Evidence) :
    inspectCase check_9a4910c22a0c_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a4910c22a0c_24.situation = .yes ∧ e.responseScope check_9a4910c22a0c_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a4910c22a0c_24.branch e = .yes ∧
    e.record check_9a4910c22a0c_24.branch check_9a4910c22a0c_24.response = .yes :=
  documented_iff check_9a4910c22a0c_24 e
example : tests check_9a4910c22a0c_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第六十一条（节选）　负有旅游管理职责的行政机关在全域旅游工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9fa4ed44f19b_61 : Rule :=
  ⟨"负有旅游管理职责的行政机关在全域旅游工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_9fa4ed44f19b_61 (e : Evidence) :
    inspectCase check_9fa4ed44f19b_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fa4ed44f19b_61.situation = .yes ∧ e.responseScope check_9fa4ed44f19b_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fa4ed44f19b_61.branch e = .yes ∧
    e.record check_9fa4ed44f19b_61.branch check_9fa4ed44f19b_61.response = .yes :=
  documented_iff check_9fa4ed44f19b_61 e
example : tests check_9fa4ed44f19b_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第六十二条（节选）　违反有关环境保护、旅游、安全生产等法律、法规的，由有关行政部门依法予以处罚；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_9fa4ed44f19b_62 : Rule :=
  ⟨"违反有关环境保护、旅游、安全生产等法律、法规的", "由有关行政部门依法予以处罚", .impose⟩
theorem rule_9fa4ed44f19b_62 (e : Evidence) :
    inspectCase check_9fa4ed44f19b_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fa4ed44f19b_62.situation = .yes ∧ e.responseScope check_9fa4ed44f19b_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fa4ed44f19b_62.branch e = .yes ∧
    e.record check_9fa4ed44f19b_62.branch check_9fa4ed44f19b_62.response = .yes :=
  documented_iff check_9fa4ed44f19b_62 e
example : tests check_9fa4ed44f19b_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第十八条（节选）　负有促进各民族交往交流交融职责的行政机关及其工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_276688aa370e_18 : Rule :=
  ⟨"负有促进各民族交往交流交融职责的行政机关及其工作人员滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_276688aa370e_18 (e : Evidence) :
    inspectCase check_276688aa370e_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_276688aa370e_18.situation = .yes ∧ e.responseScope check_276688aa370e_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_276688aa370e_18.branch e = .yes ∧
    e.record check_276688aa370e_18.branch check_276688aa370e_18.response = .yes :=
  documented_iff check_276688aa370e_18 e
example : tests check_276688aa370e_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第二十四条（节选）　有关行政主管部门滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_524ed0691548_24 : Rule :=
  ⟨"有关行政主管部门滥用职权、玩忽职守、徇私舞弊的", "对负有责任的领导和直接责任人员，依法给予处分", .discipline⟩
theorem rule_524ed0691548_24 (e : Evidence) :
    inspectCase check_524ed0691548_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_524ed0691548_24.situation = .yes ∧ e.responseScope check_524ed0691548_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_524ed0691548_24.branch e = .yes ∧
    e.record check_524ed0691548_24.branch check_524ed0691548_24.response = .yes :=
  documented_iff check_524ed0691548_24 e
example : tests check_524ed0691548_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第三十条（节选）　违反本条例第十条第三款规定，未在取水口建立网栅等保护设施或者未同时使用的，由县级以上渔业行政主管部门责令限期改正，并处十万以下罚款。
责令事项及前提核对
-/
def check_44a28eeead2a_30 : Rule :=
  ⟨"违反本条例第十条第三款规定，未在取水口建立网栅等保护设施或者未同时使用的", "由县级以上渔业行政主管部门责令限期改正，并处十万以下罚款", .rectify⟩
theorem rule_44a28eeead2a_30 (e : Evidence) :
    inspectCase check_44a28eeead2a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44a28eeead2a_30.situation = .yes ∧ e.responseScope check_44a28eeead2a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44a28eeead2a_30.branch e = .yes ∧
    e.record check_44a28eeead2a_30.branch check_44a28eeead2a_30.response = .yes :=
  documented_iff check_44a28eeead2a_30 e
example : tests check_44a28eeead2a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第三十二条（节选）　违反本条例第二十三条第三款规定，非法捕捞、收购、运输有重要经济价值的水生野生动、植物苗种、怀卵亲体的，由县级以上渔业行政主管部门没收实物及违法所得，并处五千元以下罚款。
处罚条件及认定核对
-/
def check_44a28eeead2a_32 : Rule :=
  ⟨"违反本条例第二十三条第三款规定，非法捕捞、收购、运输有重要经济价值的水生野生动、植物苗种、怀卵亲体的", "由县级以上渔业行政主管部门没收实物及违法所得，并处五千元以下罚款", .impose⟩
theorem rule_44a28eeead2a_32 (e : Evidence) :
    inspectCase check_44a28eeead2a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44a28eeead2a_32.situation = .yes ∧ e.responseScope check_44a28eeead2a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44a28eeead2a_32.branch e = .yes ∧
    e.record check_44a28eeead2a_32.branch check_44a28eeead2a_32.response = .yes :=
  documented_iff check_44a28eeead2a_32 e
example : tests check_44a28eeead2a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第三十四条（节选）　违反本条例规定，《中华人民共和国渔业法》《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规有处罚规定的，从其规定。
处理依据转引核对
-/
def check_44a28eeead2a_34 : Rule :=
  ⟨"违反本条例规定，《中华人民共和国渔业法》《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规有处罚规定的", "从其规定", .refer⟩
theorem rule_44a28eeead2a_34 (e : Evidence) :
    inspectCase check_44a28eeead2a_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44a28eeead2a_34.situation = .yes ∧ e.responseScope check_44a28eeead2a_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44a28eeead2a_34.branch e = .yes ∧
    e.record check_44a28eeead2a_34.branch check_44a28eeead2a_34.response = .yes :=
  documented_iff check_44a28eeead2a_34 e
example : tests check_44a28eeead2a_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第三十六条（节选）　渔业行政主管部门和其他行政管理部门工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_44a28eeead2a_36 : Rule :=
  ⟨"渔业行政主管部门和其他行政管理部门工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管机关给予行政处分", .discipline⟩
theorem rule_44a28eeead2a_36 (e : Evidence) :
    inspectCase check_44a28eeead2a_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44a28eeead2a_36.situation = .yes ∧ e.responseScope check_44a28eeead2a_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44a28eeead2a_36.branch e = .yes ∧
    e.record check_44a28eeead2a_36.branch check_44a28eeead2a_36.response = .yes :=
  documented_iff check_44a28eeead2a_36 e
example : tests check_44a28eeead2a_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第三十三条（节选）　履行城乡绿化管理职责的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的，由其主管部门或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8b92641bdabe_33 : Rule :=
  ⟨"履行城乡绿化管理职责的工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的", "由其主管部门或者监察机关依法给予处分", .discipline⟩
theorem rule_8b92641bdabe_33 (e : Evidence) :
    inspectCase check_8b92641bdabe_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b92641bdabe_33.situation = .yes ∧ e.responseScope check_8b92641bdabe_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b92641bdabe_33.branch e = .yes ∧
    e.record check_8b92641bdabe_33.branch check_8b92641bdabe_33.response = .yes :=
  documented_iff check_8b92641bdabe_33 e
example : tests check_8b92641bdabe_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第三十四条（节选）　违反本条例第十七条规定的，由县（市）城市绿化主管部门责令改正，处一万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_8b92641bdabe_34 : Rule :=
  ⟨"违反本条例第十七条规定的", "由县（市）城市绿化主管部门责令改正，处一万元以上十万元以下的罚款", .rectify⟩
theorem rule_8b92641bdabe_34 (e : Evidence) :
    inspectCase check_8b92641bdabe_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b92641bdabe_34.situation = .yes ∧ e.responseScope check_8b92641bdabe_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b92641bdabe_34.branch e = .yes ∧
    e.record check_8b92641bdabe_34.branch check_8b92641bdabe_34.response = .yes :=
  documented_iff check_8b92641bdabe_34 e
example : tests check_8b92641bdabe_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第二十三条（节选）　国家工作人员违反本条例，滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_11aac358acc0_23 : Rule :=
  ⟨"国家工作人员违反本条例，滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_11aac358acc0_23 (e : Evidence) :
    inspectCase check_11aac358acc0_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_11aac358acc0_23.situation = .yes ∧ e.responseScope check_11aac358acc0_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_11aac358acc0_23.branch e = .yes ∧
    e.record check_11aac358acc0_23.branch check_11aac358acc0_23.response = .yes :=
  documented_iff check_11aac358acc0_23 e
example : tests check_11aac358acc0_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第二十条（节选）　违反本条例规定，在饮用水水源二级保护区建设农牧家乐（民宿）、宾馆酒店、餐饮娱乐等排放污染物的经营项目的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭。
责令事项及前提核对
-/
def check_89277aa35227_20 : Rule :=
  ⟨"违反本条例规定，在饮用水水源二级保护区建设农牧家乐（民宿）、宾馆酒店、餐饮娱乐等排放污染物的经营项目的", "由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款", .rectify⟩
theorem rule_89277aa35227_20 (e : Evidence) :
    inspectCase check_89277aa35227_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89277aa35227_20.situation = .yes ∧ e.responseScope check_89277aa35227_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89277aa35227_20.branch e = .yes ∧
    e.record check_89277aa35227_20.branch check_89277aa35227_20.response = .yes :=
  documented_iff check_89277aa35227_20 e
example : tests check_89277aa35227_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第二十一条（节选）　行政机关工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_89277aa35227_21 : Rule :=
  ⟨"行政机关工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_89277aa35227_21 (e : Evidence) :
    inspectCase check_89277aa35227_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89277aa35227_21.situation = .yes ∧ e.responseScope check_89277aa35227_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89277aa35227_21.branch e = .yes ∧
    e.record check_89277aa35227_21.branch check_89277aa35227_21.response = .yes :=
  documented_iff check_89277aa35227_21 e
example : tests check_89277aa35227_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第五十五条（节选）　违反本条例应予处罚的行为，依照有关法律、法规的规定执行。
处理依据转引核对
-/
def check_b9019dab9155_55 : Rule :=
  ⟨"违反本条例应予处罚的行为", "依照有关法律、法规的规定执行", .refer⟩
theorem rule_b9019dab9155_55 (e : Evidence) :
    inspectCase check_b9019dab9155_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9019dab9155_55.situation = .yes ∧ e.responseScope check_b9019dab9155_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9019dab9155_55.branch e = .yes ∧
    e.record check_b9019dab9155_55.branch check_b9019dab9155_55.response = .yes :=
  documented_iff check_b9019dab9155_55 e
example : tests check_b9019dab9155_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第二十一条（节选）　负有库鲁斯台草原保护管理职责的有关部门的工作人员违反本条例规定，玩忽职守、徇私舞弊、滥用职权的，由其主管部门或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_29e59cab8284_21 : Rule :=
  ⟨"负有库鲁斯台草原保护管理职责的有关部门的工作人员违反本条例规定，玩忽职守、徇私舞弊、滥用职权的", "由其主管部门或者监察机关依法给予处分", .discipline⟩
theorem rule_29e59cab8284_21 (e : Evidence) :
    inspectCase check_29e59cab8284_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_29e59cab8284_21.situation = .yes ∧ e.responseScope check_29e59cab8284_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_29e59cab8284_21.branch e = .yes ∧
    e.record check_29e59cab8284_21.branch check_29e59cab8284_21.response = .yes :=
  documented_iff check_29e59cab8284_21 e
example : tests check_29e59cab8284_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
