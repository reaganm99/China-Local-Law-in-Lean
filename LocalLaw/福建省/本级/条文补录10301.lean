import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第二十七条（节选）　施工单位对施工过程中发生质量问题或者交工验收、竣工验收不合格的交通建设工程，应当负责返修；返修后的交通建设工程应当经试验检测机构检测合格。
义务和义务分句分别核对
-/
def check_88fe87251209_27 : Rule :=
  ⟨⟨"施工单位对施工过程中发生质量问题或者交工验收、竣工验收不合格的交通建设工程，", .duty, "负责返修"⟩, ⟨"返修后的交通建设工程", .duty, "经试验检测机构检测合格"⟩⟩
theorem rule_88fe87251209_27 (a b : Evidence) :
    verified check_88fe87251209_27.first a (review check_88fe87251209_27 a b).1 ∧
    verified check_88fe87251209_27.second b (review check_88fe87251209_27 a b).2 :=
  verified_pair check_88fe87251209_27 a b
example : tests check_88fe87251209_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第十条（节选）　常务委员会决定提请省人民代表大会会议审议的法规案，应当在会议举行前将法规草案及其说明、有关资料，发给代表，并可以适时组织代表研读讨论，征求代表的意见。
义务和选项分句分别核对
-/
def check_a8dc95d80edd_10 : Rule :=
  ⟨⟨"常务委员会决定提请省人民代表大会会议审议的法规案，", .duty, "在会议举行前将法规草案及其说明、有关资料，发给代表"⟩, ⟨"并", .option, "适时组织代表研读讨论，征求代表的意见"⟩⟩
theorem rule_a8dc95d80edd_10 (a b : Evidence) :
    verified check_a8dc95d80edd_10.first a (review check_a8dc95d80edd_10 a b).1 ∧
    verified check_a8dc95d80edd_10.second b (review check_a8dc95d80edd_10 a b).2 :=
  verified_pair check_a8dc95d80edd_10 a b
example : tests check_a8dc95d80edd_10 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第四十二条（节选）　县级以上地方人民政府中小企业行政管理部门应当收集、汇总中小企业发展的产业政策、扶持措施、行业动态、办事程序、信用情况等信息，集中在门户网上发布，其他有关行政管理部门应当配合并及时提供信息。
义务和义务分句分别核对
-/
def check_26a4d8af53d9_42 : Rule :=
  ⟨⟨"县级以上地方人民政府中小企业行政管理部门", .duty, "收集、汇总中小企业发展的产业政策、扶持措施、行业动态、办事程序、信用情况等信息，集中在门户网上发布"⟩, ⟨"其他有关行政管理部门", .duty, "配合并及时提供信息"⟩⟩
theorem rule_26a4d8af53d9_42 (a b : Evidence) :
    verified check_26a4d8af53d9_42.first a (review check_26a4d8af53d9_42 a b).1 ∧
    verified check_26a4d8af53d9_42.second b (review check_26a4d8af53d9_42 a b).2 :=
  verified_pair check_26a4d8af53d9_42 a b
example : tests check_26a4d8af53d9_42 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第三十七条（节选）　行政机关、监察机关、审判机关、检察机关在办理案件过程中，发现涉嫌妨碍公平竞争行为线索的，可以依法将相关线索材料移送监督检查部门，监督检查部门应当依法处理。
选项和义务分句分别核对
-/
def check_189e56389d61_37 : Rule :=
  ⟨⟨"行政机关、监察机关、审判机关、检察机关在办理案件过程中，发现涉嫌妨碍公平竞争行为线索的，", .option, "依法将相关线索材料移送监督检查部门"⟩, ⟨"监督检查部门", .duty, "依法处理"⟩⟩
theorem rule_189e56389d61_37 (a b : Evidence) :
    verified check_189e56389d61_37.first a (review check_189e56389d61_37 a b).1 ∧
    verified check_189e56389d61_37.second b (review check_189e56389d61_37 a b).2 :=
  verified_pair check_189e56389d61_37 a b
example : tests check_189e56389d61_37 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第十六条（节选）　因交通运输条件限制，专用运输车辆无法到达施工现场等特殊原因，不能按规定比例使用散装水泥的工程建设项目，建设单位应当在开工前十五日内向县级以上地方人民政府散装水泥行政主管部门备案，散装水泥行政主管部门应当及时进行现场核实。
义务和义务分句分别核对
-/
def check_c40d9fef15ef_16 : Rule :=
  ⟨⟨"因交通运输条件限制，专用运输车辆无法到达施工现场等特殊原因，不能按规定比例使用散装水泥的工程建设项目，建设单位", .duty, "在开工前十五日内向县级以上地方人民政府散装水泥行政主管部门备案"⟩, ⟨"散装水泥行政主管部门", .duty, "及时进行现场核实"⟩⟩
theorem rule_c40d9fef15ef_16 (a b : Evidence) :
    verified check_c40d9fef15ef_16.first a (review check_c40d9fef15ef_16 a b).1 ∧
    verified check_c40d9fef15ef_16.second b (review check_c40d9fef15ef_16 a b).2 :=
  verified_pair check_c40d9fef15ef_16 a b
example : tests check_c40d9fef15ef_16 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第四十六条（节选）　县级以上地方人民政府体育主管部门分配使用的体育彩票公益金，应当按照国家有关规定的范围和比例用于全民健身事业，不得截留、挪用，并定期向社会公布使用情况，依法接受财政、审计部门和社会公众的监督。
义务和禁令分句分别核对
-/
def check_5c63d7728e3c_46 : Rule :=
  ⟨⟨"县级以上地方人民政府体育主管部门分配使用的体育彩票公益金，", .duty, "按照国家有关规定的范围和比例用于全民健身事业"⟩, ⟨"", .ban, "截留、挪用，并定期向社会公布使用情况，依法接受财政、审计部门和社会公众的监督"⟩⟩
theorem rule_5c63d7728e3c_46 (a b : Evidence) :
    verified check_5c63d7728e3c_46.first a (review check_5c63d7728e3c_46 a b).1 ∧
    verified check_5c63d7728e3c_46.second b (review check_5c63d7728e3c_46 a b).2 :=
  verified_pair check_5c63d7728e3c_46 a b
example : tests check_5c63d7728e3c_46 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第十五条（节选）　规划和新建村镇、开发区，应当在公路两侧建筑控制区外，禁止在公路两侧对应布局建设，防止公路街道化，影响公路畅通和交通安全。
义务和禁令分句分别核对
-/
def check_aafcd7199ffd_15 : Rule :=
  ⟨⟨"规划和新建村镇、开发区，", .duty, "在公路两侧建筑控制区外"⟩, ⟨"", .ban, "在公路两侧对应布局建设，防止公路街道化，影响公路畅通和交通安全"⟩⟩
theorem rule_aafcd7199ffd_15 (a b : Evidence) :
    verified check_aafcd7199ffd_15.first a (review check_aafcd7199ffd_15 a b).1 ∧
    verified check_aafcd7199ffd_15.second b (review check_aafcd7199ffd_15 a b).2 :=
  verified_pair check_aafcd7199ffd_15 a b
example : tests check_aafcd7199ffd_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第十一条（节选）　农民可以到异地加入农民专业合作社，也可以加入多个农民专业合作社。
选项和选项分句分别核对
-/
def check_a8884e08eb54_11 : Rule :=
  ⟨⟨"农民", .option, "到异地加入农民专业合作社"⟩, ⟨"也", .option, "加入多个农民专业合作社"⟩⟩
theorem rule_a8884e08eb54_11 (a b : Evidence) :
    verified check_a8884e08eb54_11.first a (review check_a8884e08eb54_11 a b).1 ∧
    verified check_a8884e08eb54_11.second b (review check_a8884e08eb54_11 a b).2 :=
  verified_pair check_a8884e08eb54_11 a b
example : tests check_a8884e08eb54_11 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十三条（节选）　华侨原在农村的房屋拆除或者坍塌，原宅基地使用权未发生变化的，可以按照有关规定继续使用原宅基地；原宅基地使用权发生变化的，可以按照有关规定另行申请宅基地。
选项和选项分句分别核对
-/
def check_adcfa1acd905_23 : Rule :=
  ⟨⟨"华侨原在农村的房屋拆除或者坍塌，原宅基地使用权未发生变化的，", .option, "按照有关规定继续使用原宅基地"⟩, ⟨"原宅基地使用权发生变化的，", .option, "按照有关规定另行申请宅基地"⟩⟩
theorem rule_adcfa1acd905_23 (a b : Evidence) :
    verified check_adcfa1acd905_23.first a (review check_adcfa1acd905_23 a b).1 ∧
    verified check_adcfa1acd905_23.second b (review check_adcfa1acd905_23 a b).2 :=
  verified_pair check_adcfa1acd905_23 a b
example : tests check_adcfa1acd905_23 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三十一条（节选）　公路、铁路、高压电力线路、输油管线、燃气干线管道不得穿越历史文化街区、名镇、名村和传统村落核心保护范围；已经建设的，应当按照规划逐步迁出。
禁令和义务分句分别核对
-/
def check_87beb5c038b7_31 : Rule :=
  ⟨⟨"公路、铁路、高压电力线路、输油管线、燃气干线管道", .ban, "穿越历史文化街区、名镇、名村和传统村落核心保护范围"⟩, ⟨"已经建设的，", .duty, "按照规划逐步迁出"⟩⟩
theorem rule_87beb5c038b7_31 (a b : Evidence) :
    verified check_87beb5c038b7_31.first a (review check_87beb5c038b7_31 a b).1 ∧
    verified check_87beb5c038b7_31.second b (review check_87beb5c038b7_31 a b).2 :=
  verified_pair check_87beb5c038b7_31 a b
example : tests check_87beb5c038b7_31 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第五十四条（节选）　县级人民代表大会代表可以向本级人民代表大会常务委员会书面提出辞职，乡镇人民代表大会代表可以向本级人民代表大会书面提出辞职。
选项和选项分句分别核对
-/
def check_27c48bbf3fdd_54 : Rule :=
  ⟨⟨"县级人民代表大会代表", .option, "向本级人民代表大会常务委员会书面提出辞职"⟩, ⟨"乡镇人民代表大会代表", .option, "向本级人民代表大会书面提出辞职"⟩⟩
theorem rule_27c48bbf3fdd_54 (a b : Evidence) :
    verified check_27c48bbf3fdd_54.first a (review check_27c48bbf3fdd_54 a b).1 ∧
    verified check_27c48bbf3fdd_54.second b (review check_27c48bbf3fdd_54 a b).2 :=
  verified_pair check_27c48bbf3fdd_54 a b
example : tests check_27c48bbf3fdd_54 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第二十八条（节选）　人大常委会会议对改变或者撤销规范性文件的议案、建议进行审议时，制定机关应当派有关负责人员到会听取意见，回答询问，并可以书面陈述意见。
义务和选项分句分别核对
-/
def check_74d45ed4ac3e_28 : Rule :=
  ⟨⟨"人大常委会会议对改变或者撤销规范性文件的议案、建议进行审议时，制定机关", .duty, "派有关负责人员到会听取意见，回答询问"⟩, ⟨"并", .option, "书面陈述意见"⟩⟩
theorem rule_74d45ed4ac3e_28 (a b : Evidence) :
    verified check_74d45ed4ac3e_28.first a (review check_74d45ed4ac3e_28 a b).1 ∧
    verified check_74d45ed4ac3e_28.second b (review check_74d45ed4ac3e_28 a b).2 :=
  verified_pair check_74d45ed4ac3e_28 a b
example : tests check_74d45ed4ac3e_28 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第七条（节选）　地方金融组织实行自主经营、自担风险、自负盈亏，应当依法经营、诚实守信，不得损害国家利益、社会公共利益和他人合法权益，自觉接受监督管理。
义务和禁令分句分别核对
-/
def check_1559be5bd051_7 : Rule :=
  ⟨⟨"地方金融组织实行自主经营、自担风险、自负盈亏，", .duty, "依法经营、诚实守信"⟩, ⟨"", .ban, "损害国家利益、社会公共利益和他人合法权益，自觉接受监督管理"⟩⟩
theorem rule_1559be5bd051_7 (a b : Evidence) :
    verified check_1559be5bd051_7.first a (review check_1559be5bd051_7 a b).1 ∧
    verified check_1559be5bd051_7.second b (review check_1559be5bd051_7 a b).2 :=
  verified_pair check_1559be5bd051_7 a b
example : tests check_1559be5bd051_7 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第六条（节选）　企业职工基本养老保险基金必须统一筹集、适度积累、统一调剂、使用，任何单位和个人不得侵占和挪用。
义务和禁令分句分别核对
-/
def check_ba140424a521_6 : Rule :=
  ⟨⟨"企业职工基本养老保险基金", .duty, "统一筹集、适度积累、统一调剂、使用"⟩, ⟨"任何单位和个人", .ban, "侵占和挪用"⟩⟩
theorem rule_ba140424a521_6 (a b : Evidence) :
    verified check_ba140424a521_6.first a (review check_ba140424a521_6 a b).1 ∧
    verified check_ba140424a521_6.second b (review check_ba140424a521_6 a b).2 :=
  verified_pair check_ba140424a521_6 a b
example : tests check_ba140424a521_6 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第二十七条（节选）　实行排污许可重点管理和其他法定的应当披露生态环境信息的企业事业单位和其他生产经营者，应当通过媒体、网络或者其他便于公众知晓的方式，依法公开环境信息，接受社会监督。
义务和义务分句分别核对
-/
def check_451fcd34a361_27 : Rule :=
  ⟨⟨"实行排污许可重点管理和其他法定的", .duty, "披露生态环境信息的企业事业单位和其他生产经营者"⟩, ⟨"", .duty, "通过媒体、网络或者其他便于公众知晓的方式，依法公开环境信息，接受社会监督"⟩⟩
theorem rule_451fcd34a361_27 (a b : Evidence) :
    verified check_451fcd34a361_27.first a (review check_451fcd34a361_27 a b).1 ∧
    verified check_451fcd34a361_27.second b (review check_451fcd34a361_27 a b).2 :=
  verified_pair check_451fcd34a361_27 a b
example : tests check_451fcd34a361_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第二十七条（节选）　宗教活动场所不得冠以教派名称，不得使用违背独立自主自办原则的名称。
禁令和禁令分句分别核对
-/
def check_ac423f2b220e_27 : Rule :=
  ⟨⟨"宗教活动场所", .ban, "冠以教派名称"⟩, ⟨"", .ban, "使用违背独立自主自办原则的名称"⟩⟩
theorem rule_ac423f2b220e_27 (a b : Evidence) :
    verified check_ac423f2b220e_27.first a (review check_ac423f2b220e_27 a b).1 ∧
    verified check_ac423f2b220e_27.second b (review check_ac423f2b220e_27 a b).2 :=
  verified_pair check_ac423f2b220e_27 a b
example : tests check_ac423f2b220e_27 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第二十三条（节选）　代理记账机构应当按照国家统一的会计制度进行会计核算；委托代理记账的单位应当配备专门人员负责本单位日常货币的收支和保管，及时向代理记账机构提供真实、完整的原始凭证及其他会计资料。
义务和义务分句分别核对
-/
def check_f07590512103_23 : Rule :=
  ⟨⟨"代理记账机构", .duty, "按照国家统一的会计制度进行会计核算"⟩, ⟨"委托代理记账的单位", .duty, "配备专门人员负责本单位日常货币的收支和保管，及时向代理记账机构提供真实、完整的原始凭证及其他会计资料"⟩⟩
theorem rule_f07590512103_23 (a b : Evidence) :
    verified check_f07590512103_23.first a (review check_f07590512103_23 a b).1 ∧
    verified check_f07590512103_23.second b (review check_f07590512103_23 a b).2 :=
  verified_pair check_f07590512103_23 a b
example : tests check_f07590512103_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二十一条（节选）　代表应当与原选区选民或者原选举单位保持密切联系，可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
义务和选项分句分别核对
-/
def check_79188b42c64e_21 : Rule :=
  ⟨⟨"代表", .duty, "与原选区选民或者原选举单位保持密切联系"⟩, ⟨"", .option, "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩⟩
theorem rule_79188b42c64e_21 (a b : Evidence) :
    verified check_79188b42c64e_21.first a (review check_79188b42c64e_21 a b).1 ∧
    verified check_79188b42c64e_21.second b (review check_79188b42c64e_21 a b).2 :=
  verified_pair check_79188b42c64e_21 a b
example : tests check_79188b42c64e_21 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第四十三条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_79188b42c64e_43 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_79188b42c64e_43 (a b : Evidence) :
    verified check_79188b42c64e_43.first a (review check_79188b42c64e_43 a b).1 ∧
    verified check_79188b42c64e_43.second b (review check_79188b42c64e_43 a b).2 :=
  verified_pair check_79188b42c64e_43 a b
example : tests check_79188b42c64e_43 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第四条（节选）　各级归国华侨联合会和归侨、侨眷依法成立的其他社会团体，其合法拥有的财产，任何组织或者个人不得侵犯；其依法开展的适合归侨、侨眷需要的社会活动，地方各级国家机关应当予以支持。
禁令和义务分句分别核对
-/
def check_1d876f5b6e0a_4 : Rule :=
  ⟨⟨"各级归国华侨联合会和归侨、侨眷依法成立的其他社会团体，其合法拥有的财产，任何组织或者个人", .ban, "侵犯"⟩, ⟨"其依法开展的适合归侨、侨眷需要的社会活动，地方各级国家机关", .duty, "予以支持"⟩⟩
theorem rule_1d876f5b6e0a_4 (a b : Evidence) :
    verified check_1d876f5b6e0a_4.first a (review check_1d876f5b6e0a_4 a b).1 ∧
    verified check_1d876f5b6e0a_4.second b (review check_1d876f5b6e0a_4 a b).2 :=
  verified_pair check_1d876f5b6e0a_4 a b
example : tests check_1d876f5b6e0a_4 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第十一条（节选）　房屋预售合同签订后，应当办理预售合同的备案登记；房屋交付消费者使用后，应当依法办理房地产权属登记手续。
义务和义务分句分别核对
-/
def check_63ac0f9702a5_11 : Rule :=
  ⟨⟨"房屋预售合同签订后，", .duty, "办理预售合同的备案登记"⟩, ⟨"房屋交付消费者使用后，", .duty, "依法办理房地产权属登记手续"⟩⟩
theorem rule_63ac0f9702a5_11 (a b : Evidence) :
    verified check_63ac0f9702a5_11.first a (review check_63ac0f9702a5_11 a b).1 ∧
    verified check_63ac0f9702a5_11.second b (review check_63ac0f9702a5_11 a b).2 :=
  verified_pair check_63ac0f9702a5_11 a b
example : tests check_63ac0f9702a5_11 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第六十二条（节选）　有关行政监督部门有权依法调取、查阅、复制相关文件和调查、核实相关情况，有关单位和人员应当予以配合。
权利和义务分句分别核对
-/
def check_e6718b0a6d5c_62 : Rule :=
  ⟨⟨"有关行政监督部门", .right, "依法调取、查阅、复制相关文件和调查、核实相关情况"⟩, ⟨"有关单位和人员", .duty, "予以配合"⟩⟩
theorem rule_e6718b0a6d5c_62 (a b : Evidence) :
    verified check_e6718b0a6d5c_62.first a (review check_e6718b0a6d5c_62 a b).1 ∧
    verified check_e6718b0a6d5c_62.second b (review check_e6718b0a6d5c_62 a b).2 :=
  verified_pair check_e6718b0a6d5c_62 a b
example : tests check_e6718b0a6d5c_62 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十七条（节选）　在武夷山世界遗产保护范围内，对具有重要科学研究和观赏价值的地质遗迹，应当加强保护，任何组织和个人不得破坏、挖掘、买卖或者以其他形式转让。
义务和禁令分句分别核对
-/
def check_0bc4ca759e9e_27 : Rule :=
  ⟨⟨"在武夷山世界遗产保护范围内，对具有重要科学研究和观赏价值的地质遗迹，", .duty, "加强保护"⟩, ⟨"任何组织和个人", .ban, "破坏、挖掘、买卖或者以其他形式转让"⟩⟩
theorem rule_0bc4ca759e9e_27 (a b : Evidence) :
    verified check_0bc4ca759e9e_27.first a (review check_0bc4ca759e9e_27 a b).1 ∧
    verified check_0bc4ca759e9e_27.second b (review check_0bc4ca759e9e_27 a b).2 :=
  verified_pair check_0bc4ca759e9e_27 a b
example : tests check_0bc4ca759e9e_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第二十条（节选）　在水土流失重点预防区和重点治理区的山坡地上从事集中连片的农业开发生产活动，除从事以植树造林为主的林业生产活动外，面积在三十公顷以上的，应当编制水土保持方案报告表；面积大于五公顷、小于三十公顷的，应当填报水土保持登记表。
义务和义务分句分别核对
-/
def check_2b2492101078_20 : Rule :=
  ⟨⟨"在水土流失重点预防区和重点治理区的山坡地上从事集中连片的农业开发生产活动，除从事以植树造林为主的林业生产活动外，面积在三十公顷以上的，", .duty, "编制水土保持方案报告表"⟩, ⟨"面积大于五公顷、小于三十公顷的，", .duty, "填报水土保持登记表"⟩⟩
theorem rule_2b2492101078_20 (a b : Evidence) :
    verified check_2b2492101078_20.first a (review check_2b2492101078_20 a b).1 ∧
    verified check_2b2492101078_20.second b (review check_2b2492101078_20 a b).2 :=
  verified_pair check_2b2492101078_20 a b
example : tests check_2b2492101078_20 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第十八条（节选）　更新采伐应当采取择伐和渐伐方式，禁止皆伐。
义务和禁令分句分别核对
-/
def check_dadd7591e1dd_18 : Rule :=
  ⟨⟨"更新采伐", .duty, "采取择伐和渐伐方式"⟩, ⟨"", .ban, "皆伐"⟩⟩
theorem rule_dadd7591e1dd_18 (a b : Evidence) :
    verified check_dadd7591e1dd_18.first a (review check_dadd7591e1dd_18 a b).1 ∧
    verified check_dadd7591e1dd_18.second b (review check_dadd7591e1dd_18 a b).2 :=
  verified_pair check_dadd7591e1dd_18 a b
example : tests check_dadd7591e1dd_18 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第四十九条（节选）　县级以上地方人民政府应当加强法治诚信体系建设，支持保障海洋新兴产业的项目审批、用地、用海、用能、科技研发、人才配置、市场环境等，不得制定或者实施歧视性政策措施，保障市场主体依法享有公平使用各类生产要素和公共服务资源的权利。
义务和禁令分句分别核对
-/
def check_94ce44fbded7_49 : Rule :=
  ⟨⟨"县级以上地方人民政府", .duty, "加强法治诚信体系建设，支持保障海洋新兴产业的项目审批、用地、用海、用能、科技研发、人才配置、市场环境等"⟩, ⟨"", .ban, "制定或者实施歧视性政策措施，保障市场主体依法享有公平使用各类生产要素和公共服务资源的权利"⟩⟩
theorem rule_94ce44fbded7_49 (a b : Evidence) :
    verified check_94ce44fbded7_49.first a (review check_94ce44fbded7_49 a b).1 ∧
    verified check_94ce44fbded7_49.second b (review check_94ce44fbded7_49 a b).2 :=
  verified_pair check_94ce44fbded7_49 a b
example : tests check_94ce44fbded7_49 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第十条（节选）　私营企业专职工会主席的工资和福利待遇，可以比照企业副总经理或者副厂长的标准执行；非专职的工会主席、副主席，可以由企业按月发给工会职务补贴。
选项和选项分句分别核对
-/
def check_1c002fee1a01_10 : Rule :=
  ⟨⟨"私营企业专职工会主席的工资和福利待遇，", .option, "比照企业副总经理或者副厂长的标准执行"⟩, ⟨"非专职的工会主席、副主席，", .option, "由企业按月发给工会职务补贴"⟩⟩
theorem rule_1c002fee1a01_10 (a b : Evidence) :
    verified check_1c002fee1a01_10.first a (review check_1c002fee1a01_10 a b).1 ∧
    verified check_1c002fee1a01_10.second b (review check_1c002fee1a01_10 a b).2 :=
  verified_pair check_1c002fee1a01_10 a b
example : tests check_1c002fee1a01_10 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十六条（节选）　受委托代销种子的，除依法应当提供发票等购货凭证外，还应当提供委托合同复印件。
义务和义务分句分别核对
-/
def check_8bdf4ba8a836_26 : Rule :=
  ⟨⟨"受委托代销种子的，除依法", .duty, "提供发票等购货凭证外"⟩, ⟨"还", .duty, "提供委托合同复印件"⟩⟩
theorem rule_8bdf4ba8a836_26 (a b : Evidence) :
    verified check_8bdf4ba8a836_26.first a (review check_8bdf4ba8a836_26 a b).1 ∧
    verified check_8bdf4ba8a836_26.second b (review check_8bdf4ba8a836_26 a b).2 :=
  verified_pair check_8bdf4ba8a836_26 a b
example : tests check_8bdf4ba8a836_26 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第三十七条（节选）　对种子科研和生产基地实行严格保护，任何单位和个人不得侵占、破坏基地或者随意改变基地用途，不得在基地及其周边从事对种子科研和生产有害的活动。
禁令和禁令分句分别核对
-/
def check_8bdf4ba8a836_37 : Rule :=
  ⟨⟨"对种子科研和生产基地实行严格保护，任何单位和个人", .ban, "侵占、破坏基地或者随意改变基地用途"⟩, ⟨"", .ban, "在基地及其周边从事对种子科研和生产有害的活动"⟩⟩
theorem rule_8bdf4ba8a836_37 (a b : Evidence) :
    verified check_8bdf4ba8a836_37.first a (review check_8bdf4ba8a836_37 a b).1 ∧
    verified check_8bdf4ba8a836_37.second b (review check_8bdf4ba8a836_37 a b).2 :=
  verified_pair check_8bdf4ba8a836_37 a b
example : tests check_8bdf4ba8a836_37 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第三十条（节选）　政府投资的博物馆、美术馆、科技馆、纪念馆、图书馆、文化馆（站）、公共体育场、公园等公共服务设施，应当对老年人免费开放；实行政府定价或者指导价管理的动植物园、旅游景点等场所应当对老年人优惠开放。
义务和义务分句分别核对
-/
def check_852b3b54a213_30 : Rule :=
  ⟨⟨"政府投资的博物馆、美术馆、科技馆、纪念馆、图书馆、文化馆（站）、公共体育场、公园等公共服务设施，", .duty, "对老年人免费开放"⟩, ⟨"实行政府定价或者指导价管理的动植物园、旅游景点等场所", .duty, "对老年人优惠开放"⟩⟩
theorem rule_852b3b54a213_30 (a b : Evidence) :
    verified check_852b3b54a213_30.first a (review check_852b3b54a213_30 a b).1 ∧
    verified check_852b3b54a213_30.second b (review check_852b3b54a213_30 a b).2 :=
  verified_pair check_852b3b54a213_30 a b
example : tests check_852b3b54a213_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第二十一条（节选）　省红十字会可以为信息库的建设和管理筹集资金，省人民政府及其有关部门应当予以支持。
选项和义务分句分别核对
-/
def check_4c08378a8bc7_21 : Rule :=
  ⟨⟨"省红十字会", .option, "为信息库的建设和管理筹集资金"⟩, ⟨"省人民政府及其有关部门", .duty, "予以支持"⟩⟩
theorem rule_4c08378a8bc7_21 (a b : Evidence) :
    verified check_4c08378a8bc7_21.first a (review check_4c08378a8bc7_21 a b).1 ∧
    verified check_4c08378a8bc7_21.second b (review check_4c08378a8bc7_21 a b).2 :=
  verified_pair check_4c08378a8bc7_21 a b
example : tests check_4c08378a8bc7_21 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
