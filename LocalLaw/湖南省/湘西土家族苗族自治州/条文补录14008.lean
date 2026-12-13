import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第十八条（节选）　违反本条例规定，按照规划管理、环境保护、自然保护、地质遗迹管理等法律法规依法处理。
处理依据转引核对
-/
def check_da424802ed23_18 : Rule :=
  ⟨"违反本条例规定", "按照规划管理、环境保护、自然保护、地质遗迹管理等法律法规依法处理", .refer⟩
theorem rule_da424802ed23_18 (e : Evidence) :
    inspectCase check_da424802ed23_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da424802ed23_18.situation = .yes ∧ e.responseScope check_da424802ed23_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da424802ed23_18.branch e = .yes ∧
    e.record check_da424802ed23_18.branch check_da424802ed23_18.response = .yes :=
  documented_iff check_da424802ed23_18 e
example : tests check_da424802ed23_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第十九条（节选）　国家机关及其工作人员在世界地质公园保护和管理工作中，滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_da424802ed23_19 : Rule :=
  ⟨"国家机关及其工作人员在世界地质公园保护和管理工作中，滥用职权、玩忽职守、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_da424802ed23_19 (e : Evidence) :
    inspectCase check_da424802ed23_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_da424802ed23_19.situation = .yes ∧ e.responseScope check_da424802ed23_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_da424802ed23_19.branch e = .yes ∧
    e.record check_da424802ed23_19.branch check_da424802ed23_19.response = .yes :=
  documented_iff check_da424802ed23_19 e
example : tests check_da424802ed23_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第十六条（节选）　县级以上人民政府有关主管部门、乡镇人民政府及其工作人员违反规定，玩忽职守、滥用职权、徇私舞弊、侵害农村村民合法权益的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_26d9d4c6c0ea_16 : Rule :=
  ⟨"县级以上人民政府有关主管部门、乡镇人民政府及其工作人员违反规定，玩忽职守、滥用职权、徇私舞弊、侵害农村村民合法权益的", "依法给予行政处分", .discipline⟩
theorem rule_26d9d4c6c0ea_16 (e : Evidence) :
    inspectCase check_26d9d4c6c0ea_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26d9d4c6c0ea_16.situation = .yes ∧ e.responseScope check_26d9d4c6c0ea_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26d9d4c6c0ea_16.branch e = .yes ∧
    e.record check_26d9d4c6c0ea_16.branch check_26d9d4c6c0ea_16.response = .yes :=
  documented_iff check_26d9d4c6c0ea_16 e
example : tests check_26d9d4c6c0ea_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十八条（节选）　违反本条例的行为，法律法规规定了行政处罚的，从其规定。
处理依据转引核对
-/
def check_41ac4967feaa_38 : Rule :=
  ⟨"违反本条例的行为，法律法规规定了行政处罚的", "从其规定", .refer⟩
theorem rule_41ac4967feaa_38 (e : Evidence) :
    inspectCase check_41ac4967feaa_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_41ac4967feaa_38.situation = .yes ∧ e.responseScope check_41ac4967feaa_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_41ac4967feaa_38.branch e = .yes ∧
    e.record check_41ac4967feaa_38.branch check_41ac4967feaa_38.response = .yes :=
  documented_iff check_41ac4967feaa_38 e
example : tests check_41ac4967feaa_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第三十四条（节选）　【其他规定】违反本条例规定的行为，法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_3245bf218c37_34 : Rule :=
  ⟨"【其他规定】违反本条例规定的行为，法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_3245bf218c37_34 (e : Evidence) :
    inspectCase check_3245bf218c37_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3245bf218c37_34.situation = .yes ∧ e.responseScope check_3245bf218c37_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3245bf218c37_34.branch e = .yes ∧
    e.record check_3245bf218c37_34.branch check_3245bf218c37_34.response = .yes :=
  documented_iff check_3245bf218c37_34 e
example : tests check_3245bf218c37_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第八条（节选）　因浦市历史文化名镇保护的需要，泸溪县人民政府实施的建设、维修改造等活动，造成单位和个人合法权益损失的，应当依法予以补偿或者赔偿。
赔偿和致损归属核对
-/
def check_e88c8f675ce4_8 : Rule :=
  ⟨"因浦市历史文化名镇保护的需要，泸溪县人民政府实施的建设、维修改造等活动，造成单位和个人合法权益损失的", "应当依法予以补偿或者赔偿", .compensate⟩
theorem rule_e88c8f675ce4_8 (e : Evidence) :
    inspectCase check_e88c8f675ce4_8 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e88c8f675ce4_8.situation = .yes ∧ e.responseScope check_e88c8f675ce4_8.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e88c8f675ce4_8.branch e = .yes ∧
    e.record check_e88c8f675ce4_8.branch check_e88c8f675ce4_8.response = .yes :=
  documented_iff check_e88c8f675ce4_8 e
example : tests check_e88c8f675ce4_8 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第三十三条（节选）　违反本条例规定，法律法规规定了处罚的，从其规定；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_e88c8f675ce4_33 : Rule :=
  ⟨"违反本条例规定，法律法规规定了处罚的", "从其规定", .refer⟩
theorem rule_e88c8f675ce4_33 (e : Evidence) :
    inspectCase check_e88c8f675ce4_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e88c8f675ce4_33.situation = .yes ∧ e.responseScope check_e88c8f675ce4_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e88c8f675ce4_33.branch e = .yes ∧
    e.record check_e88c8f675ce4_33.branch check_e88c8f675ce4_33.response = .yes :=
  documented_iff check_e88c8f675ce4_33 e
example : tests check_e88c8f675ce4_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第十八条（节选）　住房和城乡建设行政主管部门、街道办事处或乡镇人民政府，以及其他有关行政主管部门及其工作人员在物业管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e38925bb941b_18 : Rule :=
  ⟨"住房和城乡建设行政主管部门、街道办事处或乡镇人民政府，以及其他有关行政主管部门及其工作人员在物业管理工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_e38925bb941b_18 (e : Evidence) :
    inspectCase check_e38925bb941b_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38925bb941b_18.situation = .yes ∧ e.responseScope check_e38925bb941b_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38925bb941b_18.branch e = .yes ∧
    e.record check_e38925bb941b_18.branch check_e38925bb941b_18.response = .yes :=
  documented_iff check_e38925bb941b_18 e
example : tests check_e38925bb941b_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湘西土家族苗族自治州物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4181157f358c
原文节选
第十九条（节选）　违反本规定的其他行为，法律、法规已经规定法律责任的，从其规定。
处理依据转引核对
-/
def check_e38925bb941b_19 : Rule :=
  ⟨"违反本规定的其他行为，法律、法规已经规定法律责任的", "从其规定", .refer⟩
theorem rule_e38925bb941b_19 (e : Evidence) :
    inspectCase check_e38925bb941b_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e38925bb941b_19.situation = .yes ∧ e.responseScope check_e38925bb941b_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e38925bb941b_19.branch e = .yes ∧
    e.record check_e38925bb941b_19.branch check_e38925bb941b_19.response = .yes :=
  documented_iff check_e38925bb941b_19 e
example : tests check_e38925bb941b_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第二十条（节选）　违反本条例第十八条、第十九条规定的，由白云山保护区管理机构责令停止违法行为，没收实物和违法所得；对白云山保护区的资源、环境、设施造成破坏的，限期恢复原状或者采取其他补救措施，并可依法处以罚款。
责令事项及前提核对
-/
def check_2b25ea31b048_20 : Rule :=
  ⟨"违反本条例第十八条、第十九条规定的", "由白云山保护区管理机构责令停止违法行为，没收实物和违法所得", .rectify⟩
theorem rule_2b25ea31b048_20 (e : Evidence) :
    inspectCase check_2b25ea31b048_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b25ea31b048_20.situation = .yes ∧ e.responseScope check_2b25ea31b048_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b25ea31b048_20.branch e = .yes ∧
    e.record check_2b25ea31b048_20.branch check_2b25ea31b048_20.response = .yes :=
  documented_iff check_2b25ea31b048_20 e
example : tests check_2b25ea31b048_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第十四条（节选）　法律法规规定了法律责任的，从其规定。
处理依据转引核对
-/
def check_b671976286e9_14 : Rule :=
  ⟨"法律法规规定了法律责任的", "从其规定", .refer⟩
theorem rule_b671976286e9_14 (e : Evidence) :
    inspectCase check_b671976286e9_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b671976286e9_14.situation = .yes ∧ e.responseScope check_b671976286e9_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b671976286e9_14.branch e = .yes ∧
    e.record check_b671976286e9_14.branch check_b671976286e9_14.response = .yes :=
  documented_iff check_b671976286e9_14 e
example : tests check_b671976286e9_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二十九条（节选）　行政机关及其工作人员，在边城历史文化名镇保护管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_175780ba3bc3_29 : Rule :=
  ⟨"行政机关及其工作人员，在边城历史文化名镇保护管理工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_175780ba3bc3_29 (e : Evidence) :
    inspectCase check_175780ba3bc3_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_175780ba3bc3_29.situation = .yes ∧ e.responseScope check_175780ba3bc3_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_175780ba3bc3_29.branch e = .yes ∧
    e.record check_175780ba3bc3_29.branch check_175780ba3bc3_29.response = .yes :=
  documented_iff check_175780ba3bc3_29 e
example : tests check_175780ba3bc3_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
