import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五十六条（节选）　市和区中医药主管部门及其他有关部门未履行本条例规定职责的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_fe8bfe3d2452_56 : Rule :=
  ⟨"市和区中医药主管部门及其他有关部门未履行本条例规定职责的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_fe8bfe3d2452_56 (e : Evidence) :
    inspectCase check_fe8bfe3d2452_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe8bfe3d2452_56.situation = .yes ∧ e.responseScope check_fe8bfe3d2452_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe8bfe3d2452_56.branch e = .yes ∧
    e.record check_fe8bfe3d2452_56.branch check_fe8bfe3d2452_56.response = .yes :=
  documented_iff check_fe8bfe3d2452_56 e
example : tests check_fe8bfe3d2452_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五十七条（节选）　违反本条例规定，擅自合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_fe8bfe3d2452_57 : Rule :=
  ⟨"违反本条例规定，擅自合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_fe8bfe3d2452_57 (e : Evidence) :
    inspectCase check_fe8bfe3d2452_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe8bfe3d2452_57.situation = .yes ∧ e.responseScope check_fe8bfe3d2452_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe8bfe3d2452_57.branch e = .yes ∧
    e.record check_fe8bfe3d2452_57.branch check_fe8bfe3d2452_57.response = .yes :=
  documented_iff check_fe8bfe3d2452_57 e
example : tests check_fe8bfe3d2452_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第二十三条（节选）　违反本条例规定，组织实施人工影响天气作业，造成安全事故的，对有关主管机构的负责人、直接负责的主管人员和其他直接责任人员，依照国家和本市有关规定予以处理。
明示条件分句·处理依据转引核对
-/
def check_f6cb13ad1e55_23 : Rule :=
  ⟨"违反本条例规定，组织实施人工影响天气作业，造成安全事故的", "对有关主管机构的负责人、直接负责的主管人员和其他直接责任人员，依照国家和本市有关规定予以处理", .refer⟩
theorem rule_f6cb13ad1e55_23 (e : Evidence) :
    inspectCase check_f6cb13ad1e55_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f6cb13ad1e55_23.situation = .yes ∧ e.responseScope check_f6cb13ad1e55_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f6cb13ad1e55_23.branch e = .yes ∧
    e.record check_f6cb13ad1e55_23.branch check_f6cb13ad1e55_23.response = .yes :=
  documented_iff check_f6cb13ad1e55_23 e
example : tests check_f6cb13ad1e55_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第十八条（节选）　依法应当由市人大常委会讨论、决定的重大事项，有关国家机关超越法定职权擅自作出决定的，市人大常委会责令该机关自行撤销或者依法予以撤销。
明示条件分句·责令事项及前提核对
-/
def check_d4c2df3fc5cd_18 : Rule :=
  ⟨"依法应当由市人大常委会讨论、决定的重大事项，有关国家机关超越法定职权擅自作出决定的", "市人大常委会责令该机关自行撤销或者依法予以撤销", .rectify⟩
theorem rule_d4c2df3fc5cd_18 (e : Evidence) :
    inspectCase check_d4c2df3fc5cd_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4c2df3fc5cd_18.situation = .yes ∧ e.responseScope check_d4c2df3fc5cd_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4c2df3fc5cd_18.branch e = .yes ∧
    e.record check_d4c2df3fc5cd_18.branch check_d4c2df3fc5cd_18.response = .yes :=
  documented_iff check_d4c2df3fc5cd_18 e
example : tests check_d4c2df3fc5cd_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第三十条（节选）　企业违反本条例规定，无正当理由降低协商代表工资、福利待遇的，由劳动行政部门责令企业补发其应得的工资、福利待遇。
明示条件分句·责令事项及前提核对
-/
def check_47fa301e08d2_30 : Rule :=
  ⟨"企业违反本条例规定，无正当理由降低协商代表工资、福利待遇的", "由劳动行政部门责令企业补发其应得的工资、福利待遇", .rectify⟩
theorem rule_47fa301e08d2_30 (e : Evidence) :
    inspectCase check_47fa301e08d2_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47fa301e08d2_30.situation = .yes ∧ e.responseScope check_47fa301e08d2_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47fa301e08d2_30.branch e = .yes ∧
    e.record check_47fa301e08d2_30.branch check_47fa301e08d2_30.response = .yes :=
  documented_iff check_47fa301e08d2_30 e
example : tests check_47fa301e08d2_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第二十一条（节选）　对在任期内的职工代表、职工董事和职工监事，企业无正当理由降低劳动报酬的，由劳动保障部门责令补发应得的劳动报酬；
明示条件分句·责令事项及前提核对
-/
def check_4b0d181c5d4e_21 : Rule :=
  ⟨"对在任期内的职工代表、职工董事和职工监事，企业无正当理由降低劳动报酬的", "由劳动保障部门责令补发应得的劳动报酬", .rectify⟩
theorem rule_4b0d181c5d4e_21 (e : Evidence) :
    inspectCase check_4b0d181c5d4e_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b0d181c5d4e_21.situation = .yes ∧ e.responseScope check_4b0d181c5d4e_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b0d181c5d4e_21.branch e = .yes ∧
    e.record check_4b0d181c5d4e_21.branch check_4b0d181c5d4e_21.response = .yes :=
  documented_iff check_4b0d181c5d4e_21 e
example : tests check_4b0d181c5d4e_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第三十四条（节选）　违反本条例行为，给公园造成财产损失的，违法行为人应当承担赔偿责任，由公园管理机构按损害程度和赔偿标准要求赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_f36e820925ef_34 : Rule :=
  ⟨"违反本条例行为，给公园造成财产损失的", "违法行为人应当承担赔偿责任，由公园管理机构按损害程度和赔偿标准要求赔偿", .compensate⟩
theorem rule_f36e820925ef_34 (e : Evidence) :
    inspectCase check_f36e820925ef_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f36e820925ef_34.situation = .yes ∧ e.responseScope check_f36e820925ef_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f36e820925ef_34.branch e = .yes ∧
    e.record check_f36e820925ef_34.branch check_f36e820925ef_34.response = .yes :=
  documented_iff check_f36e820925ef_34 e
example : tests check_f36e820925ef_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第二十条（节选）　公民的合法权益因受到养犬妨碍、侵害或者正常生活受到干扰、影响而发生纠纷的，当事人可以向人民调解委员会申请调解，可以依照法律规定请求停止侵害、排除妨碍、消除影响或者要求赔偿，也可以向公安机关举报。
明示条件分句·赔偿和致损归属核对
-/
def check_47538edad17c_20 : Rule :=
  ⟨"公民的合法权益因受到养犬妨碍、侵害或者正常生活受到干扰、影响而发生纠纷的", "当事人可以向人民调解委员会申请调解，可以依照法律规定请求停止侵害、排除妨碍、消除影响或者要求赔偿，也可以向公安机关举报", .compensate⟩
theorem rule_47538edad17c_20 (e : Evidence) :
    inspectCase check_47538edad17c_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47538edad17c_20.situation = .yes ∧ e.responseScope check_47538edad17c_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47538edad17c_20.branch e = .yes ∧
    e.record check_47538edad17c_20.branch check_47538edad17c_20.response = .yes :=
  documented_iff check_47538edad17c_20 e
example : tests check_47538edad17c_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第七十四条（节选）　违反本条例规定，构成违反治安管理行为的，依法给予治安管理处罚；
明示条件分句·处罚条件及认定核对
-/
def check_1be1187dbca8_74 : Rule :=
  ⟨"违反本条例规定，构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_1be1187dbca8_74 (e : Evidence) :
    inspectCase check_1be1187dbca8_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1be1187dbca8_74.situation = .yes ∧ e.responseScope check_1be1187dbca8_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1be1187dbca8_74.branch e = .yes ∧
    e.record check_1be1187dbca8_74.branch check_1be1187dbca8_74.response = .yes :=
  documented_iff check_1be1187dbca8_74 e
example : tests check_1be1187dbca8_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第三十四条（节选）　违反本条例规定，医疗机构未制定医疗纠纷处置预案的，由其执业登记的卫生行政部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_d66391822e46_34 : Rule :=
  ⟨"违反本条例规定，医疗机构未制定医疗纠纷处置预案的", "由其执业登记的卫生行政部门责令改正", .rectify⟩
theorem rule_d66391822e46_34 (e : Evidence) :
    inspectCase check_d66391822e46_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d66391822e46_34.situation = .yes ∧ e.responseScope check_d66391822e46_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d66391822e46_34.branch e = .yes ∧
    e.record check_d66391822e46_34.branch check_d66391822e46_34.response = .yes :=
  documented_iff check_d66391822e46_34 e
example : tests check_d66391822e46_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十五条（节选）　医院违反本条例规定，未履行安全秩序管理职责的，由卫生计生行政部门或者其他有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_2fec6f709158_25 : Rule :=
  ⟨"医院违反本条例规定，未履行安全秩序管理职责的", "由卫生计生行政部门或者其他有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_2fec6f709158_25 (e : Evidence) :
    inspectCase check_2fec6f709158_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2fec6f709158_25.situation = .yes ∧ e.responseScope check_2fec6f709158_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2fec6f709158_25.branch e = .yes ∧
    e.record check_2fec6f709158_25.branch check_2fec6f709158_25.response = .yes :=
  documented_iff check_2fec6f709158_25 e
example : tests check_2fec6f709158_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第四十二条（节选）　违反本条例第十一条第二款、第十七条第二款规定，对符合规定的商品房准许交付使用、销售许可或者所有权初始登记的申请，未按期核发、拒不核发许可证或者进行登记的，对直接责任人员由其所在单位或者上级主管部门给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_9e9379235293_42 : Rule :=
  ⟨"违反本条例第十一条第二款、第十七条第二款规定，对符合规定的商品房准许交付使用、销售许可或者所有权初始登记的申请，未按期核发、拒不核发许可证或者进行登记的", "对直接责任人员由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_9e9379235293_42 (e : Evidence) :
    inspectCase check_9e9379235293_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9e9379235293_42.situation = .yes ∧ e.responseScope check_9e9379235293_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9e9379235293_42.branch e = .yes ∧
    e.record check_9e9379235293_42.branch check_9e9379235293_42.response = .yes :=
  documented_iff check_9e9379235293_42 e
example : tests check_9e9379235293_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第三十七条（节选）　对拒绝、阻碍行政管理部门工作人员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b45572ad6059_37 : Rule :=
  ⟨"对拒绝、阻碍行政管理部门工作人员依法执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_b45572ad6059_37 (e : Evidence) :
    inspectCase check_b45572ad6059_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b45572ad6059_37.situation = .yes ∧ e.responseScope check_b45572ad6059_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b45572ad6059_37.branch e = .yes ∧
    e.record check_b45572ad6059_37.branch check_b45572ad6059_37.response = .yes :=
  documented_iff check_b45572ad6059_37 e
example : tests check_b45572ad6059_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第七十九条（节选）　违反本条例规定，侵犯农村村民依法取得的宅基地权益的，责令限期改正，对有关责任单位通报批评、给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_a4b35057b5bb_79 : Rule :=
  ⟨"违反本条例规定，侵犯农村村民依法取得的宅基地权益的", "责令限期改正，对有关责任单位通报批评、给予警告", .impose⟩
theorem rule_a4b35057b5bb_79 (e : Evidence) :
    inspectCase check_a4b35057b5bb_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a4b35057b5bb_79.situation = .yes ∧ e.responseScope check_a4b35057b5bb_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a4b35057b5bb_79.branch e = .yes ∧
    e.record check_a4b35057b5bb_79.branch check_a4b35057b5bb_79.response = .yes :=
  documented_iff check_a4b35057b5bb_79 e
example : tests check_a4b35057b5bb_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四十三条（节选）　教育、人力资源和社会保障、公安、卫生健康、市场监管、城市管理等有关行政部门及其工作人员，不履行法律、法规、规章规定的学校安全管理职责的，由其上级主管部门或者所在单位责令其履行职责；
明示条件分句·责令事项及前提核对
-/
def check_3812ede41d41_43 : Rule :=
  ⟨"教育、人力资源和社会保障、公安、卫生健康、市场监管、城市管理等有关行政部门及其工作人员，不履行法律、法规、规章规定的学校安全管理职责的", "由其上级主管部门或者所在单位责令其履行职责", .rectify⟩
theorem rule_3812ede41d41_43 (e : Evidence) :
    inspectCase check_3812ede41d41_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3812ede41d41_43.situation = .yes ∧ e.responseScope check_3812ede41d41_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3812ede41d41_43.branch e = .yes ∧
    e.record check_3812ede41d41_43.branch check_3812ede41d41_43.response = .yes :=
  documented_iff check_3812ede41d41_43 e
example : tests check_3812ede41d41_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第四十八条（节选）　建设、勘察、设计、施工、工程监理单位的工作人员因调动工作、退休等原因离开该单位后，被发现在该单位工作期间违反国家和本市有关建设工程质量管理规定，造成重大工程质量事故的，仍应当依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_300eb0c46c61_48 : Rule :=
  ⟨"建设、勘察、设计、施工、工程监理单位的工作人员因调动工作、退休等原因离开该单位后，被发现在该单位工作期间违反国家和本市有关建设工程质量管理规定，造成重大工程质量事故的", "仍应当依法追究法律责任", .liability⟩
theorem rule_300eb0c46c61_48 (e : Evidence) :
    inspectCase check_300eb0c46c61_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_300eb0c46c61_48.situation = .yes ∧ e.responseScope check_300eb0c46c61_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_300eb0c46c61_48.branch e = .yes ∧
    e.record check_300eb0c46c61_48.branch check_300eb0c46c61_48.response = .yes :=
  documented_iff check_300eb0c46c61_48 e
example : tests check_300eb0c46c61_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第二十五条（节选）　部队在规定期限内对不符合要求的新兵作退回处理的，由市和区人民政府征兵办公室按照有关规定办理退兵手续。
明示条件分句·处理依据转引核对
-/
def check_944667664713_25 : Rule :=
  ⟨"部队在规定期限内对不符合要求的新兵作退回处理的", "由市和区人民政府征兵办公室按照有关规定办理退兵手续", .refer⟩
theorem rule_944667664713_25 (e : Evidence) :
    inspectCase check_944667664713_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_944667664713_25.situation = .yes ∧ e.responseScope check_944667664713_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_944667664713_25.branch e = .yes ∧
    e.record check_944667664713_25.branch check_944667664713_25.response = .yes :=
  documented_iff check_944667664713_25 e
example : tests check_944667664713_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第四十条（节选）　房地产中介服务机构违反本条例规定，受到房地产交易行政主管部门行政处罚的，处罚结果记入其信用记录。
明示条件分句·处罚条件及认定核对
-/
def check_fd2c5a07b0f7_40 : Rule :=
  ⟨"房地产中介服务机构违反本条例规定，受到房地产交易行政主管部门行政处罚的", "处罚结果记入其信用记录", .impose⟩
theorem rule_fd2c5a07b0f7_40 (e : Evidence) :
    inspectCase check_fd2c5a07b0f7_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd2c5a07b0f7_40.situation = .yes ∧ e.responseScope check_fd2c5a07b0f7_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd2c5a07b0f7_40.branch e = .yes ∧
    e.record check_fd2c5a07b0f7_40.branch check_fd2c5a07b0f7_40.response = .yes :=
  documented_iff check_fd2c5a07b0f7_40 e
example : tests check_fd2c5a07b0f7_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第四十四条（节选）　违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_2f951d25b636_44 : Rule :=
  ⟨"违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_2f951d25b636_44 (e : Evidence) :
    inspectCase check_2f951d25b636_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2f951d25b636_44.situation = .yes ∧ e.responseScope check_2f951d25b636_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2f951d25b636_44.branch e = .yes ∧
    e.record check_2f951d25b636_44.branch check_2f951d25b636_44.response = .yes :=
  documented_iff check_2f951d25b636_44 e
example : tests check_2f951d25b636_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第三十四条（节选）　违反本条例规定，设置坟头、碑志或者将骨灰装棺埋葬的，由市殡葬事业管理机构或者区民政部门会同当地乡、镇人民政府责令死者家属或者责任人限期将坟头、碑志清除或者起葬。
明示条件分句·责令事项及前提核对
-/
def check_64835e543afa_34 : Rule :=
  ⟨"违反本条例规定，设置坟头、碑志或者将骨灰装棺埋葬的", "由市殡葬事业管理机构或者区民政部门会同当地乡、镇人民政府责令死者家属或者责任人限期将坟头、碑志清除或者起葬", .rectify⟩
theorem rule_64835e543afa_34 (e : Evidence) :
    inspectCase check_64835e543afa_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64835e543afa_34.situation = .yes ∧ e.responseScope check_64835e543afa_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64835e543afa_34.branch e = .yes ∧
    e.record check_64835e543afa_34.branch check_64835e543afa_34.response = .yes :=
  documented_iff check_64835e543afa_34 e
example : tests check_64835e543afa_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第九十条（节选）　违反本条例第六十条第二款规定，未建设畜禽粪便污水处理设施或者未经验收合格，规模化养殖场即投入生产、使用的，由生态环境主管部门依照建设项目环境保护有关法律、行政法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_6796228f520e_90 : Rule :=
  ⟨"违反本条例第六十条第二款规定，未建设畜禽粪便污水处理设施或者未经验收合格，规模化养殖场即投入生产、使用的", "由生态环境主管部门依照建设项目环境保护有关法律、行政法规予以处罚", .impose⟩
theorem rule_6796228f520e_90 (e : Evidence) :
    inspectCase check_6796228f520e_90 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6796228f520e_90.situation = .yes ∧ e.responseScope check_6796228f520e_90.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6796228f520e_90.branch e = .yes ∧
    e.record check_6796228f520e_90.branch check_6796228f520e_90.response = .yes :=
  documented_iff check_6796228f520e_90 e
example : tests check_6796228f520e_90 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第五十八条（节选）　经营者侵害消费者合法权益应当同时承担民事赔偿责任和缴纳行政罚款时，其财产不足以同时支付民事赔偿和行政罚款的，应当先行支付民事赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_25aa9dd86caf_58 : Rule :=
  ⟨"经营者侵害消费者合法权益应当同时承担民事赔偿责任和缴纳行政罚款时，其财产不足以同时支付民事赔偿和行政罚款的", "应当先行支付民事赔偿", .compensate⟩
theorem rule_25aa9dd86caf_58 (e : Evidence) :
    inspectCase check_25aa9dd86caf_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25aa9dd86caf_58.situation = .yes ∧ e.responseScope check_25aa9dd86caf_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25aa9dd86caf_58.branch e = .yes ∧
    e.record check_25aa9dd86caf_58.branch check_25aa9dd86caf_58.response = .yes :=
  documented_iff check_25aa9dd86caf_58 e
example : tests check_25aa9dd86caf_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第五十二条（节选）　各级人民政府及其有关部门和消防救援机构未履行本条例规定职责的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_cc42897975d9_52 : Rule :=
  ⟨"各级人民政府及其有关部门和消防救援机构未履行本条例规定职责的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_cc42897975d9_52 (e : Evidence) :
    inspectCase check_cc42897975d9_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc42897975d9_52.situation = .yes ∧ e.responseScope check_cc42897975d9_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc42897975d9_52.branch e = .yes ∧
    e.record check_cc42897975d9_52.branch check_cc42897975d9_52.response = .yes :=
  documented_iff check_cc42897975d9_52 e
example : tests check_cc42897975d9_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第五十九条（节选）　违反本条例规定，单位未依法建立专职消防队的，由消防救援机构责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_cc42897975d9_59 : Rule :=
  ⟨"违反本条例规定，单位未依法建立专职消防队的", "由消防救援机构责令限期改正", .rectify⟩
theorem rule_cc42897975d9_59 (e : Evidence) :
    inspectCase check_cc42897975d9_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc42897975d9_59.situation = .yes ∧ e.responseScope check_cc42897975d9_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc42897975d9_59.branch e = .yes ∧
    e.record check_cc42897975d9_59.branch check_cc42897975d9_59.response = .yes :=
  documented_iff check_cc42897975d9_59 e
example : tests check_cc42897975d9_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第四十一条（节选）　违反有关爱国卫生法律、法规和本条例的行为，其他法律、法规已有相应处罚规定的，由有关行政机关依据其他法律、法规的相关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_cdf1fbc5e57d_41 : Rule :=
  ⟨"违反有关爱国卫生法律、法规和本条例的行为，其他法律、法规已有相应处罚规定的", "由有关行政机关依据其他法律、法规的相关规定处罚", .impose⟩
theorem rule_cdf1fbc5e57d_41 (e : Evidence) :
    inspectCase check_cdf1fbc5e57d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cdf1fbc5e57d_41.situation = .yes ∧ e.responseScope check_cdf1fbc5e57d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cdf1fbc5e57d_41.branch e = .yes ∧
    e.record check_cdf1fbc5e57d_41.branch check_cdf1fbc5e57d_41.response = .yes :=
  documented_iff check_cdf1fbc5e57d_41 e
example : tests check_cdf1fbc5e57d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第七十条（节选）　业主委员会及其成员违反本条例规定，未在法定时间内将保管的资料、印章和财物移交的，由区物业管理行政主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_d020bc3e5b24_70 : Rule :=
  ⟨"业主委员会及其成员违反本条例规定，未在法定时间内将保管的资料、印章和财物移交的", "由区物业管理行政主管部门责令限期改正", .rectify⟩
theorem rule_d020bc3e5b24_70 (e : Evidence) :
    inspectCase check_d020bc3e5b24_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d020bc3e5b24_70.situation = .yes ∧ e.responseScope check_d020bc3e5b24_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d020bc3e5b24_70.branch e = .yes ∧
    e.record check_d020bc3e5b24_70.branch check_d020bc3e5b24_70.response = .yes :=
  documented_iff check_d020bc3e5b24_70 e
example : tests check_d020bc3e5b24_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第六十二条（节选）　违反本条例规定，非法采伐、移植古树名木或者有其他破坏古树名木及其生存的生态环境的行为的，由城市管理主管部门、林业行政主管部门按照职责分工，依照《古树名木保护条例》的有关规定予以处理。
明示条件分句·处理依据转引核对
-/
def check_99faa2112e8c_62 : Rule :=
  ⟨"违反本条例规定，非法采伐、移植古树名木或者有其他破坏古树名木及其生存的生态环境的行为的", "由城市管理主管部门、林业行政主管部门按照职责分工，依照《古树名木保护条例》的有关规定予以处理", .refer⟩
theorem rule_99faa2112e8c_62 (e : Evidence) :
    inspectCase check_99faa2112e8c_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99faa2112e8c_62.situation = .yes ∧ e.responseScope check_99faa2112e8c_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99faa2112e8c_62.branch e = .yes ∧
    e.record check_99faa2112e8c_62.branch check_99faa2112e8c_62.response = .yes :=
  documented_iff check_99faa2112e8c_62 e
example : tests check_99faa2112e8c_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第六十三条（节选）　违反本条例规定，未提交古树名木保护和避让方案或者未按照古树名木保护和避让方案施工的，由城市管理主管部门、林业行政主管部门按照职责分工，依照《古树名木保护条例》的有关规定予以处理。
明示条件分句·处理依据转引核对
-/
def check_99faa2112e8c_63 : Rule :=
  ⟨"违反本条例规定，未提交古树名木保护和避让方案或者未按照古树名木保护和避让方案施工的", "由城市管理主管部门、林业行政主管部门按照职责分工，依照《古树名木保护条例》的有关规定予以处理", .refer⟩
theorem rule_99faa2112e8c_63 (e : Evidence) :
    inspectCase check_99faa2112e8c_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99faa2112e8c_63.situation = .yes ∧ e.responseScope check_99faa2112e8c_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99faa2112e8c_63.branch e = .yes ∧
    e.record check_99faa2112e8c_63.branch check_99faa2112e8c_63.response = .yes :=
  documented_iff check_99faa2112e8c_63 e
example : tests check_99faa2112e8c_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五十九条（节选）　固定资产投资项目建设单位开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的，由节能行政主管部门责令停止建设或者停止生产、使用，限期改造；
明示条件分句·责令事项及前提核对
-/
def check_bd5974a5473a_59 : Rule :=
  ⟨"固定资产投资项目建设单位开工建设不符合强制性节能标准的项目或者将该项目投入生产、使用的", "由节能行政主管部门责令停止建设或者停止生产、使用，限期改造", .rectify⟩
theorem rule_bd5974a5473a_59 (e : Evidence) :
    inspectCase check_bd5974a5473a_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd5974a5473a_59.situation = .yes ∧ e.responseScope check_bd5974a5473a_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd5974a5473a_59.branch e = .yes ∧
    e.record check_bd5974a5473a_59.branch check_bd5974a5473a_59.response = .yes :=
  documented_iff check_bd5974a5473a_59 e
example : tests check_bd5974a5473a_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第二十六条（节选）　违反本条例规定，应当给予治安处罚的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0445e0254d69_26 : Rule :=
  ⟨"违反本条例规定，应当给予治安处罚的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚", .impose⟩
theorem rule_0445e0254d69_26 (e : Evidence) :
    inspectCase check_0445e0254d69_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0445e0254d69_26.situation = .yes ∧ e.responseScope check_0445e0254d69_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0445e0254d69_26.branch e = .yes ∧
    e.record check_0445e0254d69_26.branch check_0445e0254d69_26.response = .yes :=
  documented_iff check_0445e0254d69_26 e
example : tests check_0445e0254d69_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二十五条（节选）　见义勇为人员受到损害，法律规定加害人、责任人或者受益人应当承担赔偿或者补偿责任的，加害人、责任人或者受益人依法承担相应的责任。
明示条件分句·追责前提及认定核对
-/
def check_43572fc1f7f1_25 : Rule :=
  ⟨"见义勇为人员受到损害，法律规定加害人、责任人或者受益人应当承担赔偿或者补偿责任的", "加害人、责任人或者受益人依法承担相应的责任", .liability⟩
theorem rule_43572fc1f7f1_25 (e : Evidence) :
    inspectCase check_43572fc1f7f1_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43572fc1f7f1_25.situation = .yes ∧ e.responseScope check_43572fc1f7f1_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43572fc1f7f1_25.branch e = .yes ∧
    e.record check_43572fc1f7f1_25.branch check_43572fc1f7f1_25.response = .yes :=
  documented_iff check_43572fc1f7f1_25 e
example : tests check_43572fc1f7f1_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十三条（节选）　对不按照规定避让救护车的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_846e66bfed8a_33 : Rule :=
  ⟨"对不按照规定避让救护车的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_846e66bfed8a_33 (e : Evidence) :
    inspectCase check_846e66bfed8a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_846e66bfed8a_33.situation = .yes ∧ e.responseScope check_846e66bfed8a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_846e66bfed8a_33.branch e = .yes ∧
    e.record check_846e66bfed8a_33.branch check_846e66bfed8a_33.response = .yes :=
  documented_iff check_846e66bfed8a_33 e
example : tests check_846e66bfed8a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第八十五条（节选）　市和区食品安全监督管理、卫生健康、农业农村等部门未依法履行食品安全监督管理职责，造成不良后果的，依法对直接负责的主管人员和其他直接责任人员给予处分。
明示条件分句·处分对象及认定核对
-/
def check_19272fb95564_85 : Rule :=
  ⟨"市和区食品安全监督管理、卫生健康、农业农村等部门未依法履行食品安全监督管理职责，造成不良后果的", "依法对直接负责的主管人员和其他直接责任人员给予处分", .discipline⟩
theorem rule_19272fb95564_85 (e : Evidence) :
    inspectCase check_19272fb95564_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_19272fb95564_85.situation = .yes ∧ e.responseScope check_19272fb95564_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_19272fb95564_85.branch e = .yes ∧
    e.record check_19272fb95564_85.branch check_19272fb95564_85.response = .yes :=
  documented_iff check_19272fb95564_85 e
example : tests check_19272fb95564_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
