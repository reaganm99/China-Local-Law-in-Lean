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

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_7e740532c39c_24 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_7e740532c39c_24 (e) :
    evaluate check_7e740532c39c_24 e = .opposed ↔ Violated check_7e740532c39c_24 e :=
  conflict_iff _ _
example : tests check_7e740532c39c_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第三十一条（节选）　建设单位或者个人在开工前，应当在项目建设现场醒目位置设置有建设工程规划许可主要内容的公示牌，并在建设工程竣工前保持公示牌的完整性。
条件下的两项义务
-/
def check_162beafa22b5_31 : Branch := ⟨.dd, "建设单位或者个人在开工前", "", "在项目建设现场醒目位置设置有建设工程规划许可主要内容的公示牌", "在建设工程竣工前保持公示牌的完整性"⟩
theorem rule_162beafa22b5_31 (e) :
    evaluate check_162beafa22b5_31 e = .opposed ↔ Violated check_162beafa22b5_31 e :=
  conflict_iff _ _
example : tests check_162beafa22b5_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第十条（节选）　工程建设确需改装、迁移或者拆除城市供水设施时，建设单位应当报规划主管部门和城市供水主管部门批准，并采取相应补救措施。
条件下的两项义务
-/
def check_a9b90ffd6e59_10 : Branch := ⟨.dd, "工程建设确需改装、迁移或者拆除城市供水设施时", "建设单位", "报规划主管部门和城市供水主管部门批准", "采取相应补救措施"⟩
theorem rule_a9b90ffd6e59_10 (e) :
    evaluate check_a9b90ffd6e59_10 e = .opposed ↔ Violated check_a9b90ffd6e59_10 e :=
  conflict_iff _ _
example : tests check_a9b90ffd6e59_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第十三条（节选）　城市供水工程建成后，建设单位应当按照有关技术标准和规范进行冲洗、试压、消毒，并委托有相应资质的水质检测机构进行检测。
条件下的两项义务
-/
def check_a9b90ffd6e59_13 : Branch := ⟨.dd, "城市供水工程建成后", "建设单位", "按照有关技术标准和规范进行冲洗、试压、消毒", "委托有相应资质的水质检测机构进行检测"⟩
theorem rule_a9b90ffd6e59_13 (e) :
    evaluate check_a9b90ffd6e59_13 e = .opposed ↔ Violated check_a9b90ffd6e59_13 e :=
  conflict_iff _ _
example : tests check_a9b90ffd6e59_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第九条（节选）　确需变更的，应当按照法定程序变更。
分句条件义务
-/
def check_1afd785b7837_9 : Branch := ⟨.d, "确需变更的", "", "按照法定程序变更", ""⟩
theorem rule_1afd785b7837_9 (e) :
    evaluate check_1afd785b7837_9 e = .opposed ↔ Violated check_1afd785b7837_9 e :=
  conflict_iff _ _
example : tests check_1afd785b7837_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第十一条（节选）　依法调整绿线导致规划绿地减少的，应当规划新的绿地，不得减少规划绿地总量。
条件下的义务与禁止
-/
def check_1afd785b7837_11 : Branch := ⟨.db, "依法调整绿线导致规划绿地减少的", "", "规划新的绿地", "减少规划绿地总量"⟩
theorem rule_1afd785b7837_11 (e) :
    evaluate check_1afd785b7837_11 e = .opposed ↔ Violated check_1afd785b7837_11 e :=
  conflict_iff _ _
example : tests check_1afd785b7837_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第十一条（节选）　不具备同步建设管廊条件的，应当为管廊预留规划通道。
分句条件义务
-/
def check_fc1a75d9e9cf_11 : Branch := ⟨.d, "不具备同步建设管廊条件的", "", "为管廊预留规划通道", ""⟩
theorem rule_fc1a75d9e9cf_11 (e) :
    evaluate check_fc1a75d9e9cf_11 e = .opposed ↔ Violated check_fc1a75d9e9cf_11 e :=
  conflict_iff _ _
example : tests check_fc1a75d9e9cf_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第二十四条（节选）　因建设工程施工或者其他原因需要移动、改建管廊的，建设单位应当依法办理有关手续，并承担相关费用。
条件下的两项义务
-/
def check_fc1a75d9e9cf_24 : Branch := ⟨.dd, "因建设工程施工或者其他原因需要移动、改建管廊的", "建设单位", "依法办理有关手续", "承担相关费用"⟩
theorem rule_fc1a75d9e9cf_24 (e) :
    evaluate check_fc1a75d9e9cf_24 e = .opposed ↔ Violated check_fc1a75d9e9cf_24 e :=
  conflict_iff _ _
example : tests check_fc1a75d9e9cf_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第十五条（节选）　凡结构和平面布局改变的，应当重新编制工程档案，并在工程竣工验收后３个月内向城建档案馆（室）移交档案材料。
条件下的两项义务
-/
def check_a064dd8dea17_15 : Branch := ⟨.dd, "凡结构和平面布局改变的", "", "重新编制工程档案", "在工程竣工验收后３个月内向城建档案馆（室）移交档案材料"⟩
theorem rule_a064dd8dea17_15 (e) :
    evaluate check_a064dd8dea17_15 e = .opposed ↔ Violated check_a064dd8dea17_15 e :=
  conflict_iff _ _
example : tests check_a064dd8dea17_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第十三条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_28e72d5853b2_13 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_28e72d5853b2_13 (e) :
    evaluate check_28e72d5853b2_13 e = .opposed ↔ Violated check_28e72d5853b2_13 e :=
  conflict_iff _ _
example : tests check_28e72d5853b2_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第四十一条（节选）　在场地内堆存的，应当采取密闭式防尘网遮盖。
分句条件义务
-/
def check_28e72d5853b2_41 : Branch := ⟨.d, "在场地内堆存的", "", "采取密闭式防尘网遮盖", ""⟩
theorem rule_28e72d5853b2_41 (e) :
    evaluate check_28e72d5853b2_41 e = .opposed ↔ Violated check_28e72d5853b2_41 e :=
  conflict_iff _ _
example : tests check_28e72d5853b2_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第四十六条（节选）　超过三个月的，应当进行绿化或者铺装；
分句条件义务
-/
def check_28e72d5853b2_46 : Branch := ⟨.d, "超过三个月的", "", "进行绿化或者铺装", ""⟩
theorem rule_28e72d5853b2_46 (e) :
    evaluate check_28e72d5853b2_46 e = .opposed ↔ Violated check_28e72d5853b2_46 e :=
  conflict_iff _ _
example : tests check_28e72d5853b2_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第四十九条（节选）　产生粉尘、废气的作业单位和个人应当按照规定采取相应的防治措施，不得无防治措施排放。
义务与禁止
-/
def check_28e72d5853b2_49 : Branch := ⟨.db, "", "产生粉尘、废气的作业单位和个人", "按照规定采取相应的防治措施", "无防治措施排放"⟩
theorem rule_28e72d5853b2_49 (e) :
    evaluate check_28e72d5853b2_49 e = .opposed ↔ Violated check_28e72d5853b2_49 e :=
  conflict_iff _ _
example : tests check_28e72d5853b2_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二十五条（节选）　利用车体设置广告的，应当保持规范、整洁、完好；
分句条件义务
-/
def check_c1b654bc03ab_25 : Branch := ⟨.d, "利用车体设置广告的", "", "保持规范、整洁、完好", ""⟩
theorem rule_c1b654bc03ab_25 (e) :
    evaluate check_c1b654bc03ab_25 e = .opposed ↔ Violated check_c1b654bc03ab_25 e :=
  conflict_iff _ _
example : tests check_c1b654bc03ab_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二十八条（节选）　饲养宠物的，应当遵守相关规定，不得影响环境卫生。
条件下的义务与禁止
-/
def check_c1b654bc03ab_28 : Branch := ⟨.db, "饲养宠物的", "", "遵守相关规定", "影响环境卫生"⟩
theorem rule_c1b654bc03ab_28 (e) :
    evaluate check_c1b654bc03ab_28 e = .opposed ↔ Violated check_c1b654bc03ab_28 e :=
  conflict_iff _ _
example : tests check_c1b654bc03ab_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第三十条（节选）　需要改变位置、延长时间或者扩大面积的，应当提前到原审批机关办理变更审批手续；
分句条件义务
-/
def check_972e51a6eb71_30 : Branch := ⟨.d, "需要改变位置、延长时间或者扩大面积的", "", "提前到原审批机关办理变更审批手续", ""⟩
theorem rule_972e51a6eb71_30 (e) :
    evaluate check_972e51a6eb71_30 e = .opposed ↔ Violated check_972e51a6eb71_30 e :=
  conflict_iff _ _
example : tests check_972e51a6eb71_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第三十二条（节选）　依附于城市道路建设管线、杆线等设施的，应当经市、县（区）市政设施行政主管部门批准；
分句条件义务
-/
def check_972e51a6eb71_32 : Branch := ⟨.d, "依附于城市道路建设管线、杆线等设施的", "", "经市、县（区）市政设施行政主管部门批准", ""⟩
theorem rule_972e51a6eb71_32 (e) :
    evaluate check_972e51a6eb71_32 e = .opposed ↔ Violated check_972e51a6eb71_32 e :=
  conflict_iff _ _
example : tests check_972e51a6eb71_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第四十一条（节选）　城市排水设施发生安全事故或者突发事件的，市、县（区）市政设施管理维护机构和养护维修单位应当立即采取措施组织抢修，并及时向市、县（区）市政设施行政主管部门和有关部门报告。
条件下的两项义务
-/
def check_972e51a6eb71_41 : Branch := ⟨.dd, "城市排水设施发生安全事故或者突发事件的", "市、县（区）市政设施管理维护机构和养护维修单位", "立即采取措施组织抢修", "及时向市、县（区）市政设施行政主管部门和有关部门报告"⟩
theorem rule_972e51a6eb71_41 (e) :
    evaluate check_972e51a6eb71_41 e = .opposed ↔ Violated check_972e51a6eb71_41 e :=
  conflict_iff _ _
example : tests check_972e51a6eb71_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第十六条（节选）　对不符合抗震设防要求的，应当向建设单位提出限期整改或者停工的建议。
分句条件义务
-/
def check_1d9a8cfb5862_16 : Branch := ⟨.d, "对不符合抗震设防要求的", "", "向建设单位提出限期整改或者停工的建议", ""⟩
theorem rule_1d9a8cfb5862_16 (e) :
    evaluate check_1d9a8cfb5862_16 e = .opposed ↔ Violated check_1d9a8cfb5862_16 e :=
  conflict_iff _ _
example : tests check_1d9a8cfb5862_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第十条（节选）　已经接受服务但未付费的，不得拒绝付费。
分句条件禁止
-/
def check_6468c4915423_10 : Branch := ⟨.b, "已经接受服务但未付费的", "", "拒绝付费", ""⟩
theorem rule_6468c4915423_10 (e) :
    evaluate check_6468c4915423_10 e = .opposed ↔ Violated check_6468c4915423_10 e :=
  conflict_iff _ _
example : tests check_6468c4915423_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第十二条（节选）　对不能出示身份证件的，不得向其出售烟草制品。
分句条件禁止
-/
def check_6468c4915423_12 : Branch := ⟨.b, "对不能出示身份证件的", "", "向其出售烟草制品", ""⟩
theorem rule_6468c4915423_12 (e) :
    evaluate check_6468c4915423_12 e = .opposed ↔ Violated check_6468c4915423_12 e :=
  conflict_iff _ _
example : tests check_6468c4915423_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第十二条（节选）　经过人行横道时，应当礼让行人；
分句条件义务
-/
def check_c36ce0762149_12 : Branch := ⟨.d, "经过人行横道时", "", "礼让行人", ""⟩
theorem rule_c36ce0762149_12 (e) :
    evaluate check_c36ce0762149_12 e = .opposed ↔ Violated check_c36ce0762149_12 e :=
  conflict_iff _ _
example : tests check_c36ce0762149_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第十四条（节选）　网吧经营者应当执行实名制规定，不得接纳未成年人上网。
义务与禁止
-/
def check_c36ce0762149_14 : Branch := ⟨.db, "", "网吧经营者", "执行实名制规定", "接纳未成年人上网"⟩
theorem rule_c36ce0762149_14 (e) :
    evaluate check_c36ce0762149_14 e = .opposed ↔ Violated check_c36ce0762149_14 e :=
  conflict_iff _ _
example : tests check_c36ce0762149_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第十五条（节选）　不能按期办结的，应当向首接单位说明理由并报告阶段性工作情况。
分句条件义务
-/
def check_2940e00c9d87_15 : Branch := ⟨.d, "不能按期办结的", "", "向首接单位说明理由并报告阶段性工作情况", ""⟩
theorem rule_2940e00c9d87_15 (e) :
    evaluate check_2940e00c9d87_15 e = .opposed ↔ Violated check_2940e00c9d87_15 e :=
  conflict_iff _ _
example : tests check_2940e00c9d87_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第十条（节选）　确实无法避免降低行洪和调蓄能力、缩小水域面积的，应当同时建设等效替代工程或者采取其他功能补救措施。
分句条件义务
-/
def check_6ace1ba4279a_10 : Branch := ⟨.d, "确实无法避免降低行洪和调蓄能力、缩小水域面积的", "", "同时建设等效替代工程或者采取其他功能补救措施", ""⟩
theorem rule_6ace1ba4279a_10 (e) :
    evaluate check_6ace1ba4279a_10 e = .opposed ↔ Violated check_6ace1ba4279a_10 e :=
  conflict_iff _ _
example : tests check_6ace1ba4279a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第十九条（节选）　符合成立业主大会条件的，建设单位应当向街道办事处、乡（镇）人民政府提出成立业主大会的书面申请，并提供相关材料；
条件下的两项义务
-/
def check_0e50ab69a8e7_19 : Branch := ⟨.dd, "符合成立业主大会条件的", "建设单位", "向街道办事处、乡（镇）人民政府提出成立业主大会的书面申请", "提供相关材料"⟩
theorem rule_0e50ab69a8e7_19 (e) :
    evaluate check_0e50ab69a8e7_19 e = .opposed ↔ Violated check_0e50ab69a8e7_19 e :=
  conflict_iff _ _
example : tests check_0e50ab69a8e7_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第三十三条（节选）　拒不移交的，辖区公安机关应当予以协助。
分句条件义务
-/
def check_0e50ab69a8e7_33 : Branch := ⟨.d, "拒不移交的", "辖区公安机关", "予以协助", ""⟩
theorem rule_0e50ab69a8e7_33 (e) :
    evaluate check_0e50ab69a8e7_33 e = .opposed ↔ Violated check_0e50ab69a8e7_33 e :=
  conflict_iff _ _
example : tests check_0e50ab69a8e7_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五十四条（节选）　业主、物业使用人装饰装修房屋的，应当事先告知物业服务人，并与物业服务人签订装饰装修服务协议。
条件下的两项义务
-/
def check_0e50ab69a8e7_54 : Branch := ⟨.dd, "业主、物业使用人装饰装修房屋的", "", "事先告知物业服务人", "与物业服务人签订装饰装修服务协议"⟩
theorem rule_0e50ab69a8e7_54 (e) :
    evaluate check_0e50ab69a8e7_54 e = .opposed ↔ Violated check_0e50ab69a8e7_54 e :=
  conflict_iff _ _
example : tests check_0e50ab69a8e7_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第四十三条（节选）　有关主管部门接到举报后，应当及时处理，并将处理结果告知举报人。
条件下的两项义务
-/
def check_666ea80f18bf_43 : Branch := ⟨.dd, "有关主管部门接到举报后", "", "及时处理", "将处理结果告知举报人"⟩
theorem rule_666ea80f18bf_43 (e) :
    evaluate check_666ea80f18bf_43 e = .opposed ↔ Violated check_666ea80f18bf_43 e :=
  conflict_iff _ _
example : tests check_666ea80f18bf_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第二十六条（节选）　公民同违法犯罪分子作斗争致伤致残的，医疗单位应当及时抢救和治疗，不得以任何理由拒绝、延误；
条件下的义务与禁止
-/
def check_bafad276c53f_26 : Branch := ⟨.db, "公民同违法犯罪分子作斗争致伤致残的", "医疗单位", "及时抢救和治疗", "以任何理由拒绝、延误"⟩
theorem rule_bafad276c53f_26 (e) :
    evaluate check_bafad276c53f_26 e = .opposed ↔ Violated check_bafad276c53f_26 e :=
  conflict_iff _ _
example : tests check_bafad276c53f_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第八条（节选）　受理投诉或者举报后，市、区市容环境卫生主管部门应当及时到现场检查处理，并在受理投诉或举报十五个工作日内将处理结果告知投诉人或举报人。
条件下的两项义务
-/
def check_d4c7f8dc6bba_8 : Branch := ⟨.dd, "受理投诉或者举报后", "市、区市容环境卫生主管部门", "及时到现场检查处理", "在受理投诉或举报十五个工作日内将处理结果告知投诉人或举报人"⟩
theorem rule_d4c7f8dc6bba_8 (e) :
    evaluate check_d4c7f8dc6bba_8 e = .opposed ↔ Violated check_d4c7f8dc6bba_8 e :=
  conflict_iff _ _
example : tests check_d4c7f8dc6bba_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第二十七条（节选）　有关单位和个人应当配合监督检查并提供工作方便，不得妨碍与阻挠监督检查人员依法执行公务。
义务与禁止
-/
def check_d4c7f8dc6bba_27 : Branch := ⟨.db, "", "有关单位和个人", "配合监督检查并提供工作方便", "妨碍与阻挠监督检查人员依法执行公务"⟩
theorem rule_d4c7f8dc6bba_27 (e) :
    evaluate check_d4c7f8dc6bba_27 e = .opposed ↔ Violated check_d4c7f8dc6bba_27 e :=
  conflict_iff _ _
example : tests check_d4c7f8dc6bba_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
