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

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第十三条（节选）　申请人提交的不动产登记申请材料齐全、符合法定形式的，不动产登记机构应当受理登记申请，并书面告知申请人；
条件下的两项义务
-/
def check_33d26e8efb13_13 : Branch := ⟨.dd, "申请人提交的不动产登记申请材料齐全、符合法定形式的", "不动产登记机构", "受理登记申请", "书面告知申请人"⟩
theorem rule_33d26e8efb13_13 (e) :
    evaluate check_33d26e8efb13_13 e = .opposed ↔ Violated check_33d26e8efb13_13 e :=
  conflict_iff _ _
example : tests check_33d26e8efb13_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第十五条（节选）　符合登记规定的，不动产登记机构应当将不动产有关事项记载于不动产登记簿；
分句条件义务
-/
def check_33d26e8efb13_15 : Branch := ⟨.d, "符合登记规定的", "不动产登记机构", "将不动产有关事项记载于不动产登记簿", ""⟩
theorem rule_33d26e8efb13_15 (e) :
    evaluate check_33d26e8efb13_15 e = .opposed ↔ Violated check_33d26e8efb13_15 e :=
  conflict_iff _ _
example : tests check_33d26e8efb13_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第四十三条（节选）　地上有森林、林木的，应当在申请土地承包经营权不动产登记时一并申请登记。
分句条件义务
-/
def check_33d26e8efb13_43 : Branch := ⟨.d, "地上有森林、林木的", "", "在申请土地承包经营权不动产登记时一并申请登记", ""⟩
theorem rule_33d26e8efb13_43 (e) :
    evaluate check_33d26e8efb13_43 e = .opposed ↔ Violated check_33d26e8efb13_43 e :=
  conflict_iff _ _
example : tests check_33d26e8efb13_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第七十条（节选）　不动产登记机构工作人员应当严格按照规定的不动产登记信息查询范围、程序等要求提供查询，不得擅自扩大不动产登记信息的查询范围。
义务与禁止
-/
def check_33d26e8efb13_70 : Branch := ⟨.db, "", "不动产登记机构工作人员", "严格按照规定的不动产登记信息查询范围、程序等要求提供查询", "擅自扩大不动产登记信息的查询范围"⟩
theorem rule_33d26e8efb13_70 (e) :
    evaluate check_33d26e8efb13_70 e = .opposed ↔ Violated check_33d26e8efb13_70 e :=
  conflict_iff _ _
example : tests check_33d26e8efb13_70 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第七十六条（节选）　不动产登记机构受理申请后，应当进行核查并将有关情况在本市主要报纸上予以公告；
分句条件义务
-/
def check_33d26e8efb13_76 : Branch := ⟨.d, "不动产登记机构受理申请后", "", "进行核查并将有关情况在本市主要报纸上予以公告", ""⟩
theorem rule_33d26e8efb13_76 (e) :
    evaluate check_33d26e8efb13_76 e = .opposed ↔ Violated check_33d26e8efb13_76 e :=
  conflict_iff _ _
example : tests check_33d26e8efb13_76 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第十五条（节选）　办学单位开展继续教育活动时，应当保证教学质量，并接受有关部门的指导和监督。
条件下的两项义务
-/
def check_3045d1dfb912_15 : Branch := ⟨.dd, "办学单位开展继续教育活动时", "", "保证教学质量", "接受有关部门的指导和监督"⟩
theorem rule_3045d1dfb912_15 (e) :
    evaluate check_3045d1dfb912_15 e = .opposed ↔ Violated check_3045d1dfb912_15 e :=
  conflict_iff _ _
example : tests check_3045d1dfb912_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四十七条（节选）　任何组织和个人不得对中医药作虚假、夸大宣传，不得冒用中医药名义牟取不正当利益、损害社会公共利益。
两项禁止
-/
def check_fe8bfe3d2452_47 : Branch := ⟨.bb, "", "任何组织和个人", "对中医药作虚假、夸大宣传", "冒用中医药名义牟取不正当利益、损害社会公共利益"⟩
theorem rule_fe8bfe3d2452_47 (e) :
    evaluate check_fe8bfe3d2452_47 e = .opposed ↔ Violated check_fe8bfe3d2452_47 e :=
  conflict_iff _ _
example : tests check_fe8bfe3d2452_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第十九条（节选）　在大会闭会期间，应当立即报告人民代表大会主席团。
分句条件义务
-/
def check_97138df545c7_19 : Branch := ⟨.d, "在大会闭会期间", "", "立即报告人民代表大会主席团", ""⟩
theorem rule_97138df545c7_19 (e) :
    evaluate check_97138df545c7_19 e = .opposed ↔ Violated check_97138df545c7_19 e :=
  conflict_iff _ _
example : tests check_97138df545c7_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第二十七条（节选）　给生产者或者销售者造成直接经济损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_c412e2e5f2d1_27 : Branch := ⟨.d, "给生产者或者销售者造成直接经济损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_c412e2e5f2d1_27 (e) :
    evaluate check_c412e2e5f2d1_27 e = .opposed ↔ Violated check_c412e2e5f2d1_27 e :=
  conflict_iff _ _
example : tests check_c412e2e5f2d1_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第十六条（节选）　符合法律、法规规定生育的妇女怀孕后，应当向夫妻任意一方户籍地或者居住地的街道办事处或者乡、镇人民政府办理生育服务登记，接受孕产期保健服务。
分句条件义务
-/
def check_a0fc0b3c2f55_16 : Branch := ⟨.d, "符合法律、法规规定生育的妇女怀孕后", "", "向夫妻任意一方户籍地或者居住地的街道办事处或者乡、镇人民政府办理生育服务登记，接受孕产期保健服务", ""⟩
theorem rule_a0fc0b3c2f55_16 (e) :
    evaluate check_a0fc0b3c2f55_16 e = .opposed ↔ Violated check_a0fc0b3c2f55_16 e :=
  conflict_iff _ _
example : tests check_a0fc0b3c2f55_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第十四条（节选）　代表所提建议、批评和意见需要两个以上机关、组织办理的，应当分别确定承办的机关、组织，并明确办理内容和办理事项。
条件下的两项义务
-/
def check_6d1388a5ca37_14 : Branch := ⟨.dd, "代表所提建议、批评和意见需要两个以上机关、组织办理的", "", "分别确定承办的机关、组织", "明确办理内容和办理事项"⟩
theorem rule_6d1388a5ca37_14 (e) :
    evaluate check_6d1388a5ca37_14 e = .opposed ↔ Violated check_6d1388a5ca37_14 e :=
  conflict_iff _ _
example : tests check_6d1388a5ca37_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第七条（节选）　不附法规草案的，应当说明需要规范的主要内容和依据。
分句条件义务
-/
def check_8b7fb74b7800_7 : Branch := ⟨.d, "不附法规草案的", "", "说明需要规范的主要内容和依据", ""⟩
theorem rule_8b7fb74b7800_7 (e) :
    evaluate check_8b7fb74b7800_7 e = .opposed ↔ Violated check_8b7fb74b7800_7 e :=
  conflict_iff _ _
example : tests check_8b7fb74b7800_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四十二条（节选）　规范性文件备案审查工作结束后，法制工作委员会、相关专委会、工作机构应当做好相关资料的整理工作，并移交人大常委会办公厅（室）存档。
条件下的两项义务
-/
def check_0c36f6d1d318_42 : Branch := ⟨.dd, "规范性文件备案审查工作结束后", "法制工作委员会、相关专委会、工作机构", "做好相关资料的整理工作", "移交人大常委会办公厅（室）存档"⟩
theorem rule_0c36f6d1d318_42 (e) :
    evaluate check_0c36f6d1d318_42 e = .opposed ↔ Violated check_0c36f6d1d318_42 e :=
  conflict_iff _ _
example : tests check_0c36f6d1d318_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第十七条（节选）　对不执行决议、决定或者执行决议、决定不力造成严重后果的，应当通过询问、质询、特定问题调查等方式加强监督。
分句条件义务
-/
def check_d4c2df3fc5cd_17 : Branch := ⟨.d, "对不执行决议、决定或者执行决议、决定不力造成严重后果的", "", "通过询问、质询、特定问题调查等方式加强监督", ""⟩
theorem rule_d4c2df3fc5cd_17 (e) :
    evaluate check_d4c2df3fc5cd_17 e = .opposed ↔ Violated check_d4c2df3fc5cd_17 e :=
  conflict_iff _ _
example : tests check_d4c2df3fc5cd_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十一条（节选）　因病或者其他特殊原因不能出席的，应当向秘书处书面请假并经批准。
分句条件义务
-/
def check_afc2181346ad_21 : Branch := ⟨.d, "因病或者其他特殊原因不能出席的", "", "向秘书处书面请假并经批准", ""⟩
theorem rule_afc2181346ad_21 (e) :
    evaluate check_afc2181346ad_21 e = .opposed ↔ Violated check_afc2181346ad_21 e :=
  conflict_iff _ _
example : tests check_afc2181346ad_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十九条（节选）　不附地方性法规草案的，应当说明需要规范的主要内容和依据。
分句条件义务
-/
def check_afc2181346ad_29 : Branch := ⟨.d, "不附地方性法规草案的", "", "说明需要规范的主要内容和依据", ""⟩
theorem rule_afc2181346ad_29 (e) :
    evaluate check_afc2181346ad_29 e = .opposed ↔ Violated check_afc2181346ad_29 e :=
  conflict_iff _ _
example : tests check_afc2181346ad_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十八条（节选）　企业申请办理地址等相关变更登记的，市和区人民政府有关部门应当依法予以办理，不得违背企业意愿限制企业自由迁移。
条件下的义务与禁止
-/
def check_f1fa9058ea0b_18 : Branch := ⟨.db, "企业申请办理地址等相关变更登记的", "市和区人民政府有关部门", "依法予以办理", "违背企业意愿限制企业自由迁移"⟩
theorem rule_f1fa9058ea0b_18 (e) :
    evaluate check_f1fa9058ea0b_18 e = .opposed ↔ Violated check_f1fa9058ea0b_18 e :=
  conflict_iff _ _
example : tests check_f1fa9058ea0b_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第二十条（节选）　标准地投资建设合同签订后，有关部门应当对合同履行情况进行监督管理，项目建成投产后按照法定条件和约定标准验收。
分句条件义务
-/
def check_f1fa9058ea0b_20 : Branch := ⟨.d, "标准地投资建设合同签订后", "有关部门", "对合同履行情况进行监督管理，项目建成投产后按照法定条件和约定标准验收", ""⟩
theorem rule_f1fa9058ea0b_20 (e) :
    evaluate check_f1fa9058ea0b_20 e = .opposed ↔ Violated check_f1fa9058ea0b_20 e :=
  conflict_iff _ _
example : tests check_f1fa9058ea0b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第四十三条（节选）　被检查单位不得拒绝市住房公积金管理中心的监督检查，不得谎报、瞒报相关信息。
两项禁止
-/
def check_545467a8a381_43 : Branch := ⟨.bb, "", "被检查单位", "拒绝市住房公积金管理中心的监督检查", "谎报、瞒报相关信息"⟩
theorem rule_545467a8a381_43 (e) :
    evaluate check_545467a8a381_43 e = .opposed ↔ Violated check_545467a8a381_43 e :=
  conflict_iff _ _
example : tests check_545467a8a381_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十三条（节选）　既有住宅不符合国家现行住宅设计规范温度要求的，应当逐步进行建筑节能改造和供热系统改造，并按照计划逐步实行供热计量收费；
条件下的两项义务
-/
def check_0ce0f903c0b2_13 : Branch := ⟨.dd, "既有住宅不符合国家现行住宅设计规范温度要求的", "", "逐步进行建筑节能改造和供热系统改造", "按照计划逐步实行供热计量收费"⟩
theorem rule_0ce0f903c0b2_13 (e) :
    evaluate check_0ce0f903c0b2_13 e = .opposed ↔ Violated check_0ce0f903c0b2_13 e :=
  conflict_iff _ _
example : tests check_0ce0f903c0b2_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第三十三条（节选）　需要入户抢修而用热户不能及时赶到现场的，供热单位应当通知公安机关、街道办事处和物业服务企业配合入户抢修。
分句条件义务
-/
def check_0ce0f903c0b2_33 : Branch := ⟨.d, "需要入户抢修而用热户不能及时赶到现场的", "供热单位", "通知公安机关、街道办事处和物业服务企业配合入户抢修", ""⟩
theorem rule_0ce0f903c0b2_33 (e) :
    evaluate check_0ce0f903c0b2_33 e = .opposed ↔ Violated check_0ce0f903c0b2_33 e :=
  conflict_iff _ _
example : tests check_0ce0f903c0b2_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第十一条（节选）　电力设施保护区内的障碍物危害供电设施安全的，其障碍物的所有人或者管理人应当排除危害；
分句条件义务
-/
def check_1932c9dd51bc_11 : Branch := ⟨.d, "电力设施保护区内的障碍物危害供电设施安全的", "其障碍物的所有人或者管理人", "排除危害", ""⟩
theorem rule_1932c9dd51bc_11 (e) :
    evaluate check_1932c9dd51bc_11 e = .opposed ↔ Violated check_1932c9dd51bc_11 e :=
  conflict_iff _ _
example : tests check_1932c9dd51bc_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第十六条（节选）　政务数据属于有条件共享和不予共享的，数据提供单位应当提供法律、法规、规章依据，并向本级互联网信息主管部门备案。
条件下的两项义务
-/
def check_2523c83fab3b_16 : Branch := ⟨.dd, "政务数据属于有条件共享和不予共享的", "数据提供单位", "提供法律、法规、规章依据", "向本级互联网信息主管部门备案"⟩
theorem rule_2523c83fab3b_16 (e) :
    evaluate check_2523c83fab3b_16 e = .opposed ↔ Violated check_2523c83fab3b_16 e :=
  conflict_iff _ _
example : tests check_2523c83fab3b_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第三十三条（节选）　智能网联汽车上路行驶时，应当监控车辆运行状态和周围环境，并开启车内外自动驾驶模式安全提示；
条件下的两项义务
-/
def check_2deb94a4c7e5_33 : Branch := ⟨.dd, "智能网联汽车上路行驶时", "", "监控车辆运行状态和周围环境", "开启车内外自动驾驶模式安全提示"⟩
theorem rule_2deb94a4c7e5_33 (e) :
    evaluate check_2deb94a4c7e5_33 e = .opposed ↔ Violated check_2deb94a4c7e5_33 e :=
  conflict_iff _ _
example : tests check_2deb94a4c7e5_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第四十一条（节选）　发生或者可能发生突发事件的，应当立即采取措施，并按照规定及时向有关主管部门报告。
条件下的两项义务
-/
def check_2deb94a4c7e5_41 : Branch := ⟨.dd, "发生或者可能发生突发事件的", "", "立即采取措施", "按照规定及时向有关主管部门报告"⟩
theorem rule_2deb94a4c7e5_41 (e) :
    evaluate check_2deb94a4c7e5_41 e = .opposed ↔ Violated check_2deb94a4c7e5_41 e :=
  conflict_iff _ _
example : tests check_2deb94a4c7e5_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第九条（节选）　在组织实施应用类科技项目时，应当明确项目承担者的科技成果转化义务，并将科技成果转化和知识产权创造、运用作为立项和验收的重要内容和依据。
条件下的两项义务
-/
def check_6fa23c517bf7_9 : Branch := ⟨.dd, "在组织实施应用类科技项目时", "", "明确项目承担者的科技成果转化义务", "将科技成果转化和知识产权创造、运用作为立项和验收的重要内容和依据"⟩
theorem rule_6fa23c517bf7_9 (e) :
    evaluate check_6fa23c517bf7_9 e = .opposed ↔ Violated check_6fa23c517bf7_9 e :=
  conflict_iff _ _
example : tests check_6fa23c517bf7_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第二十五条（节选）　任何组织和个人不得利用健身活动从事宣扬封建迷信、违背社会公德、扰乱公共秩序、损害公民身心健康的行为，不得影响他人正常的学习、工作和生活。
两项禁止
-/
def check_ccea61a72eec_25 : Branch := ⟨.bb, "", "任何组织和个人", "利用健身活动从事宣扬封建迷信、违背社会公德、扰乱公共秩序、损害公民身心健康的行为", "影响他人正常的学习、工作和生活"⟩
theorem rule_ccea61a72eec_25 (e) :
    evaluate check_ccea61a72eec_25 e = .opposed ↔ Violated check_ccea61a72eec_25 e :=
  conflict_iff _ _
example : tests check_ccea61a72eec_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第五条（节选）　确需调整公共消防设施用地的，应当确定调整或重建位置，并按照法定程序报批。
条件下的两项义务
-/
def check_dfe24e93943f_5 : Branch := ⟨.dd, "确需调整公共消防设施用地的", "", "确定调整或重建位置", "按照法定程序报批"⟩
theorem rule_dfe24e93943f_5 (e) :
    evaluate check_dfe24e93943f_5 e = .opposed ↔ Violated check_dfe24e93943f_5 e :=
  conflict_iff _ _
example : tests check_dfe24e93943f_5 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第十九条（节选）　需要利用河流、池塘等天然水源作为消防水源的，所在区人民政府应当负责组织设置消防取水平台（码头）等设施，并配备明显的安全标识和必要的防护设施；
条件下的两项义务
-/
def check_dfe24e93943f_19 : Branch := ⟨.dd, "需要利用河流、池塘等天然水源作为消防水源的", "所在区人民政府", "负责组织设置消防取水平台（码头）等设施", "配备明显的安全标识和必要的防护设施"⟩
theorem rule_dfe24e93943f_19 (e) :
    evaluate check_dfe24e93943f_19 e = .opposed ↔ Violated check_dfe24e93943f_19 e :=
  conflict_iff _ _
example : tests check_dfe24e93943f_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第二十四条（节选）　火灾现场需要临时加压供水的，有关维护单位应当及时予以配合。
分句条件义务
-/
def check_dfe24e93943f_24 : Branch := ⟨.d, "火灾现场需要临时加压供水的", "有关维护单位", "及时予以配合", ""⟩
theorem rule_dfe24e93943f_24 (e) :
    evaluate check_dfe24e93943f_24 e = .opposed ↔ Violated check_dfe24e93943f_24 e :=
  conflict_iff _ _
example : tests check_dfe24e93943f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第二十九条（节选）　施工现场由两个以上施工单位管理时，建设单位应当明确各方的消防安全责任，并确定责任人对消防车通道进行统一管理。
条件下的两项义务
-/
def check_dfe24e93943f_29 : Branch := ⟨.dd, "施工现场由两个以上施工单位管理时", "建设单位", "明确各方的消防安全责任", "确定责任人对消防车通道进行统一管理"⟩
theorem rule_dfe24e93943f_29 (e) :
    evaluate check_dfe24e93943f_29 e = .opposed ↔ Violated check_dfe24e93943f_29 e :=
  conflict_iff _ _
example : tests check_dfe24e93943f_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第三十五条（节选）　在修建道路以及停电、停水、截断通信线路时有可能影响消防队灭火救援的，有关单位必须事先通知当地消防救援机构，并落实相应的应急保障措施。
条件下的两项义务
-/
def check_dfe24e93943f_35 : Branch := ⟨.dd, "在修建道路以及停电、停水、截断通信线路时有可能影响消防队灭火救援的", "有关单位", "事先通知当地消防救援机构", "落实相应的应急保障措施"⟩
theorem rule_dfe24e93943f_35 (e) :
    evaluate check_dfe24e93943f_35 e = .opposed ↔ Violated check_dfe24e93943f_35 e :=
  conflict_iff _ _
example : tests check_dfe24e93943f_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第六条（节选）　任何单位和个人不得阻碍依法进行的公共电信基础设施建设，不得危害公共电信基础设施安全。
两项禁止
-/
def check_ee90328799ee_6 : Branch := ⟨.bb, "", "任何单位和个人", "阻碍依法进行的公共电信基础设施建设", "危害公共电信基础设施安全"⟩
theorem rule_ee90328799ee_6 (e) :
    evaluate check_ee90328799ee_6 e = .opposed ↔ Violated check_ee90328799ee_6 e :=
  conflict_iff _ _
example : tests check_ee90328799ee_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第二十条（节选）　运营者不明确的，应当告知市电信管理部门。
分句条件义务
-/
def check_ee90328799ee_20 : Branch := ⟨.d, "运营者不明确的", "", "告知市电信管理部门", ""⟩
theorem rule_ee90328799ee_20 (e) :
    evaluate check_ee90328799ee_20 e = .opposed ↔ Violated check_ee90328799ee_20 e :=
  conflict_iff _ _
example : tests check_ee90328799ee_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第二十一条（节选）　公共电信基础设施保护标志和防护设施损毁的，应当及时修复或者更新。
分句条件义务
-/
def check_ee90328799ee_21 : Branch := ⟨.d, "公共电信基础设施保护标志和防护设施损毁的", "", "及时修复或者更新", ""⟩
theorem rule_ee90328799ee_21 (e) :
    evaluate check_ee90328799ee_21 e = .opposed ↔ Violated check_ee90328799ee_21 e :=
  conflict_iff _ _
example : tests check_ee90328799ee_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第十三条（节选）　新建、改建公路需要安装道路交通智能管理设施的，相关行政主管部门应当按照有关标准和规范，统筹规划并组织安装。
分句条件义务
-/
def check_14204e7dde11_13 : Branch := ⟨.d, "新建、改建公路需要安装道路交通智能管理设施的", "相关行政主管部门", "按照有关标准和规范，统筹规划并组织安装", ""⟩
theorem rule_14204e7dde11_13 (e) :
    evaluate check_14204e7dde11_13 e = .opposed ↔ Violated check_14204e7dde11_13 e :=
  conflict_iff _ _
example : tests check_14204e7dde11_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三十一条（节选）　需要加固、改造公路及其附属设施或者委托护送的，应当承担相关费用。
分句条件义务
-/
def check_14204e7dde11_31 : Branch := ⟨.d, "需要加固、改造公路及其附属设施或者委托护送的", "", "承担相关费用", ""⟩
theorem rule_14204e7dde11_31 (e) :
    evaluate check_14204e7dde11_31 e = .opposed ↔ Violated check_14204e7dde11_31 e :=
  conflict_iff _ _
example : tests check_14204e7dde11_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三十四条（节选）　地下管线发生紧急故障确需掘路抢修的，管线产权单位应当通知公路管理部门，并在二十四小时内提出补办审批手续申请。
条件下的两项义务
-/
def check_14204e7dde11_34 : Branch := ⟨.dd, "地下管线发生紧急故障确需掘路抢修的", "管线产权单位", "通知公路管理部门", "在二十四小时内提出补办审批手续申请"⟩
theorem rule_14204e7dde11_34 (e) :
    evaluate check_14204e7dde11_34 e = .opposed ↔ Violated check_14204e7dde11_34 e :=
  conflict_iff _ _
example : tests check_14204e7dde11_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三十九条（节选）　未经市交通运输主管部门同意，收费公路经营企业不得停止收费公路收费站、服务区运营，不得封闭互通立交匝道。
条件下的两项禁止
-/
def check_14204e7dde11_39 : Branch := ⟨.bb, "未经市交通运输主管部门同意", "收费公路经营企业", "停止收费公路收费站、服务区运营", "封闭互通立交匝道"⟩
theorem rule_14204e7dde11_39 (e) :
    evaluate check_14204e7dde11_39 e = .opposed ↔ Violated check_14204e7dde11_39 e :=
  conflict_iff _ _
example : tests check_14204e7dde11_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第十二条（节选）　已建成的居民住宅区无养老服务设施或者现有设施没有达到国家和本市相关规划和标准要求的，区人民政府应当根据本行政区域养老服务需要，通过建设、购置、置换、租赁等方式配置养老服务设施。
分句条件义务
-/
def check_c1f051990a50_12 : Branch := ⟨.d, "已建成的居民住宅区无养老服务设施或者现有设施没有达到国家和本市相关规划和标准要求的", "区人民政府", "根据本行政区域养老服务需要，通过建设、购置、置换、租赁等方式配置养老服务设施", ""⟩
theorem rule_c1f051990a50_12 (e) :
    evaluate check_c1f051990a50_12 e = .opposed ↔ Violated check_c1f051990a50_12 e :=
  conflict_iff _ _
example : tests check_c1f051990a50_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第十六条（节选）　涉及人身安全、农产品质量安全和环境保护技术要求的，应当符合强制执行的技术规范。
分句条件义务
-/
def check_140d55b85f46_16 : Branch := ⟨.d, "涉及人身安全、农产品质量安全和环境保护技术要求的", "", "符合强制执行的技术规范", ""⟩
theorem rule_140d55b85f46_16 (e) :
    evaluate check_140d55b85f46_16 e = .opposed ↔ Violated check_140d55b85f46_16 e :=
  conflict_iff _ _
example : tests check_140d55b85f46_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第二十一条（节选）　给用户造成损失的，应当依法赔偿损失。
分句条件义务
-/
def check_140d55b85f46_21 : Branch := ⟨.d, "给用户造成损失的", "", "依法赔偿损失", ""⟩
theorem rule_140d55b85f46_21 (e) :
    evaluate check_140d55b85f46_21 e = .opposed ↔ Violated check_140d55b85f46_21 e :=
  conflict_iff _ _
example : tests check_140d55b85f46_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十八条（节选）　任何单位和个人不得强迫农民建立、加入或者退出农民专业合作社，不得干预农民专业合作社的自主经营权和内部事务。
两项禁止
-/
def check_d0155772349b_38 : Branch := ⟨.bb, "", "任何单位和个人", "强迫农民建立、加入或者退出农民专业合作社", "干预农民专业合作社的自主经营权和内部事务"⟩
theorem rule_d0155772349b_38 (e) :
    evaluate check_d0155772349b_38 e = .opposed ↔ Violated check_d0155772349b_38 e :=
  conflict_iff _ _
example : tests check_d0155772349b_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第十一条（节选）　农药临时登记、农药登记需续展的，应当在登记有效期届满三十日前，向市农药监督管理机构提出申请。
分句条件义务
-/
def check_adb92337add6_11 : Branch := ⟨.d, "农药临时登记、农药登记需续展的", "", "在登记有效期届满三十日前，向市农药监督管理机构提出申请", ""⟩
theorem rule_adb92337add6_11 (e) :
    evaluate check_adb92337add6_11 e = .opposed ↔ Violated check_adb92337add6_11 e :=
  conflict_iff _ _
example : tests check_adb92337add6_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第十九条（节选）　购买高毒、剧毒农药的，应当出示有效证明，并如实说明用途。
条件下的两项义务
-/
def check_adb92337add6_19 : Branch := ⟨.dd, "购买高毒、剧毒农药的", "", "出示有效证明", "如实说明用途"⟩
theorem rule_adb92337add6_19 (e) :
    evaluate check_adb92337add6_19 e = .opposed ↔ Violated check_adb92337add6_19 e :=
  conflict_iff _ _
example : tests check_adb92337add6_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第二十一条（节选）　决定变更的，应当发布变更公告或者以其他适当方式通知有关人员。
分句条件义务
-/
def check_e57897d929e7_21 : Branch := ⟨.d, "决定变更的", "", "发布变更公告或者以其他适当方式通知有关人员", ""⟩
theorem rule_e57897d929e7_21 (e) :
    evaluate check_e57897d929e7_21 e = .opposed ↔ Violated check_e57897d929e7_21 e :=
  conflict_iff _ _
example : tests check_e57897d929e7_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第十五条（节选）　发现非法携带管制器具及易燃易爆、有毒有害等危险品的人员进入医院的，应当予以制止，并向公安机关报告。
条件下的两项义务
-/
def check_2fec6f709158_15 : Branch := ⟨.dd, "发现非法携带管制器具及易燃易爆、有毒有害等危险品的人员进入医院的", "", "予以制止", "向公安机关报告"⟩
theorem rule_2fec6f709158_15 (e) :
    evaluate check_2fec6f709158_15 e = .opposed ↔ Violated check_2fec6f709158_15 e :=
  conflict_iff _ _
example : tests check_2fec6f709158_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第十六条（节选）　发现倒卖挂号凭证的，医院保安人员应当及时制止，并报告公安机关依法处理。
条件下的两项义务
-/
def check_2fec6f709158_16 : Branch := ⟨.dd, "发现倒卖挂号凭证的", "医院保安人员", "及时制止", "报告公安机关依法处理"⟩
theorem rule_2fec6f709158_16 (e) :
    evaluate check_2fec6f709158_16 e = .opposed ↔ Violated check_2fec6f709158_16 e :=
  conflict_iff _ _
example : tests check_2fec6f709158_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第十六条（节选）　华侨在本市办理继承遗产、接受遗赠和赠与的，有关部门应当根据华侨的合理请求，提供协助。
分句条件义务
-/
def check_afcb3a1cbe7d_16 : Branch := ⟨.d, "华侨在本市办理继承遗产、接受遗赠和赠与的", "有关部门", "根据华侨的合理请求，提供协助", ""⟩
theorem rule_afcb3a1cbe7d_16 (e) :
    evaluate check_afcb3a1cbe7d_16 e = .opposed ↔ Violated check_afcb3a1cbe7d_16 e :=
  conflict_iff _ _
example : tests check_afcb3a1cbe7d_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二十条（节选）　符合临时救助条件的，其居住地的街道办事处、乡镇人民政府应当按照国家和本市有关规定给予救助，居民委员会、村民委员会协助做好相关救助工作。
分句条件义务
-/
def check_afcb3a1cbe7d_20 : Branch := ⟨.d, "符合临时救助条件的", "其居住地的街道办事处、乡镇人民政府", "按照国家和本市有关规定给予救助，居民委员会、村民委员会协助做好相关救助工作", ""⟩
theorem rule_afcb3a1cbe7d_20 (e) :
    evaluate check_afcb3a1cbe7d_20 e = .opposed ↔ Violated check_afcb3a1cbe7d_20 e :=
  conflict_iff _ _
example : tests check_afcb3a1cbe7d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第三十条（节选）　市和区人民政府及有关部门在制定公共政策时，应当考虑和反映华侨的合法利益与诉求；
分句条件义务
-/
def check_afcb3a1cbe7d_30 : Branch := ⟨.d, "市和区人民政府及有关部门在制定公共政策时", "", "考虑和反映华侨的合法利益与诉求", ""⟩
theorem rule_afcb3a1cbe7d_30 (e) :
    evaluate check_afcb3a1cbe7d_30 e = .opposed ↔ Violated check_afcb3a1cbe7d_30 e :=
  conflict_iff _ _
example : tests check_afcb3a1cbe7d_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第三十三条（节选）　未开展调查评估的，不得实施城市更新。
分句条件禁止
-/
def check_cb0a147a2168_33 : Branch := ⟨.b, "未开展调查评估的", "", "实施城市更新", ""⟩
theorem rule_cb0a147a2168_33 (e) :
    evaluate check_cb0a147a2168_33 e = .opposed ↔ Violated check_cb0a147a2168_33 e :=
  conflict_iff _ _
example : tests check_cb0a147a2168_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第二十一条（节选）　确实无法达到现行消防技术规范的，应当由市房地产行政管理部门会同市公安消防机构制定相应的防火安全措施。
分句条件义务
-/
def check_69180cb24895_21 : Branch := ⟨.d, "确实无法达到现行消防技术规范的", "", "由市房地产行政管理部门会同市公安消防机构制定相应的防火安全措施", ""⟩
theorem rule_69180cb24895_21 (e) :
    evaluate check_69180cb24895_21 e = .opposed ↔ Violated check_69180cb24895_21 e :=
  conflict_iff _ _
example : tests check_69180cb24895_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第二十三条（节选）　在历史风貌建筑上设置牌匾、霓虹灯、泛光照明等外部设施的，应当符合该建筑的保护要求，并与该建筑外部造型相协调。
条件下的两项义务
-/
def check_69180cb24895_23 : Branch := ⟨.dd, "在历史风貌建筑上设置牌匾、霓虹灯、泛光照明等外部设施的", "", "符合该建筑的保护要求", "与该建筑外部造型相协调"⟩
theorem rule_69180cb24895_23 (e) :
    evaluate check_69180cb24895_23 e = .opposed ↔ Violated check_69180cb24895_23 e :=
  conflict_iff _ _
example : tests check_69180cb24895_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第十三条（节选）　司法鉴定人执业证和司法鉴定许可证有效期届满需要延续的，司法鉴定机构应当在有效期届满三十日之前向市司法行政部门提出延续申请，市司法行政部门按照申请登记的规定办理。
分句条件义务
-/
def check_ee98dc9bc782_13 : Branch := ⟨.d, "司法鉴定人执业证和司法鉴定许可证有效期届满需要延续的", "司法鉴定机构", "在有效期届满三十日之前向市司法行政部门提出延续申请，市司法行政部门按照申请登记的规定办理", ""⟩
theorem rule_ee98dc9bc782_13 (e) :
    evaluate check_ee98dc9bc782_13 e = .opposed ↔ Violated check_ee98dc9bc782_13 e :=
  conflict_iff _ _
example : tests check_ee98dc9bc782_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第二十五条（节选）　委托人委托鉴定时，应当向司法鉴定机构出具委托书，明确鉴定对象、鉴定要求、鉴定目的、鉴定时限、送鉴材料等事项。
分句条件义务
-/
def check_ee98dc9bc782_25 : Branch := ⟨.d, "委托人委托鉴定时", "", "向司法鉴定机构出具委托书，明确鉴定对象、鉴定要求、鉴定目的、鉴定时限、送鉴材料等事项", ""⟩
theorem rule_ee98dc9bc782_25 (e) :
    evaluate check_ee98dc9bc782_25 e = .opposed ↔ Violated check_ee98dc9bc782_25 e :=
  conflict_iff _ _
example : tests check_ee98dc9bc782_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第二十七条（节选）　司法鉴定机构接受鉴定委托后，应当指派本机构二名具有该鉴定事项执业资格的司法鉴定人进行鉴定；
分句条件义务
-/
def check_ee98dc9bc782_27 : Branch := ⟨.d, "司法鉴定机构接受鉴定委托后", "", "指派本机构二名具有该鉴定事项执业资格的司法鉴定人进行鉴定", ""⟩
theorem rule_ee98dc9bc782_27 (e) :
    evaluate check_ee98dc9bc782_27 e = .opposed ↔ Violated check_ee98dc9bc782_27 e :=
  conflict_iff _ _
example : tests check_ee98dc9bc782_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第七条（节选）　商品房的地基、基础、主体结构工程在各阶段完工后，房地产开发企业应当组织勘察、设计、施工、工程监理等有关单位进行阶段验收；
分句条件义务
-/
def check_9e9379235293_7 : Branch := ⟨.d, "商品房的地基、基础、主体结构工程在各阶段完工后", "房地产开发企业", "组织勘察、设计、施工、工程监理等有关单位进行阶段验收", ""⟩
theorem rule_9e9379235293_7 (e) :
    evaluate check_9e9379235293_7 e = .opposed ↔ Violated check_9e9379235293_7 e :=
  conflict_iff _ _
example : tests check_9e9379235293_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第十二条（节选）　房地产开发企业将住宅商品房交付使用时，应当向购房人明示住宅商品房准许交付使用证，提供商品房质量保证书和商品房使用说明书。
分句条件义务
-/
def check_9e9379235293_12 : Branch := ⟨.d, "房地产开发企业将住宅商品房交付使用时", "", "向购房人明示住宅商品房准许交付使用证，提供商品房质量保证书和商品房使用说明书", ""⟩
theorem rule_9e9379235293_12 (e) :
    evaluate check_9e9379235293_12 e = .opposed ↔ Violated check_9e9379235293_12 e :=
  conflict_iff _ _
example : tests check_9e9379235293_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第十九条（节选）　房地产开发企业委托已经备案的房地产经纪机构销售商品房的，应当签订委托合同，并出具委托书。
条件下的两项义务
-/
def check_9e9379235293_19 : Branch := ⟨.dd, "房地产开发企业委托已经备案的房地产经纪机构销售商品房的", "", "签订委托合同", "出具委托书"⟩
theorem rule_9e9379235293_19 (e) :
    evaluate check_9e9379235293_19 e = .opposed ↔ Violated check_9e9379235293_19 e :=
  conflict_iff _ _
example : tests check_9e9379235293_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第二十四条（节选）　图书、报刊印刷企业承接印刷业务时，应当与委印单位签订印刷合同，并查验、收存有关证件。
条件下的两项义务
-/
def check_b45572ad6059_24 : Branch := ⟨.dd, "图书、报刊印刷企业承接印刷业务时", "", "与委印单位签订印刷合同", "查验、收存有关证件"⟩
theorem rule_b45572ad6059_24 (e) :
    evaluate check_b45572ad6059_24 e = .opposed ↔ Violated check_b45572ad6059_24 e :=
  conflict_iff _ _
example : tests check_b45572ad6059_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第十九条（节选）　占用耕地的单位没有条件开垦或者开垦的耕地不符合要求的，应当按照本市相关规定缴纳耕地开垦费，专款用于开垦新的耕地。
分句条件义务
-/
def check_a4b35057b5bb_19 : Branch := ⟨.d, "占用耕地的单位没有条件开垦或者开垦的耕地不符合要求的", "", "按照本市相关规定缴纳耕地开垦费，专款用于开垦新的耕地", ""⟩
theorem rule_a4b35057b5bb_19 (e) :
    evaluate check_a4b35057b5bb_19 e = .opposed ↔ Violated check_a4b35057b5bb_19 e :=
  conflict_iff _ _
example : tests check_a4b35057b5bb_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第二十四条（节选）　一年以上未动工建设的，应当按照市人民政府的规定缴纳闲置费；
分句条件义务
-/
def check_a4b35057b5bb_24 : Branch := ⟨.d, "一年以上未动工建设的", "", "按照市人民政府的规定缴纳闲置费", ""⟩
theorem rule_a4b35057b5bb_24 (e) :
    evaluate check_a4b35057b5bb_24 e = .opposed ↔ Violated check_a4b35057b5bb_24 e :=
  conflict_iff _ _
example : tests check_a4b35057b5bb_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第四十七条（节选）　不符合划拨用地目录的，应当以有偿方式使用土地。
分句条件义务
-/
def check_a4b35057b5bb_47 : Branch := ⟨.d, "不符合划拨用地目录的", "", "以有偿方式使用土地", ""⟩
theorem rule_a4b35057b5bb_47 (e) :
    evaluate check_a4b35057b5bb_47 e = .opposed ↔ Violated check_a4b35057b5bb_47 e :=
  conflict_iff _ _
example : tests check_a4b35057b5bb_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第四十八条（节选）　以划拨方式取得的国有建设用地使用权需要出租的，应当按照有关规定申报并缴纳租金中所含土地收益，纳入土地出让收入管理。
分句条件义务
-/
def check_a4b35057b5bb_48 : Branch := ⟨.d, "以划拨方式取得的国有建设用地使用权需要出租的", "", "按照有关规定申报并缴纳租金中所含土地收益，纳入土地出让收入管理", ""⟩
theorem rule_a4b35057b5bb_48 (e) :
    evaluate check_a4b35057b5bb_48 e = .opposed ↔ Violated check_a4b35057b5bb_48 e :=
  conflict_iff _ _
example : tests check_a4b35057b5bb_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第四十九条（节选）　建设单位使用国有土地的，应当按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定使用土地；
分句条件义务
-/
def check_a4b35057b5bb_49 : Branch := ⟨.d, "建设单位使用国有土地的", "", "按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定使用土地", ""⟩
theorem rule_a4b35057b5bb_49 (e) :
    evaluate check_a4b35057b5bb_49 e = .opposed ↔ Violated check_a4b35057b5bb_49 e :=
  conflict_iff _ _
example : tests check_a4b35057b5bb_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十五条（节选）　农村村民申请宅基地的，应当以户为单位向农村集体经济组织提出申请；
分句条件义务
-/
def check_a4b35057b5bb_55 : Branch := ⟨.d, "农村村民申请宅基地的", "", "以户为单位向农村集体经济组织提出申请", ""⟩
theorem rule_a4b35057b5bb_55 (e) :
    evaluate check_a4b35057b5bb_55 e = .opposed ↔ Violated check_a4b35057b5bb_55 e :=
  conflict_iff _ _
example : tests check_a4b35057b5bb_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第二十条（节选）　对不符合法律法规和相关标准要求的，应当根据监测结果，要求污水集中处理设施、固体废物处置设施运营单位采取相应改进措施。
分句条件义务
-/
def check_3edf90c2581f_20 : Branch := ⟨.d, "对不符合法律法规和相关标准要求的", "", "根据监测结果，要求污水集中处理设施、固体废物处置设施运营单位采取相应改进措施", ""⟩
theorem rule_3edf90c2581f_20 (e) :
    evaluate check_3edf90c2581f_20 e = .opposed ↔ Violated check_3edf90c2581f_20 e :=
  conflict_iff _ _
example : tests check_3edf90c2581f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三十五条（节选）　相关农用地地块跨区的，应当向市农业农村、规划和自然资源部门报告。
分句条件义务
-/
def check_3edf90c2581f_35 : Branch := ⟨.d, "相关农用地地块跨区的", "", "向市农业农村、规划和自然资源部门报告", ""⟩
theorem rule_3edf90c2581f_35 (e) :
    evaluate check_3edf90c2581f_35 e = .opposed ↔ Violated check_3edf90c2581f_35 e :=
  conflict_iff _ _
example : tests check_3edf90c2581f_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三十六条（节选）　安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的，生态环境主管部门应当会同同级农业农村、规划和自然资源、林业部门制定污染防治方案，并采取相应防治措施。
条件下的两项义务
-/
def check_3edf90c2581f_36 : Branch := ⟨.dd, "安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的", "生态环境主管部门", "会同同级农业农村、规划和自然资源、林业部门制定污染防治方案", "采取相应防治措施"⟩
theorem rule_3edf90c2581f_36 (e) :
    evaluate check_3edf90c2581f_36 e = .opposed ↔ Violated check_3edf90c2581f_36 e :=
  conflict_iff _ _
example : tests check_3edf90c2581f_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第四十五条（节选）　相关地块跨区的，应当定期向市生态环境主管部门报告。
分句条件义务
-/
def check_3edf90c2581f_45 : Branch := ⟨.d, "相关地块跨区的", "", "定期向市生态环境主管部门报告", ""⟩
theorem rule_3edf90c2581f_45 (e) :
    evaluate check_3edf90c2581f_45 e = .opposed ↔ Violated check_3edf90c2581f_45 e :=
  conflict_iff _ _
example : tests check_3edf90c2581f_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十八条（节选）　确需改变的，应当按照原审批程序办理变更手续。
分句条件义务
-/
def check_d03b7849f840_28 : Branch := ⟨.d, "确需改变的", "", "按照原审批程序办理变更手续", ""⟩
theorem rule_d03b7849f840_28 (e) :
    evaluate check_d03b7849f840_28 e = .opposed ↔ Violated check_d03b7849f840_28 e :=
  conflict_iff _ _
example : tests check_d03b7849f840_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第十八条（节选）　融资租赁公司不得从事吸收存款、发放贷款、受托发放贷款等金融业务，不得借融资租赁的名义开展非法集资活动以及从事违反国家规定的其他活动。
两项禁止
-/
def check_c6df7d35eabf_18 : Branch := ⟨.bb, "", "融资租赁公司", "从事吸收存款、发放贷款、受托发放贷款等金融业务", "借融资租赁的名义开展非法集资活动以及从事违反国家规定的其他活动"⟩
theorem rule_c6df7d35eabf_18 (e) :
    evaluate check_c6df7d35eabf_18 e = .opposed ↔ Violated check_c6df7d35eabf_18 e :=
  conflict_iff _ _
example : tests check_c6df7d35eabf_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二十八条（节选）　修改总体规划前，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告；
条件下的两项义务
-/
def check_c2f1437f4504_28 : Branch := ⟨.dd, "修改总体规划前", "组织编制机关", "对原规划的实施情况进行总结", "向原审批机关报告"⟩
theorem rule_c2f1437f4504_28 (e) :
    evaluate check_c2f1437f4504_28 e = .opposed ↔ Violated check_c2f1437f4504_28 e :=
  conflict_iff _ _
example : tests check_c2f1437f4504_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五十九条（节选）　在乡、村庄规划区范围内的集体土地上建设乡镇企业、乡村公共设施、公益事业和村民住宅的，不得占用农用地；
分句条件禁止
-/
def check_c2f1437f4504_59 : Branch := ⟨.b, "在乡、村庄规划区范围内的集体土地上建设乡镇企业、乡村公共设施、公益事业和村民住宅的", "", "占用农用地", ""⟩
theorem rule_c2f1437f4504_59 (e) :
    evaluate check_c2f1437f4504_59 e = .opposed ↔ Violated check_c2f1437f4504_59 e :=
  conflict_iff _ _
example : tests check_c2f1437f4504_59 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第七十条（节选）　被检查的单位或者个人应当如实提供情况和必要的资料，不得拒绝和阻挠。
义务与禁止
-/
def check_c2f1437f4504_70 : Branch := ⟨.db, "", "被检查的单位或者个人", "如实提供情况和必要的资料", "拒绝和阻挠"⟩
theorem rule_c2f1437f4504_70 (e) :
    evaluate check_c2f1437f4504_70 e = .opposed ↔ Violated check_c2f1437f4504_70 e :=
  conflict_iff _ _
example : tests check_c2f1437f4504_70 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第四十五条（节选）　建设单位因工程建设确需改建、拆除或者迁移城市公共供水设施的，应当依法报经规划资源部门和供水管理部门批准，并采取相应的补救措施。
条件下的两项义务
-/
def check_bbd99c4fbf77_45 : Branch := ⟨.dd, "建设单位因工程建设确需改建、拆除或者迁移城市公共供水设施的", "", "依法报经规划资源部门和供水管理部门批准", "采取相应的补救措施"⟩
theorem rule_bbd99c4fbf77_45 (e) :
    evaluate check_bbd99c4fbf77_45 e = .opposed ↔ Violated check_bbd99c4fbf77_45 e :=
  conflict_iff _ _
example : tests check_bbd99c4fbf77_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第四十九条（节选）　生态环境部门在城市供水水源水质发生变化时，应当及时通知供水企业；
分句条件义务
-/
def check_bbd99c4fbf77_49 : Branch := ⟨.d, "生态环境部门在城市供水水源水质发生变化时", "", "及时通知供水企业", ""⟩
theorem rule_bbd99c4fbf77_49 (e) :
    evaluate check_bbd99c4fbf77_49 e = .opposed ↔ Violated check_bbd99c4fbf77_49 e :=
  conflict_iff _ _
example : tests check_bbd99c4fbf77_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第三十六条（节选）　经许可架设的，申请人应当与桥梁管理专业单位签订管线过桥使用协议，并交纳补偿费用。
条件下的两项义务
-/
def check_8bb03f697d33_36 : Branch := ⟨.dd, "经许可架设的", "申请人", "与桥梁管理专业单位签订管线过桥使用协议", "交纳补偿费用"⟩
theorem rule_8bb03f697d33_36 (e) :
    evaluate check_8bb03f697d33_36 e = .opposed ↔ Violated check_8bb03f697d33_36 e :=
  conflict_iff _ _
example : tests check_8bb03f697d33_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第四十六条（节选）　城市道路管理部门监察管理人员执行公务时，应当佩戴识别标志，并主动出示行政执法证件。
条件下的两项义务
-/
def check_8bb03f697d33_46 : Branch := ⟨.dd, "城市道路管理部门监察管理人员执行公务时", "", "佩戴识别标志", "主动出示行政执法证件"⟩
theorem rule_8bb03f697d33_46 (e) :
    evaluate check_8bb03f697d33_46 e = .opposed ↔ Violated check_8bb03f697d33_46 e :=
  conflict_iff _ _
example : tests check_8bb03f697d33_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第十条（节选）　因经济社会发展确需修改的，应当按照原审批程序报送审批。
分句条件义务
-/
def check_4973dc53ebc4_10 : Branch := ⟨.d, "因经济社会发展确需修改的", "", "按照原审批程序报送审批", ""⟩
theorem rule_4973dc53ebc4_10 (e) :
    evaluate check_4973dc53ebc4_10 e = .opposed ↔ Violated check_4973dc53ebc4_10 e :=
  conflict_iff _ _
example : tests check_4973dc53ebc4_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第十四条（节选）　未建设连接管网等设施的，不得投入使用。
分句条件禁止
-/
def check_4973dc53ebc4_14 : Branch := ⟨.b, "未建设连接管网等设施的", "", "投入使用", ""⟩
theorem rule_4973dc53ebc4_14 (e) :
    evaluate check_4973dc53ebc4_14 e = .opposed ↔ Violated check_4973dc53ebc4_14 e :=
  conflict_iff _ _
example : tests check_4973dc53ebc4_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第三十条（节选）　城镇污水处理设施维护运营单位应当保证出水水质符合国家和本市规定的排放标准，不得排放不达标污水。
义务与禁止
-/
def check_4973dc53ebc4_30 : Branch := ⟨.db, "", "城镇污水处理设施维护运营单位", "保证出水水质符合国家和本市规定的排放标准", "排放不达标污水"⟩
theorem rule_4973dc53ebc4_30 (e) :
    evaluate check_4973dc53ebc4_30 e = .opposed ↔ Violated check_4973dc53ebc4_30 e :=
  conflict_iff _ _
example : tests check_4973dc53ebc4_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第五十二条（节选）　在养护维修作业时，公安交通管理部门应当在行驶路线和时间上提供便利，保证通行。
分句条件义务
-/
def check_4973dc53ebc4_52 : Branch := ⟨.d, "在养护维修作业时", "公安交通管理部门", "在行驶路线和时间上提供便利，保证通行", ""⟩
theorem rule_4973dc53ebc4_52 (e) :
    evaluate check_4973dc53ebc4_52 e = .opposed ↔ Violated check_4973dc53ebc4_52 e :=
  conflict_iff _ _
example : tests check_4973dc53ebc4_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第五十五条（节选）　城镇排水主管部门和有关部门在接到报告后，应当立即采取应急处置措施，并向同级人民政府报告。
条件下的两项义务
-/
def check_4973dc53ebc4_55 : Branch := ⟨.dd, "城镇排水主管部门和有关部门在接到报告后", "", "立即采取应急处置措施", "向同级人民政府报告"⟩
theorem rule_4973dc53ebc4_55 (e) :
    evaluate check_4973dc53ebc4_55 e = .opposed ↔ Violated check_4973dc53ebc4_55 e :=
  conflict_iff _ _
example : tests check_4973dc53ebc4_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第三十一条（节选）　以基因测序结果对疾病风险、用药方案、营养代谢、生育风险等作出判断的，应当有合理依据，并说明依据来源。
条件下的两项义务
-/
def check_1b004e01d568_31 : Branch := ⟨.dd, "以基因测序结果对疾病风险、用药方案、营养代谢、生育风险等作出判断的", "", "有合理依据", "说明依据来源"⟩
theorem rule_1b004e01d568_31 (e) :
    evaluate check_1b004e01d568_31 e = .opposed ↔ Violated check_1b004e01d568_31 e :=
  conflict_iff _ _
example : tests check_1b004e01d568_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第九条（节选）　市和区、县人民政府在编制土地利用总体规划时，应当将基本农田保护作为规划的内容，明确基本农田保护的布局安排、数量指标和质量要求。
分句条件义务
-/
def check_b05ff8383ac8_9 : Branch := ⟨.d, "市和区、县人民政府在编制土地利用总体规划时", "", "将基本农田保护作为规划的内容，明确基本农田保护的布局安排、数量指标和质量要求", ""⟩
theorem rule_b05ff8383ac8_9 (e) :
    evaluate check_b05ff8383ac8_9 e = .opposed ↔ Violated check_b05ff8383ac8_9 e :=
  conflict_iff _ _
example : tests check_b05ff8383ac8_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第十八条（节选）　经国务院批准占用农田的，本市各级人民政府应当按照国务院的批准文件修改土地利用总体规划，并补充划入数量和质量相当的基本农田。
条件下的两项义务
-/
def check_b05ff8383ac8_18 : Branch := ⟨.dd, "经国务院批准占用农田的", "本市各级人民政府", "按照国务院的批准文件修改土地利用总体规划", "补充划入数量和质量相当的基本农田"⟩
theorem rule_b05ff8383ac8_18 (e) :
    evaluate check_b05ff8383ac8_18 e = .opposed ↔ Violated check_b05ff8383ac8_18 e :=
  conflict_iff _ _
example : tests check_b05ff8383ac8_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第二十一条（节选）　一年以上未动工建设的，应当按照每平方米五元至十元的标准，向土地行政主管部门缴纳闲置费；
分句条件义务
-/
def check_b05ff8383ac8_21 : Branch := ⟨.d, "一年以上未动工建设的", "", "按照每平方米五元至十元的标准，向土地行政主管部门缴纳闲置费", ""⟩
theorem rule_b05ff8383ac8_21 (e) :
    evaluate check_b05ff8383ac8_21 e = .opposed ↔ Violated check_b05ff8383ac8_21 e :=
  conflict_iff _ _
example : tests check_b05ff8383ac8_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第十二条（节选）　排放重点大气污染物的，不得超过总量控制指标。
分句条件禁止
-/
def check_9a0d228dba15_12 : Branch := ⟨.b, "排放重点大气污染物的", "", "超过总量控制指标", ""⟩
theorem rule_9a0d228dba15_12 (e) :
    evaluate check_9a0d228dba15_12 e = .opposed ↔ Violated check_9a0d228dba15_12 e :=
  conflict_iff _ _
example : tests check_9a0d228dba15_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十三条（节选）　未经检验或者检验不合格的，不得上路行驶。
分句条件禁止
-/
def check_9a0d228dba15_43 : Branch := ⟨.b, "未经检验或者检验不合格的", "", "上路行驶", ""⟩
theorem rule_9a0d228dba15_43 (e) :
    evaluate check_9a0d228dba15_43 e = .opposed ↔ Violated check_9a0d228dba15_43 e :=
  conflict_iff _ _
example : tests check_9a0d228dba15_43 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第五十二条（节选）　无法密闭的，应当采取措施减少废气排放。
分句条件义务
-/
def check_9a0d228dba15_52 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少废气排放", ""⟩
theorem rule_9a0d228dba15_52 (e) :
    evaluate check_9a0d228dba15_52 e = .opposed ↔ Violated check_9a0d228dba15_52 e :=
  conflict_iff _ _
example : tests check_9a0d228dba15_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十四条（节选）　运输企业运输工程渣土、矿粉、砂石、灰浆、建筑垃圾等散装、流体物料的，应当采用专用车辆密闭运输，并按照指定的时间、区域和路线行驶。
条件下的两项义务
-/
def check_9a0d228dba15_64 : Branch := ⟨.dd, "运输企业运输工程渣土、矿粉、砂石、灰浆、建筑垃圾等散装、流体物料的", "", "采用专用车辆密闭运输", "按照指定的时间、区域和路线行驶"⟩
theorem rule_9a0d228dba15_64 (e) :
    evaluate check_9a0d228dba15_64 e = .opposed ↔ Violated check_9a0d228dba15_64 e :=
  conflict_iff _ _
example : tests check_9a0d228dba15_64 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十七条（节选）　应急处置工作结束后，市或者区人民政府应当立即组织评估环境影响和损失，并及时将评估结果向社会公布。
条件下的两项义务
-/
def check_9a0d228dba15_67 : Branch := ⟨.dd, "应急处置工作结束后", "市或者区人民政府", "立即组织评估环境影响和损失", "及时将评估结果向社会公布"⟩
theorem rule_9a0d228dba15_67 (e) :
    evaluate check_9a0d228dba15_67 e = .opposed ↔ Violated check_9a0d228dba15_67 e :=
  conflict_iff _ _
example : tests check_9a0d228dba15_67 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第十三条（节选）　确需调整或者修改的，应当重新履行报批程序。
分句条件义务
-/
def check_3456a7933764_13 : Branch := ⟨.d, "确需调整或者修改的", "", "重新履行报批程序", ""⟩
theorem rule_3456a7933764_13 (e) :
    evaluate check_3456a7933764_13 e = .opposed ↔ Violated check_3456a7933764_13 e :=
  conflict_iff _ _
example : tests check_3456a7933764_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第十五条（节选）　在制定大运河文化遗产相关规划、编制和调整保护名录等重要事项前，应当征求专家意见，并建立专家意见档案。
条件下的两项义务
-/
def check_3456a7933764_15 : Branch := ⟨.dd, "在制定大运河文化遗产相关规划、编制和调整保护名录等重要事项前", "", "征求专家意见", "建立专家意见档案"⟩
theorem rule_3456a7933764_15 (e) :
    evaluate check_3456a7933764_15 e = .opposed ↔ Violated check_3456a7933764_15 e :=
  conflict_iff _ _
example : tests check_3456a7933764_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第四十六条（节选）　不属于职责范围的，应当书面告知有管辖权的部门。
分句条件义务
-/
def check_3456a7933764_46 : Branch := ⟨.d, "不属于职责范围的", "", "书面告知有管辖权的部门", ""⟩
theorem rule_3456a7933764_46 (e) :
    evaluate check_3456a7933764_46 e = .opposed ↔ Violated check_3456a7933764_46 e :=
  conflict_iff _ _
example : tests check_3456a7933764_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第二十三条（节选）　用人单位拒不补缴造成失业人员不能享受相应待遇的，用人单位应当承担赔偿责任。
分句条件义务
-/
def check_e62550966361_23 : Branch := ⟨.d, "用人单位拒不补缴造成失业人员不能享受相应待遇的", "用人单位", "承担赔偿责任", ""⟩
theorem rule_e62550966361_23 (e) :
    evaluate check_e62550966361_23 e = .opposed ↔ Violated check_e62550966361_23 e :=
  conflict_iff _ _
example : tests check_e62550966361_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第二十五条（节选）　给失业人员造成损害的，用人单位应当承担赔偿责任。
分句条件义务
-/
def check_e62550966361_25 : Branch := ⟨.d, "给失业人员造成损害的", "用人单位", "承担赔偿责任", ""⟩
theorem rule_e62550966361_25 (e) :
    evaluate check_e62550966361_25 e = .opposed ↔ Violated check_e62550966361_25 e :=
  conflict_iff _ _
example : tests check_e62550966361_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第五十五条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_a245b9d067f2_55 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_a245b9d067f2_55 (e) :
    evaluate check_a245b9d067f2_55 e = .opposed ↔ Violated check_a245b9d067f2_55 e :=
  conflict_iff _ _
example : tests check_a245b9d067f2_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第五十七条（节选）　受侵害妇女依法向农村土地承包仲裁机构申请仲裁或者依法向人民法院起诉的，农村土地承包仲裁机构或者人民法院应当依法受理。
分句条件义务
-/
def check_a245b9d067f2_57 : Branch := ⟨.d, "受侵害妇女依法向农村土地承包仲裁机构申请仲裁或者依法向人民法院起诉的", "农村土地承包仲裁机构或者人民法院", "依法受理", ""⟩
theorem rule_a245b9d067f2_57 (e) :
    evaluate check_a245b9d067f2_57 e = .opposed ↔ Violated check_a245b9d067f2_57 e :=
  conflict_iff _ _
example : tests check_a245b9d067f2_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第五十九条（节选）　有关部门或者单位接到投诉、举报后，应当及时予以处置。
分句条件义务
-/
def check_a245b9d067f2_59 : Branch := ⟨.d, "有关部门或者单位接到投诉、举报后", "", "及时予以处置", ""⟩
theorem rule_a245b9d067f2_59 (e) :
    evaluate check_a245b9d067f2_59 e = .opposed ↔ Violated check_a245b9d067f2_59 e :=
  conflict_iff _ _
example : tests check_a245b9d067f2_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十一条（节选）　按照标准配置的幼儿园用房在验收合格后，项目建设单位应当按照有关规定，将其无偿交付项目所在地的区教育行政部门。
分句条件义务
-/
def check_14e681cbdce0_11 : Branch := ⟨.d, "按照标准配置的幼儿园用房在验收合格后", "项目建设单位", "按照有关规定，将其无偿交付项目所在地的区教育行政部门", ""⟩
theorem rule_14e681cbdce0_11 (e) :
    evaluate check_14e681cbdce0_11 e = .opposed ↔ Violated check_14e681cbdce0_11 e :=
  conflict_iff _ _
example : tests check_14e681cbdce0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第十七条（节选）　学校发现学生突发疾病、受到意外伤害或者有心理异常情况时，应当采取必要的处置措施，并及时通知学生的监护人。
条件下的两项义务
-/
def check_3812ede41d41_17 : Branch := ⟨.dd, "学校发现学生突发疾病、受到意外伤害或者有心理异常情况时", "", "采取必要的处置措施", "及时通知学生的监护人"⟩
theorem rule_3812ede41d41_17 (e) :
    evaluate check_3812ede41d41_17 e = .opposed ↔ Violated check_3812ede41d41_17 e :=
  conflict_iff _ _
example : tests check_3812ede41d41_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第二十七条（节选）　需要由有关部门进行调查处理的，应当积极配合。
分句条件义务
-/
def check_3812ede41d41_27 : Branch := ⟨.d, "需要由有关部门进行调查处理的", "", "积极配合", ""⟩
theorem rule_3812ede41d41_27 (e) :
    evaluate check_3812ede41d41_27 e = .opposed ↔ Violated check_3812ede41d41_27 e :=
  conflict_iff _ _
example : tests check_3812ede41d41_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四十条（节选）　学生的监护人发现被监护人有危及他人或者自身安全的情况时，应当予以教育纠正，并及时与学校沟通。
条件下的两项义务
-/
def check_3812ede41d41_40 : Branch := ⟨.dd, "学生的监护人发现被监护人有危及他人或者自身安全的情况时", "", "予以教育纠正", "及时与学校沟通"⟩
theorem rule_3812ede41d41_40 (e) :
    evaluate check_3812ede41d41_40 e = .opposed ↔ Violated check_3812ede41d41_40 e :=
  conflict_iff _ _
example : tests check_3812ede41d41_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四十二条（节选）　任何单位和个人不得阻挠、干扰学校安全事故的依法调查处理，不得扰乱学校正常的教育教学秩序。
两项禁止
-/
def check_3812ede41d41_42 : Branch := ⟨.bb, "", "任何单位和个人", "阻挠、干扰学校安全事故的依法调查处理", "扰乱学校正常的教育教学秩序"⟩
theorem rule_3812ede41d41_42 (e) :
    evaluate check_3812ede41d41_42 e = .opposed ↔ Violated check_3812ede41d41_42 e :=
  conflict_iff _ _
example : tests check_3812ede41d41_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第十五条（节选）　不具备安全生产条件的，不得从事生产经营活动。
分句条件禁止
-/
def check_7628bfb9f148_15 : Branch := ⟨.b, "不具备安全生产条件的", "", "从事生产经营活动", ""⟩
theorem rule_7628bfb9f148_15 (e) :
    evaluate check_7628bfb9f148_15 e = .opposed ↔ Violated check_7628bfb9f148_15 e :=
  conflict_iff _ _
example : tests check_7628bfb9f148_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第三十三条（节选）　施工前，生产经营单位应当按照国家和本市有关规定办理涉及地下管线相关手续；
分句条件义务
-/
def check_7628bfb9f148_33 : Branch := ⟨.d, "施工前", "生产经营单位", "按照国家和本市有关规定办理涉及地下管线相关手续", ""⟩
theorem rule_7628bfb9f148_33 (e) :
    evaluate check_7628bfb9f148_33 e = .opposed ↔ Violated check_7628bfb9f148_33 e :=
  conflict_iff _ _
example : tests check_7628bfb9f148_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第三十六条（节选）　生产经营单位承办大型群众性活动的，应当制定符合规定要求的安全工作方案和应急救援预案；
分句条件义务
-/
def check_7628bfb9f148_36 : Branch := ⟨.d, "生产经营单位承办大型群众性活动的", "", "制定符合规定要求的安全工作方案和应急救援预案", ""⟩
theorem rule_7628bfb9f148_36 (e) :
    evaluate check_7628bfb9f148_36 e = .opposed ↔ Violated check_7628bfb9f148_36 e :=
  conflict_iff _ _
example : tests check_7628bfb9f148_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第三十八条（节选）　餐饮等行业生产经营单位使用燃气的，应当安装可燃气体报警装置，并保障其正常使用。
条件下的两项义务
-/
def check_7628bfb9f148_38 : Branch := ⟨.dd, "餐饮等行业生产经营单位使用燃气的", "", "安装可燃气体报警装置", "保障其正常使用"⟩
theorem rule_7628bfb9f148_38 (e) :
    evaluate check_7628bfb9f148_38 e = .opposed ↔ Violated check_7628bfb9f148_38 e :=
  conflict_iff _ _
example : tests check_7628bfb9f148_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第二十条（节选）　宗教活动场所内发生重大事故或者发生违犯宗教禁忌等伤害信教公民宗教感情、破坏民族团结、影响社会稳定的事件时，应当启动应急预案，并立即向所在地的区宗教事务部门报告。
条件下的两项义务
-/
def check_8b3b780d39d7_20 : Branch := ⟨.dd, "宗教活动场所内发生重大事故或者发生违犯宗教禁忌等伤害信教公民宗教感情、破坏民族团结、影响社会稳定的事件时", "", "启动应急预案", "立即向所在地的区宗教事务部门报告"⟩
theorem rule_8b3b780d39d7_20 (e) :
    evaluate check_8b3b780d39d7_20 e = .opposed ↔ Violated check_8b3b780d39d7_20 e :=
  conflict_iff _ _
example : tests check_8b3b780d39d7_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第二十九条（节选）　宗教事务部门发现宗教教职人员存在违法行为的，应当建议宗教团体解除其宗教教职人员身份，并按照程序办理注销备案手续。
条件下的两项义务
-/
def check_8b3b780d39d7_29 : Branch := ⟨.dd, "宗教事务部门发现宗教教职人员存在违法行为的", "", "建议宗教团体解除其宗教教职人员身份", "按照程序办理注销备案手续"⟩
theorem rule_8b3b780d39d7_29 (e) :
    evaluate check_8b3b780d39d7_29 e = .opposed ↔ Violated check_8b3b780d39d7_29 e :=
  conflict_iff _ _
example : tests check_8b3b780d39d7_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十九条（节选）　接受境外组织和个人捐赠金额超过十万元的，应当报市宗教事务部门审批；
分句条件义务
-/
def check_8b3b780d39d7_49 : Branch := ⟨.d, "接受境外组织和个人捐赠金额超过十万元的", "", "报市宗教事务部门审批", ""⟩
theorem rule_8b3b780d39d7_49 (e) :
    evaluate check_8b3b780d39d7_49 e = .opposed ↔ Violated check_8b3b780d39d7_49 e :=
  conflict_iff _ _
example : tests check_8b3b780d39d7_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第十三条（节选）　学校不得采取任何形式选拔适龄儿童、少年入学，不得将各种竞赛成绩、奖励等作为入学的条件或者依据。
两项禁止
-/
def check_a5d0d9d206bc_13 : Branch := ⟨.bb, "", "学校", "采取任何形式选拔适龄儿童、少年入学", "将各种竞赛成绩、奖励等作为入学的条件或者依据"⟩
theorem rule_a5d0d9d206bc_13 (e) :
    evaluate check_a5d0d9d206bc_13 e = .opposed ↔ Violated check_a5d0d9d206bc_13 e :=
  conflict_iff _ _
example : tests check_a5d0d9d206bc_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十条（节选）　任何单位和个人不得截留或者挪用农业技术推广资金，不得侵占国家农业技术推广机构的试验示范基地、工作用房、仪器设备、生产资料和其他财产。
两项禁止
-/
def check_dbe5e9489fa4_30 : Branch := ⟨.bb, "", "任何单位和个人", "截留或者挪用农业技术推广资金", "侵占国家农业技术推广机构的试验示范基地、工作用房、仪器设备、生产资料和其他财产"⟩
theorem rule_dbe5e9489fa4_30 (e) :
    evaluate check_dbe5e9489fa4_30 e = .opposed ↔ Violated check_dbe5e9489fa4_30 e :=
  conflict_iff _ _
example : tests check_dbe5e9489fa4_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二条（节选）　任何组织和个人不得以户籍、就业期限、就业形态等理由，也不得以解除劳动合同或者聘用合同、降低工资、不缴纳社会保险费等手段阻挠和限制劳动者依法参加和组织工会。
两项禁止
-/
def check_e3ecc4fc9aeb_2 : Branch := ⟨.bb, "", "任何组织和个人", "以户籍、就业期限、就业形态等理由", "以解除劳动合同或者聘用合同、降低工资、不缴纳社会保险费等手段阻挠和限制劳动者依法参加和组织工会"⟩
theorem rule_e3ecc4fc9aeb_2 (e) :
    evaluate check_e3ecc4fc9aeb_2 e = .opposed ↔ Violated check_e3ecc4fc9aeb_2 e :=
  conflict_iff _ _
example : tests check_e3ecc4fc9aeb_2 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第十三条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_e3ecc4fc9aeb_13 : Branch := ⟨.d, "用人单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_e3ecc4fc9aeb_13 (e) :
    evaluate check_e3ecc4fc9aeb_13 e = .opposed ↔ Violated check_e3ecc4fc9aeb_13 e :=
  conflict_iff _ _
example : tests check_e3ecc4fc9aeb_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第四十条（节选）　因公共利益需要征收工会办公和开展活动的设施和场所等不动产的，作出征收决定的人民政府应当按照不低于评估价值的标准，采取置换等方式保障工会办公和开展活动。
分句条件义务
-/
def check_e3ecc4fc9aeb_40 : Branch := ⟨.d, "因公共利益需要征收工会办公和开展活动的设施和场所等不动产的", "作出征收决定的人民政府", "按照不低于评估价值的标准，采取置换等方式保障工会办公和开展活动", ""⟩
theorem rule_e3ecc4fc9aeb_40 (e) :
    evaluate check_e3ecc4fc9aeb_40 e = .opposed ↔ Violated check_e3ecc4fc9aeb_40 e :=
  conflict_iff _ _
example : tests check_e3ecc4fc9aeb_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第四十五条（节选）　造成损失的，应当依法承担民事责任。
分句条件义务
-/
def check_e3ecc4fc9aeb_45 : Branch := ⟨.d, "造成损失的", "", "依法承担民事责任", ""⟩
theorem rule_e3ecc4fc9aeb_45 (e) :
    evaluate check_e3ecc4fc9aeb_45 e = .opposed ↔ Violated check_e3ecc4fc9aeb_45 e :=
  conflict_iff _ _
example : tests check_e3ecc4fc9aeb_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第二十条（节选）　生产建设活动结束后，应当及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被或者复垦。
分句条件义务
-/
def check_7f837aac0764_20 : Branch := ⟨.d, "生产建设活动结束后", "", "及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被或者复垦", ""⟩
theorem rule_7f837aac0764_20 (e) :
    evaluate check_7f837aac0764_20 e = .opposed ↔ Violated check_7f837aac0764_20 e :=
  conflict_iff _ _
example : tests check_7f837aac0764_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三十条（节选）　种子经营者在销售种子时，应当开具种子销售凭证，并提供使用咨询服务。
条件下的两项义务
-/
def check_cde4d7109e23_30 : Branch := ⟨.dd, "种子经营者在销售种子时", "", "开具种子销售凭证", "提供使用咨询服务"⟩
theorem rule_cde4d7109e23_30 (e) :
    evaluate check_cde4d7109e23_30 e = .opposed ↔ Violated check_cde4d7109e23_30 e :=
  conflict_iff _ _
example : tests check_cde4d7109e23_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三十三条（节选）　农业、林业主管部门采取抽样检测方式监督检查的，应当支付样品费用，不得向被抽查者收取费用。
条件下的义务与禁止
-/
def check_cde4d7109e23_33 : Branch := ⟨.db, "农业、林业主管部门采取抽样检测方式监督检查的", "", "支付样品费用", "向被抽查者收取费用"⟩
theorem rule_cde4d7109e23_33 (e) :
    evaluate check_cde4d7109e23_33 e = .opposed ↔ Violated check_cde4d7109e23_33 e :=
  conflict_iff _ _
example : tests check_cde4d7109e23_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第十二条（节选）　确因突然发生的事件临时要求举行集会、游行、示威的，其负责人必须立即报告主管机关；
分句条件义务
-/
def check_630fae7820ff_12 : Branch := ⟨.d, "确因突然发生的事件临时要求举行集会、游行、示威的", "其负责人", "立即报告主管机关", ""⟩
theorem rule_630fae7820ff_12 (e) :
    evaluate check_630fae7820ff_12 e = .opposed ↔ Violated check_630fae7820ff_12 e :=
  conflict_iff _ _
example : tests check_630fae7820ff_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第二十六条（节选）　审计决定需要有关部门协助执行的，有关部门应当予以协助，并将协助执行情况三十日内书面告知审计机关。
条件下的两项义务
-/
def check_6a4c89ac941f_26 : Branch := ⟨.dd, "审计决定需要有关部门协助执行的", "有关部门", "予以协助", "将协助执行情况三十日内书面告知审计机关"⟩
theorem rule_6a4c89ac941f_26 (e) :
    evaluate check_6a4c89ac941f_26 e = .opposed ↔ Violated check_6a4c89ac941f_26 e :=
  conflict_iff _ _
example : tests check_6a4c89ac941f_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第二十一条（节选）　用人单位招用外国人的，应当按照国家有关规定，向市外国专家管理部门申请办理外国人来华工作许可。
分句条件义务
-/
def check_afe5a4bb5fd6_21 : Branch := ⟨.d, "用人单位招用外国人的", "", "按照国家有关规定，向市外国专家管理部门申请办理外国人来华工作许可", ""⟩
theorem rule_afe5a4bb5fd6_21 (e) :
    evaluate check_afe5a4bb5fd6_21 e = .opposed ↔ Violated check_afe5a4bb5fd6_21 e :=
  conflict_iff _ _
example : tests check_afe5a4bb5fd6_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第三十一条（节选）　用人单位违反劳动法律法规的，有关部门应当依法将其记入企业信用档案；
分句条件义务
-/
def check_6583d99f1c45_31 : Branch := ⟨.d, "用人单位违反劳动法律法规的", "有关部门", "依法将其记入企业信用档案", ""⟩
theorem rule_6583d99f1c45_31 (e) :
    evaluate check_6583d99f1c45_31 e = .opposed ↔ Violated check_6583d99f1c45_31 e :=
  conflict_iff _ _
example : tests check_6583d99f1c45_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十条（节选）　市场主体变更住所或者主要经营场所跨登记机关辖区的，应当在迁入新的住所或者主要经营场所前，向迁入地市场监督管理部门申请变更登记。
分句条件义务
-/
def check_7ca75783b055_10 : Branch := ⟨.d, "市场主体变更住所或者主要经营场所跨登记机关辖区的", "", "在迁入新的住所或者主要经营场所前，向迁入地市场监督管理部门申请变更登记", ""⟩
theorem rule_7ca75783b055_10 (e) :
    evaluate check_7ca75783b055_10 e = .opposed ↔ Violated check_7ca75783b055_10 e :=
  conflict_iff _ _
example : tests check_7ca75783b055_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十条（节选）　按照规定需要圈养的，应当圈养。
分句条件义务
-/
def check_d33e5e249ba3_60 : Branch := ⟨.d, "按照规定需要圈养的", "", "圈养", ""⟩
theorem rule_d33e5e249ba3_60 (e) :
    evaluate check_d33e5e249ba3_60 e = .opposed ↔ Violated check_d33e5e249ba3_60 e :=
  conflict_iff _ _
example : tests check_d33e5e249ba3_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第二十五条（节选）　任何组织和个人不得危害网络安全，不得利用网络从事危害国家安全、荣誉和利益等活动。
两项禁止
-/
def check_28bde0b0a6f8_25 : Branch := ⟨.bb, "", "任何组织和个人", "危害网络安全", "利用网络从事危害国家安全、荣誉和利益等活动"⟩
theorem rule_28bde0b0a6f8_25 (e) :
    evaluate check_28bde0b0a6f8_25 e = .opposed ↔ Violated check_28bde0b0a6f8_25 e :=
  conflict_iff _ _
example : tests check_28bde0b0a6f8_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十条（节选）　社会风险引发突发事件的，应当按照有关规定启动应急预案，及时控制、减轻和消除突发事件引起的社会危害。
分句条件义务
-/
def check_28bde0b0a6f8_30 : Branch := ⟨.d, "社会风险引发突发事件的", "", "按照有关规定启动应急预案，及时控制、减轻和消除突发事件引起的社会危害", ""⟩
theorem rule_28bde0b0a6f8_30 (e) :
    evaluate check_28bde0b0a6f8_30 e = .opposed ↔ Violated check_28bde0b0a6f8_30 e :=
  conflict_iff _ _
example : tests check_28bde0b0a6f8_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十八条（节选）　地方金融管理部门和行业主管部门、监管部门发现本行政区域或者本行业、本领域可能存在非法集资风险的，应当依法对相关单位和个人进行警示约谈，责令整改。
分句条件义务
-/
def check_28bde0b0a6f8_48 : Branch := ⟨.d, "地方金融管理部门和行业主管部门、监管部门发现本行政区域或者本行业、本领域可能存在非法集资风险的", "", "依法对相关单位和个人进行警示约谈，责令整改", ""⟩
theorem rule_28bde0b0a6f8_48 (e) :
    evaluate check_28bde0b0a6f8_48 e = .opposed ↔ Violated check_28bde0b0a6f8_48 e :=
  conflict_iff _ _
example : tests check_28bde0b0a6f8_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第十一条（节选）　勘察承包单位应当自主完成承包的建设工程勘察，不得将其承包的建设工程勘察转包。
义务与禁止
-/
def check_11269947277d_11 : Branch := ⟨.db, "", "勘察承包单位", "自主完成承包的建设工程勘察", "将其承包的建设工程勘察转包"⟩
theorem rule_11269947277d_11 (e) :
    evaluate check_11269947277d_11 e = .opposed ↔ Violated check_11269947277d_11 e :=
  conflict_iff _ _
example : tests check_11269947277d_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第十三条（节选）　未作约定的，应当经建设单位同意。
分句条件义务
-/
def check_11269947277d_13 : Branch := ⟨.d, "未作约定的", "", "经建设单位同意", ""⟩
theorem rule_11269947277d_13 (e) :
    evaluate check_11269947277d_13 e = .opposed ↔ Violated check_11269947277d_13 e :=
  conflict_iff _ _
example : tests check_11269947277d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第十六条（节选）　施工总承包单位、专业承包单位承包建设工程后，应当确定与工程规模和技术复杂程度相适应的项目负责人、施工管理负责人和技术负责人，并对工程的合同履行、进度控制、主要施工设备、工程材料供应、工程质量、施工安全、文明施工、工程造价、劳务用工等进行管理。
条件下的两项义务
-/
def check_11269947277d_16 : Branch := ⟨.dd, "施工总承包单位、专业承包单位承包建设工程后", "", "确定与工程规模和技术复杂程度相适应的项目负责人、施工管理负责人和技术负责人", "对工程的合同履行、进度控制、主要施工设备、工程材料供应、工程质量、施工安全、文明施工、工程造价、劳务用工等进行管理"⟩
theorem rule_11269947277d_16 (e) :
    evaluate check_11269947277d_16 e = .opposed ↔ Violated check_11269947277d_16 e :=
  conflict_iff _ _
example : tests check_11269947277d_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第二十六条（节选）　承包单位要求发包单位提供工程款支付担保的，发包单位应当提供担保。
分句条件义务
-/
def check_11269947277d_26 : Branch := ⟨.d, "承包单位要求发包单位提供工程款支付担保的", "发包单位", "提供担保", ""⟩
theorem rule_11269947277d_26 (e) :
    evaluate check_11269947277d_26 e = .opposed ↔ Violated check_11269947277d_26 e :=
  conflict_iff _ _
example : tests check_11269947277d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第四十三条（节选）　具备供热计量收费条件的，应当按照国家和本市有关规定，实行供热计量收费。
分句条件义务
-/
def check_733c1a1fa6bb_43 : Branch := ⟨.d, "具备供热计量收费条件的", "", "按照国家和本市有关规定，实行供热计量收费", ""⟩
theorem rule_733c1a1fa6bb_43 (e) :
    evaluate check_733c1a1fa6bb_43 e = .opposed ↔ Violated check_733c1a1fa6bb_43 e :=
  conflict_iff _ _
example : tests check_733c1a1fa6bb_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第十一条（节选）　建设单位不得压缩合同约定的合理工期，不得明示或者暗示施工单位使用不符合安全施工要求的安全防护用具、机械设备、建筑材料、施工机具及配件、消防设施和器材等。
两项禁止
-/
def check_a0e88c5e36be_11 : Branch := ⟨.bb, "", "建设单位", "压缩合同约定的合理工期", "明示或者暗示施工单位使用不符合安全施工要求的安全防护用具、机械设备、建筑材料、施工机具及配件、消防设施和器材等"⟩
theorem rule_a0e88c5e36be_11 (e) :
    evaluate check_a0e88c5e36be_11 e = .opposed ↔ Violated check_a0e88c5e36be_11 e :=
  conflict_iff _ _
example : tests check_a0e88c5e36be_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第二十二条（节选）　施工现场不具备施工安全条件或者安全隐患未消除而进行施工的，工程监理单位应当要求施工单位进行整改或者停工整改；
分句条件义务
-/
def check_a0e88c5e36be_22 : Branch := ⟨.d, "施工现场不具备施工安全条件或者安全隐患未消除而进行施工的", "工程监理单位", "要求施工单位进行整改或者停工整改", ""⟩
theorem rule_a0e88c5e36be_22 (e) :
    evaluate check_a0e88c5e36be_22 e = .opposed ↔ Violated check_a0e88c5e36be_22 e :=
  conflict_iff _ _
example : tests check_a0e88c5e36be_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第二十七条（节选）　建设项目开工前，施工单位应当对危险性较大的分部分项工程进行辨识，并向建设单位提供危险性较大的分部分项工程清单。
条件下的两项义务
-/
def check_a0e88c5e36be_27 : Branch := ⟨.dd, "建设项目开工前", "施工单位", "对危险性较大的分部分项工程进行辨识", "向建设单位提供危险性较大的分部分项工程清单"⟩
theorem rule_a0e88c5e36be_27 (e) :
    evaluate check_a0e88c5e36be_27 e = .opposed ↔ Violated check_a0e88c5e36be_27 e :=
  conflict_iff _ _
example : tests check_a0e88c5e36be_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
