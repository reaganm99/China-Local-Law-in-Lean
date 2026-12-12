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

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第二十条（节选）　常务委员会会议第一次审议法规案前，市人民代表大会有关专门委员会或者常务委员会有关工作机构应当对法规案进行审查，提出审查意见的报告。
分句条件义务
-/
def check_fd452a2f425b_20 : Branch := ⟨.d, "常务委员会会议第一次审议法规案前", "市人民代表大会有关专门委员会或者常务委员会有关工作机构", "对法规案进行审查，提出审查意见的报告", ""⟩
theorem rule_fd452a2f425b_20 (e) :
    evaluate check_fd452a2f425b_20 e = .opposed ↔ Violated check_fd452a2f425b_20 e :=
  conflict_iff _ _
example : tests check_fd452a2f425b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第六条（节选）　市、县（区）人民政府和有关部门应当严格落实全国统一的市场准入负面清单，不得另行制定市场准入性质的负面清单。
义务与禁止
-/
def check_10063d1d9c6d_6 : Branch := ⟨.db, "", "市、县（区）人民政府和有关部门", "严格落实全国统一的市场准入负面清单", "另行制定市场准入性质的负面清单"⟩
theorem rule_10063d1d9c6d_6 (e) :
    evaluate check_10063d1d9c6d_6 e = .opposed ↔ Violated check_10063d1d9c6d_6 e :=
  conflict_iff _ _
example : tests check_10063d1d9c6d_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第十六条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_10063d1d9c6d_16 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体因此受到的损失予以补偿"⟩
theorem rule_10063d1d9c6d_16 (e) :
    evaluate check_10063d1d9c6d_16 e = .opposed ↔ Violated check_10063d1d9c6d_16 e :=
  conflict_iff _ _
example : tests check_10063d1d9c6d_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第十七条（节选）　国家机关、事业单位不得违反合同约定拖欠市场主体的货物、工程、服务等账款，也不得在约定付款方式之外变相延长付款期限。
两项禁止
-/
def check_10063d1d9c6d_17 : Branch := ⟨.bb, "", "国家机关、事业单位", "违反合同约定拖欠市场主体的货物、工程、服务等账款", "在约定付款方式之外变相延长付款期限"⟩
theorem rule_10063d1d9c6d_17 (e) :
    evaluate check_10063d1d9c6d_17 e = .opposed ↔ Violated check_10063d1d9c6d_17 e :=
  conflict_iff _ _
example : tests check_10063d1d9c6d_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第十六条（节选）　逾期未换届的，街道办事处、镇人民政府应当责令其限期组织换届选举；
分句条件义务
-/
def check_edf1389b5a53_16 : Branch := ⟨.d, "逾期未换届的", "街道办事处、镇人民政府", "责令其限期组织换届选举", ""⟩
theorem rule_edf1389b5a53_16 (e) :
    evaluate check_edf1389b5a53_16 e = .opposed ↔ Violated check_edf1389b5a53_16 e :=
  conflict_iff _ _
example : tests check_edf1389b5a53_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第三十一条（节选）　业主或者物业使用人对房屋装饰装修的，应当在开工前告知物业服务人，并配合进行必要的现场检查。
条件下的两项义务
-/
def check_edf1389b5a53_31 : Branch := ⟨.dd, "业主或者物业使用人对房屋装饰装修的", "", "在开工前告知物业服务人", "配合进行必要的现场检查"⟩
theorem rule_edf1389b5a53_31 (e) :
    evaluate check_edf1389b5a53_31 e = .opposed ↔ Violated check_edf1389b5a53_31 e :=
  conflict_iff _ _
example : tests check_edf1389b5a53_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第三十六条（节选）　业主大会成立前，物业服务人应当与居（村）民委员会设立公共收益共管账户；
分句条件义务
-/
def check_edf1389b5a53_36 : Branch := ⟨.d, "业主大会成立前", "物业服务人", "与居（村）民委员会设立公共收益共管账户", ""⟩
theorem rule_edf1389b5a53_36 (e) :
    evaluate check_edf1389b5a53_36 e = .opposed ↔ Violated check_edf1389b5a53_36 e :=
  conflict_iff _ _
example : tests check_edf1389b5a53_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第三十九条（节选）　属于其他部门和单位职责的，应当及时转交有关部门和单位并告知投诉人、举报人。
分句条件义务
-/
def check_edf1389b5a53_39 : Branch := ⟨.d, "属于其他部门和单位职责的", "", "及时转交有关部门和单位并告知投诉人、举报人", ""⟩
theorem rule_edf1389b5a53_39 (e) :
    evaluate check_edf1389b5a53_39 e = .opposed ↔ Violated check_edf1389b5a53_39 e :=
  conflict_iff _ _
example : tests check_edf1389b5a53_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第五十条（节选）　工商、卫生、文化、环保等部门在核发有关许可证和执照时，应当对经营场所的合法性严格审核把关；
分句条件义务
-/
def check_8f1c9dab5d9a_50 : Branch := ⟨.d, "工商、卫生、文化、环保等部门在核发有关许可证和执照时", "", "对经营场所的合法性严格审核把关", ""⟩
theorem rule_8f1c9dab5d9a_50 (e) :
    evaluate check_8f1c9dab5d9a_50 e = .opposed ↔ Violated check_8f1c9dab5d9a_50 e :=
  conflict_iff _ _
example : tests check_8f1c9dab5d9a_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第十一条（节选）　企业事业单位自建排水设施未实行雨水、污水分流的，产权单位应当进行雨污分流改造。
分句条件义务
-/
def check_2a9b5e9f7e0f_11 : Branch := ⟨.d, "企业事业单位自建排水设施未实行雨水、污水分流的", "产权单位", "进行雨污分流改造", ""⟩
theorem rule_2a9b5e9f7e0f_11 (e) :
    evaluate check_2a9b5e9f7e0f_11 e = .opposed ↔ Violated check_2a9b5e9f7e0f_11 e :=
  conflict_iff _ _
example : tests check_2a9b5e9f7e0f_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第十九条（节选）　被监督检查的单位和个人应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_2a9b5e9f7e0f_19 : Branch := ⟨.db, "", "被监督检查的单位和个人", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_2a9b5e9f7e0f_19 (e) :
    evaluate check_2a9b5e9f7e0f_19 e = .opposed ↔ Violated check_2a9b5e9f7e0f_19 e :=
  conflict_iff _ _
example : tests check_2a9b5e9f7e0f_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第二十条（节选）　物业服务企业、居民委员会发现装修人或者装饰装修企业有违反建筑装饰装修有关规定行为的，应当予以劝阻、制止；
分句条件义务
-/
def check_0ce9a52758d8_20 : Branch := ⟨.d, "物业服务企业、居民委员会发现装修人或者装饰装修企业有违反建筑装饰装修有关规定行为的", "", "予以劝阻、制止", ""⟩
theorem rule_0ce9a52758d8_20 (e) :
    evaluate check_0ce9a52758d8_20 e = .opposed ↔ Violated check_0ce9a52758d8_20 e :=
  conflict_iff _ _
example : tests check_0ce9a52758d8_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
原文节选
第十三条（节选）　公安、应急管理等部门接到举报后，应当及时查处,并向举报人反馈；
分句条件义务
-/
def check_ce0cca7b8e26_13 : Branch := ⟨.d, "公安、应急管理等部门接到举报后", "", "及时查处,并向举报人反馈", ""⟩
theorem rule_ce0cca7b8e26_13 (e) :
    evaluate check_ce0cca7b8e26_13 e = .opposed ↔ Violated check_ce0cca7b8e26_13 e :=
  conflict_iff _ _
example : tests check_ce0cca7b8e26_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第十三条（节选）　制造单位委托其他单位进行电梯安装、改造、修理的，应当对其安装、改造、修理进行安全指导和监控，并按照安全技术规范的要求进行校验和调试。
条件下的两项义务
-/
def check_daae9d32e122_13 : Branch := ⟨.dd, "制造单位委托其他单位进行电梯安装、改造、修理的", "", "对其安装、改造、修理进行安全指导和监控", "按照安全技术规范的要求进行校验和调试"⟩
theorem rule_daae9d32e122_13 (e) :
    evaluate check_daae9d32e122_13 e = .opposed ↔ Violated check_daae9d32e122_13 e :=
  conflict_iff _ _
example : tests check_daae9d32e122_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第十四条（节选）　不符合要求的，施工单位应当向建设部门书面报告，同时抄送特种设备安全监督管理部门。
分句条件义务
-/
def check_daae9d32e122_14 : Branch := ⟨.d, "不符合要求的", "施工单位", "向建设部门书面报告，同时抄送特种设备安全监督管理部门", ""⟩
theorem rule_daae9d32e122_14 (e) :
    evaluate check_daae9d32e122_14 e = .opposed ↔ Violated check_daae9d32e122_14 e :=
  conflict_iff _ _
example : tests check_daae9d32e122_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第十八条（节选）　设计方案确需变更的，应当经原批准机关审批，并不得减少绿化面积和降低绿化标准。
条件下的义务与禁止
-/
def check_846c0842bf23_18 : Branch := ⟨.db, "设计方案确需变更的", "", "经原批准机关审批", "减少绿化面积和降低绿化标准"⟩
theorem rule_846c0842bf23_18 (e) :
    evaluate check_846c0842bf23_18 e = .opposed ↔ Violated check_846c0842bf23_18 e :=
  conflict_iff _ _
example : tests check_846c0842bf23_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第七条（节选）　通过电子商务平台进行销售的，应当在披露的商品信息中包含相关信息。
分句条件义务
-/
def check_b6fb4ffae0f5_7 : Branch := ⟨.d, "通过电子商务平台进行销售的", "", "在披露的商品信息中包含相关信息", ""⟩
theorem rule_b6fb4ffae0f5_7 (e) :
    evaluate check_b6fb4ffae0f5_7 e = .opposed ↔ Violated check_b6fb4ffae0f5_7 e :=
  conflict_iff _ _
example : tests check_b6fb4ffae0f5_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
