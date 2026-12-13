import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第三十一条（节选）　行政机关违反法律、法规、规章规定，设置收费项目和向个体工商户或者私营企业收费、罚款、摊派的，由该行政机关的本级人民政府或者上一级行政机关予以撤销或者责令返还。
责令事项及前提核对
-/
def check_0ba4a75d5e8c_31 : Rule :=
  ⟨"行政机关违反法律、法规、规章规定，设置收费项目和向个体工商户或者私营企业收费、罚款、摊派的", "由该行政机关的本级人民政府或者上一级行政机关予以撤销或者责令返还", .rectify⟩
theorem rule_0ba4a75d5e8c_31 (e : Evidence) :
    inspectCase check_0ba4a75d5e8c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ba4a75d5e8c_31.situation = .yes ∧ e.responseScope check_0ba4a75d5e8c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ba4a75d5e8c_31.branch e = .yes ∧
    e.record check_0ba4a75d5e8c_31.branch check_0ba4a75d5e8c_31.response = .yes :=
  documented_iff check_0ba4a75d5e8c_31 e
example : tests check_0ba4a75d5e8c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第三十三条（节选）　违反本条例第二十二条第二、九项，第二十四条第一项的，由禄劝县、武定县人民政府承担云龙水库保护管理职责的机构依法责令拆除或者关闭，并处30万元以上50万元以下罚款。
责令事项及前提核对
-/
def check_59a511bca632_33 : Rule :=
  ⟨"违反本条例第二十二条第二、九项，第二十四条第一项的", "由禄劝县、武定县人民政府承担云龙水库保护管理职责的机构依法责令拆除或者关闭，并处30万元以上50万元以下罚款", .rectify⟩
theorem rule_59a511bca632_33 (e : Evidence) :
    inspectCase check_59a511bca632_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_59a511bca632_33.situation = .yes ∧ e.responseScope check_59a511bca632_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_59a511bca632_33.branch e = .yes ∧
    e.record check_59a511bca632_33.branch check_59a511bca632_33.response = .yes :=
  documented_iff check_59a511bca632_33 e
example : tests check_59a511bca632_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第三十七条（节选）　违反本条例第十九条，第二十二条第三项至第八项，第二十三条第一、二、三项，第二十四条第三项，第二十五条第二项至第五项规定的，由当地有关行政主管部门依照有关法律、法规的规定给予处罚；根据本条例第十二条规定相对集中行政处罚权的，由禄劝县、武定县人民政府承担云龙水库保护管理职责的机构按照批准的范围、职权予以处罚。
处罚条件及认定核对
-/
def check_59a511bca632_37 : Rule :=
  ⟨"违反本条例第十九条，第二十二条第三项至第八项，第二十三条第一、二、三项，第二十四条第三项，第二十五条第二项至第五项规定的", "由当地有关行政主管部门依照有关法律、法规的规定给予处罚", .impose⟩
theorem rule_59a511bca632_37 (e : Evidence) :
    inspectCase check_59a511bca632_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_59a511bca632_37.situation = .yes ∧ e.responseScope check_59a511bca632_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_59a511bca632_37.branch e = .yes ∧
    e.record check_59a511bca632_37.branch check_59a511bca632_37.response = .yes :=
  documented_iff check_59a511bca632_37 e
example : tests check_59a511bca632_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第二十七条（节选）　从事产品质量监督管理的国家工作人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；未构成犯罪的，由其所在单位或者上级主管部门给予行政处分。
追责前提及认定核对
-/
def check_a038fca6cae9_27 : Rule :=
  ⟨"从事产品质量监督管理的国家工作人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a038fca6cae9_27 (e : Evidence) :
    inspectCase check_a038fca6cae9_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a038fca6cae9_27.situation = .yes ∧ e.responseScope check_a038fca6cae9_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a038fca6cae9_27.branch e = .yes ∧
    e.record check_a038fca6cae9_27.branch check_a038fca6cae9_27.response = .yes :=
  documented_iff check_a038fca6cae9_27 e
example : tests check_a038fca6cae9_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第十四条（节选）　违反本规定的相关责任人员，省人大常委会可以建议有关机关追究其责任；情节或者后果严重，并属于省人大常委会任命的，依法提出撤职案。
追责前提及认定核对
-/
def check_0669701bbd59_14 : Rule :=
  ⟨"违反本规定的相关责任人员", "省人大常委会可以建议有关机关追究其责任", .liability⟩
theorem rule_0669701bbd59_14 (e : Evidence) :
    inspectCase check_0669701bbd59_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0669701bbd59_14.situation = .yes ∧ e.responseScope check_0669701bbd59_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0669701bbd59_14.branch e = .yes ∧
    e.record check_0669701bbd59_14.branch check_0669701bbd59_14.response = .yes :=
  documented_iff check_0669701bbd59_14 e
example : tests check_0669701bbd59_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第六十四条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_289c28b8adbc_64 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_289c28b8adbc_64 (e : Evidence) :
    inspectCase check_289c28b8adbc_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_289c28b8adbc_64.situation = .yes ∧ e.responseScope check_289c28b8adbc_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_289c28b8adbc_64.branch e = .yes ∧
    e.record check_289c28b8adbc_64.branch check_289c28b8adbc_64.response = .yes :=
  documented_iff check_289c28b8adbc_64 e
example : tests check_289c28b8adbc_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第二十七条（节选）　劳动保障部门及其劳动就业机构的工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，给予行政处分。
追责前提及认定核对
-/
def check_1a799242c1e6_27 : Rule :=
  ⟨"劳动保障部门及其劳动就业机构的工作人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1a799242c1e6_27 (e : Evidence) :
    inspectCase check_1a799242c1e6_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a799242c1e6_27.situation = .yes ∧ e.responseScope check_1a799242c1e6_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a799242c1e6_27.branch e = .yes ∧
    e.record check_1a799242c1e6_27.branch check_1a799242c1e6_27.response = .yes :=
  documented_iff check_1a799242c1e6_27 e
example : tests check_1a799242c1e6_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第二十一条（节选）　不具备用工、职业介绍、职业培训主体资格，擅自招用工、从事职业介绍和职业培训的，责令停止，没收违法所得，并处以违法所得一至三倍最多不超过30000元的罚款。
责令事项及前提核对
-/
def check_3721f41a2614_21 : Rule :=
  ⟨"不具备用工、职业介绍、职业培训主体资格，擅自招用工、从事职业介绍和职业培训的", "责令停止，没收违法所得，并处以违法所得一至三倍最多不超过30000元的罚款", .rectify⟩
theorem rule_3721f41a2614_21 (e : Evidence) :
    inspectCase check_3721f41a2614_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3721f41a2614_21.situation = .yes ∧ e.responseScope check_3721f41a2614_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3721f41a2614_21.branch e = .yes ∧
    e.record check_3721f41a2614_21.branch check_3721f41a2614_21.response = .yes :=
  documented_iff check_3721f41a2614_21 e
example : tests check_3721f41a2614_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第二十二条（节选）　用人单位招用人员未按规定订立劳动合同或者订立法定条款不完备劳动合同的，责令限期改正；逾期不改的，对用人单位按每招用一人处以50元的罚款，并对法定代表人处以200元的罚款。
责令事项及前提核对
-/
def check_3721f41a2614_22 : Rule :=
  ⟨"用人单位招用人员未按规定订立劳动合同或者订立法定条款不完备劳动合同的", "责令限期改正", .rectify⟩
theorem rule_3721f41a2614_22 (e : Evidence) :
    inspectCase check_3721f41a2614_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3721f41a2614_22.situation = .yes ∧ e.responseScope check_3721f41a2614_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3721f41a2614_22.branch e = .yes ∧
    e.record check_3721f41a2614_22.branch check_3721f41a2614_22.response = .yes :=
  documented_iff check_3721f41a2614_22 e
example : tests check_3721f41a2614_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第四十九条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_bba0e05a6b9b_49 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_bba0e05a6b9b_49 (e : Evidence) :
    inspectCase check_bba0e05a6b9b_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bba0e05a6b9b_49.situation = .yes ∧ e.responseScope check_bba0e05a6b9b_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bba0e05a6b9b_49.branch e = .yes ∧
    e.record check_bba0e05a6b9b_49.branch check_bba0e05a6b9b_49.response = .yes :=
  documented_iff check_bba0e05a6b9b_49 e
example : tests check_bba0e05a6b9b_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第四十条（节选）　国家机关工作人员在房地产开发交易管理工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_0b2ce50a859b_40 : Rule :=
  ⟨"国家机关工作人员在房地产开发交易管理工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0b2ce50a859b_40 (e : Evidence) :
    inspectCase check_0b2ce50a859b_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b2ce50a859b_40.situation = .yes ∧ e.responseScope check_0b2ce50a859b_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b2ce50a859b_40.branch e = .yes ∧
    e.record check_0b2ce50a859b_40.branch check_0b2ce50a859b_40.response = .yes :=
  documented_iff check_0b2ce50a859b_40 e
example : tests check_0b2ce50a859b_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文节选
第二十条（节选）　国家工作人员在基本农田保护管理工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_9db4b5cfef9b_20 : Rule :=
  ⟨"国家工作人员在基本农田保护管理工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9db4b5cfef9b_20 (e : Evidence) :
    inspectCase check_9db4b5cfef9b_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9db4b5cfef9b_20.situation = .yes ∧ e.responseScope check_9db4b5cfef9b_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9db4b5cfef9b_20.branch e = .yes ∧
    e.record check_9db4b5cfef9b_20.branch check_9db4b5cfef9b_20.response = .yes :=
  documented_iff check_9db4b5cfef9b_20 e
example : tests check_9db4b5cfef9b_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第四十九条（节选）　各级人民政府、生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员在大气污染防治工作中，滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依据有关法律、法规追究相应责任。
处理依据转引核对
-/
def check_7174976d2d29_49 : Rule :=
  ⟨"各级人民政府、生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员在大气污染防治工作中，滥用职权、玩忽职守、徇私舞弊、弄虚作假的", "依据有关法律、法规追究相应责任", .refer⟩
theorem rule_7174976d2d29_49 (e : Evidence) :
    inspectCase check_7174976d2d29_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7174976d2d29_49.situation = .yes ∧ e.responseScope check_7174976d2d29_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7174976d2d29_49.branch e = .yes ∧
    e.record check_7174976d2d29_49.branch check_7174976d2d29_49.response = .yes :=
  documented_iff check_7174976d2d29_49 e
example : tests check_7174976d2d29_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第四十四条（节选）　适龄儿童、少年的父母或者其他监护人未按规定送其入学接受义务教育的，由乡（镇）人民政府、街道办事处或者县级教育行政部门进行批评教育，责令限期改正。
责令事项及前提核对
-/
def check_e8176409a317_44 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他监护人未按规定送其入学接受义务教育的", "由乡（镇）人民政府、街道办事处或者县级教育行政部门进行批评教育，责令限期改正", .rectify⟩
theorem rule_e8176409a317_44 (e : Evidence) :
    inspectCase check_e8176409a317_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e8176409a317_44.situation = .yes ∧ e.responseScope check_e8176409a317_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e8176409a317_44.branch e = .yes ∧
    e.record check_e8176409a317_44.branch check_e8176409a317_44.response = .yes :=
  documented_iff check_e8176409a317_44 e
example : tests check_e8176409a317_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第四十六条（节选）　县级以上人民政府及其职能部门发现下级人民政府及其职能部门，乡（镇）人民政府和城市街道办事处发现村（居）民委员会，主管部门发现企业事业单位作出的决定或者行为，违反保护妇女权益法律、法规规定的，应当及时制止或者责令改正。
责令事项及前提核对
-/
def check_8db231baf677_46 : Rule :=
  ⟨"县级以上人民政府及其职能部门发现下级人民政府及其职能部门，乡（镇）人民政府和城市街道办事处发现村（居）民委员会，主管部门发现企业事业单位作出的决定或者行为，违反保护妇女权益法律、法规规定的", "应当及时制止或者责令改正", .rectify⟩
theorem rule_8db231baf677_46 (e : Evidence) :
    inspectCase check_8db231baf677_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8db231baf677_46.situation = .yes ∧ e.responseScope check_8db231baf677_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8db231baf677_46.branch e = .yes ∧
    e.record check_8db231baf677_46.branch check_8db231baf677_46.response = .yes :=
  documented_iff check_8db231baf677_46 e
example : tests check_8db231baf677_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第三十二条（节选）　工会劳动法律监督委员会委员、监督员违反本条例规定，未履行职责或者徇私舞弊，损害职工或者用人单位合法权益的，由本级工会责令改正；情节严重的，取消其资格；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_b1b055269ebd_32 : Rule :=
  ⟨"工会劳动法律监督委员会委员、监督员违反本条例规定，未履行职责或者徇私舞弊，损害职工或者用人单位合法权益的", "由本级工会责令改正", .rectify⟩
theorem rule_b1b055269ebd_32 (e : Evidence) :
    inspectCase check_b1b055269ebd_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1b055269ebd_32.situation = .yes ∧ e.responseScope check_b1b055269ebd_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1b055269ebd_32.branch e = .yes ∧
    e.record check_b1b055269ebd_32.branch check_b1b055269ebd_32.response = .yes :=
  documented_iff check_b1b055269ebd_32 e
example : tests check_b1b055269ebd_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十九条（节选）　违反本条例规定的其他行为，本条例未作处罚规定的，依照有关法律、行政法规的规定予以处罚。
处理依据转引核对
-/
def check_5ef6de54a6c4_39 : Rule :=
  ⟨"违反本条例规定的其他行为，本条例未作处罚规定的", "依照有关法律、行政法规的规定予以处罚", .refer⟩
theorem rule_5ef6de54a6c4_39 (e : Evidence) :
    inspectCase check_5ef6de54a6c4_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ef6de54a6c4_39.situation = .yes ∧ e.responseScope check_5ef6de54a6c4_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ef6de54a6c4_39.branch e = .yes ∧
    e.record check_5ef6de54a6c4_39.branch check_5ef6de54a6c4_39.response = .yes :=
  documented_iff check_5ef6de54a6c4_39 e
example : tests check_5ef6de54a6c4_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第四十条（节选）　违反本条例的行为构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_5ef6de54a6c4_40 : Rule :=
  ⟨"违反本条例的行为构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_5ef6de54a6c4_40 (e : Evidence) :
    inspectCase check_5ef6de54a6c4_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ef6de54a6c4_40.situation = .yes ∧ e.responseScope check_5ef6de54a6c4_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ef6de54a6c4_40.branch e = .yes ∧
    e.record check_5ef6de54a6c4_40.branch check_5ef6de54a6c4_40.response = .yes :=
  documented_iff check_5ef6de54a6c4_40 e
example : tests check_5ef6de54a6c4_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第二十二条（节选）　违反本条例规定的其他行为，本条例未作处罚规定的，依照有关法律、行政法规的规定予以处罚。
处理依据转引核对
-/
def check_573adf6dec53_22 : Rule :=
  ⟨"违反本条例规定的其他行为，本条例未作处罚规定的", "依照有关法律、行政法规的规定予以处罚", .refer⟩
theorem rule_573adf6dec53_22 (e : Evidence) :
    inspectCase check_573adf6dec53_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_573adf6dec53_22.situation = .yes ∧ e.responseScope check_573adf6dec53_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_573adf6dec53_22.branch e = .yes ∧
    e.record check_573adf6dec53_22.branch check_573adf6dec53_22.response = .yes :=
  documented_iff check_573adf6dec53_22 e
example : tests check_573adf6dec53_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第三十三条（节选）　违反本条例规定，触犯刑律构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_082ac1a05497_33 : Rule :=
  ⟨"违反本条例规定，触犯刑律构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_082ac1a05497_33 (e : Evidence) :
    inspectCase check_082ac1a05497_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_082ac1a05497_33.situation = .yes ∧ e.responseScope check_082ac1a05497_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_082ac1a05497_33.branch e = .yes ∧
    e.record check_082ac1a05497_33.branch check_082ac1a05497_33.response = .yes :=
  documented_iff check_082ac1a05497_33 e
example : tests check_082ac1a05497_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十六条（节选）　违反本条例第二十二条、第二十三条、第二十四条、第二十五条规定的，依照《中华人民共和国自然保护区条例》的规定予以处罚。
处理依据转引核对
-/
def check_073a43434952_26 : Rule :=
  ⟨"违反本条例第二十二条、第二十三条、第二十四条、第二十五条规定的", "依照《中华人民共和国自然保护区条例》的规定予以处罚", .refer⟩
theorem rule_073a43434952_26 (e : Evidence) :
    inspectCase check_073a43434952_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_073a43434952_26.situation = .yes ∧ e.responseScope check_073a43434952_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_073a43434952_26.branch e = .yes ∧
    e.record check_073a43434952_26.branch check_073a43434952_26.response = .yes :=
  documented_iff check_073a43434952_26 e
example : tests check_073a43434952_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十七条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_073a43434952_27 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_073a43434952_27 (e : Evidence) :
    inspectCase check_073a43434952_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_073a43434952_27.situation = .yes ∧ e.responseScope check_073a43434952_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_073a43434952_27.branch e = .yes ∧
    e.record check_073a43434952_27.branch check_073a43434952_27.response = .yes :=
  documented_iff check_073a43434952_27 e
example : tests check_073a43434952_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第三十条（节选）　违反本条例规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_073a43434952_30 : Rule :=
  ⟨"违反本条例规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_073a43434952_30 (e : Evidence) :
    inspectCase check_073a43434952_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_073a43434952_30.situation = .yes ∧ e.responseScope check_073a43434952_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_073a43434952_30.branch e = .yes ∧
    e.record check_073a43434952_30.branch check_073a43434952_30.response = .yes :=
  documented_iff check_073a43434952_30 e
example : tests check_073a43434952_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第四十一条（节选）　各级人民政府、民政部门或者其他国家机关的工作人员，对违反本办法行为的举报和反映，未及时受理或者依法查处，造成严重后果的，依法追究法律责任。
追责前提及认定核对
-/
def check_b17795a7fa49_41 : Rule :=
  ⟨"各级人民政府、民政部门或者其他国家机关的工作人员，对违反本办法行为的举报和反映，未及时受理或者依法查处，造成严重后果的", "依法追究法律责任", .liability⟩
theorem rule_b17795a7fa49_41 (e : Evidence) :
    inspectCase check_b17795a7fa49_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b17795a7fa49_41.situation = .yes ∧ e.responseScope check_b17795a7fa49_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b17795a7fa49_41.branch e = .yes ∧
    e.record check_b17795a7fa49_41.branch check_b17795a7fa49_41.response = .yes :=
  documented_iff check_b17795a7fa49_41 e
example : tests check_b17795a7fa49_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第四十三条（节选）　违反本条例其他规定的，依照有关法律、法规予以处罚。
处理依据转引核对
-/
def check_728fa0ad8392_43 : Rule :=
  ⟨"违反本条例其他规定的", "依照有关法律、法规予以处罚", .refer⟩
theorem rule_728fa0ad8392_43 (e : Evidence) :
    inspectCase check_728fa0ad8392_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_728fa0ad8392_43.situation = .yes ∧ e.responseScope check_728fa0ad8392_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_728fa0ad8392_43.branch e = .yes ∧
    e.record check_728fa0ad8392_43.branch check_728fa0ad8392_43.response = .yes :=
  documented_iff check_728fa0ad8392_43 e
example : tests check_728fa0ad8392_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第五十八条（节选）　档案服务企业因违反《中华人民共和国档案法》和《中华人民共和国档案法实施条例》规定受到行政处罚的，行政处罚信息依照有关法律、行政法规的规定予以公示。
处罚条件及认定核对
-/
def check_771023c484ae_58 : Rule :=
  ⟨"档案服务企业因违反《中华人民共和国档案法》和《中华人民共和国档案法实施条例》规定受到行政处罚的", "行政处罚信息依照有关法律、行政法规的规定予以公示", .impose⟩
theorem rule_771023c484ae_58 (e : Evidence) :
    inspectCase check_771023c484ae_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_771023c484ae_58.situation = .yes ∧ e.responseScope check_771023c484ae_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_771023c484ae_58.branch e = .yes ∧
    e.record check_771023c484ae_58.branch check_771023c484ae_58.response = .yes :=
  documented_iff check_771023c484ae_58 e
example : tests check_771023c484ae_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第三十七条（节选）　违反本条例第十八条第一款、第二十七条第一款、第三十一条规定的，依照有关法律、法规处罚；造成损失的，依法承担赔偿责任。
处理依据转引核对
-/
def check_92400f06f3dc_37 : Rule :=
  ⟨"违反本条例第十八条第一款、第二十七条第一款、第三十一条规定的", "依照有关法律、法规处罚", .refer⟩
theorem rule_92400f06f3dc_37 (e : Evidence) :
    inspectCase check_92400f06f3dc_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92400f06f3dc_37.situation = .yes ∧ e.responseScope check_92400f06f3dc_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92400f06f3dc_37.branch e = .yes ∧
    e.record check_92400f06f3dc_37.branch check_92400f06f3dc_37.response = .yes :=
  documented_iff check_92400f06f3dc_37 e
example : tests check_92400f06f3dc_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第四十五条（节选）　国家工作人员在林业管理工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_92400f06f3dc_45 : Rule :=
  ⟨"国家工作人员在林业管理工作中玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_92400f06f3dc_45 (e : Evidence) :
    inspectCase check_92400f06f3dc_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92400f06f3dc_45.situation = .yes ∧ e.responseScope check_92400f06f3dc_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92400f06f3dc_45.branch e = .yes ∧
    e.record check_92400f06f3dc_45.branch check_92400f06f3dc_45.response = .yes :=
  documented_iff check_92400f06f3dc_45 e
example : tests check_92400f06f3dc_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第五十条（节选）　违反本条例规定的其他行为，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_329dec0875f5_50 : Rule :=
  ⟨"违反本条例规定的其他行为", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_329dec0875f5_50 (e : Evidence) :
    inspectCase check_329dec0875f5_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_329dec0875f5_50.situation = .yes ∧ e.responseScope check_329dec0875f5_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_329dec0875f5_50.branch e = .yes ∧
    e.record check_329dec0875f5_50.branch check_329dec0875f5_50.response = .yes :=
  documented_iff check_329dec0875f5_50 e
example : tests check_329dec0875f5_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第三十条（节选）　违反本条例第二十二条规定的，由县级人民政府民政部门或者乡级人民政府责令改正。
责令事项及前提核对
-/
def check_4491ad461c80_30 : Rule :=
  ⟨"违反本条例第二十二条规定的", "由县级人民政府民政部门或者乡级人民政府责令改正", .rectify⟩
theorem rule_4491ad461c80_30 (e : Evidence) :
    inspectCase check_4491ad461c80_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4491ad461c80_30.situation = .yes ∧ e.responseScope check_4491ad461c80_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4491ad461c80_30.branch e = .yes ∧
    e.record check_4491ad461c80_30.branch check_4491ad461c80_30.response = .yes :=
  documented_iff check_4491ad461c80_30 e
example : tests check_4491ad461c80_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第五十一条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_bbc689f75d0d_51 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_bbc689f75d0d_51 (e : Evidence) :
    inspectCase check_bbc689f75d0d_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbc689f75d0d_51.situation = .yes ∧ e.responseScope check_bbc689f75d0d_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbc689f75d0d_51.branch e = .yes ∧
    e.record check_bbc689f75d0d_51.branch check_bbc689f75d0d_51.response = .yes :=
  documented_iff check_bbc689f75d0d_51 e
example : tests check_bbc689f75d0d_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第四十二条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_f9edccf1ee61_42 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_f9edccf1ee61_42 (e : Evidence) :
    inspectCase check_f9edccf1ee61_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9edccf1ee61_42.situation = .yes ∧ e.responseScope check_f9edccf1ee61_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9edccf1ee61_42.branch e = .yes ∧
    e.record check_f9edccf1ee61_42.branch check_f9edccf1ee61_42.response = .yes :=
  documented_iff check_f9edccf1ee61_42 e
example : tests check_f9edccf1ee61_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第三十四条（节选）　水行政主管部门或者其他有关行政主管部门及其工作人员，玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_abd02babb14d_34 : Rule :=
  ⟨"水行政主管部门或者其他有关行政主管部门及其工作人员，玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_abd02babb14d_34 (e : Evidence) :
    inspectCase check_abd02babb14d_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abd02babb14d_34.situation = .yes ∧ e.responseScope check_abd02babb14d_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abd02babb14d_34.branch e = .yes ∧
    e.record check_abd02babb14d_34.branch check_abd02babb14d_34.response = .yes :=
  documented_iff check_abd02babb14d_34 e
example : tests check_abd02babb14d_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第十六条（节选）　经营者在保险公司投保的商品或者服务给消费者造成损害的，由经营者直接赔偿消费者的损失；消费者也可以直接向保险公司索赔。
赔偿和致损归属核对
-/
def check_213c6e873c81_16 : Rule :=
  ⟨"经营者在保险公司投保的商品或者服务给消费者造成损害的", "由经营者直接赔偿消费者的损失", .compensate⟩
theorem rule_213c6e873c81_16 (e : Evidence) :
    inspectCase check_213c6e873c81_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_213c6e873c81_16.situation = .yes ∧ e.responseScope check_213c6e873c81_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_213c6e873c81_16.branch e = .yes ∧
    e.record check_213c6e873c81_16.branch check_213c6e873c81_16.response = .yes :=
  documented_iff check_213c6e873c81_16 e
example : tests check_213c6e873c81_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第五十条（节选）　行政部门和消费者协会的工作人员玩忽职守、徇私舞弊、滥用职权，构成犯罪的，依法追究刑事责任；不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_213c6e873c81_50 : Rule :=
  ⟨"行政部门和消费者协会的工作人员玩忽职守、徇私舞弊、滥用职权，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_213c6e873c81_50 (e : Evidence) :
    inspectCase check_213c6e873c81_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_213c6e873c81_50.situation = .yes ∧ e.responseScope check_213c6e873c81_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_213c6e873c81_50.branch e = .yes ∧
    e.record check_213c6e873c81_50.branch check_213c6e873c81_50.response = .yes :=
  documented_iff check_213c6e873c81_50 e
example : tests check_213c6e873c81_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第五十二条（节选）　违反本条例其他规定的，依照相关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_2d2efe5c1d31_52 : Rule :=
  ⟨"违反本条例其他规定的", "依照相关法律、法规的规定予以处罚", .refer⟩
theorem rule_2d2efe5c1d31_52 (e : Evidence) :
    inspectCase check_2d2efe5c1d31_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d2efe5c1d31_52.situation = .yes ∧ e.responseScope check_2d2efe5c1d31_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d2efe5c1d31_52.branch e = .yes ∧
    e.record check_2d2efe5c1d31_52.branch check_2d2efe5c1d31_52.response = .yes :=
  documented_iff check_2d2efe5c1d31_52 e
example : tests check_2d2efe5c1d31_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第四十五条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_2acda9c27ecf_45 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_2acda9c27ecf_45 (e : Evidence) :
    inspectCase check_2acda9c27ecf_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2acda9c27ecf_45.situation = .yes ∧ e.responseScope check_2acda9c27ecf_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2acda9c27ecf_45.branch e = .yes ∧
    e.record check_2acda9c27ecf_45.branch check_2acda9c27ecf_45.response = .yes :=
  documented_iff check_2acda9c27ecf_45 e
example : tests check_2acda9c27ecf_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第五十一条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_b9e686adc1df_51 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_b9e686adc1df_51 (e : Evidence) :
    inspectCase check_b9e686adc1df_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9e686adc1df_51.situation = .yes ∧ e.responseScope check_b9e686adc1df_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9e686adc1df_51.branch e = .yes ∧
    e.record check_b9e686adc1df_51.branch check_b9e686adc1df_51.response = .yes :=
  documented_iff check_b9e686adc1df_51 e
example : tests check_b9e686adc1df_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第三十条（节选）　公民不遵守本条例有关规定，造成后果的，依法赔偿损失或者承担法律责任。
赔偿和致损归属核对
-/
def check_7782c8f83ee5_30 : Rule :=
  ⟨"公民不遵守本条例有关规定，造成后果的", "依法赔偿损失或者承担法律责任", .compensate⟩
theorem rule_7782c8f83ee5_30 (e : Evidence) :
    inspectCase check_7782c8f83ee5_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7782c8f83ee5_30.situation = .yes ∧ e.responseScope check_7782c8f83ee5_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7782c8f83ee5_30.branch e = .yes ∧
    e.record check_7782c8f83ee5_30.branch check_7782c8f83ee5_30.response = .yes :=
  documented_iff check_7782c8f83ee5_30 e
example : tests check_7782c8f83ee5_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第二十四条（节选）　施工单位和生产者违反本条例第十六条第二款规定的，依据文物保护法的有关规定进行处罚。
处理依据转引核对
-/
def check_74fbb3b67dc7_24 : Rule :=
  ⟨"施工单位和生产者违反本条例第十六条第二款规定的", "依据文物保护法的有关规定进行处罚", .refer⟩
theorem rule_74fbb3b67dc7_24 (e : Evidence) :
    inspectCase check_74fbb3b67dc7_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74fbb3b67dc7_24.situation = .yes ∧ e.responseScope check_74fbb3b67dc7_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74fbb3b67dc7_24.branch e = .yes ∧
    e.record check_74fbb3b67dc7_24.branch check_74fbb3b67dc7_24.response = .yes :=
  documented_iff check_74fbb3b67dc7_24 e
example : tests check_74fbb3b67dc7_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第九条（节选）　逾期不答复的，按拒报统计资料处理。
处理依据转引核对
-/
def check_db7f0d5d78cf_9 : Rule :=
  ⟨"逾期不答复的", "按拒报统计资料处理", .refer⟩
theorem rule_db7f0d5d78cf_9 (e : Evidence) :
    inspectCase check_db7f0d5d78cf_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db7f0d5d78cf_9.situation = .yes ∧ e.responseScope check_db7f0d5d78cf_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db7f0d5d78cf_9.branch e = .yes ∧
    e.record check_db7f0d5d78cf_9.branch check_db7f0d5d78cf_9.response = .yes :=
  documented_iff check_db7f0d5d78cf_9 e
example : tests check_db7f0d5d78cf_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第二十二条（节选）　违反本条例规定的其他行为，本条例未作处罚规定的，依照有关法律、行政法规的规定予以处罚。
处理依据转引核对
-/
def check_db7f0d5d78cf_22 : Rule :=
  ⟨"违反本条例规定的其他行为，本条例未作处罚规定的", "依照有关法律、行政法规的规定予以处罚", .refer⟩
theorem rule_db7f0d5d78cf_22 (e : Evidence) :
    inspectCase check_db7f0d5d78cf_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db7f0d5d78cf_22.situation = .yes ∧ e.responseScope check_db7f0d5d78cf_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db7f0d5d78cf_22.branch e = .yes ∧
    e.record check_db7f0d5d78cf_22.branch check_db7f0d5d78cf_22.response = .yes :=
  documented_iff check_db7f0d5d78cf_22 e
example : tests check_db7f0d5d78cf_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第二十二条（节选）　职业技能鉴定工作人员在职业技能鉴定工作中弄虚作假、滥用取权、索贿受贿、玩忽职守、徇私舞弊构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由主管部门给予行政处分或者由发证机关吊销其资格证书。
追责前提及认定核对
-/
def check_e4a7f96d9fec_22 : Rule :=
  ⟨"职业技能鉴定工作人员在职业技能鉴定工作中弄虚作假、滥用取权、索贿受贿、玩忽职守、徇私舞弊构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e4a7f96d9fec_22 (e : Evidence) :
    inspectCase check_e4a7f96d9fec_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4a7f96d9fec_22.situation = .yes ∧ e.responseScope check_e4a7f96d9fec_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4a7f96d9fec_22.branch e = .yes ∧
    e.record check_e4a7f96d9fec_22.branch check_e4a7f96d9fec_22.response = .yes :=
  documented_iff check_e4a7f96d9fec_22 e
example : tests check_e4a7f96d9fec_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第二十八条（节选）　在职业教育活动中违反《中华人民共和国教育法》规定的，按照《中华人民共和国教育法》和有关法律法规进行处罚。
处理依据转引核对
-/
def check_89cfef37425b_28 : Rule :=
  ⟨"在职业教育活动中违反《中华人民共和国教育法》规定的", "按照《中华人民共和国教育法》和有关法律法规进行处罚", .refer⟩
theorem rule_89cfef37425b_28 (e : Evidence) :
    inspectCase check_89cfef37425b_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89cfef37425b_28.situation = .yes ∧ e.responseScope check_89cfef37425b_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89cfef37425b_28.branch e = .yes ∧
    e.record check_89cfef37425b_28.branch check_89cfef37425b_28.response = .yes :=
  documented_iff check_89cfef37425b_28 e
example : tests check_89cfef37425b_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第四十三条（节选）　用人单位违反本条例第二十五条第一款规定，不为职工办理社会保险或者不足额缴纳社会保险费的，由劳动保障行政部门依照有关法律、法规的规定予以处罚；逾期拒不缴纳社会保险费的，由劳动保障行政部门或者税务机关申请人民法院强制征缴。
处罚条件及认定核对
-/
def check_64f566872831_43 : Rule :=
  ⟨"用人单位违反本条例第二十五条第一款规定，不为职工办理社会保险或者不足额缴纳社会保险费的", "由劳动保障行政部门依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_64f566872831_43 (e : Evidence) :
    inspectCase check_64f566872831_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64f566872831_43.situation = .yes ∧ e.responseScope check_64f566872831_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64f566872831_43.branch e = .yes ∧
    e.record check_64f566872831_43.branch check_64f566872831_43.response = .yes :=
  documented_iff check_64f566872831_43 e
example : tests check_64f566872831_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第四十一条（节选）　违反本条例其他规定的，依照相关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_a9c82b6ba4c4_41 : Rule :=
  ⟨"违反本条例其他规定的", "依照相关法律、法规的规定予以处罚", .refer⟩
theorem rule_a9c82b6ba4c4_41 (e : Evidence) :
    inspectCase check_a9c82b6ba4c4_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a9c82b6ba4c4_41.situation = .yes ∧ e.responseScope check_a9c82b6ba4c4_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a9c82b6ba4c4_41.branch e = .yes ∧
    e.record check_a9c82b6ba4c4_41.branch check_a9c82b6ba4c4_41.response = .yes :=
  documented_iff check_a9c82b6ba4c4_41 e
example : tests check_a9c82b6ba4c4_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第五十条（节选）　交通运输行政主管部门和道路运输管理机构的工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_6110da471c08_50 : Rule :=
  ⟨"交通运输行政主管部门和道路运输管理机构的工作人员玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_6110da471c08_50 (e : Evidence) :
    inspectCase check_6110da471c08_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6110da471c08_50.situation = .yes ∧ e.responseScope check_6110da471c08_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6110da471c08_50.branch e = .yes ∧
    e.record check_6110da471c08_50.branch check_6110da471c08_50.response = .yes :=
  documented_iff check_6110da471c08_50 e
example : tests check_6110da471c08_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第四十九条（节选）　违反本条例规定的其他行为，依照国家有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_5332dcce0624_49 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照国家有关法律、法规的规定处罚", .refer⟩
theorem rule_5332dcce0624_49 (e : Evidence) :
    inspectCase check_5332dcce0624_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5332dcce0624_49.situation = .yes ∧ e.responseScope check_5332dcce0624_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5332dcce0624_49.branch e = .yes ∧
    e.record check_5332dcce0624_49.branch check_5332dcce0624_49.response = .yes :=
  documented_iff check_5332dcce0624_49 e
example : tests check_5332dcce0624_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第四十三条（节选）　铁路运输企业违反本条例规定，未依法履行铁路安全生产主体责任的，按照有关法律、法规规定处理。
处理依据转引核对
-/
def check_89d26a5e34bd_43 : Rule :=
  ⟨"铁路运输企业违反本条例规定，未依法履行铁路安全生产主体责任的", "按照有关法律、法规规定处理", .refer⟩
theorem rule_89d26a5e34bd_43 (e : Evidence) :
    inspectCase check_89d26a5e34bd_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89d26a5e34bd_43.situation = .yes ∧ e.responseScope check_89d26a5e34bd_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89d26a5e34bd_43.branch e = .yes ∧
    e.record check_89d26a5e34bd_43.branch check_89d26a5e34bd_43.response = .yes :=
  documented_iff check_89d26a5e34bd_43 e
example : tests check_89d26a5e34bd_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第三十条（节选）　县级以上人民政府水行政主管部门及有关部门的工作人员玩忽职守，滥用职权，徇私舞弊，截留、挪用防汛抗洪和救灾资金、物资，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_2ad8874db37a_30 : Rule :=
  ⟨"县级以上人民政府水行政主管部门及有关部门的工作人员玩忽职守，滥用职权，徇私舞弊，截留、挪用防汛抗洪和救灾资金、物资，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2ad8874db37a_30 (e : Evidence) :
    inspectCase check_2ad8874db37a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ad8874db37a_30.situation = .yes ∧ e.responseScope check_2ad8874db37a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ad8874db37a_30.branch e = .yes ∧
    e.record check_2ad8874db37a_30.branch check_2ad8874db37a_30.response = .yes :=
  documented_iff check_2ad8874db37a_30 e
example : tests check_2ad8874db37a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第四十九条（节选）　学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责，或者虐待、歧视未成年人的，由教育行政等部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_ad2cf94bfbcd_49 : Rule :=
  ⟨"学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责，或者虐待、歧视未成年人的", "由教育行政等部门责令改正，通报批评", .rectify⟩
theorem rule_ad2cf94bfbcd_49 (e : Evidence) :
    inspectCase check_ad2cf94bfbcd_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad2cf94bfbcd_49.situation = .yes ∧ e.responseScope check_ad2cf94bfbcd_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad2cf94bfbcd_49.branch e = .yes ∧
    e.record check_ad2cf94bfbcd_49.branch check_ad2cf94bfbcd_49.response = .yes :=
  documented_iff check_ad2cf94bfbcd_49 e
example : tests check_ad2cf94bfbcd_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第五十条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_4527826d65d0_50 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_4527826d65d0_50 (e : Evidence) :
    inspectCase check_4527826d65d0_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4527826d65d0_50.situation = .yes ∧ e.responseScope check_4527826d65d0_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4527826d65d0_50.branch e = .yes ∧
    e.record check_4527826d65d0_50.branch check_4527826d65d0_50.response = .yes :=
  documented_iff check_4527826d65d0_50 e
example : tests check_4527826d65d0_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
