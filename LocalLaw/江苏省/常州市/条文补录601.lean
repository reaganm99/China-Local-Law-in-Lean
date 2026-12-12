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

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第十四条（节选）　确需变更的，应当依法报经批准。
分句条件义务
-/
def check_2b711e4313dd_14 : Branch := ⟨.d, "确需变更的", "", "依法报经批准", ""⟩
theorem rule_2b711e4313dd_14 (e) :
    evaluate check_2b711e4313dd_14 e = .opposed ↔ Violated check_2b711e4313dd_14 e :=
  conflict_iff _ _
example : tests check_2b711e4313dd_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十三条（节选）　在城市更新过程中，住房城乡建设、自然资源和规划等部门应当对既有工业片区整体配套建设情况进行调查评估，并根据调查评估结果推动相关主体建设和完善。
条件下的两项义务
-/
def check_1b1079f1390b_13 : Branch := ⟨.dd, "在城市更新过程中", "住房城乡建设、自然资源和规划等部门", "对既有工业片区整体配套建设情况进行调查评估", "根据调查评估结果推动相关主体建设和完善"⟩
theorem rule_1b1079f1390b_13 (e) :
    evaluate check_1b1079f1390b_13 e = .opposed ↔ Violated check_1b1079f1390b_13 e :=
  conflict_iff _ _
example : tests check_1b1079f1390b_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五十八条（节选）　民营经济组织内部工作人员实施职务侵占、挪用资金、行贿受贿、非法经营同类营业、为亲友非法牟利以及徇私舞弊低价折股或者低价出售企业资产等行为涉嫌构成犯罪的，公安机关应当依法受理并审查；
分句条件义务
-/
def check_1b1079f1390b_58 : Branch := ⟨.d, "民营经济组织内部工作人员实施职务侵占、挪用资金、行贿受贿、非法经营同类营业、为亲友非法牟利以及徇私舞弊低价折股或者低价出售企业资产等行为涉嫌构成犯罪的", "公安机关", "依法受理并审查", ""⟩
theorem rule_1b1079f1390b_58 (e) :
    evaluate check_1b1079f1390b_58 e = .opposed ↔ Violated check_1b1079f1390b_58 e :=
  conflict_iff _ _
example : tests check_1b1079f1390b_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第十条（节选）　交通运输主管部门在组织编制公共汽车客运专项规划过程中，应当将规划草案向社会公示，并听取社会公众的意见。
条件下的两项义务
-/
def check_f610e5a9c0ba_10 : Branch := ⟨.dd, "交通运输主管部门在组织编制公共汽车客运专项规划过程中", "", "将规划草案向社会公示", "听取社会公众的意见"⟩
theorem rule_f610e5a9c0ba_10 (e) :
    evaluate check_f610e5a9c0ba_10 e = .opposed ↔ Violated check_f610e5a9c0ba_10 e :=
  conflict_iff _ _
example : tests check_f610e5a9c0ba_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第十二条（节选）　涉及经营性用途的，应当按照有偿方式办理土地使用手续。
分句条件义务
-/
def check_f610e5a9c0ba_12 : Branch := ⟨.d, "涉及经营性用途的", "", "按照有偿方式办理土地使用手续", ""⟩
theorem rule_f610e5a9c0ba_12 (e) :
    evaluate check_f610e5a9c0ba_12 e = .opposed ↔ Violated check_f610e5a9c0ba_12 e :=
  conflict_iff _ _
example : tests check_f610e5a9c0ba_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十六条（节选）　没有完成任务的，应当向常务委员会作出书面说明。
分句条件义务
-/
def check_35f278c2ae71_16 : Branch := ⟨.d, "没有完成任务的", "", "向常务委员会作出书面说明", ""⟩
theorem rule_35f278c2ae71_16 (e) :
    evaluate check_35f278c2ae71_16 e = .opposed ↔ Violated check_35f278c2ae71_16 e :=
  conflict_iff _ _
example : tests check_35f278c2ae71_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第二十一条（节选）　学校应当提高经费使用效益，不得以任何方式挪用劳动教育经费。
义务与禁止
-/
def check_7164a3c0e01f_21 : Branch := ⟨.db, "", "学校", "提高经费使用效益", "以任何方式挪用劳动教育经费"⟩
theorem rule_7164a3c0e01f_21 (e) :
    evaluate check_7164a3c0e01f_21 e = .opposed ↔ Violated check_7164a3c0e01f_21 e :=
  conflict_iff _ _
example : tests check_7164a3c0e01f_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第四十五条（节选）　涉及增加建筑面积、建筑高度、扩大基底面积、改变四至关系、改变外立面或者结构等的，应当按照规定办理相关许可。
分句条件义务
-/
def check_b939f66f4944_45 : Branch := ⟨.d, "涉及增加建筑面积、建筑高度、扩大基底面积、改变四至关系、改变外立面或者结构等的", "", "按照规定办理相关许可", ""⟩
theorem rule_b939f66f4944_45 (e) :
    evaluate check_b939f66f4944_45 e = .opposed ↔ Violated check_b939f66f4944_45 e :=
  conflict_iff _ _
example : tests check_b939f66f4944_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五十一条（节选）　给公民、法人或者其他组织造成财产损失的，应当依法给予补偿。
分句条件义务
-/
def check_b939f66f4944_51 : Branch := ⟨.d, "给公民、法人或者其他组织造成财产损失的", "", "依法给予补偿", ""⟩
theorem rule_b939f66f4944_51 (e) :
    evaluate check_b939f66f4944_51 e = .opposed ↔ Violated check_b939f66f4944_51 e :=
  conflict_iff _ _
example : tests check_b939f66f4944_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二十条（节选）　进行地下管线工程建设的，建设单位应当向工程设计、施工单位提供施工现场及毗邻区域内地下管线现状资料，并对资料的真实性、准确性、完整性负责。
条件下的两项义务
-/
def check_365cc74902ec_20 : Branch := ⟨.dd, "进行地下管线工程建设的", "建设单位", "向工程设计、施工单位提供施工现场及毗邻区域内地下管线现状资料", "对资料的真实性、准确性、完整性负责"⟩
theorem rule_365cc74902ec_20 (e) :
    evaluate check_365cc74902ec_20 e = .opposed ↔ Violated check_365cc74902ec_20 e :=
  conflict_iff _ _
example : tests check_365cc74902ec_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二十二条（节选）　地下管线工程开工前，建设单位应当组织管线权属单位和勘察、设计、施工、监理等单位进行技术交底；
分句条件义务
-/
def check_365cc74902ec_22 : Branch := ⟨.d, "地下管线工程开工前", "建设单位", "组织管线权属单位和勘察、设计、施工、监理等单位进行技术交底", ""⟩
theorem rule_365cc74902ec_22 (e) :
    evaluate check_365cc74902ec_22 e = .opposed ↔ Violated check_365cc74902ec_22 e :=
  conflict_iff _ _
example : tests check_365cc74902ec_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二十八条（节选）　因城乡建设需要迁移、改建地下管线的，建设单位应当与管线权属单位协商制定实施方案，并依法办理规划、施工许可等手续。
条件下的两项义务
-/
def check_365cc74902ec_28 : Branch := ⟨.dd, "因城乡建设需要迁移、改建地下管线的", "建设单位", "与管线权属单位协商制定实施方案", "依法办理规划、施工许可等手续"⟩
theorem rule_365cc74902ec_28 (e) :
    evaluate check_365cc74902ec_28 e = .opposed ↔ Violated check_365cc74902ec_28 e :=
  conflict_iff _ _
example : tests check_365cc74902ec_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第三十七条（节选）　暂时不具备建设条件的，应当为综合管廊建设预留规划通道。
分句条件义务
-/
def check_365cc74902ec_37 : Branch := ⟨.d, "暂时不具备建设条件的", "", "为综合管廊建设预留规划通道", ""⟩
theorem rule_365cc74902ec_37 (e) :
    evaluate check_365cc74902ec_37 e = .opposed ↔ Violated check_365cc74902ec_37 e :=
  conflict_iff _ _
example : tests check_365cc74902ec_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第八条（节选）　城市绿地系统规划报批前，应当将规划草案予以公示，并征求有关部门、社会公众和专家的意见。
条件下的两项义务
-/
def check_262b98132db9_8 : Branch := ⟨.dd, "城市绿地系统规划报批前", "", "将规划草案予以公示", "征求有关部门、社会公众和专家的意见"⟩
theorem rule_262b98132db9_8 (e) :
    evaluate check_262b98132db9_8 e = .opposed ↔ Violated check_262b98132db9_8 e :=
  conflict_iff _ _
example : tests check_262b98132db9_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第十七条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖；
分句条件义务
-/
def check_262b98132db9_17 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_262b98132db9_17 (e) :
    evaluate check_262b98132db9_17 e = .opposed ↔ Violated check_262b98132db9_17 e :=
  conflict_iff _ _
example : tests check_262b98132db9_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第十九条（节选）　对生态环境造成危害的，应当进行生态修复。
分句条件义务
-/
def check_766cd8f4d8c7_19 : Branch := ⟨.d, "对生态环境造成危害的", "", "进行生态修复", ""⟩
theorem rule_766cd8f4d8c7_19 (e) :
    evaluate check_766cd8f4d8c7_19 e = .opposed ↔ Violated check_766cd8f4d8c7_19 e :=
  conflict_iff _ _
example : tests check_766cd8f4d8c7_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第二十四条（节选）　已开垦种植的，应当逐步退耕、恢复植被。
分句条件义务
-/
def check_766cd8f4d8c7_24 : Branch := ⟨.d, "已开垦种植的", "", "逐步退耕、恢复植被", ""⟩
theorem rule_766cd8f4d8c7_24 (e) :
    evaluate check_766cd8f4d8c7_24 e = .opposed ↔ Violated check_766cd8f4d8c7_24 e :=
  conflict_iff _ _
example : tests check_766cd8f4d8c7_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第三十八条（节选）　接到举报后，应当及时处理并对举报人的相关信息予以保密；
分句条件义务
-/
def check_766cd8f4d8c7_38 : Branch := ⟨.d, "接到举报后", "", "及时处理并对举报人的相关信息予以保密", ""⟩
theorem rule_766cd8f4d8c7_38 (e) :
    evaluate check_766cd8f4d8c7_38 e = .opposed ↔ Violated check_766cd8f4d8c7_38 e :=
  conflict_iff _ _
example : tests check_766cd8f4d8c7_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第五十四条（节选）　有关部门接到举报后，应当及时调查处理，并对举报人的相关信息予以保密。
条件下的两项义务
-/
def check_6849e1409f67_54 : Branch := ⟨.dd, "有关部门接到举报后", "", "及时调查处理", "对举报人的相关信息予以保密"⟩
theorem rule_6849e1409f67_54 (e) :
    evaluate check_6849e1409f67_54 e = .opposed ↔ Violated check_6849e1409f67_54 e :=
  conflict_iff _ _
example : tests check_6849e1409f67_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第七条（节选）　收到投诉、举报后，有关部门和单位应当依法及时处理，并对投诉人、举报人的信息予以保密。
条件下的两项义务
-/
def check_245a87d91a38_7 : Branch := ⟨.dd, "收到投诉、举报后", "有关部门和单位", "依法及时处理", "对投诉人、举报人的信息予以保密"⟩
theorem rule_245a87d91a38_7 (e) :
    evaluate check_245a87d91a38_7 e = .opposed ↔ Violated check_245a87d91a38_7 e :=
  conflict_iff _ _
example : tests check_245a87d91a38_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第十五条（节选）　已建村民住宅集中区域具备条件的，应当按照规定补建；
分句条件义务
-/
def check_245a87d91a38_15 : Branch := ⟨.d, "已建村民住宅集中区域具备条件的", "", "按照规定补建", ""⟩
theorem rule_245a87d91a38_15 (e) :
    evaluate check_245a87d91a38_15 e = .opposed ↔ Violated check_245a87d91a38_15 e :=
  conflict_iff _ _
example : tests check_245a87d91a38_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第十六条（节选）　不具备条件或者确有困难的，应当不低于原建造时的标准。
分句条件义务
-/
def check_245a87d91a38_16 : Branch := ⟨.d, "不具备条件或者确有困难的", "", "不低于原建造时的标准", ""⟩
theorem rule_245a87d91a38_16 (e) :
    evaluate check_245a87d91a38_16 e = .opposed ↔ Violated check_245a87d91a38_16 e :=
  conflict_iff _ _
example : tests check_245a87d91a38_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第二十八条（节选）　具备条件的，应当设置电动车、电动汽车集中充电场所；
分句条件义务
-/
def check_245a87d91a38_28 : Branch := ⟨.d, "具备条件的", "", "设置电动车、电动汽车集中充电场所", ""⟩
theorem rule_245a87d91a38_28 (e) :
    evaluate check_245a87d91a38_28 e = .opposed ↔ Violated check_245a87d91a38_28 e :=
  conflict_iff _ _
example : tests check_245a87d91a38_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三十九条（节选）　预留安装条件的，建设单位应当将管线和桥架等供电设施建设到车位，满足居民装表接电需要。
分句条件义务
-/
def check_5e1a84009411_39 : Branch := ⟨.d, "预留安装条件的", "建设单位", "将管线和桥架等供电设施建设到车位，满足居民装表接电需要", ""⟩
theorem rule_5e1a84009411_39 (e) :
    evaluate check_5e1a84009411_39 e = .opposed ↔ Violated check_5e1a84009411_39 e :=
  conflict_iff _ _
example : tests check_5e1a84009411_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第二十六条（节选）　已经搬迁或者关停的，应当依法开展土壤和地下水环境调查和风险评估，制定并实施污染场地风险管控、修复方案。
分句条件义务
-/
def check_16696d088346_26 : Branch := ⟨.d, "已经搬迁或者关停的", "", "依法开展土壤和地下水环境调查和风险评估，制定并实施污染场地风险管控、修复方案", ""⟩
theorem rule_16696d088346_26 (e) :
    evaluate check_16696d088346_26 e = .opposed ↔ Violated check_16696d088346_26 e :=
  conflict_iff _ _
example : tests check_16696d088346_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三十七条（节选）　暂不具备改造条件的，应当采取污水截流、调蓄等措施。
分句条件义务
-/
def check_16696d088346_37 : Branch := ⟨.d, "暂不具备改造条件的", "", "采取污水截流、调蓄等措施", ""⟩
theorem rule_16696d088346_37 (e) :
    evaluate check_16696d088346_37 e = .opposed ↔ Violated check_16696d088346_37 e :=
  conflict_iff _ _
example : tests check_16696d088346_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五十条（节选）　网格服务管理中发现破坏水生态环境行为的，应当及时向生态环境、城镇排水等负有水生态环境保护监督管理职责的部门报告；
分句条件义务
-/
def check_16696d088346_50 : Branch := ⟨.d, "网格服务管理中发现破坏水生态环境行为的", "", "及时向生态环境、城镇排水等负有水生态环境保护监督管理职责的部门报告", ""⟩
theorem rule_16696d088346_50 (e) :
    evaluate check_16696d088346_50 e = .opposed ↔ Violated check_16696d088346_50 e :=
  conflict_iff _ _
example : tests check_16696d088346_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五十六条（节选）　生态环境等主管部门接到举报后，应当及时调查处理，并对举报人的相关信息予以保密；
条件下的两项义务
-/
def check_16696d088346_56 : Branch := ⟨.dd, "生态环境等主管部门接到举报后", "", "及时调查处理", "对举报人的相关信息予以保密"⟩
theorem rule_16696d088346_56 (e) :
    evaluate check_16696d088346_56 e = .opposed ↔ Violated check_16696d088346_56 e :=
  conflict_iff _ _
example : tests check_16696d088346_56 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第七条（节选）　水行政等主管部门接到举报后，应当及时调查处理，并对举报人的相关信息予以保密；
条件下的两项义务
-/
def check_9009cfd5370c_7 : Branch := ⟨.dd, "水行政等主管部门接到举报后", "", "及时调查处理", "对举报人的相关信息予以保密"⟩
theorem rule_9009cfd5370c_7 (e) :
    evaluate check_9009cfd5370c_7 e = .opposed ↔ Violated check_9009cfd5370c_7 e :=
  conflict_iff _ _
example : tests check_9009cfd5370c_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第九条（节选）　发现符合列入条件的，应当及时列入河道名录。
分句条件义务
-/
def check_9009cfd5370c_9 : Branch := ⟨.d, "发现符合列入条件的", "", "及时列入河道名录", ""⟩
theorem rule_9009cfd5370c_9 (e) :
    evaluate check_9009cfd5370c_9 e = .opposed ↔ Violated check_9009cfd5370c_9 e :=
  conflict_iff _ _
example : tests check_9009cfd5370c_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第二十七条（节选）　因城市建设确需填堵、覆盖原有河道的沟叉、贮水湖塘洼淀或者废除原有防洪围堤的，有关管理机构应当根据水域开发利用相关要求编制区域水域调整方案，按照等效等量原则进行补偿。
分句条件义务
-/
def check_9009cfd5370c_27 : Branch := ⟨.d, "因城市建设确需填堵、覆盖原有河道的沟叉、贮水湖塘洼淀或者废除原有防洪围堤的", "有关管理机构", "根据水域开发利用相关要求编制区域水域调整方案，按照等效等量原则进行补偿", ""⟩
theorem rule_9009cfd5370c_27 (e) :
    evaluate check_9009cfd5370c_27 e = .opposed ↔ Violated check_9009cfd5370c_27 e :=
  conflict_iff _ _
example : tests check_9009cfd5370c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第三十条（节选）　出现危害堤坝安全、影响河势稳定、妨碍行洪畅通等情况的，产权单位或者管理单位应当立即向水行政主管部门报告，并负责整改。
条件下的两项义务
-/
def check_9009cfd5370c_30 : Branch := ⟨.dd, "出现危害堤坝安全、影响河势稳定、妨碍行洪畅通等情况的", "产权单位或者管理单位", "立即向水行政主管部门报告", "负责整改"⟩
theorem rule_9009cfd5370c_30 (e) :
    evaluate check_9009cfd5370c_30 e = .opposed ↔ Violated check_9009cfd5370c_30 e :=
  conflict_iff _ _
example : tests check_9009cfd5370c_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第三十四条（节选）　在河道管理范围内从事高危险性水上体育项目经营活动或者举办高危险性水上体育赛事活动的，应当依法向体育主管部门申请行政许可；
分句条件义务
-/
def check_9009cfd5370c_34 : Branch := ⟨.d, "在河道管理范围内从事高危险性水上体育项目经营活动或者举办高危险性水上体育赛事活动的", "", "依法向体育主管部门申请行政许可", ""⟩
theorem rule_9009cfd5370c_34 (e) :
    evaluate check_9009cfd5370c_34 e = .opposed ↔ Violated check_9009cfd5370c_34 e :=
  conflict_iff _ _
example : tests check_9009cfd5370c_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第八条（节选）　确需对规划进行调整的，应当按照规定程序报经批准。
分句条件义务
-/
def check_26eddc1a7457_8 : Branch := ⟨.d, "确需对规划进行调整的", "", "按照规定程序报经批准", ""⟩
theorem rule_26eddc1a7457_8 (e) :
    evaluate check_26eddc1a7457_8 e = .opposed ↔ Violated check_26eddc1a7457_8 e :=
  conflict_iff _ _
example : tests check_26eddc1a7457_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第二十二条（节选）　需要办理审批手续的，应当依法办理。
分句条件义务
-/
def check_26eddc1a7457_22 : Branch := ⟨.d, "需要办理审批手续的", "", "依法办理", ""⟩
theorem rule_26eddc1a7457_22 (e) :
    evaluate check_26eddc1a7457_22 e = .opposed ↔ Violated check_26eddc1a7457_22 e :=
  conflict_iff _ _
example : tests check_26eddc1a7457_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第二十四条（节选）　古镇保护机构发现不可移动文物、历史建筑、传统风貌建筑有损毁危险的，应当及时通知保护责任人修缮；
分句条件义务
-/
def check_26eddc1a7457_24 : Branch := ⟨.d, "古镇保护机构发现不可移动文物、历史建筑、传统风貌建筑有损毁危险的", "", "及时通知保护责任人修缮", ""⟩
theorem rule_26eddc1a7457_24 (e) :
    evaluate check_26eddc1a7457_24 e = .opposed ↔ Violated check_26eddc1a7457_24 e :=
  conflict_iff _ _
example : tests check_26eddc1a7457_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第九条（节选）　在厂房出租前，出租人应当按照规定将相关信息书面或者通过租赁厂房管理服务信息平台，告知租赁厂房所在地的园区管理机构或者镇人民政府（街道办事处）。
分句条件义务
-/
def check_ea3d823dac28_9 : Branch := ⟨.d, "在厂房出租前", "出租人", "按照规定将相关信息书面或者通过租赁厂房管理服务信息平台，告知租赁厂房所在地的园区管理机构或者镇人民政府（街道办事处）", ""⟩
theorem rule_ea3d823dac28_9 (e) :
    evaluate check_ea3d823dac28_9 e = .opposed ↔ Violated check_ea3d823dac28_9 e :=
  conflict_iff _ _
example : tests check_ea3d823dac28_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第十二条（节选）　需要有关部门审批的，应当依法办理相关手续。
分句条件义务
-/
def check_ea3d823dac28_12 : Branch := ⟨.d, "需要有关部门审批的", "", "依法办理相关手续", ""⟩
theorem rule_ea3d823dac28_12 (e) :
    evaluate check_ea3d823dac28_12 e = .opposed ↔ Violated check_ea3d823dac28_12 e :=
  conflict_iff _ _
example : tests check_ea3d823dac28_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文节选
第五条（节选）　第三方平台提供者发现入网餐饮服务提供者存在违法行为的，应当及时制止并立即报告入网餐饮服务提供者所在地县级市（区）食品安全监督管理部门；
分句条件义务
-/
def check_83b57a8ffa29_5 : Branch := ⟨.d, "第三方平台提供者发现入网餐饮服务提供者存在违法行为的", "", "及时制止并立即报告入网餐饮服务提供者所在地县级市（区）食品安全监督管理部门", ""⟩
theorem rule_83b57a8ffa29_5 (e) :
    evaluate check_83b57a8ffa29_5 e = .opposed ↔ Violated check_83b57a8ffa29_5 e :=
  conflict_iff _ _
example : tests check_83b57a8ffa29_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文节选
第十五条（节选）　负有食品安全监督管理职责的部门接到投诉、举报后，应当及时处理、反馈，并对举报人的信息予以保密。
条件下的两项义务
-/
def check_83b57a8ffa29_15 : Branch := ⟨.dd, "负有食品安全监督管理职责的部门接到投诉、举报后", "", "及时处理、反馈", "对举报人的信息予以保密"⟩
theorem rule_83b57a8ffa29_15 (e) :
    evaluate check_83b57a8ffa29_15 e = .opposed ↔ Violated check_83b57a8ffa29_15 e :=
  conflict_iff _ _
example : tests check_83b57a8ffa29_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第九条（节选）　确需变更的，应当按照规定程序报请批准。
分句条件义务
-/
def check_29712bb6cde3_9 : Branch := ⟨.d, "确需变更的", "", "按照规定程序报请批准", ""⟩
theorem rule_29712bb6cde3_9 (e) :
    evaluate check_29712bb6cde3_9 e = .opposed ↔ Violated check_29712bb6cde3_9 e :=
  conflict_iff _ _
example : tests check_29712bb6cde3_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第十五条（节选）　造成损害的，应当依法给予赔偿。
分句条件义务
-/
def check_29712bb6cde3_15 : Branch := ⟨.d, "造成损害的", "", "依法给予赔偿", ""⟩
theorem rule_29712bb6cde3_15 (e) :
    evaluate check_29712bb6cde3_15 e = .opposed ↔ Violated check_29712bb6cde3_15 e :=
  conflict_iff _ _
example : tests check_29712bb6cde3_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第二十六条（节选）　货运站（场）经营者应当按照规定对进、出站货运车辆进行安全检查，不得允许非法改装、报废、无号牌或者号牌污损、超载、超限以及其他不符合运输安全规定的货运车辆驶出站（场）。
义务与禁止
-/
def check_924585373bff_26 : Branch := ⟨.db, "", "货运站（场）经营者", "按照规定对进、出站货运车辆进行安全检查", "允许非法改装、报废、无号牌或者号牌污损、超载、超限以及其他不符合运输安全规定的货运车辆驶出站（场）"⟩
theorem rule_924585373bff_26 (e) :
    evaluate check_924585373bff_26 e = .opposed ↔ Violated check_924585373bff_26 e :=
  conflict_iff _ _
example : tests check_924585373bff_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第四十条（节选）　与交通事故无关的人员不得进入警戒区，不得对事故现场、受伤人员、尸体等进行拍照、摄像。
两项禁止
-/
def check_924585373bff_40 : Branch := ⟨.bb, "", "与交通事故无关的人员", "进入警戒区", "对事故现场、受伤人员、尸体等进行拍照、摄像"⟩
theorem rule_924585373bff_40 (e) :
    evaluate check_924585373bff_40 e = .opposed ↔ Violated check_924585373bff_40 e :=
  conflict_iff _ _
example : tests check_924585373bff_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
