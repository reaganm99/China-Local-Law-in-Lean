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

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第十八条（节选）　行政执法机关之间发生行政执法争议的，应当提请本级人民政府负责政府法制工作的部门协调解决；
分句条件义务
-/
def check_127d0f78f220_18 : Branch := ⟨.d, "行政执法机关之间发生行政执法争议的", "", "提请本级人民政府负责政府法制工作的部门协调解决", ""⟩
theorem rule_127d0f78f220_18 (e) :
    evaluate check_127d0f78f220_18 e = .opposed ↔ Violated check_127d0f78f220_18 e :=
  conflict_iff _ _
example : tests check_127d0f78f220_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第十三条（节选）　对不确认为见义勇为的，见义勇为确认机构应当作出不予确认的书面决定，并通知申请人、举荐人。
条件下的两项义务
-/
def check_0e08a8f891a9_13 : Branch := ⟨.dd, "对不确认为见义勇为的", "见义勇为确认机构", "作出不予确认的书面决定", "通知申请人、举荐人"⟩
theorem rule_0e08a8f891a9_13 (e) :
    evaluate check_0e08a8f891a9_13 e = .opposed ↔ Violated check_0e08a8f891a9_13 e :=
  conflict_iff _ _
example : tests check_0e08a8f891a9_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二十四条（节选）　接受义务教育的，公办学校应当按照就近入学的原则接收。
分句条件义务
-/
def check_0e08a8f891a9_24 : Branch := ⟨.d, "接受义务教育的", "公办学校", "按照就近入学的原则接收", ""⟩
theorem rule_0e08a8f891a9_24 (e) :
    evaluate check_0e08a8f891a9_24 e = .opposed ↔ Violated check_0e08a8f891a9_24 e :=
  conflict_iff _ _
example : tests check_0e08a8f891a9_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第二十条（节选）　审查小组审查前，生态环境主管部门应当采取有效措施确保生态环境影响报告书符合相关技术导则、技术规范要求；
分句条件义务
-/
def check_93c4d81f64b3_20 : Branch := ⟨.d, "审查小组审查前", "生态环境主管部门", "采取有效措施确保生态环境影响报告书符合相关技术导则、技术规范要求", ""⟩
theorem rule_93c4d81f64b3_20 (e) :
    evaluate check_93c4d81f64b3_20 e = .opposed ↔ Violated check_93c4d81f64b3_20 e :=
  conflict_iff _ _
example : tests check_93c4d81f64b3_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第十五条（节选）　从事计量器具安装业务和改装业务的，应当保证计量器具的准确可靠，不得为计量器具增加作弊装置或者功能。
条件下的义务与禁止
-/
def check_aa7b921a7565_15 : Branch := ⟨.db, "从事计量器具安装业务和改装业务的", "", "保证计量器具的准确可靠", "为计量器具增加作弊装置或者功能"⟩
theorem rule_aa7b921a7565_15 (e) :
    evaluate check_aa7b921a7565_15 e = .opposed ↔ Violated check_aa7b921a7565_15 e :=
  conflict_iff _ _
example : tests check_aa7b921a7565_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第二十七条（节选）　计量监督执法人员进行计量监督检查时，应当有两名以上人员参加，并出示执法证件。
条件下的两项义务
-/
def check_aa7b921a7565_27 : Branch := ⟨.dd, "计量监督执法人员进行计量监督检查时", "", "有两名以上人员参加", "出示执法证件"⟩
theorem rule_aa7b921a7565_27 (e) :
    evaluate check_aa7b921a7565_27 e = .opposed ↔ Violated check_aa7b921a7565_27 e :=
  conflict_iff _ _
example : tests check_aa7b921a7565_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第十七条（节选）　未取得被监督主体签字或者盖章的，财政监督人员应当注明原因。
分句条件义务
-/
def check_cd437c1825a7_17 : Branch := ⟨.d, "未取得被监督主体签字或者盖章的", "财政监督人员", "注明原因", ""⟩
theorem rule_cd437c1825a7_17 (e) :
    evaluate check_cd437c1825a7_17 e = .opposed ↔ Violated check_cd437c1825a7_17 e :=
  conflict_iff _ _
example : tests check_cd437c1825a7_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第十五条（节选）　没有国家标准、行业标准或者地方标准的，应当制定企业标准，并按照规定报标准化行政主管部门和有关行政主管部门备案。
条件下的两项义务
-/
def check_6f95209abc2d_15 : Branch := ⟨.dd, "没有国家标准、行业标准或者地方标准的", "", "制定企业标准", "按照规定报标准化行政主管部门和有关行政主管部门备案"⟩
theorem rule_6f95209abc2d_15 (e) :
    evaluate check_6f95209abc2d_15 e = .opposed ↔ Violated check_6f95209abc2d_15 e :=
  conflict_iff _ _
example : tests check_6f95209abc2d_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第三条（节选）　任何单位和个人不得危害通信基础设施安全，不得阻碍依法进行的通信基础设施建设。
两项禁止
-/
def check_4df7a8190f50_3 : Branch := ⟨.bb, "", "任何单位和个人", "危害通信基础设施安全", "阻碍依法进行的通信基础设施建设"⟩
theorem rule_4df7a8190f50_3 (e) :
    evaluate check_4df7a8190f50_3 e = .opposed ↔ Violated check_4df7a8190f50_3 e :=
  conflict_iff _ _
example : tests check_4df7a8190f50_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第十六条（节选）　在建筑物上附挂通信线路或者设置小型天线、基站等通信基础设施的，应当首选公共设施和公共机构所属建筑物；
分句条件义务
-/
def check_4df7a8190f50_16 : Branch := ⟨.d, "在建筑物上附挂通信线路或者设置小型天线、基站等通信基础设施的", "", "首选公共设施和公共机构所属建筑物", ""⟩
theorem rule_4df7a8190f50_16 (e) :
    evaluate check_4df7a8190f50_16 e = .opposed ↔ Violated check_4df7a8190f50_16 e :=
  conflict_iff _ _
example : tests check_4df7a8190f50_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第十九条（节选）　任何单位和个人不得收取进场费、接入费、协调费、分摊费等，不得设置不合理的条件。
两项禁止
-/
def check_4df7a8190f50_19 : Branch := ⟨.bb, "", "任何单位和个人", "收取进场费、接入费、协调费、分摊费等", "设置不合理的条件"⟩
theorem rule_4df7a8190f50_19 (e) :
    evaluate check_4df7a8190f50_19 e = .opposed ↔ Violated check_4df7a8190f50_19 e :=
  conflict_iff _ _
example : tests check_4df7a8190f50_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第二十条（节选）　施工结束后，应当恢复建筑物、小区绿地、道路的原貌；
分句条件义务
-/
def check_4df7a8190f50_20 : Branch := ⟨.d, "施工结束后", "", "恢复建筑物、小区绿地、道路的原貌", ""⟩
theorem rule_4df7a8190f50_20 (e) :
    evaluate check_4df7a8190f50_20 e = .opposed ↔ Violated check_4df7a8190f50_20 e :=
  conflict_iff _ _
example : tests check_4df7a8190f50_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第二十八条（节选）　可能危及通信基础设施安全时，应当通知有关电信业务经营者，并采取必要的安全防护措施；
条件下的两项义务
-/
def check_4df7a8190f50_28 : Branch := ⟨.dd, "可能危及通信基础设施安全时", "", "通知有关电信业务经营者", "采取必要的安全防护措施"⟩
theorem rule_4df7a8190f50_28 (e) :
    evaluate check_4df7a8190f50_28 e = .opposed ↔ Violated check_4df7a8190f50_28 e :=
  conflict_iff _ _
example : tests check_4df7a8190f50_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第二十九条（节选）　通信管线需要与燃气、热力、强电、输油等其他管线设施交叉穿越或者平行建设的，应当符合国家规定的间隔距离；
分句条件义务
-/
def check_4df7a8190f50_29 : Branch := ⟨.d, "通信管线需要与燃气、热力、强电、输油等其他管线设施交叉穿越或者平行建设的", "", "符合国家规定的间隔距离", ""⟩
theorem rule_4df7a8190f50_29 (e) :
    evaluate check_4df7a8190f50_29 e = .opposed ↔ Violated check_4df7a8190f50_29 e :=
  conflict_iff _ _
example : tests check_4df7a8190f50_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第三十三条（节选）　有关单位和个人应当为应急通信保障和通信基础设施抢修、救险提供便利，不得阻挠通信设施抢修车辆及人员进入通信保障应急处置场所或者通信设施抢修现场。
义务与禁止
-/
def check_4df7a8190f50_33 : Branch := ⟨.db, "", "有关单位和个人", "为应急通信保障和通信基础设施抢修、救险提供便利", "阻挠通信设施抢修车辆及人员进入通信保障应急处置场所或者通信设施抢修现场"⟩
theorem rule_4df7a8190f50_33 (e) :
    evaluate check_4df7a8190f50_33 e = .opposed ↔ Violated check_4df7a8190f50_33 e :=
  conflict_iff _ _
example : tests check_4df7a8190f50_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第三十九条（节选）　通信主管部门工作人员在进行监督检查时，不得妨碍被检查单位的正常工作秩序，不得泄露被检查单位的商业秘密和技术秘密。
条件下的两项禁止
-/
def check_4df7a8190f50_39 : Branch := ⟨.bb, "通信主管部门工作人员在进行监督检查时", "", "妨碍被检查单位的正常工作秩序", "泄露被检查单位的商业秘密和技术秘密"⟩
theorem rule_4df7a8190f50_39 (e) :
    evaluate check_4df7a8190f50_39 e = .opposed ↔ Violated check_4df7a8190f50_39 e :=
  conflict_iff _ _
example : tests check_4df7a8190f50_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第二十条（节选）　票价低于正常运营成本的，城市人民政府应当给予补贴。
分句条件义务
-/
def check_9086c9792e3b_20 : Branch := ⟨.d, "票价低于正常运营成本的", "城市人民政府", "给予补贴", ""⟩
theorem rule_9086c9792e3b_20 (e) :
    evaluate check_9086c9792e3b_20 e = .opposed ↔ Violated check_9086c9792e3b_20 e :=
  conflict_iff _ _
example : tests check_9086c9792e3b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第三十九条（节选）　机动车维修经营者不得占用道路等公共场所进行维修作业，不得在居民区、商业区等人员密集区域内从事危险货物运输车辆维修和产生噪声、有害气体等污染的机动车维修。
两项禁止
-/
def check_9086c9792e3b_39 : Branch := ⟨.bb, "", "机动车维修经营者", "占用道路等公共场所进行维修作业", "在居民区、商业区等人员密集区域内从事危险货物运输车辆维修和产生噪声、有害气体等污染的机动车维修"⟩
theorem rule_9086c9792e3b_39 (e) :
    evaluate check_9086c9792e3b_39 e = .opposed ↔ Violated check_9086c9792e3b_39 e :=
  conflict_iff _ _
example : tests check_9086c9792e3b_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第五十二条（节选）　县级以上人民政府交通运输主管部门应当依法对道路运输活动实施监督管理，不得乱设卡、乱收费、乱罚款。
义务与禁止
-/
def check_9086c9792e3b_52 : Branch := ⟨.db, "", "县级以上人民政府交通运输主管部门", "依法对道路运输活动实施监督管理", "乱设卡、乱收费、乱罚款"⟩
theorem rule_9086c9792e3b_52 (e) :
    evaluate check_9086c9792e3b_52 e = .opposed ↔ Violated check_9086c9792e3b_52 e :=
  conflict_iff _ _
example : tests check_9086c9792e3b_52 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第二十条（节选）　道路与高速铁路并行的，应当提高防撞等级设置防护设施。
分句条件义务
-/
def check_643007594580_20 : Branch := ⟨.d, "道路与高速铁路并行的", "", "提高防撞等级设置防护设施", ""⟩
theorem rule_643007594580_20 (e) :
    evaluate check_643007594580_20 e = .opposed ↔ Violated check_643007594580_20 e :=
  conflict_iff _ _
example : tests check_643007594580_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第二十九条（节选）　开发利用铁路隧道顶上的山坡地或者在高速铁路线路两侧山坡地修建山塘、水库、堤坝的，开发利用单位或者建设单位应当征求铁路运输企业的意见；
分句条件义务
-/
def check_643007594580_29 : Branch := ⟨.d, "开发利用铁路隧道顶上的山坡地或者在高速铁路线路两侧山坡地修建山塘、水库、堤坝的", "开发利用单位或者建设单位", "征求铁路运输企业的意见", ""⟩
theorem rule_643007594580_29 (e) :
    evaluate check_643007594580_29 e = .opposed ↔ Violated check_643007594580_29 e :=
  conflict_iff _ _
example : tests check_643007594580_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三十一条（节选）　发现安全隐患不能及时排除的，应当立即报告当地县级人民政府有关部门。
分句条件义务
-/
def check_643007594580_31 : Branch := ⟨.d, "发现安全隐患不能及时排除的", "", "立即报告当地县级人民政府有关部门", ""⟩
theorem rule_643007594580_31 (e) :
    evaluate check_643007594580_31 e = .opposed ↔ Violated check_643007594580_31 e :=
  conflict_iff _ _
example : tests check_643007594580_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第四十条（节选）　任何单位和个人不得占用、堵塞、封闭铁路线路维修通道或者救援通道，不得占用光缆径路、电缆径路新建、改建、扩建建筑物或者构筑物。
两项禁止
-/
def check_643007594580_40 : Branch := ⟨.bb, "", "任何单位和个人", "占用、堵塞、封闭铁路线路维修通道或者救援通道", "占用光缆径路、电缆径路新建、改建、扩建建筑物或者构筑物"⟩
theorem rule_643007594580_40 (e) :
    evaluate check_643007594580_40 e = .opposed ↔ Violated check_643007594580_40 e :=
  conflict_iff _ _
example : tests check_643007594580_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第五十六条（节选）　无法制止的，应当及时向铁路监管部门、有关公安机关或者当地人民政府报告。
分句条件义务
-/
def check_643007594580_56 : Branch := ⟨.d, "无法制止的", "", "及时向铁路监管部门、有关公安机关或者当地人民政府报告", ""⟩
theorem rule_643007594580_56 (e) :
    evaluate check_643007594580_56 e = .opposed ↔ Violated check_643007594580_56 e :=
  conflict_iff _ _
example : tests check_643007594580_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第八条（节选）　在编制、调整涉及长岛试验区的相关专项规划时，应当与国土空间总体规划以及长岛试验区规划相衔接。
分句条件义务
-/
def check_14f0b1457cd0_8 : Branch := ⟨.d, "在编制、调整涉及长岛试验区的相关专项规划时", "", "与国土空间总体规划以及长岛试验区规划相衔接", ""⟩
theorem rule_14f0b1457cd0_8 (e) :
    evaluate check_14f0b1457cd0_8 e = .opposed ↔ Violated check_14f0b1457cd0_8 e :=
  conflict_iff _ _
example : tests check_14f0b1457cd0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第十一条（节选）　因划定禁养区、限养区造成养殖业户损失的，应当依法予以合理补偿；
分句条件义务
-/
def check_14f0b1457cd0_11 : Branch := ⟨.d, "因划定禁养区、限养区造成养殖业户损失的", "", "依法予以合理补偿", ""⟩
theorem rule_14f0b1457cd0_11 (e) :
    evaluate check_14f0b1457cd0_11 e = .opposed ↔ Violated check_14f0b1457cd0_11 e :=
  conflict_iff _ _
example : tests check_14f0b1457cd0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第三十四条（节选）　因公务、教学、科学调查等经依法批准需要临时使用无居民海岛的，不得在岛上建造永久性建筑物或者设施，不得破坏海岛生态环境。
条件下的两项禁止
-/
def check_14f0b1457cd0_34 : Branch := ⟨.bb, "因公务、教学、科学调查等经依法批准需要临时使用无居民海岛的", "", "在岛上建造永久性建筑物或者设施", "破坏海岛生态环境"⟩
theorem rule_14f0b1457cd0_34 (e) :
    evaluate check_14f0b1457cd0_34 e = .opposed ↔ Violated check_14f0b1457cd0_34 e :=
  conflict_iff _ _
example : tests check_14f0b1457cd0_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第四十五条（节选）　长岛试验区实施海洋生态保护需要调整或者停止适用地方性法规有关规定的，省人民政府、烟台市人民政府应当依法提请省人民代表大会或者其常务委员会、烟台市人民代表大会或者其常务委员会作出决定；
分句条件义务
-/
def check_14f0b1457cd0_45 : Branch := ⟨.d, "长岛试验区实施海洋生态保护需要调整或者停止适用地方性法规有关规定的", "省人民政府、烟台市人民政府", "依法提请省人民代表大会或者其常务委员会、烟台市人民代表大会或者其常务委员会作出决定", ""⟩
theorem rule_14f0b1457cd0_45 (e) :
    evaluate check_14f0b1457cd0_45 e = .opposed ↔ Violated check_14f0b1457cd0_45 e :=
  conflict_iff _ _
example : tests check_14f0b1457cd0_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第十三条（节选）　医疗机构应当按照首诊负责制的要求立即接诊收治，不得拒绝、推诿或者延误。
义务与禁止
-/
def check_3e6fad004101_13 : Branch := ⟨.db, "", "医疗机构", "按照首诊负责制的要求立即接诊收治", "拒绝、推诿或者延误"⟩
theorem rule_3e6fad004101_13 (e) :
    evaluate check_3e6fad004101_13 e = .opposed ↔ Violated check_3e6fad004101_13 e :=
  conflict_iff _ _
example : tests check_3e6fad004101_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第五十二条（节选）　需要暂时调整或者停止适用地方政府规章的，省人民政府、青岛市人民政府应当及时作出决定。
分句条件义务
-/
def check_6408202c07ad_52 : Branch := ⟨.d, "需要暂时调整或者停止适用地方政府规章的", "省人民政府、青岛市人民政府", "及时作出决定", ""⟩
theorem rule_6408202c07ad_52 (e) :
    evaluate check_6408202c07ad_52 e = .opposed ↔ Violated check_6408202c07ad_52 e :=
  conflict_iff _ _
example : tests check_6408202c07ad_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第十四条（节选）　发现未成年人实施不良行为或者严重不良行为的，应当及时转介有关部门进行干预；
分句条件义务
-/
def check_0384efc776c0_14 : Branch := ⟨.d, "发现未成年人实施不良行为或者严重不良行为的", "", "及时转介有关部门进行干预", ""⟩
theorem rule_0384efc776c0_14 (e) :
    evaluate check_0384efc776c0_14 e = .opposed ↔ Violated check_0384efc776c0_14 e :=
  conflict_iff _ _
example : tests check_0384efc776c0_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十三条（节选）　收留夜不归宿、离家出走未成年人的，应当及时联系其父母或者其他监护人、所在学校；
分句条件义务
-/
def check_0384efc776c0_33 : Branch := ⟨.d, "收留夜不归宿、离家出走未成年人的", "", "及时联系其父母或者其他监护人、所在学校", ""⟩
theorem rule_0384efc776c0_33 (e) :
    evaluate check_0384efc776c0_33 e = .opposed ↔ Violated check_0384efc776c0_33 e :=
  conflict_iff _ _
example : tests check_0384efc776c0_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十四条（节选）　发现该团伙有违法犯罪嫌疑的，应当立即向公安机关报告。
分句条件义务
-/
def check_0384efc776c0_34 : Branch := ⟨.d, "发现该团伙有违法犯罪嫌疑的", "", "立即向公安机关报告", ""⟩
theorem rule_0384efc776c0_34 (e) :
    evaluate check_0384efc776c0_34 e = .opposed ↔ Violated check_0384efc776c0_34 e :=
  conflict_iff _ _
example : tests check_0384efc776c0_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第四十一条（节选）　公安机关接到报告或者发现有上述情形的，应当及时依法查处；
分句条件义务
-/
def check_0384efc776c0_41 : Branch := ⟨.d, "公安机关接到报告或者发现有上述情形的", "", "及时依法查处", ""⟩
theorem rule_0384efc776c0_41 (e) :
    evaluate check_0384efc776c0_41 e = .opposed ↔ Violated check_0384efc776c0_41 e :=
  conflict_iff _ _
example : tests check_0384efc776c0_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第十一条（节选）　任何单位和个人不得擅自使用风景名胜区名称，不得盗用或者仿冒风景名胜区徽志。
两项禁止
-/
def check_9e65b85b63f3_11 : Branch := ⟨.bb, "", "任何单位和个人", "擅自使用风景名胜区名称", "盗用或者仿冒风景名胜区徽志"⟩
theorem rule_9e65b85b63f3_11 (e) :
    evaluate check_9e65b85b63f3_11 e = .opposed ↔ Violated check_9e65b85b63f3_11 e :=
  conflict_iff _ _
example : tests check_9e65b85b63f3_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第二十五条（节选）　在风景名胜区设立前已经建设的，应当按照风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_9e65b85b63f3_25 : Branch := ⟨.d, "在风景名胜区设立前已经建设的", "", "按照风景名胜区规划，逐步迁出", ""⟩
theorem rule_9e65b85b63f3_25 (e) :
    evaluate check_9e65b85b63f3_25 e = .opposed ↔ Violated check_9e65b85b63f3_25 e :=
  conflict_iff _ _
example : tests check_9e65b85b63f3_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第四十条（节选）　任何单位和个人不得圈占摄影、摄像位置，不得向摄影、摄像的游客收取费用。
两项禁止
-/
def check_9e65b85b63f3_40 : Branch := ⟨.bb, "", "任何单位和个人", "圈占摄影、摄像位置", "向摄影、摄像的游客收取费用"⟩
theorem rule_9e65b85b63f3_40 (e) :
    evaluate check_9e65b85b63f3_40 e = .opposed ↔ Violated check_9e65b85b63f3_40 e :=
  conflict_iff _ _
example : tests check_9e65b85b63f3_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第四十一条（节选）　风景名胜区管理机构不得从事以营利为目的的经营活动，不得将规划、管理和监督等行政管理职能委托给企业或者个人行使。
两项禁止
-/
def check_9e65b85b63f3_41 : Branch := ⟨.bb, "", "风景名胜区管理机构", "从事以营利为目的的经营活动", "将规划、管理和监督等行政管理职能委托给企业或者个人行使"⟩
theorem rule_9e65b85b63f3_41 (e) :
    evaluate check_9e65b85b63f3_41 e = .opposed ↔ Violated check_9e65b85b63f3_41 e :=
  conflict_iff _ _
example : tests check_9e65b85b63f3_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第四十二条（节选）　不能当场处理的，应当在三个工作日内作出是否受理的决定，并及时作出处理。
条件下的两项义务
-/
def check_9e65b85b63f3_42 : Branch := ⟨.dd, "不能当场处理的", "", "在三个工作日内作出是否受理的决定", "及时作出处理"⟩
theorem rule_9e65b85b63f3_42 (e) :
    evaluate check_9e65b85b63f3_42 e = .opposed ↔ Violated check_9e65b85b63f3_42 e :=
  conflict_iff _ _
example : tests check_9e65b85b63f3_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第十七条（节选）　食品生产经营者应当依照法律、法规规定和食品安全国家标准使用食品添加剂，不得超范围、超限量使用。
义务与禁止
-/
def check_715ec9a2c2e1_17 : Branch := ⟨.db, "", "食品生产经营者", "依照法律、法规规定和食品安全国家标准使用食品添加剂", "超范围、超限量使用"⟩
theorem rule_715ec9a2c2e1_17 (e) :
    evaluate check_715ec9a2c2e1_17 e = .opposed ↔ Violated check_715ec9a2c2e1_17 e :=
  conflict_iff _ _
example : tests check_715ec9a2c2e1_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第三十二条（节选）　食品生产经营者委托贮存、运输食品的，应当对受托方的食品安全保障能力进行审核，并监督受托方按照保证食品安全的要求贮存、运输食品；
条件下的两项义务
-/
def check_715ec9a2c2e1_32 : Branch := ⟨.dd, "食品生产经营者委托贮存、运输食品的", "", "对受托方的食品安全保障能力进行审核", "监督受托方按照保证食品安全的要求贮存、运输食品"⟩
theorem rule_715ec9a2c2e1_32 (e) :
    evaluate check_715ec9a2c2e1_32 e = .opposed ↔ Violated check_715ec9a2c2e1_32 e :=
  conflict_iff _ _
example : tests check_715ec9a2c2e1_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第四十七条（节选）　食品、食品添加剂、食品相关产品经食品安全风险评估得出不安全结论的，省人民政府食品安全监督管理、农业农村等部门应当按照各自职责立即采取相应措施，确保该食品、食品添加剂、食品相关产品停止生产经营；
分句条件义务
-/
def check_715ec9a2c2e1_47 : Branch := ⟨.d, "食品、食品添加剂、食品相关产品经食品安全风险评估得出不安全结论的", "省人民政府食品安全监督管理、农业农村等部门", "按照各自职责立即采取相应措施，确保该食品、食品添加剂、食品相关产品停止生产经营", ""⟩
theorem rule_715ec9a2c2e1_47 (e) :
    evaluate check_715ec9a2c2e1_47 e = .opposed ↔ Violated check_715ec9a2c2e1_47 e :=
  conflict_iff _ _
example : tests check_715ec9a2c2e1_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第十四条（节选）　发现有违法行为的，应当及时制止并立即报告所在地食品药品监督管理部门。
分句条件义务
-/
def check_9ca261700e48_14 : Branch := ⟨.d, "发现有违法行为的", "", "及时制止并立即报告所在地食品药品监督管理部门", ""⟩
theorem rule_9ca261700e48_14 (e) :
    evaluate check_9ca261700e48_14 e = .opposed ↔ Violated check_9ca261700e48_14 e :=
  conflict_iff _ _
example : tests check_9ca261700e48_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第二十一条（节选）　食品小作坊生产加工散装食品的，应当在食品容器上采用贴标或者挂牌等方式标明食品名称、生产日期、保质期、贮存条件；
分句条件义务
-/
def check_9ca261700e48_21 : Branch := ⟨.d, "食品小作坊生产加工散装食品的", "", "在食品容器上采用贴标或者挂牌等方式标明食品名称、生产日期、保质期、贮存条件", ""⟩
theorem rule_9ca261700e48_21 (e) :
    evaluate check_9ca261700e48_21 e = .opposed ↔ Violated check_9ca261700e48_21 e :=
  conflict_iff _ _
example : tests check_9ca261700e48_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处和村民委员会、居民委员会发现食品小作坊、小餐饮和食品摊点存在食品安全隐患或者生产经营中存在违法行为的，应当及时告知县（市、区）人民政府食品药品监督管理、城市管理等部门，并协助其依法予以处理。
条件下的两项义务
-/
def check_9ca261700e48_32 : Branch := ⟨.dd, "乡镇人民政府、街道办事处和村民委员会、居民委员会发现食品小作坊、小餐饮和食品摊点存在食品安全隐患或者生产经营中存在违法行为的", "", "及时告知县（市、区）人民政府食品药品监督管理、城市管理等部门", "协助其依法予以处理"⟩
theorem rule_9ca261700e48_32 (e) :
    evaluate check_9ca261700e48_32 e = .opposed ↔ Violated check_9ca261700e48_32 e :=
  conflict_iff _ _
example : tests check_9ca261700e48_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十九条（节选）　任何组织和个人不得隐瞒、谎报、缓报食品安全事故，不得隐匿、伪造、毁灭有关证据。
两项禁止
-/
def check_9ca261700e48_39 : Branch := ⟨.bb, "", "任何组织和个人", "隐瞒、谎报、缓报食品安全事故", "隐匿、伪造、毁灭有关证据"⟩
theorem rule_9ca261700e48_39 (e) :
    evaluate check_9ca261700e48_39 e = .opposed ↔ Violated check_9ca261700e48_39 e :=
  conflict_iff _ _
example : tests check_9ca261700e48_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第四十七条（节选）　给当事人财产造成损害的，应当依法予以赔偿；
分句条件义务
-/
def check_320154dd1bad_47 : Branch := ⟨.d, "给当事人财产造成损害的", "", "依法予以赔偿", ""⟩
theorem rule_320154dd1bad_47 (e) :
    evaluate check_320154dd1bad_47 e = .opposed ↔ Violated check_320154dd1bad_47 e :=
  conflict_iff _ _
example : tests check_320154dd1bad_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第十一条（节选）　高速公路建设占用耕地的，应当按照规定在本省行政区域开垦同等数量和质量的耕地；
分句条件义务
-/
def check_f7c97ebb36e0_11 : Branch := ⟨.d, "高速公路建设占用耕地的", "", "按照规定在本省行政区域开垦同等数量和质量的耕地", ""⟩
theorem rule_f7c97ebb36e0_11 (e) :
    evaluate check_f7c97ebb36e0_11 e = .opposed ↔ Violated check_f7c97ebb36e0_11 e :=
  conflict_iff _ _
example : tests check_f7c97ebb36e0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第十八条（节选）　未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_f7c97ebb36e0_18 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_f7c97ebb36e0_18 (e) :
    evaluate check_f7c97ebb36e0_18 e = .opposed ↔ Violated check_f7c97ebb36e0_18 e :=
  conflict_iff _ _
example : tests check_f7c97ebb36e0_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二十一条（节选）　高速公路经营企业难以及时修复时，沿线人民政府应当及时组织抢修。
分句条件义务
-/
def check_f7c97ebb36e0_21 : Branch := ⟨.d, "高速公路经营企业难以及时修复时", "沿线人民政府", "及时组织抢修", ""⟩
theorem rule_f7c97ebb36e0_21 (e) :
    evaluate check_f7c97ebb36e0_21 e = .opposed ↔ Violated check_f7c97ebb36e0_21 e :=
  conflict_iff _ _
example : tests check_f7c97ebb36e0_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二十二条（节选）　需要更新砍伐的，应当按照有关规定办理审批手续，完成更新补种任务。
分句条件义务
-/
def check_f7c97ebb36e0_22 : Branch := ⟨.d, "需要更新砍伐的", "", "按照有关规定办理审批手续，完成更新补种任务", ""⟩
theorem rule_f7c97ebb36e0_22 (e) :
    evaluate check_f7c97ebb36e0_22 e = .opposed ↔ Violated check_f7c97ebb36e0_22 e :=
  conflict_iff _ _
example : tests check_f7c97ebb36e0_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二十六条（节选）　造成高速公路损坏的，应当按照不低于原公路工程技术标准进行修复或者给予相应的经济补偿。
分句条件义务
-/
def check_f7c97ebb36e0_26 : Branch := ⟨.d, "造成高速公路损坏的", "", "按照不低于原公路工程技术标准进行修复或者给予相应的经济补偿", ""⟩
theorem rule_f7c97ebb36e0_26 (e) :
    evaluate check_f7c97ebb36e0_26 e = .opposed ↔ Violated check_f7c97ebb36e0_26 e :=
  conflict_iff _ _
example : tests check_f7c97ebb36e0_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第三十条（节选）　影响交通安全的，应当经公安交通管理机关批准。
分句条件义务
-/
def check_f7c97ebb36e0_30 : Branch := ⟨.d, "影响交通安全的", "", "经公安交通管理机关批准", ""⟩
theorem rule_f7c97ebb36e0_30 (e) :
    evaluate check_f7c97ebb36e0_30 e = .opposed ↔ Violated check_f7c97ebb36e0_30 e :=
  conflict_iff _ _
example : tests check_f7c97ebb36e0_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第十三条（节选）　未经论证或者经论证不符合水资源强制性约束控制指标的，规划审批机关不得批准该规划。
分句条件禁止
-/
def check_74cfe4940d55_13 : Branch := ⟨.b, "未经论证或者经论证不符合水资源强制性约束控制指标的", "规划审批机关", "批准该规划", ""⟩
theorem rule_74cfe4940d55_13 (e) :
    evaluate check_74cfe4940d55_13 e = .opposed ↔ Violated check_74cfe4940d55_13 e :=
  conflict_iff _ _
example : tests check_74cfe4940d55_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第四十九条（节选）　工程设施和非防洪建设项目达到使用年限或者废弃的，建设单位或者管理使用单位应当负责拆除；
分句条件义务
-/
def check_74cfe4940d55_49 : Branch := ⟨.d, "工程设施和非防洪建设项目达到使用年限或者废弃的", "建设单位或者管理使用单位", "负责拆除", ""⟩
theorem rule_74cfe4940d55_49 (e) :
    evaluate check_74cfe4940d55_49 e = .opposed ↔ Violated check_74cfe4940d55_49 e :=
  conflict_iff _ _
example : tests check_74cfe4940d55_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第四十三条（节选）　确需开发利用的，应当报经黄河河道主管机关批准。
分句条件义务
-/
def check_538932b88f87_43 : Branch := ⟨.d, "确需开发利用的", "", "报经黄河河道主管机关批准", ""⟩
theorem rule_538932b88f87_43 (e) :
    evaluate check_538932b88f87_43 e = .opposed ↔ Violated check_538932b88f87_43 e :=
  conflict_iff _ _
example : tests check_538932b88f87_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第二十七条（节选）　黄河洪水达到警戒水位或者凌水漫滩时，各级人民政府应当根据黄河防汛预案的规定加强现场指挥，落实防汛抢险救灾的各项措施和责任。
分句条件义务
-/
def check_cf0311615987_27 : Branch := ⟨.d, "黄河洪水达到警戒水位或者凌水漫滩时", "各级人民政府", "根据黄河防汛预案的规定加强现场指挥，落实防汛抢险救灾的各项措施和责任", ""⟩
theorem rule_cf0311615987_27 (e) :
    evaluate check_cf0311615987_27 e = .opposed ↔ Violated check_cf0311615987_27 e :=
  conflict_iff _ _
example : tests check_cf0311615987_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第二十八条（节选）　洪水偎堤后，当地人民政府应当根据黄河防汛预案，组织防汛队伍巡堤查险、抢护险情。
分句条件义务
-/
def check_cf0311615987_28 : Branch := ⟨.d, "洪水偎堤后", "当地人民政府", "根据黄河防汛预案，组织防汛队伍巡堤查险、抢护险情", ""⟩
theorem rule_cf0311615987_28 (e) :
    evaluate check_cf0311615987_28 e = .opposed ↔ Violated check_cf0311615987_28 e :=
  conflict_iff _ _
example : tests check_cf0311615987_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十七条（节选）　属于永久性建设用地的，建设单位应当在灾情结束后六个月内申请补办建设用地审批手续。
分句条件义务
-/
def check_cf0311615987_37 : Branch := ⟨.d, "属于永久性建设用地的", "建设单位", "在灾情结束后六个月内申请补办建设用地审批手续", ""⟩
theorem rule_cf0311615987_37 (e) :
    evaluate check_cf0311615987_37 e = .opposed ↔ Violated check_cf0311615987_37 e :=
  conflict_iff _ _
example : tests check_cf0311615987_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第十七条（节选）　发现齐长城存在安全隐患的，应当立即采取控制措施，并同时向县级以上人民政府文物主管部门报告。
条件下的两项义务
-/
def check_9b110b0239be_17 : Branch := ⟨.dd, "发现齐长城存在安全隐患的", "", "立即采取控制措施", "同时向县级以上人民政府文物主管部门报告"⟩
theorem rule_9b110b0239be_17 (e) :
    evaluate check_9b110b0239be_17 e = .opposed ↔ Violated check_9b110b0239be_17 e :=
  conflict_iff _ _
example : tests check_9b110b0239be_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二十二条（节选）　县级以上人民政府将齐长城保护范围和建设控制地带内的用地纳入储备土地库管理前，应当综合考虑齐长城保护工作各项因素，并做好考古调查、勘探、发掘等工作。
条件下的两项义务
-/
def check_9b110b0239be_22 : Branch := ⟨.dd, "县级以上人民政府将齐长城保护范围和建设控制地带内的用地纳入储备土地库管理前", "", "综合考虑齐长城保护工作各项因素", "做好考古调查、勘探、发掘等工作"⟩
theorem rule_9b110b0239be_22 (e) :
    evaluate check_9b110b0239be_22 e = .opposed ↔ Violated check_9b110b0239be_22 e :=
  conflict_iff _ _
example : tests check_9b110b0239be_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第十九条（节选）　在泰山风景名胜区设立前已经建设的，应当按照风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_d05e811d8f05_19 : Branch := ⟨.d, "在泰山风景名胜区设立前已经建设的", "", "按照风景名胜区规划，逐步迁出", ""⟩
theorem rule_d05e811d8f05_19 (e) :
    evaluate check_d05e811d8f05_19 e = .opposed ↔ Violated check_d05e811d8f05_19 e :=
  conflict_iff _ _
example : tests check_d05e811d8f05_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二十九条（节选）　在泰山风景名胜区从事导游的，必须按照规定取得导游证件，文明服务。
分句条件义务
-/
def check_d05e811d8f05_29 : Branch := ⟨.d, "在泰山风景名胜区从事导游的", "", "按照规定取得导游证件，文明服务", ""⟩
theorem rule_d05e811d8f05_29 (e) :
    evaluate check_d05e811d8f05_29 e = .opposed ↔ Violated check_d05e811d8f05_29 e :=
  conflict_iff _ _
example : tests check_d05e811d8f05_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
