import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第二十条（节选）　任何单位和个人不得侵犯他人专利权或者假冒专利，不得为侵犯他人专利权、假冒专利的行为提供资金、场所、运输工具、生产设备和产品销售服务等便利条件。
两项禁止
-/
def check_c68baed0e66b_20 : Branch := ⟨.bb, "", "任何单位和个人", "侵犯他人专利权或者假冒专利", "为侵犯他人专利权、假冒专利的行为提供资金、场所、运输工具、生产设备和产品销售服务等便利条件"⟩
theorem rule_c68baed0e66b_20 (e) :
    evaluate check_c68baed0e66b_20 e = .opposed ↔ Violated check_c68baed0e66b_20 e :=
  conflict_iff _ _
example : tests check_c68baed0e66b_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第十一条（节选）　划定工程管理和保护范围边界产生争议的，应当按照工程保护优先并适当兼顾当地发展需要的原则协商解决；
分句条件义务
-/
def check_16a55e2d1ea0_11 : Branch := ⟨.d, "划定工程管理和保护范围边界产生争议的", "", "按照工程保护优先并适当兼顾当地发展需要的原则协商解决", ""⟩
theorem rule_16a55e2d1ea0_11 (e) :
    evaluate check_16a55e2d1ea0_11 e = .opposed ↔ Violated check_16a55e2d1ea0_11 e :=
  conflict_iff _ _
example : tests check_16a55e2d1ea0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第十七条（节选）　因建设需要损毁、占用工程设施或者占用工程管理范围内已征收土地的，建设单位应当予以补偿；
分句条件义务
-/
def check_16a55e2d1ea0_17 : Branch := ⟨.d, "因建设需要损毁、占用工程设施或者占用工程管理范围内已征收土地的", "建设单位", "予以补偿", ""⟩
theorem rule_16a55e2d1ea0_17 (e) :
    evaluate check_16a55e2d1ea0_17 e = .opposed ↔ Violated check_16a55e2d1ea0_17 e :=
  conflict_iff _ _
example : tests check_16a55e2d1ea0_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第四十三条（节选）　任何组织或者个人不得对中医药作虚假、夸大宣传，不得冒用中医药名义牟取不正当利益、损害社会公共利益。
两项禁止
-/
def check_83c1cf6cfbdb_43 : Branch := ⟨.bb, "", "任何组织或者个人", "对中医药作虚假、夸大宣传", "冒用中医药名义牟取不正当利益、损害社会公共利益"⟩
theorem rule_83c1cf6cfbdb_43 (e) :
    evaluate check_83c1cf6cfbdb_43 e = .opposed ↔ Violated check_83c1cf6cfbdb_43 e :=
  conflict_iff _ _
example : tests check_83c1cf6cfbdb_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十七条（节选）　没有采纳的，应当向有关的专门委员会反馈。
分句条件义务
-/
def check_98337048664b_37 : Branch := ⟨.d, "没有采纳的", "", "向有关的专门委员会反馈", ""⟩
theorem rule_98337048664b_37 (e) :
    evaluate check_98337048664b_37 e = .opposed ↔ Violated check_98337048664b_37 e :=
  conflict_iff _ _
example : tests check_98337048664b_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第十三条（节选）　常务委员会会议审议任免案时，提请机关的正职领导人员或者其委托的副职领导人员应当到会对任免案作说明，并回答审议中提出的问题。
条件下的两项义务
-/
def check_8b1f4985a375_13 : Branch := ⟨.dd, "常务委员会会议审议任免案时", "提请机关的正职领导人员或者其委托的副职领导人员", "到会对任免案作说明", "回答审议中提出的问题"⟩
theorem rule_8b1f4985a375_13 (e) :
    evaluate check_8b1f4985a375_13 e = .opposed ↔ Violated check_8b1f4985a375_13 e :=
  conflict_iff _ _
example : tests check_8b1f4985a375_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6
原文节选
第十一条（节选）　常委会组成人员违反本守则的，应当根据主任会议的要求，向主任会议或者常委会会议作出说明。
分句条件义务
-/
def check_bcef060551eb_11 : Branch := ⟨.d, "常委会组成人员违反本守则的", "", "根据主任会议的要求，向主任会议或者常委会会议作出说明", ""⟩
theorem rule_bcef060551eb_11 (e) :
    evaluate check_bcef060551eb_11 e = .opposed ↔ Violated check_bcef060551eb_11 e :=
  conflict_iff _ _
example : tests check_bcef060551eb_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二十八条（节选）　常务委员会会议审议任免案时，提出任免案的机关的负责人应当到会对任免案作说明，并回答审议中提出的问题。
条件下的两项义务
-/
def check_fce6857bffaa_28 : Branch := ⟨.dd, "常务委员会会议审议任免案时", "提出任免案的机关的负责人", "到会对任免案作说明", "回答审议中提出的问题"⟩
theorem rule_fce6857bffaa_28 (e) :
    evaluate check_fce6857bffaa_28 e = .opposed ↔ Violated check_fce6857bffaa_28 e :=
  conflict_iff _ _
example : tests check_fce6857bffaa_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第四十条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_fce6857bffaa_40 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_fce6857bffaa_40 (e) :
    evaluate check_fce6857bffaa_40 e = .opposed ↔ Violated check_fce6857bffaa_40 e :=
  conflict_iff _ _
example : tests check_fce6857bffaa_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第十三条（节选）　行业主管部门和企事业单位在本行业、本单位的价格出现异常情况时，应当及时向价格主管部门报告，并向价格主管部门作出说明。
条件下的两项义务
-/
def check_74eb9f6ab263_13 : Branch := ⟨.dd, "行业主管部门和企事业单位在本行业、本单位的价格出现异常情况时", "", "及时向价格主管部门报告", "向价格主管部门作出说明"⟩
theorem rule_74eb9f6ab263_13 (e) :
    evaluate check_74eb9f6ab263_13 e = .opposed ↔ Violated check_74eb9f6ab263_13 e :=
  conflict_iff _ _
example : tests check_74eb9f6ab263_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三十二条（节选）　国有资本控股公司、国有资本参股公司发生上述重大事件的，国有资产监督管理机构委派的股东代表应当及时向国有资产监督管理机构报告。
分句条件义务
-/
def check_67cfe99e8bb9_32 : Branch := ⟨.d, "国有资本控股公司、国有资本参股公司发生上述重大事件的", "国有资产监督管理机构委派的股东代表", "及时向国有资产监督管理机构报告", ""⟩
theorem rule_67cfe99e8bb9_32 (e) :
    evaluate check_67cfe99e8bb9_32 e = .opposed ↔ Violated check_67cfe99e8bb9_32 e :=
  conflict_iff _ _
example : tests check_67cfe99e8bb9_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第九条（节选）　制定涉及企业生产经营活动的地方性法规、政府规章、行政规范性文件或者其他政策措施的，起草单位或者制定机关应当按照国家和省有关规定，进行公平竞争审查。
分句条件义务
-/
def check_53e4e1419acc_9 : Branch := ⟨.d, "制定涉及企业生产经营活动的地方性法规、政府规章、行政规范性文件或者其他政策措施的", "起草单位或者制定机关", "按照国家和省有关规定，进行公平竞争审查", ""⟩
theorem rule_53e4e1419acc_9 (e) :
    evaluate check_53e4e1419acc_9 e = .opposed ↔ Violated check_53e4e1419acc_9 e :=
  conflict_iff _ _
example : tests check_53e4e1419acc_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第二十条（节选）　财产被征用或者征用后毁损、灭失的，应当给予合理补偿；
分句条件义务
-/
def check_53e4e1419acc_20 : Branch := ⟨.d, "财产被征用或者征用后毁损、灭失的", "", "给予合理补偿", ""⟩
theorem rule_53e4e1419acc_20 (e) :
    evaluate check_53e4e1419acc_20 e = .opposed ↔ Violated check_53e4e1419acc_20 e :=
  conflict_iff _ _
example : tests check_53e4e1419acc_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第二十六条（节选）　致使企业合法权益受到损失时，应当依法承担法律责任。
分句条件义务
-/
def check_53e4e1419acc_26 : Branch := ⟨.d, "致使企业合法权益受到损失时", "", "依法承担法律责任", ""⟩
theorem rule_53e4e1419acc_26 (e) :
    evaluate check_53e4e1419acc_26 e = .opposed ↔ Violated check_53e4e1419acc_26 e :=
  conflict_iff _ _
example : tests check_53e4e1419acc_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第三十八条（节选）　依法需要采取上述强制措施的，应当按照规定时限通知家属。
分句条件义务
-/
def check_40647c718fb4_38 : Branch := ⟨.d, "依法需要采取上述强制措施的", "", "按照规定时限通知家属", ""⟩
theorem rule_40647c718fb4_38 (e) :
    evaluate check_40647c718fb4_38 e = .opposed ↔ Violated check_40647c718fb4_38 e :=
  conflict_iff _ _
example : tests check_40647c718fb4_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第四十二条（节选）　能够依法直接处理或者通过调解方式化解纠纷的，应当及时处理，不得拒绝申请。
条件下的义务与禁止
-/
def check_40647c718fb4_42 : Branch := ⟨.db, "能够依法直接处理或者通过调解方式化解纠纷的", "", "及时处理", "拒绝申请"⟩
theorem rule_40647c718fb4_42 (e) :
    evaluate check_40647c718fb4_42 e = .opposed ↔ Violated check_40647c718fb4_42 e :=
  conflict_iff _ _
example : tests check_40647c718fb4_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第十二条（节选）　未办清移交手续的，不得调动或者离职。
分句条件禁止
-/
def check_b2252afcbf85_12 : Branch := ⟨.b, "未办清移交手续的", "", "调动或者离职", ""⟩
theorem rule_b2252afcbf85_12 (e) :
    evaluate check_b2252afcbf85_12 e = .opposed ↔ Violated check_b2252afcbf85_12 e :=
  conflict_iff _ _
example : tests check_b2252afcbf85_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第二十九条（节选）　对情节严重的，应当及时予以通报。
分句条件义务
-/
def check_b2252afcbf85_29 : Branch := ⟨.d, "对情节严重的", "", "及时予以通报", ""⟩
theorem rule_b2252afcbf85_29 (e) :
    evaluate check_b2252afcbf85_29 e = .opposed ↔ Violated check_b2252afcbf85_29 e :=
  conflict_iff _ _
example : tests check_b2252afcbf85_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第三十条（节选）　处理机关应当为检举人保密，不得将检举人姓名、检举材料告知、转给被检举单位或者被检举人。
义务与禁止
-/
def check_b2252afcbf85_30 : Branch := ⟨.db, "", "处理机关", "为检举人保密", "将检举人姓名、检举材料告知、转给被检举单位或者被检举人"⟩
theorem rule_b2252afcbf85_30 (e) :
    evaluate check_b2252afcbf85_30 e = .opposed ↔ Violated check_b2252afcbf85_30 e :=
  conflict_iff _ _
example : tests check_b2252afcbf85_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第三十七条（节选）　中小企业因配合城市规划、道路建设或者其他市政建设项目使其生产经营活动受到影响的，政府及其有关部门应当协助解决资金、建设用地等问题；
分句条件义务
-/
def check_4a38d5e67beb_37 : Branch := ⟨.d, "中小企业因配合城市规划、道路建设或者其他市政建设项目使其生产经营活动受到影响的", "政府及其有关部门", "协助解决资金、建设用地等问题", ""⟩
theorem rule_4a38d5e67beb_37 (e) :
    evaluate check_4a38d5e67beb_37 e = .opposed ↔ Violated check_4a38d5e67beb_37 e :=
  conflict_iff _ _
example : tests check_4a38d5e67beb_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第十二条（节选）　省、市、县人民政府及其有关部门应当严格执行全国统一的市场准入制度，不得自行发布具有市场准入性质的负面清单。
义务与禁止
-/
def check_88c94f584724_12 : Branch := ⟨.db, "", "省、市、县人民政府及其有关部门", "严格执行全国统一的市场准入制度", "自行发布具有市场准入性质的负面清单"⟩
theorem rule_88c94f584724_12 (e) :
    evaluate check_88c94f584724_12 e = .opposed ↔ Violated check_88c94f584724_12 e :=
  conflict_iff _ _
example : tests check_88c94f584724_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第二十五条（节选）　未获批准的，应当立即解除。
分句条件义务
-/
def check_88c94f584724_25 : Branch := ⟨.d, "未获批准的", "", "立即解除", ""⟩
theorem rule_88c94f584724_25 (e) :
    evaluate check_88c94f584724_25 e = .opposed ↔ Violated check_88c94f584724_25 e :=
  conflict_iff _ _
example : tests check_88c94f584724_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第八条（节选）　省道、县道、乡道、村道永久性停止使用的，应当按照国务院交通运输主管部门规定的程序核准后作报废处理，并向社会公告。
条件下的两项义务
-/
def check_fd7c93069473_8 : Branch := ⟨.dd, "省道、县道、乡道、村道永久性停止使用的", "", "按照国务院交通运输主管部门规定的程序核准后作报废处理", "向社会公告"⟩
theorem rule_fd7c93069473_8 (e) :
    evaluate check_fd7c93069473_8 e = .opposed ↔ Violated check_fd7c93069473_8 e :=
  conflict_iff _ _
example : tests check_fd7c93069473_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第十五条（节选）　保修期内发现公路有质量问题的，施工单位应当先行维修、返工；
分句条件义务
-/
def check_fd7c93069473_15 : Branch := ⟨.d, "保修期内发现公路有质量问题的", "施工单位", "先行维修、返工", ""⟩
theorem rule_fd7c93069473_15 (e) :
    evaluate check_fd7c93069473_15 e = .opposed ↔ Violated check_fd7c93069473_15 e :=
  conflict_iff _ _
example : tests check_fd7c93069473_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第二十七条（节选）　运载不可解体的超限物品的，应当按照公路管理机构指定的时间、路线、时速行驶，并悬挂明显标志。
条件下的两项义务
-/
def check_fd7c93069473_27 : Branch := ⟨.dd, "运载不可解体的超限物品的", "", "按照公路管理机构指定的时间、路线、时速行驶", "悬挂明显标志"⟩
theorem rule_fd7c93069473_27 (e) :
    evaluate check_fd7c93069473_27 e = .opposed ↔ Violated check_fd7c93069473_27 e :=
  conflict_iff _ _
example : tests check_fd7c93069473_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第二十九条（节选）　在公路、公路用地范围内设置广告、标牌等非公路标志的，应当经公路管理机构批准，并按照设置广告、标牌的有关规定办理审批手续。
条件下的两项义务
-/
def check_fd7c93069473_29 : Branch := ⟨.dd, "在公路、公路用地范围内设置广告、标牌等非公路标志的", "", "经公路管理机构批准", "按照设置广告、标牌的有关规定办理审批手续"⟩
theorem rule_fd7c93069473_29 (e) :
    evaluate check_fd7c93069473_29 e = .opposed ↔ Violated check_fd7c93069473_29 e :=
  conflict_iff _ _
example : tests check_fd7c93069473_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第二十九条（节选）　所养犬只伤害他人的，养犬单位或者个人应当依法承担民事责任；
分句条件义务
-/
def check_484b83c44705_29 : Branch := ⟨.d, "所养犬只伤害他人的", "养犬单位或者个人", "依法承担民事责任", ""⟩
theorem rule_484b83c44705_29 (e) :
    evaluate check_484b83c44705_29 e = .opposed ↔ Violated check_484b83c44705_29 e :=
  conflict_iff _ _
example : tests check_484b83c44705_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十一条（节选）　已建成居住（小）区未配套建设养老服务设施或者养老服务设施未达到建设规划标准的，所在市、县人民政府应当按照每百户不低于十五平方米的标准，通过新建、改建、购置、置换、租赁等方式进行配置。
分句条件义务
-/
def check_a83ad8cdf931_11 : Branch := ⟨.d, "已建成居住（小）区未配套建设养老服务设施或者养老服务设施未达到建设规划标准的", "所在市、县人民政府", "按照每百户不低于十五平方米的标准，通过新建、改建、购置、置换、租赁等方式进行配置", ""⟩
theorem rule_a83ad8cdf931_11 (e) :
    evaluate check_a83ad8cdf931_11 e = .opposed ↔ Violated check_a83ad8cdf931_11 e :=
  conflict_iff _ _
example : tests check_a83ad8cdf931_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十二条（节选）　配套建设的养老服务设施验收合格后，有关单位应当按照约定及时向所在地民政部门或者乡镇人民政府、街道办事处移交，将其用于开展公益性、普惠性养老服务。
分句条件义务
-/
def check_a83ad8cdf931_12 : Branch := ⟨.d, "配套建设的养老服务设施验收合格后", "有关单位", "按照约定及时向所在地民政部门或者乡镇人民政府、街道办事处移交，将其用于开展公益性、普惠性养老服务", ""⟩
theorem rule_a83ad8cdf931_12 (e) :
    evaluate check_a83ad8cdf931_12 e = .opposed ↔ Violated check_a83ad8cdf931_12 e :=
  conflict_iff _ _
example : tests check_a83ad8cdf931_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十六条（节选）　未经法定程序批准，任何单位和个人不得擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，不得侵占、损坏或者擅自拆除养老服务设施。
条件下的两项禁止
-/
def check_a83ad8cdf931_16 : Branch := ⟨.bb, "未经法定程序批准", "任何单位和个人", "擅自改变养老服务设施建设用地用途或者养老服务设施使用性质", "侵占、损坏或者擅自拆除养老服务设施"⟩
theorem rule_a83ad8cdf931_16 (e) :
    evaluate check_a83ad8cdf931_16 e = .opposed ↔ Violated check_a83ad8cdf931_16 e :=
  conflict_iff _ _
example : tests check_a83ad8cdf931_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第三十二条（节选）　造成人身伤亡的，应当立即抢救，并报告事故发生地的农业机械安全监理机构。
条件下的两项义务
-/
def check_fe950581c609_32 : Branch := ⟨.dd, "造成人身伤亡的", "", "立即抢救", "报告事故发生地的农业机械安全监理机构"⟩
theorem rule_fe950581c609_32 (e) :
    evaluate check_fe950581c609_32 e = .opposed ↔ Violated check_fe950581c609_32 e :=
  conflict_iff _ _
example : tests check_fe950581c609_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十五条（节选）　适宜开垦为耕地的，不得转作它用。
分句条件禁止
-/
def check_fab2807a45f4_25 : Branch := ⟨.b, "适宜开垦为耕地的", "", "转作它用", ""⟩
theorem rule_fab2807a45f4_25 (e) :
    evaluate check_fab2807a45f4_25 e = .opposed ↔ Violated check_fab2807a45f4_25 e :=
  conflict_iff _ _
example : tests check_fab2807a45f4_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第二十二条（节选）　正在履行的，应当根据有利于生产和避免损失扩大的原则，合理确定停止履行的时间。
分句条件义务
-/
def check_77494c24e603_22 : Branch := ⟨.d, "正在履行的", "", "根据有利于生产和避免损失扩大的原则，合理确定停止履行的时间", ""⟩
theorem rule_77494c24e603_22 (e) :
    evaluate check_77494c24e603_22 e = .opposed ↔ Violated check_77494c24e603_22 e :=
  conflict_iff _ _
example : tests check_77494c24e603_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第十一条（节选）　因环境变化、自然灾害等情况致使农作物种质资源受到威胁的，应当及时组织抢救性收集、保护。
分句条件义务
-/
def check_84f422e01734_11 : Branch := ⟨.d, "因环境变化、自然灾害等情况致使农作物种质资源受到威胁的", "", "及时组织抢救性收集、保护", ""⟩
theorem rule_84f422e01734_11 (e) :
    evaluate check_84f422e01734_11 e = .opposed ↔ Violated check_84f422e01734_11 e :=
  conflict_iff _ _
example : tests check_84f422e01734_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第十八条（节选）　未经登记的，不得发布广告、推广，不得以登记品种的名义销售。
条件下的两项禁止
-/
def check_84f422e01734_18 : Branch := ⟨.bb, "未经登记的", "", "发布广告、推广", "以登记品种的名义销售"⟩
theorem rule_84f422e01734_18 (e) :
    evaluate check_84f422e01734_18 e = .opposed ↔ Violated check_84f422e01734_18 e :=
  conflict_iff _ _
example : tests check_84f422e01734_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第二十八条（节选）　种子生产经营者应当配合，不得拒绝、阻挠。
义务与禁止
-/
def check_84f422e01734_28 : Branch := ⟨.db, "", "种子生产经营者", "配合", "拒绝、阻挠"⟩
theorem rule_84f422e01734_28 (e) :
    evaluate check_84f422e01734_28 e = .opposed ↔ Violated check_84f422e01734_28 e :=
  conflict_iff _ _
example : tests check_84f422e01734_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第十四条（节选）　集体资产实行承包或者租赁经营的，应当依法签订承包或者租赁合同，合理确定承包金或者租金。
分句条件义务
-/
def check_5695f3c00412_14 : Branch := ⟨.d, "集体资产实行承包或者租赁经营的", "", "依法签订承包或者租赁合同，合理确定承包金或者租金", ""⟩
theorem rule_5695f3c00412_14 (e) :
    evaluate check_5695f3c00412_14 e = .opposed ↔ Violated check_5695f3c00412_14 e :=
  conflict_iff _ _
example : tests check_5695f3c00412_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第十一条（节选）　不属于街道职权范围内的，应当向县级人大常委会报告并按照有关规定处理。
分句条件义务
-/
def check_d6cbd0c27456_11 : Branch := ⟨.d, "不属于街道职权范围内的", "", "向县级人大常委会报告并按照有关规定处理", ""⟩
theorem rule_d6cbd0c27456_11 (e) :
    evaluate check_d6cbd0c27456_11 e = .opposed ↔ Violated check_d6cbd0c27456_11 e :=
  conflict_iff _ _
example : tests check_d6cbd0c27456_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第十一条（节选）　人民调解员在调解中发现存在家庭暴力行为的，应当及时劝阻；
分句条件义务
-/
def check_d7cc887e46a1_11 : Branch := ⟨.d, "人民调解员在调解中发现存在家庭暴力行为的", "", "及时劝阻", ""⟩
theorem rule_d7cc887e46a1_11 (e) :
    evaluate check_d7cc887e46a1_11 e = .opposed ↔ Violated check_d7cc887e46a1_11 e :=
  conflict_iff _ _
example : tests check_d7cc887e46a1_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第二十一条（节选）　接到举报后，有关部门应当依法调查处理，并将处理结果告知举报者；
条件下的两项义务
-/
def check_cbac84cf4eac_21 : Branch := ⟨.dd, "接到举报后", "有关部门", "依法调查处理", "将处理结果告知举报者"⟩
theorem rule_cbac84cf4eac_21 (e) :
    evaluate check_cbac84cf4eac_21 e = .opposed ↔ Violated check_cbac84cf4eac_21 e :=
  conflict_iff _ _
example : tests check_cbac84cf4eac_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第三十四条（节选）　人民法院通知鉴定人出庭的，应当在开庭三日前将出庭通知书送达鉴定人，并为其提供席位、通道、等候区等必要的出庭条件。
条件下的两项义务
-/
def check_bd4bf52e716e_34 : Branch := ⟨.dd, "人民法院通知鉴定人出庭的", "", "在开庭三日前将出庭通知书送达鉴定人", "为其提供席位、通道、等候区等必要的出庭条件"⟩
theorem rule_bd4bf52e716e_34 (e) :
    evaluate check_bd4bf52e716e_34 e = .opposed ↔ Violated check_bd4bf52e716e_34 e :=
  conflict_iff _ _
example : tests check_bd4bf52e716e_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第十五条（节选）　产生、收集、贮存、利用、处置固体废物的单位终止或者搬迁前，应当对固体废物贮存和处置的场所、设施、设备、残留废物以及其他有毒有害物质进行妥善处理，防止污染环境。
分句条件义务
-/
def check_4ccffeecb6d9_15 : Branch := ⟨.d, "产生、收集、贮存、利用、处置固体废物的单位终止或者搬迁前", "", "对固体废物贮存和处置的场所、设施、设备、残留废物以及其他有毒有害物质进行妥善处理，防止污染环境", ""⟩
theorem rule_4ccffeecb6d9_15 (e) :
    evaluate check_4ccffeecb6d9_15 e = .opposed ↔ Violated check_4ccffeecb6d9_15 e :=
  conflict_iff _ _
example : tests check_4ccffeecb6d9_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第十六条（节选）　转移固体废物出省贮存、处置或者利用的，应当按照有关规定，报本省生态环境主管部门批准或者备案。
分句条件义务
-/
def check_4ccffeecb6d9_16 : Branch := ⟨.d, "转移固体废物出省贮存、处置或者利用的", "", "按照有关规定，报本省生态环境主管部门批准或者备案", ""⟩
theorem rule_4ccffeecb6d9_16 (e) :
    evaluate check_4ccffeecb6d9_16 e = .opposed ↔ Violated check_4ccffeecb6d9_16 e :=
  conflict_iff _ _
example : tests check_4ccffeecb6d9_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第二十三条（节选）　产生工业固体废物的单位将工业固体废物委托他人利用、处置的，应当通过查验受托方证照信息、环境影响评价文件、环境保护设施验收文件等方式，核实受托方的主体资格和技术能力。
分句条件义务
-/
def check_4ccffeecb6d9_23 : Branch := ⟨.d, "产生工业固体废物的单位将工业固体废物委托他人利用、处置的", "", "通过查验受托方证照信息、环境影响评价文件、环境保护设施验收文件等方式，核实受托方的主体资格和技术能力", ""⟩
theorem rule_4ccffeecb6d9_23 (e) :
    evaluate check_4ccffeecb6d9_23 e = .opposed ↔ Violated check_4ccffeecb6d9_23 e :=
  conflict_iff _ _
example : tests check_4ccffeecb6d9_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第三十四条（节选）　单位和个人应当按照建筑垃圾分类管理的要求收集、贮存、运输、利用、处置建筑垃圾，不得擅自倾倒、抛撒或者堆放建筑垃圾。
义务与禁止
-/
def check_4ccffeecb6d9_34 : Branch := ⟨.db, "", "单位和个人", "按照建筑垃圾分类管理的要求收集、贮存、运输、利用、处置建筑垃圾", "擅自倾倒、抛撒或者堆放建筑垃圾"⟩
theorem rule_4ccffeecb6d9_34 (e) :
    evaluate check_4ccffeecb6d9_34 e = .opposed ↔ Violated check_4ccffeecb6d9_34 e :=
  conflict_iff _ _
example : tests check_4ccffeecb6d9_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第三十八条（节选）　无法直接利用、资源化利用的，应当运送到建筑垃圾消纳场所处置。
分句条件义务
-/
def check_4ccffeecb6d9_38 : Branch := ⟨.d, "无法直接利用、资源化利用的", "", "运送到建筑垃圾消纳场所处置", ""⟩
theorem rule_4ccffeecb6d9_38 (e) :
    evaluate check_4ccffeecb6d9_38 e = .opposed ↔ Violated check_4ccffeecb6d9_38 e :=
  conflict_iff _ _
example : tests check_4ccffeecb6d9_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第十八条（节选）　取用地下水的单位和个人应当按照批准的用途使用地下水，不得转供或者擅自改变用途。
义务与禁止
-/
def check_696461d51eb4_18 : Branch := ⟨.db, "", "取用地下水的单位和个人", "按照批准的用途使用地下水", "转供或者擅自改变用途"⟩
theorem rule_696461d51eb4_18 (e) :
    evaluate check_696461d51eb4_18 e = .opposed ↔ Violated check_696461d51eb4_18 e :=
  conflict_iff _ _
example : tests check_696461d51eb4_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文节选
第十六条（节选）　粮食和储备行政管理等有关部门和单位接到举报后，应当及时核实处理；
分句条件义务
-/
def check_65ef02f4cd23_16 : Branch := ⟨.d, "粮食和储备行政管理等有关部门和单位接到举报后", "", "及时核实处理", ""⟩
theorem rule_65ef02f4cd23_16 (e) :
    evaluate check_65ef02f4cd23_16 e = .opposed ↔ Violated check_65ef02f4cd23_16 e :=
  conflict_iff _ _
example : tests check_65ef02f4cd23_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第八条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_0020b69fd860_8 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_0020b69fd860_8 (e) :
    evaluate check_0020b69fd860_8 e = .opposed ↔ Violated check_0020b69fd860_8 e :=
  conflict_iff _ _
example : tests check_0020b69fd860_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第三十一条（节选）　抢修后，现场人员应当在抢修单上签字，并共同做好用户财产安全保障工作。
条件下的两项义务
-/
def check_0020b69fd860_31 : Branch := ⟨.dd, "抢修后", "现场人员", "在抢修单上签字", "共同做好用户财产安全保障工作"⟩
theorem rule_0020b69fd860_31 (e) :
    evaluate check_0020b69fd860_31 e = .opposed ↔ Violated check_0020b69fd860_31 e :=
  conflict_iff _ _
example : tests check_0020b69fd860_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第三十六条（节选）　发现重大违法、违规问题或者严重影响社会公共利益和安全行为的，应当依法采取有效措施，并立即向本级政府和上级主管部门报告。
条件下的两项义务
-/
def check_0020b69fd860_36 : Branch := ⟨.dd, "发现重大违法、违规问题或者严重影响社会公共利益和安全行为的", "", "依法采取有效措施", "立即向本级政府和上级主管部门报告"⟩
theorem rule_0020b69fd860_36 (e) :
    evaluate check_0020b69fd860_36 e = .opposed ↔ Violated check_0020b69fd860_36 e :=
  conflict_iff _ _
example : tests check_0020b69fd860_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第十五条（节选）　涉及既有建筑结构改造或者改变建筑设计用途的，应当开展质量安全检测。
分句条件义务
-/
def check_5989b6e871b5_15 : Branch := ⟨.d, "涉及既有建筑结构改造或者改变建筑设计用途的", "", "开展质量安全检测", ""⟩
theorem rule_5989b6e871b5_15 (e) :
    evaluate check_5989b6e871b5_15 e = .opposed ↔ Violated check_5989b6e871b5_15 e :=
  conflict_iff _ _
example : tests check_5989b6e871b5_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第四十五条（节选）　建设单位在开工前，应当查明建设工程施工范围内地下燃气管线的相关情况；
分句条件义务
-/
def check_94644be9d427_45 : Branch := ⟨.d, "建设单位在开工前", "", "查明建设工程施工范围内地下燃气管线的相关情况", ""⟩
theorem rule_94644be9d427_45 (e) :
    evaluate check_94644be9d427_45 e = .opposed ↔ Violated check_94644be9d427_45 e :=
  conflict_iff _ _
example : tests check_94644be9d427_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第五十一条（节选）　燃气管理、应急管理、公安、消防救援等有关部门和单位接到事故报告后，应当按照各自职责立即采取有效措施防止事故扩大，根据有关情况启动燃气安全事故应急预案。
分句条件义务
-/
def check_94644be9d427_51 : Branch := ⟨.d, "燃气管理、应急管理、公安、消防救援等有关部门和单位接到事故报告后", "", "按照各自职责立即采取有效措施防止事故扩大，根据有关情况启动燃气安全事故应急预案", ""⟩
theorem rule_94644be9d427_51 (e) :
    evaluate check_94644be9d427_51 e = .opposed ↔ Violated check_94644be9d427_51 e :=
  conflict_iff _ _
example : tests check_94644be9d427_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第十一条（节选）　确因基础设施建设等特殊需要改变的，应当按照原批准程序重新审核，报上一级机关审批。
分句条件义务
-/
def check_6dc80aa549da_11 : Branch := ⟨.d, "确因基础设施建设等特殊需要改变的", "", "按照原批准程序重新审核，报上一级机关审批", ""⟩
theorem rule_6dc80aa549da_11 (e) :
    evaluate check_6dc80aa549da_11 e = .opposed ↔ Violated check_6dc80aa549da_11 e :=
  conflict_iff _ _
example : tests check_6dc80aa549da_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第四十三条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_6dc80aa549da_43 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_6dc80aa549da_43 (e) :
    evaluate check_6dc80aa549da_43 e = .opposed ↔ Violated check_6dc80aa549da_43 e :=
  conflict_iff _ _
example : tests check_6dc80aa549da_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第十九条（节选）　在苏子河河段管理和保护范围内新建、扩建、改建水工程和挖砂、取土的，应当经省水行政主管部门审查同意，并在省水行政主管部门审查同意的范围内进行。
条件下的两项义务
-/
def check_f03923fd2e64_19 : Branch := ⟨.dd, "在苏子河河段管理和保护范围内新建、扩建、改建水工程和挖砂、取土的", "", "经省水行政主管部门审查同意", "在省水行政主管部门审查同意的范围内进行"⟩
theorem rule_f03923fd2e64_19 (e) :
    evaluate check_f03923fd2e64_19 e = .opposed ↔ Violated check_f03923fd2e64_19 e :=
  conflict_iff _ _
example : tests check_f03923fd2e64_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第十七条（节选）　跨行政区域河流交界断面入境水质未达到水功能区水质标准的，下游地区市、县人民政府应当向上游地区市、县人民政府通报，并向省生态环境、水行政等部门报告；
条件下的两项义务
-/
def check_0d76753d5ac8_17 : Branch := ⟨.dd, "跨行政区域河流交界断面入境水质未达到水功能区水质标准的", "下游地区市、县人民政府", "向上游地区市、县人民政府通报", "向省生态环境、水行政等部门报告"⟩
theorem rule_0d76753d5ac8_17 (e) :
    evaluate check_0d76753d5ac8_17 e = .opposed ↔ Violated check_0d76753d5ac8_17 e :=
  conflict_iff _ _
example : tests check_0d76753d5ac8_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第十九条（节选）　发现异常情况的，应当及时向本级人民政府报告，并采取有效措施防止污染水源。
条件下的两项义务
-/
def check_0d76753d5ac8_19 : Branch := ⟨.dd, "发现异常情况的", "", "及时向本级人民政府报告", "采取有效措施防止污染水源"⟩
theorem rule_0d76753d5ac8_19 (e) :
    evaluate check_0d76753d5ac8_19 e = .opposed ↔ Violated check_0d76753d5ac8_19 e :=
  conflict_iff _ _
example : tests check_0d76753d5ac8_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第二十四条（节选）　生态环境主管部门接到报告后，应当立即报告本级人民政府，并通报有关部门。
条件下的两项义务
-/
def check_0d76753d5ac8_24 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "立即报告本级人民政府", "通报有关部门"⟩
theorem rule_0d76753d5ac8_24 (e) :
    evaluate check_0d76753d5ac8_24 e = .opposed ↔ Violated check_0d76753d5ac8_24 e :=
  conflict_iff _ _
example : tests check_0d76753d5ac8_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第二十五条（节选）　对不属于本部门职责范围的，应当及时移交有关部门依法查处。
分句条件义务
-/
def check_0d76753d5ac8_25 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交有关部门依法查处", ""⟩
theorem rule_0d76753d5ac8_25 (e) :
    evaluate check_0d76753d5ac8_25 e = .opposed ↔ Violated check_0d76753d5ac8_25 e :=
  conflict_iff _ _
example : tests check_0d76753d5ac8_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四十四条（节选）　行道树栽植后，应当当天完成余土及其他物料清运；
分句条件义务
-/
def check_c35d5f74b45e_44 : Branch := ⟨.d, "行道树栽植后", "", "当天完成余土及其他物料清运", ""⟩
theorem rule_c35d5f74b45e_44 (e) :
    evaluate check_c35d5f74b45e_44 e = .opposed ↔ Violated check_c35d5f74b45e_44 e :=
  conflict_iff _ _
example : tests check_c35d5f74b45e_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第十九条（节选）　符合申请专项救助和临时救助条件的，省、市、县人民政府应当给予优先救助。
分句条件义务
-/
def check_d780a4c143d3_19 : Branch := ⟨.d, "符合申请专项救助和临时救助条件的", "省、市、县人民政府", "给予优先救助", ""⟩
theorem rule_d780a4c143d3_19 (e) :
    evaluate check_d780a4c143d3_19 e = .opposed ↔ Violated check_d780a4c143d3_19 e :=
  conflict_iff _ _
example : tests check_d780a4c143d3_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二十五条（节选）　在报考普通高中、中等职业学校时，应当给予适当降分录取。
分句条件义务
-/
def check_d780a4c143d3_25 : Branch := ⟨.d, "在报考普通高中、中等职业学校时", "", "给予适当降分录取", ""⟩
theorem rule_d780a4c143d3_25 (e) :
    evaluate check_d780a4c143d3_25 e = .opposed ↔ Violated check_d780a4c143d3_25 e :=
  conflict_iff _ _
example : tests check_d780a4c143d3_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第七条（节选）　没有居民身份证或者居住证的，不得招用；
分句条件禁止
-/
def check_444a3ba97230_7 : Branch := ⟨.b, "没有居民身份证或者居住证的", "", "招用", ""⟩
theorem rule_444a3ba97230_7 (e) :
    evaluate check_444a3ba97230_7 e = .opposed ↔ Violated check_444a3ba97230_7 e :=
  conflict_iff _ _
example : tests check_444a3ba97230_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第九条（节选）　营业场所的服务人员不得进行卖淫和色情陪侍等违法犯罪活动，不得为消费人员的违法行为提供条件。
两项禁止
-/
def check_444a3ba97230_9 : Branch := ⟨.bb, "", "营业场所的服务人员", "进行卖淫和色情陪侍等违法犯罪活动", "为消费人员的违法行为提供条件"⟩
theorem rule_444a3ba97230_9 (e) :
    evaluate check_444a3ba97230_9 e = .opposed ↔ Violated check_444a3ba97230_9 e :=
  conflict_iff _ _
example : tests check_444a3ba97230_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第七条（节选）　城镇小区没有配套幼儿园的，应当根据居住区规划和居住人口规模，按照国家有关规定配套建设幼儿园。
分句条件义务
-/
def check_c9f258317277_7 : Branch := ⟨.d, "城镇小区没有配套幼儿园的", "", "根据居住区规划和居住人口规模，按照国家有关规定配套建设幼儿园", ""⟩
theorem rule_c9f258317277_7 (e) :
    evaluate check_c9f258317277_7 e = .opposed ↔ Violated check_c9f258317277_7 e :=
  conflict_iff _ _
example : tests check_c9f258317277_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第八条（节选）　新建、改建、扩建城镇住宅小区的，建设单位应当按照国家、省有关设计规范和标准配套建设幼儿园，并与居民住宅同步设计、施工和交付使用。
条件下的两项义务
-/
def check_c9f258317277_8 : Branch := ⟨.dd, "新建、改建、扩建城镇住宅小区的", "建设单位", "按照国家、省有关设计规范和标准配套建设幼儿园", "与居民住宅同步设计、施工和交付使用"⟩
theorem rule_c9f258317277_8 (e) :
    evaluate check_c9f258317277_8 e = .opposed ↔ Violated check_c9f258317277_8 e :=
  conflict_iff _ _
example : tests check_c9f258317277_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第十条（节选）　因公共利益需要依法征收幼儿园使用的土地、房屋的，应当按照幼儿园布局规划和调整方案予以重建；
分句条件义务
-/
def check_c9f258317277_10 : Branch := ⟨.d, "因公共利益需要依法征收幼儿园使用的土地、房屋的", "", "按照幼儿园布局规划和调整方案予以重建", ""⟩
theorem rule_c9f258317277_10 (e) :
    evaluate check_c9f258317277_10 e = .opposed ↔ Violated check_c9f258317277_10 e :=
  conflict_iff _ _
example : tests check_c9f258317277_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第三十四条（节选）　属于重大安全事故的，学校主管部门应当按照有关规定及时向本级政府和上一级主管部门报告。
分句条件义务
-/
def check_343cf70ce6f5_34 : Branch := ⟨.d, "属于重大安全事故的", "学校主管部门", "按照有关规定及时向本级政府和上一级主管部门报告", ""⟩
theorem rule_343cf70ce6f5_34 (e) :
    evaluate check_343cf70ce6f5_34 e = .opposed ↔ Violated check_343cf70ce6f5_34 e :=
  conflict_iff _ _
example : tests check_343cf70ce6f5_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第三十五条（节选）　学校安全事故发生后，学校主管部门应当及时组织进行行政责任调查和处理；
分句条件义务
-/
def check_343cf70ce6f5_35 : Branch := ⟨.d, "学校安全事故发生后", "学校主管部门", "及时组织进行行政责任调查和处理", ""⟩
theorem rule_343cf70ce6f5_35 (e) :
    evaluate check_343cf70ce6f5_35 e = .opposed ↔ Violated check_343cf70ce6f5_35 e :=
  conflict_iff _ _
example : tests check_343cf70ce6f5_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第十三条（节选）　不具备安全生产条件的，不得从事生产经营活动。
分句条件禁止
-/
def check_bc112a34703f_13 : Branch := ⟨.b, "不具备安全生产条件的", "", "从事生产经营活动", ""⟩
theorem rule_bc112a34703f_13 (e) :
    evaluate check_bc112a34703f_13 e = .opposed ↔ Violated check_bc112a34703f_13 e :=
  conflict_iff _ _
example : tests check_bc112a34703f_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第十五条（节选）　生产经营单位应当依法保护从业人员的人身安全，不得违章指挥或者强令从业人员违章、冒险作业；
义务与禁止
-/
def check_bc112a34703f_15 : Branch := ⟨.db, "", "生产经营单位", "依法保护从业人员的人身安全", "违章指挥或者强令从业人员违章、冒险作业"⟩
theorem rule_bc112a34703f_15 (e) :
    evaluate check_bc112a34703f_15 e = .opposed ↔ Violated check_bc112a34703f_15 e :=
  conflict_iff _ _
example : tests check_bc112a34703f_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第十六条（节选）　从业人员在100人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_bc112a34703f_16 : Branch := ⟨.d, "从业人员在100人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_bc112a34703f_16 (e) :
    evaluate check_bc112a34703f_16 e = .opposed ↔ Violated check_bc112a34703f_16 e :=
  conflict_iff _ _
example : tests check_bc112a34703f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第三十一条（节选）　生产经营单位将生产经营项目、场所、设备发包或者出租给其他单位或者个人的，应当对承包单位、承租单位或者个人的安全生产条件或者相应的资质进行审查；
分句条件义务
-/
def check_bc112a34703f_31 : Branch := ⟨.d, "生产经营单位将生产经营项目、场所、设备发包或者出租给其他单位或者个人的", "", "对承包单位、承租单位或者个人的安全生产条件或者相应的资质进行审查", ""⟩
theorem rule_bc112a34703f_31 (e) :
    evaluate check_bc112a34703f_31 e = .opposed ↔ Violated check_bc112a34703f_31 e :=
  conflict_iff _ _
example : tests check_bc112a34703f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第五十八条（节选）　事故调查组成员仍有不同意见的，应当进一步协调；
分句条件义务
-/
def check_bc112a34703f_58 : Branch := ⟨.d, "事故调查组成员仍有不同意见的", "", "进一步协调", ""⟩
theorem rule_bc112a34703f_58 (e) :
    evaluate check_bc112a34703f_58 e = .opposed ↔ Violated check_bc112a34703f_58 e :=
  conflict_iff _ _
example : tests check_bc112a34703f_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第六十条（节选）　发生生产安全事故、造成人员伤害需要抢救治疗的，事故发生单位应当及时组织抢救治疗并支付医疗和护理费用、事故救援、善后处理、险情处置等费用，并依法予以赔偿。
条件下的两项义务
-/
def check_bc112a34703f_60 : Branch := ⟨.dd, "发生生产安全事故、造成人员伤害需要抢救治疗的", "事故发生单位", "及时组织抢救治疗并支付医疗和护理费用、事故救援、善后处理、险情处置等费用", "依法予以赔偿"⟩
theorem rule_bc112a34703f_60 (e) :
    evaluate check_bc112a34703f_60 e = .opposed ↔ Violated check_bc112a34703f_60 e :=
  conflict_iff _ _
example : tests check_bc112a34703f_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_882c7199b59d_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_882c7199b59d_3 (e) :
    evaluate check_882c7199b59d_3 e = .opposed ↔ Violated check_882c7199b59d_3 e :=
  conflict_iff _ _
example : tests check_882c7199b59d_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第二十二条（节选）　在争取国家基本建设投资、技术转让、技术改造等重大项目时，应当按照国家和省有关规定，将具备申报条件的农民专业合作社与其他企业、事业单位同等对待。
分句条件义务
-/
def check_7ce4974ab7a9_22 : Branch := ⟨.d, "在争取国家基本建设投资、技术转让、技术改造等重大项目时", "", "按照国家和省有关规定，将具备申报条件的农民专业合作社与其他企业、事业单位同等对待", ""⟩
theorem rule_7ce4974ab7a9_22 (e) :
    evaluate check_7ce4974ab7a9_22 e = .opposed ↔ Violated check_7ce4974ab7a9_22 e :=
  conflict_iff _ _
example : tests check_7ce4974ab7a9_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第十二条（节选）　不提请常务委员会审议的，应当将报告印发常务委员会组成人员。
分句条件义务
-/
def check_2f9819b82902_12 : Branch := ⟨.d, "不提请常务委员会审议的", "", "将报告印发常务委员会组成人员", ""⟩
theorem rule_2f9819b82902_12 (e) :
    evaluate check_2f9819b82902_12 e = .opposed ↔ Violated check_2f9819b82902_12 e :=
  conflict_iff _ _
example : tests check_2f9819b82902_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第十九条（节选）　常务委员会对专项工作报告作出决议的，人民政府、监察委员会、人民法院或者人民检察院应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
分句条件义务
-/
def check_2f9819b82902_19 : Branch := ⟨.d, "常务委员会对专项工作报告作出决议的", "人民政府、监察委员会、人民法院或者人民检察院", "在决议规定的期限内，将执行决议的情况向常务委员会报告", ""⟩
theorem rule_2f9819b82902_19 (e) :
    evaluate check_2f9819b82902_19 e = .opposed ↔ Violated check_2f9819b82902_19 e :=
  conflict_iff _ _
example : tests check_2f9819b82902_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四十九条（节选）　当场不能回答的，应当在本次常务委员会会议期间答复；
分句条件义务
-/
def check_2f9819b82902_49 : Branch := ⟨.d, "当场不能回答的", "", "在本次常务委员会会议期间答复", ""⟩
theorem rule_2f9819b82902_49 (e) :
    evaluate check_2f9819b82902_49 e = .opposed ↔ Violated check_2f9819b82902_49 e :=
  conflict_iff _ _
example : tests check_2f9819b82902_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第二十四条（节选）　临时使用国有土地的，应当与自然资源主管部门签订临时使用土地合同；
分句条件义务
-/
def check_95eea9813571_24 : Branch := ⟨.d, "临时使用国有土地的", "", "与自然资源主管部门签订临时使用土地合同", ""⟩
theorem rule_95eea9813571_24 (e) :
    evaluate check_95eea9813571_24 e = .opposed ↔ Violated check_95eea9813571_24 e :=
  conflict_iff _ _
example : tests check_95eea9813571_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第二十三条（节选）　省、市、县、镇人民政府在实施规划时，应当根据当地经济社会发展水平，合理确定城市新区开发和建设的规模和时序。
分句条件义务
-/
def check_13dc0411ae5a_23 : Branch := ⟨.d, "省、市、县、镇人民政府在实施规划时", "", "根据当地经济社会发展水平，合理确定城市新区开发和建设的规模和时序", ""⟩
theorem rule_13dc0411ae5a_23 (e) :
    evaluate check_13dc0411ae5a_23 e = .opposed ↔ Violated check_13dc0411ae5a_23 e :=
  conflict_iff _ _
example : tests check_13dc0411ae5a_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第十九条（节选）　向当事人所在单位投诉的，单位应当及时干预、制止；
分句条件义务
-/
def check_41c4ef9adeeb_19 : Branch := ⟨.d, "向当事人所在单位投诉的", "单位", "及时干预、制止", ""⟩
theorem rule_41c4ef9adeeb_19 (e) :
    evaluate check_41c4ef9adeeb_19 e = .opposed ↔ Violated check_41c4ef9adeeb_19 e :=
  conflict_iff _ _
example : tests check_41c4ef9adeeb_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第十四条（节选）　生活仍有困难的，当地人民政府应当给予救济。
分句条件义务
-/
def check_81124c499603_14 : Branch := ⟨.d, "生活仍有困难的", "当地人民政府", "给予救济", ""⟩
theorem rule_81124c499603_14 (e) :
    evaluate check_81124c499603_14 e = .opposed ↔ Violated check_81124c499603_14 e :=
  conflict_iff _ _
example : tests check_81124c499603_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第四条（节选）　父母因外出务工或者其他原因不能履行对未成年人监护职责的，应当委托有监护能力的其他成年人代为监护；
分句条件义务
-/
def check_af323d6bc0c2_4 : Branch := ⟨.d, "父母因外出务工或者其他原因不能履行对未成年人监护职责的", "", "委托有监护能力的其他成年人代为监护", ""⟩
theorem rule_af323d6bc0c2_4 (e) :
    evaluate check_af323d6bc0c2_4 e = .opposed ↔ Violated check_af323d6bc0c2_4 e :=
  conflict_iff _ _
example : tests check_af323d6bc0c2_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二十九条（节选）　对交纳诉讼费用确有困难的，应当减交或者免交。
分句条件义务
-/
def check_af323d6bc0c2_29 : Branch := ⟨.d, "对交纳诉讼费用确有困难的", "", "减交或者免交", ""⟩
theorem rule_af323d6bc0c2_29 (e) :
    evaluate check_af323d6bc0c2_29 e = .opposed ↔ Violated check_af323d6bc0c2_29 e :=
  conflict_iff _ _
example : tests check_af323d6bc0c2_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第十条（节选）　省、市的发展改革、财政等部门在制定投资计划时，应当优先安排自治县的基础设施、环境保护、资源开发利用、社会公益和其他涉及民生的重要项目，并逐步增加资金投入。
条件下的两项义务
-/
def check_4d8ffbd0de34_10 : Branch := ⟨.dd, "省、市的发展改革、财政等部门在制定投资计划时", "", "优先安排自治县的基础设施、环境保护、资源开发利用、社会公益和其他涉及民生的重要项目", "逐步增加资金投入"⟩
theorem rule_4d8ffbd0de34_10 (e) :
    evaluate check_4d8ffbd0de34_10 e = .opposed ↔ Violated check_4d8ffbd0de34_10 e :=
  conflict_iff _ _
example : tests check_4d8ffbd0de34_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二十条（节选）　省、市国土资源管理部门在核准探矿权、采矿权证时，应当征求自治县人民政府意见，并充分考虑和照顾当地利益。
条件下的两项义务
-/
def check_4d8ffbd0de34_20 : Branch := ⟨.dd, "省、市国土资源管理部门在核准探矿权、采矿权证时", "", "征求自治县人民政府意见", "充分考虑和照顾当地利益"⟩
theorem rule_4d8ffbd0de34_20 (e) :
    evaluate check_4d8ffbd0de34_20 e = .opposed ↔ Violated check_4d8ffbd0de34_20 e :=
  conflict_iff _ _
example : tests check_4d8ffbd0de34_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第十二条（节选）　变卖或者义卖所得收入扣除必要费用后，应当全部用于原救助对象，不得用于机构以及在编人员的经费支出。
条件下的义务与禁止
-/
def check_1a986b50da23_12 : Branch := ⟨.db, "变卖或者义卖所得收入扣除必要费用后", "", "全部用于原救助对象", "用于机构以及在编人员的经费支出"⟩
theorem rule_1a986b50da23_12 (e) :
    evaluate check_1a986b50da23_12 e = .opposed ↔ Violated check_1a986b50da23_12 e :=
  conflict_iff _ _
example : tests check_1a986b50da23_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第十六条（节选）　猎捕国家二级或者省重点保护动物的，必须向省野生动物主管部门申请特许猎捕证。
分句条件义务
-/
def check_031e4642103b_16 : Branch := ⟨.d, "猎捕国家二级或者省重点保护动物的", "", "向省野生动物主管部门申请特许猎捕证", ""⟩
theorem rule_031e4642103b_16 (e) :
    evaluate check_031e4642103b_16 e = .opposed ↔ Violated check_031e4642103b_16 e :=
  conflict_iff _ _
example : tests check_031e4642103b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第三十二条（节选）　任何企业和个人不得向未取得合法资质的车辆、驾驶员提供信息对接开展网约车经营服务，不得以私人小客车合乘名义提供网约车运营服务。
两项禁止
-/
def check_88b55be550a7_32 : Branch := ⟨.bb, "", "任何企业和个人", "向未取得合法资质的车辆、驾驶员提供信息对接开展网约车经营服务", "以私人小客车合乘名义提供网约车运营服务"⟩
theorem rule_88b55be550a7_32 (e) :
    evaluate check_88b55be550a7_32 e = .opposed ↔ Violated check_88b55be550a7_32 e :=
  conflict_iff _ _
example : tests check_88b55be550a7_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第十条（节选）　法律、法规规定中介组织实行资质许可制度的，中介组织应当依法取得相应的资质，并在核定的业务范围内从事经营活动。
条件下的两项义务
-/
def check_08781e342b86_10 : Branch := ⟨.dd, "法律、法规规定中介组织实行资质许可制度的", "中介组织", "依法取得相应的资质", "在核定的业务范围内从事经营活动"⟩
theorem rule_08781e342b86_10 (e) :
    evaluate check_08781e342b86_10 e = .opposed ↔ Violated check_08781e342b86_10 e :=
  conflict_iff _ _
example : tests check_08781e342b86_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第十二条（节选）　中介组织不得隶属国家机关或者具有行政执法职能的事业单位，不得与国家机关或者具有行政执法职能的事业单位存在利益关系。
两项禁止
-/
def check_08781e342b86_12 : Branch := ⟨.bb, "", "中介组织", "隶属国家机关或者具有行政执法职能的事业单位", "与国家机关或者具有行政执法职能的事业单位存在利益关系"⟩
theorem rule_08781e342b86_12 (e) :
    evaluate check_08781e342b86_12 e = .opposed ↔ Violated check_08781e342b86_12 e :=
  conflict_iff _ _
example : tests check_08781e342b86_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第三十条（节选）　行政管理部门对中介组织及其从业人员实施监督检查时，不得妨碍其正常的经营活动，不得索取或者收受财物、谋取其他利益。
条件下的两项禁止
-/
def check_08781e342b86_30 : Branch := ⟨.bb, "行政管理部门对中介组织及其从业人员实施监督检查时", "", "妨碍其正常的经营活动", "索取或者收受财物、谋取其他利益"⟩
theorem rule_08781e342b86_30 (e) :
    evaluate check_08781e342b86_30 e = .opposed ↔ Violated check_08781e342b86_30 e :=
  conflict_iff _ _
example : tests check_08781e342b86_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第九条（节选）　确需临时占用的，必须经市政公用设施行政主管部门和公安部门审查批准，并按国家规定向市政公用设施行政主管部门缴纳占道费。
条件下的两项义务
-/
def check_af4bfef039e4_9 : Branch := ⟨.dd, "确需临时占用的", "", "经市政公用设施行政主管部门和公安部门审查批准", "按国家规定向市政公用设施行政主管部门缴纳占道费"⟩
theorem rule_af4bfef039e4_9 (e) :
    evaluate check_af4bfef039e4_9 e = .opposed ↔ Violated check_af4bfef039e4_9 e :=
  conflict_iff _ _
example : tests check_af4bfef039e4_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第十五条（节选）　工程勘察设计成果完成后，勘察设计单位应当参加建设单位或者建设监理单位组织的图纸会审和做好设计文件的技术交底工作；
分句条件义务
-/
def check_9b8b0c46fd08_15 : Branch := ⟨.d, "工程勘察设计成果完成后", "勘察设计单位", "参加建设单位或者建设监理单位组织的图纸会审和做好设计文件的技术交底工作", ""⟩
theorem rule_9b8b0c46fd08_15 (e) :
    evaluate check_9b8b0c46fd08_15 e = .opposed ↔ Violated check_9b8b0c46fd08_15 e :=
  conflict_iff _ _
example : tests check_9b8b0c46fd08_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第七条（节选）　开发区更名、调整规划面积或者区位的，应当符合规定条件，并按照有关申报程序报请批准。
条件下的两项义务
-/
def check_520b224087ac_7 : Branch := ⟨.dd, "开发区更名、调整规划面积或者区位的", "", "符合规定条件", "按照有关申报程序报请批准"⟩
theorem rule_520b224087ac_7 (e) :
    evaluate check_520b224087ac_7 e = .opposed ↔ Violated check_520b224087ac_7 e :=
  conflict_iff _ _
example : tests check_520b224087ac_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三十条（节选）　任何组织和个人不得强行指派志愿者、志愿服务组织提供服务，不得利用志愿者或者志愿服务组织名义、标识进行非法活动和营利性活动。
两项禁止
-/
def check_64cbf5323ab4_30 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿者、志愿服务组织提供服务", "利用志愿者或者志愿服务组织名义、标识进行非法活动和营利性活动"⟩
theorem rule_64cbf5323ab4_30 (e) :
    evaluate check_64cbf5323ab4_30 e = .opposed ↔ Violated check_64cbf5323ab4_30 e :=
  conflict_iff _ _
example : tests check_64cbf5323ab4_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第十条（节选）　文化市场经营者歇业或者终止营业的，应当依法向有关行政部门办理备案或者申请注销。
分句条件义务
-/
def check_808fd3eea8c1_10 : Branch := ⟨.d, "文化市场经营者歇业或者终止营业的", "", "依法向有关行政部门办理备案或者申请注销", ""⟩
theorem rule_808fd3eea8c1_10 (e) :
    evaluate check_808fd3eea8c1_10 e = .opposed ↔ Violated check_808fd3eea8c1_10 e :=
  conflict_iff _ _
example : tests check_808fd3eea8c1_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第三十七条（节选）　旅行社组织的旅游团队遇有自然灾害、事故灾难和公共卫生事件、社会安全事件等突发事件时，应当立即采取必要的避险、救助措施，并立即向当地旅游主管部门报告；
条件下的两项义务
-/
def check_590508e1bd80_37 : Branch := ⟨.dd, "旅行社组织的旅游团队遇有自然灾害、事故灾难和公共卫生事件、社会安全事件等突发事件时", "", "立即采取必要的避险、救助措施", "立即向当地旅游主管部门报告"⟩
theorem rule_590508e1bd80_37 (e) :
    evaluate check_590508e1bd80_37 e = .opposed ↔ Violated check_590508e1bd80_37 e :=
  conflict_iff _ _
example : tests check_590508e1bd80_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第三十八条（节选）　旅行社租用客运车辆、船舶的，应当选择具有相应资质的道路、水运经营者和已投保法定强制保险的车辆、船舶，并签订合同。
条件下的两项义务
-/
def check_590508e1bd80_38 : Branch := ⟨.dd, "旅行社租用客运车辆、船舶的", "", "选择具有相应资质的道路、水运经营者和已投保法定强制保险的车辆、船舶", "签订合同"⟩
theorem rule_590508e1bd80_38 (e) :
    evaluate check_590508e1bd80_38 e = .opposed ↔ Violated check_590508e1bd80_38 e :=
  conflict_iff _ _
example : tests check_590508e1bd80_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第四十七条（节选）　造成人身、财产损失的，旅游经营者应当依法承担相应责任。
分句条件义务
-/
def check_590508e1bd80_47 : Branch := ⟨.d, "造成人身、财产损失的", "旅游经营者", "依法承担相应责任", ""⟩
theorem rule_590508e1bd80_47 (e) :
    evaluate check_590508e1bd80_47 e = .opposed ↔ Violated check_590508e1bd80_47 e :=
  conflict_iff _ _
example : tests check_590508e1bd80_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第十四条（节选）　机动车所有人和使用人应当保持机动车污染物排放控制装置的正常运行，不得擅自拆除或者改装机动车污染控制装置。
义务与禁止
-/
def check_0d77b392756f_14 : Branch := ⟨.db, "", "机动车所有人和使用人", "保持机动车污染物排放控制装置的正常运行", "擅自拆除或者改装机动车污染控制装置"⟩
theorem rule_0d77b392756f_14 (e) :
    evaluate check_0d77b392756f_14 e = .opposed ↔ Violated check_0d77b392756f_14 e :=
  conflict_iff _ _
example : tests check_0d77b392756f_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第二十条（节选）　在用机动车排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_0d77b392756f_20 : Branch := ⟨.d, "在用机动车排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_0d77b392756f_20 (e) :
    evaluate check_0d77b392756f_20 e = .opposed ↔ Violated check_0d77b392756f_20 e :=
  conflict_iff _ _
example : tests check_0d77b392756f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第二十三条（节选）　任何单位和个人不得侵占、挪用国家档案馆的馆舍，不得擅自改变国家档案馆馆舍的功能和用途。
两项禁止
-/
def check_d721387f8041_23 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、挪用国家档案馆的馆舍", "擅自改变国家档案馆馆舍的功能和用途"⟩
theorem rule_d721387f8041_23 (e) :
    evaluate check_d721387f8041_23 e = .opposed ↔ Violated check_d721387f8041_23 e :=
  conflict_iff _ _
example : tests check_d721387f8041_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第二十四条（节选）　机关、团体、企业事业单位和其他组织向档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
分句条件义务
-/
def check_d721387f8041_24 : Branch := ⟨.d, "机关、团体、企业事业单位和其他组织向档案馆移交档案时", "", "对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作", ""⟩
theorem rule_d721387f8041_24 (e) :
    evaluate check_d721387f8041_24 e = .opposed ↔ Violated check_d721387f8041_24 e :=
  conflict_iff _ _
example : tests check_d721387f8041_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第二十三条（节选）　省、市、县人民政府启动气象灾害应急预案后，有关部门和单位应当按照职责和气象灾害应急预案确定的分工，做好各项应急处置工作。
分句条件义务
-/
def check_bb2b6795256d_23 : Branch := ⟨.d, "省、市、县人民政府启动气象灾害应急预案后", "有关部门和单位", "按照职责和气象灾害应急预案确定的分工，做好各项应急处置工作", ""⟩
theorem rule_bb2b6795256d_23 (e) :
    evaluate check_bb2b6795256d_23 e = .opposed ↔ Violated check_bb2b6795256d_23 e :=
  conflict_iff _ _
example : tests check_bb2b6795256d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第二十六条（节选）　暴雨、暴雪、霾等气象灾害红色预警信号生效期间，幼儿园、中小学校、中等职业学校应当按照当地人民政府有关规定采取停课等措施；
分句条件义务
-/
def check_bb2b6795256d_26 : Branch := ⟨.d, "暴雨、暴雪、霾等气象灾害红色预警信号生效期间", "幼儿园、中小学校、中等职业学校", "按照当地人民政府有关规定采取停课等措施", ""⟩
theorem rule_bb2b6795256d_26 (e) :
    evaluate check_bb2b6795256d_26 e = .opposed ↔ Violated check_bb2b6795256d_26 e :=
  conflict_iff _ _
example : tests check_bb2b6795256d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第二十七条（节选）　气象灾害发生地的单位和个人应当向调查人员如实提供情况，不得瞒报、谎报、虚报气象灾害情况。
义务与禁止
-/
def check_bb2b6795256d_27 : Branch := ⟨.db, "", "气象灾害发生地的单位和个人", "向调查人员如实提供情况", "瞒报、谎报、虚报气象灾害情况"⟩
theorem rule_bb2b6795256d_27 (e) :
    evaluate check_bb2b6795256d_27 e = .opposed ↔ Violated check_bb2b6795256d_27 e :=
  conflict_iff _ _
example : tests check_bb2b6795256d_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十六条（节选）　不能在商定期限内恢复原状或者改建的，应当依法给予赔偿。
分句条件义务
-/
def check_9e757a629462_26 : Branch := ⟨.d, "不能在商定期限内恢复原状或者改建的", "", "依法给予赔偿", ""⟩
theorem rule_9e757a629462_26 (e) :
    evaluate check_9e757a629462_26 e = .opposed ↔ Violated check_9e757a629462_26 e :=
  conflict_iff _ _
example : tests check_9e757a629462_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第十六条（节选）　护堤林、护岸林需要采伐的，应当依法办理采伐许可手续，并按照规定进行补种。
条件下的两项义务
-/
def check_5f86fcfe0080_16 : Branch := ⟨.dd, "护堤林、护岸林需要采伐的", "", "依法办理采伐许可手续", "按照规定进行补种"⟩
theorem rule_5f86fcfe0080_16 (e) :
    evaluate check_5f86fcfe0080_16 e = .opposed ↔ Violated check_5f86fcfe0080_16 e :=
  conflict_iff _ _
example : tests check_5f86fcfe0080_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第二十二条（节选）　涉河建设项目施工影响和降低防洪工程功能和标准的，建设单位应当按照水行政主管部门的要求及时恢复或者采取相应措施，确保防洪安全。
分句条件义务
-/
def check_5f86fcfe0080_22 : Branch := ⟨.d, "涉河建设项目施工影响和降低防洪工程功能和标准的", "建设单位", "按照水行政主管部门的要求及时恢复或者采取相应措施，确保防洪安全", ""⟩
theorem rule_5f86fcfe0080_22 (e) :
    evaluate check_5f86fcfe0080_22 e = .opposed ↔ Violated check_5f86fcfe0080_22 e :=
  conflict_iff _ _
example : tests check_5f86fcfe0080_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第三十条（节选）　水行政主管部门应当在采砂现场及时核发证明砂石来源合法的采运管理单，并不得收取费用。
义务与禁止
-/
def check_5f86fcfe0080_30 : Branch := ⟨.db, "", "水行政主管部门", "在采砂现场及时核发证明砂石来源合法的采运管理单", "收取费用"⟩
theorem rule_5f86fcfe0080_30 (e) :
    evaluate check_5f86fcfe0080_30 e = .opposed ↔ Violated check_5f86fcfe0080_30 e :=
  conflict_iff _ _
example : tests check_5f86fcfe0080_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第十七条（节选）　对符合规定条件的，应当及时提供法律援助，并通知申请人办理相关手续；
条件下的两项义务
-/
def check_0d78b7c20544_17 : Branch := ⟨.dd, "对符合规定条件的", "", "及时提供法律援助", "通知申请人办理相关手续"⟩
theorem rule_0d78b7c20544_17 (e) :
    evaluate check_0d78b7c20544_17 e = .opposed ↔ Violated check_0d78b7c20544_17 e :=
  conflict_iff _ _
example : tests check_0d78b7c20544_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第十一条（节选）　地方性法规、规章制定过程中，应当向社会公开征求意见，增强社会公众对立法精神的理解；
分句条件义务
-/
def check_5723ff26baf8_11 : Branch := ⟨.d, "地方性法规、规章制定过程中", "", "向社会公开征求意见，增强社会公众对立法精神的理解", ""⟩
theorem rule_5723ff26baf8_11 (e) :
    evaluate check_5723ff26baf8_11 e = .opposed ↔ Violated check_5723ff26baf8_11 e :=
  conflict_iff _ _
example : tests check_5723ff26baf8_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第二十条（节选）　突发事件应急处置结束后，应当及时返还测绘设备，并依照有关规定给予补偿。
条件下的两项义务
-/
def check_fa85c2912a87_20 : Branch := ⟨.dd, "突发事件应急处置结束后", "", "及时返还测绘设备", "依照有关规定给予补偿"⟩
theorem rule_fa85c2912a87_20 (e) :
    evaluate check_fa85c2912a87_20 e = .opposed ↔ Violated check_fa85c2912a87_20 e :=
  conflict_iff _ _
example : tests check_fa85c2912a87_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第十六条（节选）　任何单位和个人不得为其提供供油、供水、供冰等服务，不得代冻、转载、运输、收购、加工、销售其非法捕捞的渔获物。
两项禁止
-/
def check_5b40b9fb44f8_16 : Branch := ⟨.bb, "", "任何单位和个人", "为其提供供油、供水、供冰等服务", "代冻、转载、运输、收购、加工、销售其非法捕捞的渔获物"⟩
theorem rule_5b40b9fb44f8_16 (e) :
    evaluate check_5b40b9fb44f8_16 e = .opposed ↔ Violated check_5b40b9fb44f8_16 e :=
  conflict_iff _ _
example : tests check_5b40b9fb44f8_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第八条（节选）　没有国家标准、行业标准和地方标准的，应当符合社会普遍公认的安全、卫生要求。
分句条件义务
-/
def check_7a9adcfda7c8_8 : Branch := ⟨.d, "没有国家标准、行业标准和地方标准的", "", "符合社会普遍公认的安全、卫生要求", ""⟩
theorem rule_7a9adcfda7c8_8 (e) :
    evaluate check_7a9adcfda7c8_8 e = .opposed ↔ Violated check_7a9adcfda7c8_8 e :=
  conflict_iff _ _
example : tests check_7a9adcfda7c8_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第二十八条（节选）　汽车销售经营者不得强制消费者购买、使用其配套产品和相关服务，不得限制、指定保险公司和强制购买保险险种。
两项禁止
-/
def check_7a9adcfda7c8_28 : Branch := ⟨.bb, "", "汽车销售经营者", "强制消费者购买、使用其配套产品和相关服务", "限制、指定保险公司和强制购买保险险种"⟩
theorem rule_7a9adcfda7c8_28 (e) :
    evaluate check_7a9adcfda7c8_28 e = .opposed ↔ Violated check_7a9adcfda7c8_28 e :=
  conflict_iff _ _
example : tests check_7a9adcfda7c8_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第十七条（节选）　出租建筑物或者场所的，应当确认建筑物或者场所符合消防安全要求；
分句条件义务
-/
def check_7de84bb45287_17 : Branch := ⟨.d, "出租建筑物或者场所的", "", "确认建筑物或者场所符合消防安全要求", ""⟩
theorem rule_7de84bb45287_17 (e) :
    evaluate check_7de84bb45287_17 e = .opposed ↔ Violated check_7de84bb45287_17 e :=
  conflict_iff _ _
example : tests check_7de84bb45287_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第二十二条（节选）　施工前，建设单位或者监理单位应当核查民用建筑外墙外保温材料质量证明文件；
分句条件义务
-/
def check_7de84bb45287_22 : Branch := ⟨.d, "施工前", "建设单位或者监理单位", "核查民用建筑外墙外保温材料质量证明文件", ""⟩
theorem rule_7de84bb45287_22 (e) :
    evaluate check_7de84bb45287_22 e = .opposed ↔ Violated check_7de84bb45287_22 e :=
  conflict_iff _ _
example : tests check_7de84bb45287_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第十七条（节选）　被检验单位和个人应当予以配合，不得拒绝、阻挠、逃避。
义务与禁止
-/
def check_31a9e93aeb2b_17 : Branch := ⟨.db, "", "被检验单位和个人", "予以配合", "拒绝、阻挠、逃避"⟩
theorem rule_31a9e93aeb2b_17 (e) :
    evaluate check_31a9e93aeb2b_17 e = .opposed ↔ Violated check_31a9e93aeb2b_17 e :=
  conflict_iff _ _
example : tests check_31a9e93aeb2b_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第十四条（节选）　涉及国家重要湿地的，应当征求国务院林业草原主管部门的意见；
分句条件义务
-/
def check_bf7631348d3d_14 : Branch := ⟨.d, "涉及国家重要湿地的", "", "征求国务院林业草原主管部门的意见", ""⟩
theorem rule_bf7631348d3d_14 (e) :
    evaluate check_bf7631348d3d_14 e = .opposed ↔ Violated check_bf7631348d3d_14 e :=
  conflict_iff _ _
example : tests check_bf7631348d3d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第二十条（节选）　被检查的单位和个人应当提供有关资料，不得隐瞒和拒绝。
义务与禁止
-/
def check_e67428e3329d_20 : Branch := ⟨.db, "", "被检查的单位和个人", "提供有关资料", "隐瞒和拒绝"⟩
theorem rule_e67428e3329d_20 (e) :
    evaluate check_e67428e3329d_20 e = .opposed ↔ Violated check_e67428e3329d_20 e :=
  conflict_iff _ _
example : tests check_e67428e3329d_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第九条（节选）　在办理商品房预售许可证或者商品房现售备案前，建设单位应当将划定的物业管理区域资料送交县物业行政主管部门备案，并在房屋买卖合同中明示和在商品房销售现场公示。
条件下的两项义务
-/
def check_c717c743a0b1_9 : Branch := ⟨.dd, "在办理商品房预售许可证或者商品房现售备案前", "建设单位", "将划定的物业管理区域资料送交县物业行政主管部门备案", "在房屋买卖合同中明示和在商品房销售现场公示"⟩
theorem rule_c717c743a0b1_9 (e) :
    evaluate check_c717c743a0b1_9 e = .opposed ↔ Violated check_c717c743a0b1_9 e :=
  conflict_iff _ _
example : tests check_c717c743a0b1_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第二十七条（节选）　采用书面征求意见形式的，应当将征求意见书送交业主签收；
分句条件义务
-/
def check_c717c743a0b1_27 : Branch := ⟨.d, "采用书面征求意见形式的", "", "将征求意见书送交业主签收", ""⟩
theorem rule_c717c743a0b1_27 (e) :
    evaluate check_c717c743a0b1_27 e = .opposed ↔ Violated check_c717c743a0b1_27 e :=
  conflict_iff _ _
example : tests check_c717c743a0b1_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第四十四条（节选）　将未达到交付条件的新建物业交付给买受人的，应当承担相应的责任，并承担前期物业服务费用。
条件下的两项义务
-/
def check_c717c743a0b1_44 : Branch := ⟨.dd, "将未达到交付条件的新建物业交付给买受人的", "", "承担相应的责任", "承担前期物业服务费用"⟩
theorem rule_c717c743a0b1_44 (e) :
    evaluate check_c717c743a0b1_44 e = .opposed ↔ Violated check_c717c743a0b1_44 e :=
  conflict_iff _ _
example : tests check_c717c743a0b1_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第四十五条（节选）　新建物业交付使用前，物业服务企业和建设单位应当按照国家有关规定和前期物业服务合同约定，共同对物业共用部位、共用设施设备进行承接查验；
分句条件义务
-/
def check_c717c743a0b1_45 : Branch := ⟨.d, "新建物业交付使用前", "物业服务企业和建设单位", "按照国家有关规定和前期物业服务合同约定，共同对物业共用部位、共用设施设备进行承接查验", ""⟩
theorem rule_c717c743a0b1_45 (e) :
    evaluate check_c717c743a0b1_45 e = .opposed ↔ Violated check_c717c743a0b1_45 e :=
  conflict_iff _ _
example : tests check_c717c743a0b1_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第七十条（节选）　物业管理区域内依法配建的人民防空工程平时用作停车位的，应当按照设计文件在实地标注，并向全体业主开放。
条件下的两项义务
-/
def check_c717c743a0b1_70 : Branch := ⟨.dd, "物业管理区域内依法配建的人民防空工程平时用作停车位的", "", "按照设计文件在实地标注", "向全体业主开放"⟩
theorem rule_c717c743a0b1_70 (e) :
    evaluate check_c717c743a0b1_70 e = .opposed ↔ Violated check_c717c743a0b1_70 e :=
  conflict_iff _ _
example : tests check_c717c743a0b1_70 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第七十七条（节选）　未建立首期住宅专项维修资金或者余额不足首期筹集金额百分之三十的，业主应当按照国家和省、市的相关规定、管理规约和业主大会的决定，及时补建或者再次筹集。
分句条件义务
-/
def check_c717c743a0b1_77 : Branch := ⟨.d, "未建立首期住宅专项维修资金或者余额不足首期筹集金额百分之三十的", "业主", "按照国家和省、市的相关规定、管理规约和业主大会的决定，及时补建或者再次筹集", ""⟩
theorem rule_c717c743a0b1_77 (e) :
    evaluate check_c717c743a0b1_77 e = .opposed ↔ Violated check_c717c743a0b1_77 e :=
  conflict_iff _ _
example : tests check_c717c743a0b1_77 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第十八条（节选）　涉水产品经营单位不得伪造、变造或者冒用卫生许可、标签、标识、说明书、检验报告，不得销售无卫生许可的涉水产品。
两项禁止
-/
def check_cbdfd8f27e8b_18 : Branch := ⟨.bb, "", "涉水产品经营单位", "伪造、变造或者冒用卫生许可、标签、标识、说明书、检验报告", "销售无卫生许可的涉水产品"⟩
theorem rule_cbdfd8f27e8b_18 (e) :
    evaluate check_cbdfd8f27e8b_18 e = .opposed ↔ Violated check_cbdfd8f27e8b_18 e :=
  conflict_iff _ _
example : tests check_cbdfd8f27e8b_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第二十一条（节选）　任何单位和个人不得瞒报、缓报、谎报生活饮用水污染事件，不得隐匿、毁灭有关证据。
两项禁止
-/
def check_cbdfd8f27e8b_21 : Branch := ⟨.bb, "", "任何单位和个人", "瞒报、缓报、谎报生活饮用水污染事件", "隐匿、毁灭有关证据"⟩
theorem rule_cbdfd8f27e8b_21 (e) :
    evaluate check_cbdfd8f27e8b_21 e = .opposed ↔ Violated check_cbdfd8f27e8b_21 e :=
  conflict_iff _ _
example : tests check_cbdfd8f27e8b_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十条（节选）　因建设确需对已规划的电力设施用地、架空输电线路走廊和电力电缆通道的位置进行调整的，应当征得电力管理部门同意，并依法办理审批手续。
条件下的两项义务
-/
def check_28c7987d7db7_10 : Branch := ⟨.dd, "因建设确需对已规划的电力设施用地、架空输电线路走廊和电力电缆通道的位置进行调整的", "", "征得电力管理部门同意", "依法办理审批手续"⟩
theorem rule_28c7987d7db7_10 (e) :
    evaluate check_28c7987d7db7_10 e = .opposed ↔ Violated check_28c7987d7db7_10 e :=
  conflict_iff _ _
example : tests check_28c7987d7db7_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第十二条（节选）　饲养者自主使用投入品的，应当承担相应的畜禽产品质量安全责任；
分句条件义务
-/
def check_95a90ad40c50_12 : Branch := ⟨.d, "饲养者自主使用投入品的", "", "承担相应的畜禽产品质量安全责任", ""⟩
theorem rule_95a90ad40c50_12 (e) :
    evaluate check_95a90ad40c50_12 e = .opposed ↔ Violated check_95a90ad40c50_12 e :=
  conflict_iff _ _
example : tests check_95a90ad40c50_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第三十条（节选）　对涉嫌犯罪的，应当及时移送公安机关处理。
分句条件义务
-/
def check_95a90ad40c50_30 : Branch := ⟨.d, "对涉嫌犯罪的", "", "及时移送公安机关处理", ""⟩
theorem rule_95a90ad40c50_30 (e) :
    evaluate check_95a90ad40c50_30 e = .opposed ↔ Violated check_95a90ad40c50_30 e :=
  conflict_iff _ _
example : tests check_95a90ad40c50_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第二十六条（节选）　任何单位和个人不得为未经定点违法从事畜禽屠宰活动的单位或者个人提供畜禽屠宰场所或者畜禽产品储存设施，不得为对畜禽或者畜禽产品注水或者注入其他物质的单位或者个人提供场所。
两项禁止
-/
def check_c7178334f4ab_26 : Branch := ⟨.bb, "", "任何单位和个人", "为未经定点违法从事畜禽屠宰活动的单位或者个人提供畜禽屠宰场所或者畜禽产品储存设施", "为对畜禽或者畜禽产品注水或者注入其他物质的单位或者个人提供场所"⟩
theorem rule_c7178334f4ab_26 (e) :
    evaluate check_c7178334f4ab_26 e = .opposed ↔ Violated check_c7178334f4ab_26 e :=
  conflict_iff _ _
example : tests check_c7178334f4ab_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第二十九条（节选）　不属于其职责范围的，应当移送有关部门和单位处理；
分句条件义务
-/
def check_6eb7027b236e_29 : Branch := ⟨.d, "不属于其职责范围的", "", "移送有关部门和单位处理", ""⟩
theorem rule_6eb7027b236e_29 (e) :
    evaluate check_6eb7027b236e_29 e = .opposed ↔ Violated check_6eb7027b236e_29 e :=
  conflict_iff _ _
example : tests check_6eb7027b236e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第二十三条（节选）　当事人向有管辖权的人民法院申请确认知识产权调解协议的，人民法院应当依法予以审查，并作出是否确认的决定。
条件下的两项义务
-/
def check_250f920bf3a6_23 : Branch := ⟨.dd, "当事人向有管辖权的人民法院申请确认知识产权调解协议的", "人民法院", "依法予以审查", "作出是否确认的决定"⟩
theorem rule_250f920bf3a6_23 (e) :
    evaluate check_250f920bf3a6_23 e = .opposed ↔ Violated check_250f920bf3a6_23 e :=
  conflict_iff _ _
example : tests check_250f920bf3a6_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
