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

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第十七条（节选）　行政执法机关罚款、收取费用、没收违法所得、没收非法财物的，应当向行政相对人开具法定票据、清单，并执行收支两条线和罚缴分离的有关规定。
条件下的两项义务
-/
def check_ab04127999c6_17 : Branch := ⟨.dd, "行政执法机关罚款、收取费用、没收违法所得、没收非法财物的", "", "向行政相对人开具法定票据、清单", "执行收支两条线和罚缴分离的有关规定"⟩
theorem rule_ab04127999c6_17 (e) :
    evaluate check_ab04127999c6_17 e = .opposed ↔ Violated check_ab04127999c6_17 e :=
  conflict_iff _ _
example : tests check_ab04127999c6_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第三十七条（节选）　发现涉嫌违反财经规定的，应当移送财政部门或者审计机关等有关部门；
分句条件义务
-/
def check_ab04127999c6_37 : Branch := ⟨.d, "发现涉嫌违反财经规定的", "", "移送财政部门或者审计机关等有关部门", ""⟩
theorem rule_ab04127999c6_37 (e) :
    evaluate check_ab04127999c6_37 e = .opposed ↔ Violated check_ab04127999c6_37 e :=
  conflict_iff _ _
example : tests check_ab04127999c6_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第二十九条（节选）　能够当场办理的，应当当场办理。
分句条件义务
-/
def check_5c0b07f7e66c_29 : Branch := ⟨.d, "能够当场办理的", "", "当场办理", ""⟩
theorem rule_5c0b07f7e66c_29 (e) :
    evaluate check_5c0b07f7e66c_29 e = .opposed ↔ Violated check_5c0b07f7e66c_29 e :=
  conflict_iff _ _
example : tests check_5c0b07f7e66c_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第三十二条（节选）　行政机关实施行政许可或者对行政许可事项进行监督检查依法收取费用的，应当符合法定收费项目和标准，并使用省级以上财政部门统一印制的收费票据。
条件下的两项义务
-/
def check_5c0b07f7e66c_32 : Branch := ⟨.dd, "行政机关实施行政许可或者对行政许可事项进行监督检查依法收取费用的", "", "符合法定收费项目和标准", "使用省级以上财政部门统一印制的收费票据"⟩
theorem rule_5c0b07f7e66c_32 (e) :
    evaluate check_5c0b07f7e66c_32 e = .opposed ↔ Violated check_5c0b07f7e66c_32 e :=
  conflict_iff _ _
example : tests check_5c0b07f7e66c_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第三十七条（节选）　依法由行政机关委托的，应当通过公平竞争的方式确定。
分句条件义务
-/
def check_5c0b07f7e66c_37 : Branch := ⟨.d, "依法由行政机关委托的", "", "通过公平竞争的方式确定", ""⟩
theorem rule_5c0b07f7e66c_37 (e) :
    evaluate check_5c0b07f7e66c_37 e = .opposed ↔ Violated check_5c0b07f7e66c_37 e :=
  conflict_iff _ _
example : tests check_5c0b07f7e66c_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第五十八条（节选）　被检查人对结果提出异议的，应当依法予以复查、复检。
分句条件义务
-/
def check_5c0b07f7e66c_58 : Branch := ⟨.d, "被检查人对结果提出异议的", "", "依法予以复查、复检", ""⟩
theorem rule_5c0b07f7e66c_58 (e) :
    evaluate check_5c0b07f7e66c_58 e = .opposed ↔ Violated check_5c0b07f7e66c_58 e :=
  conflict_iff _ _
example : tests check_5c0b07f7e66c_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第十一条（节选）　经先行调解达成协议的，应当制作调解协议书；
分句条件义务
-/
def check_018ffe94b876_11 : Branch := ⟨.d, "经先行调解达成协议的", "", "制作调解协议书", ""⟩
theorem rule_018ffe94b876_11 (e) :
    evaluate check_018ffe94b876_11 e = .opposed ↔ Violated check_018ffe94b876_11 e :=
  conflict_iff _ _
example : tests check_018ffe94b876_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第二十四条（节选）　经调解当事人达成新的协议并申请公证的，公证机构应当办理公证；
分句条件义务
-/
def check_018ffe94b876_24 : Branch := ⟨.d, "经调解当事人达成新的协议并申请公证的", "公证机构", "办理公证", ""⟩
theorem rule_018ffe94b876_24 (e) :
    evaluate check_018ffe94b876_24 e = .opposed ↔ Violated check_018ffe94b876_24 e :=
  conflict_iff _ _
example : tests check_018ffe94b876_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十条（节选）　调解不能达成协议的，行政机关应当及时作出裁决。
分句条件义务
-/
def check_018ffe94b876_30 : Branch := ⟨.d, "调解不能达成协议的", "行政机关", "及时作出裁决", ""⟩
theorem rule_018ffe94b876_30 (e) :
    evaluate check_018ffe94b876_30 e = .opposed ↔ Violated check_018ffe94b876_30 e :=
  conflict_iff _ _
example : tests check_018ffe94b876_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二十三条（节选）　经批准后，应当按照捕捞许可证关于作业类型、场所、时限和渔具数量等规定进行捕捞。
分句条件义务
-/
def check_745591c921d2_23 : Branch := ⟨.d, "经批准后", "", "按照捕捞许可证关于作业类型、场所、时限和渔具数量等规定进行捕捞", ""⟩
theorem rule_745591c921d2_23 (e) :
    evaluate check_745591c921d2_23 e = .opposed ↔ Violated check_745591c921d2_23 e :=
  conflict_iff _ _
example : tests check_745591c921d2_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第六十六条（节选）　遇有自然灾害、恶劣气象条件或者发生交通事故等严重影响交通安全的情形时，道路经营管理单位和公安机关交通管理部门应当及时相互通报情况；
分句条件义务
-/
def check_d3f68cd1e21b_66 : Branch := ⟨.d, "遇有自然灾害、恶劣气象条件或者发生交通事故等严重影响交通安全的情形时", "道路经营管理单位和公安机关交通管理部门", "及时相互通报情况", ""⟩
theorem rule_d3f68cd1e21b_66 (e) :
    evaluate check_d3f68cd1e21b_66 e = .opposed ↔ Violated check_d3f68cd1e21b_66 e :=
  conflict_iff _ _
example : tests check_d3f68cd1e21b_66 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第八十五条（节选）　客运出租汽车在空驶招乘时，应当在最右侧车道或者辅路上行驶，不得突然减速、变换车道或者掉头停车。
条件下的义务与禁止
-/
def check_d3f68cd1e21b_85 : Branch := ⟨.db, "客运出租汽车在空驶招乘时", "", "在最右侧车道或者辅路上行驶", "突然减速、变换车道或者掉头停车"⟩
theorem rule_d3f68cd1e21b_85 (e) :
    evaluate check_d3f68cd1e21b_85 e = .opposed ↔ Violated check_d3f68cd1e21b_85 e :=
  conflict_iff _ _
example : tests check_d3f68cd1e21b_85 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第八十六条（节选）　未设导向车道的，应当在距掉头地点三十米前驶入最左侧车道。
分句条件义务
-/
def check_d3f68cd1e21b_86 : Branch := ⟨.d, "未设导向车道的", "", "在距掉头地点三十米前驶入最左侧车道", ""⟩
theorem rule_d3f68cd1e21b_86 (e) :
    evaluate check_d3f68cd1e21b_86 e = .opposed ↔ Violated check_d3f68cd1e21b_86 e :=
  conflict_iff _ _
example : tests check_d3f68cd1e21b_86 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百二十六条（节选）　公安机关交通管理部门和机动车检验机构不得以任何理由强行推销物品，不得为其他部门收费设置前置条件。
两项禁止
-/
def check_d3f68cd1e21b_126 : Branch := ⟨.bb, "", "公安机关交通管理部门和机动车检验机构", "以任何理由强行推销物品", "为其他部门收费设置前置条件"⟩
theorem rule_d3f68cd1e21b_126 (e) :
    evaluate check_d3f68cd1e21b_126 e = .opposed ↔ Violated check_d3f68cd1e21b_126 e :=
  conflict_iff _ _
example : tests check_d3f68cd1e21b_126 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第十条（节选）　任何单位和个人不得擅自迁移、拆除和占用公共汽（电）车交通基础设施或者擅自改变其使用性质，不得擅自改变公共交通用地性质。
两项禁止
-/
def check_12453068b92d_10 : Branch := ⟨.bb, "", "任何单位和个人", "擅自迁移、拆除和占用公共汽（电）车交通基础设施或者擅自改变其使用性质", "擅自改变公共交通用地性质"⟩
theorem rule_12453068b92d_10 (e) :
    evaluate check_12453068b92d_10 e = .opposed ↔ Violated check_12453068b92d_10 e :=
  conflict_iff _ _
example : tests check_12453068b92d_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第二十二条（节选）　因客观原因导致车辆无法行驶的，应当及时安排改乘或者退还票款，不得加收费用；
条件下的义务与禁止
-/
def check_12453068b92d_22 : Branch := ⟨.db, "因客观原因导致车辆无法行驶的", "", "及时安排改乘或者退还票款", "加收费用"⟩
theorem rule_12453068b92d_22 (e) :
    evaluate check_12453068b92d_22 e = .opposed ↔ Violated check_12453068b92d_22 e :=
  conflict_iff _ _
example : tests check_12453068b92d_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第三十七条（节选）　境外国际道路运输车辆进入本省境内的，应当符合中华人民共和国有关道路运输车辆外廓尺寸、轴荷及载质量标准规定，并按照确定的国际道路运输线路运行。
条件下的两项义务
-/
def check_12453068b92d_37 : Branch := ⟨.dd, "境外国际道路运输车辆进入本省境内的", "", "符合中华人民共和国有关道路运输车辆外廓尺寸、轴荷及载质量标准规定", "按照确定的国际道路运输线路运行"⟩
theorem rule_12453068b92d_37 (e) :
    evaluate check_12453068b92d_37 e = .opposed ↔ Violated check_12453068b92d_37 e :=
  conflict_iff _ _
example : tests check_12453068b92d_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第十三条（节选）　未作出妥善安排前，不得征收。
分句条件禁止
-/
def check_1189bf0ba1b8_13 : Branch := ⟨.b, "未作出妥善安排前", "", "征收", ""⟩
theorem rule_1189bf0ba1b8_13 (e) :
    evaluate check_1189bf0ba1b8_13 e = .opposed ↔ Violated check_1189bf0ba1b8_13 e :=
  conflict_iff _ _
example : tests check_1189bf0ba1b8_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第二十九条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_37a3203e9b91_29 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_37a3203e9b91_29 (e) :
    evaluate check_37a3203e9b91_29 e = .opposed ↔ Violated check_37a3203e9b91_29 e :=
  conflict_iff _ _
example : tests check_37a3203e9b91_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第六条（节选）　未完成防沙治沙年度目标任务的，应当向上一级人民政府书面报告，并采取必要的补救措施。
条件下的两项义务
-/
def check_f772b2d3d01d_6 : Branch := ⟨.dd, "未完成防沙治沙年度目标任务的", "", "向上一级人民政府书面报告", "采取必要的补救措施"⟩
theorem rule_f772b2d3d01d_6 (e) :
    evaluate check_f772b2d3d01d_6 e = .opposed ↔ Violated check_f772b2d3d01d_6 e :=
  conflict_iff _ _
example : tests check_f772b2d3d01d_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第八条（节选）　在沙化土地所在地区安排扶贫开发、农业综合开发、水利和水土保持建设、草原建设等项目时，应当根据具体情况，设立防沙治沙子项目。
分句条件义务
-/
def check_f772b2d3d01d_8 : Branch := ⟨.d, "在沙化土地所在地区安排扶贫开发、农业综合开发、水利和水土保持建设、草原建设等项目时", "", "根据具体情况，设立防沙治沙子项目", ""⟩
theorem rule_f772b2d3d01d_8 (e) :
    evaluate check_f772b2d3d01d_8 e = .opposed ↔ Violated check_f772b2d3d01d_8 e :=
  conflict_iff _ _
example : tests check_f772b2d3d01d_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第二十条（节选）　已经开垦的，应当有计划地组织退耕还林还草，并纳入防沙治沙规划。
条件下的两项义务
-/
def check_f772b2d3d01d_20 : Branch := ⟨.dd, "已经开垦的", "", "有计划地组织退耕还林还草", "纳入防沙治沙规划"⟩
theorem rule_f772b2d3d01d_20 (e) :
    evaluate check_f772b2d3d01d_20 e = .opposed ↔ Violated check_f772b2d3d01d_20 e :=
  conflict_iff _ _
example : tests check_f772b2d3d01d_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十九条（节选）　沙化土地治理后被划为自然保护区或者生态公益林的，批准机关应当按照有关规定，给予治理者合理的经济补偿。
分句条件义务
-/
def check_f772b2d3d01d_39 : Branch := ⟨.d, "沙化土地治理后被划为自然保护区或者生态公益林的", "批准机关", "按照有关规定，给予治理者合理的经济补偿", ""⟩
theorem rule_f772b2d3d01d_39 (e) :
    evaluate check_f772b2d3d01d_39 e = .opposed ↔ Violated check_f772b2d3d01d_39 e :=
  conflict_iff _ _
example : tests check_f772b2d3d01d_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第四十三条（节选）　给治理者造成损失的，应当赔偿损失。
分句条件义务
-/
def check_f772b2d3d01d_43 : Branch := ⟨.d, "给治理者造成损失的", "", "赔偿损失", ""⟩
theorem rule_f772b2d3d01d_43 (e) :
    evaluate check_f772b2d3d01d_43 e = .opposed ↔ Violated check_f772b2d3d01d_43 e :=
  conflict_iff _ _
example : tests check_f772b2d3d01d_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第十二条（节选）　确需中止或者终止运行的，应当报省地震工作管理部门备案。
分句条件义务
-/
def check_8120980145dc_12 : Branch := ⟨.d, "确需中止或者终止运行的", "", "报省地震工作管理部门备案", ""⟩
theorem rule_8120980145dc_12 (e) :
    evaluate check_8120980145dc_12 e = .opposed ↔ Violated check_8120980145dc_12 e :=
  conflict_iff _ _
example : tests check_8120980145dc_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第三十一条（节选）　在平等协商期间，用人单位及其职工应当维护本单位正常的生产、工作秩序，不得有影响生产、工作秩序和社会稳定的行为。
条件下的义务与禁止
-/
def check_13379cd1c1cf_31 : Branch := ⟨.db, "在平等协商期间", "用人单位及其职工", "维护本单位正常的生产、工作秩序", "有影响生产、工作秩序和社会稳定的行为"⟩
theorem rule_13379cd1c1cf_31 (e) :
    evaluate check_13379cd1c1cf_31 e = .opposed ↔ Violated check_13379cd1c1cf_31 e :=
  conflict_iff _ _
example : tests check_13379cd1c1cf_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第三十二条（节选）　县级以上人民政府依法需要调整预算的，应当向本级人民代表大会常务委员会提出议案，提请本级人民代表大会常务委员会审查和批准预算调整方案。
分句条件义务
-/
def check_8cc466d56f62_32 : Branch := ⟨.d, "县级以上人民政府依法需要调整预算的", "", "向本级人民代表大会常务委员会提出议案，提请本级人民代表大会常务委员会审查和批准预算调整方案", ""⟩
theorem rule_8cc466d56f62_32 (e) :
    evaluate check_8cc466d56f62_32 e = .opposed ↔ Violated check_8cc466d56f62_32 e :=
  conflict_iff _ _
example : tests check_8cc466d56f62_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第十一条（节选）　养护专用车辆和专用机械作业时，应当设置明显的作业标志，并开启危险报警闪光灯；
条件下的两项义务
-/
def check_41a05fc83c29_11 : Branch := ⟨.dd, "养护专用车辆和专用机械作业时", "", "设置明显的作业标志", "开启危险报警闪光灯"⟩
theorem rule_41a05fc83c29_11 (e) :
    evaluate check_41a05fc83c29_11 e = .opposed ↔ Violated check_41a05fc83c29_11 e :=
  conflict_iff _ _
example : tests check_41a05fc83c29_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第二十六条（节选）　需要临时关闭高速公路服务区的，应当报请省交通运输行政主管部门批准，并在电子信息显示屏公示。
条件下的两项义务
-/
def check_41a05fc83c29_26 : Branch := ⟨.dd, "需要临时关闭高速公路服务区的", "", "报请省交通运输行政主管部门批准", "在电子信息显示屏公示"⟩
theorem rule_41a05fc83c29_26 (e) :
    evaluate check_41a05fc83c29_26 e = .opposed ↔ Violated check_41a05fc83c29_26 e :=
  conflict_iff _ _
example : tests check_41a05fc83c29_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三十三条（节选）　公安机关交通管理部门在处理高速公路交通事故涉及路产污染、损失的，应当及时通知高速公路管理机构；
分句条件义务
-/
def check_41a05fc83c29_33 : Branch := ⟨.d, "公安机关交通管理部门在处理高速公路交通事故涉及路产污染、损失的", "", "及时通知高速公路管理机构", ""⟩
theorem rule_41a05fc83c29_33 (e) :
    evaluate check_41a05fc83c29_33 e = .opposed ↔ Violated check_41a05fc83c29_33 e :=
  conflict_iff _ _
example : tests check_41a05fc83c29_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三十四条（节选）　任何单位和个人占用、利用、污染、损坏高速公路路产的，应当按照省人民政府制定的标准，向高速公路管理机构、高速公路经营企业缴纳公路赔（补）偿费。
分句条件义务
-/
def check_41a05fc83c29_34 : Branch := ⟨.d, "任何单位和个人占用、利用、污染、损坏高速公路路产的", "", "按照省人民政府制定的标准，向高速公路管理机构、高速公路经营企业缴纳公路赔（补）偿费", ""⟩
theorem rule_41a05fc83c29_34 (e) :
    evaluate check_41a05fc83c29_34 e = .opposed ↔ Violated check_41a05fc83c29_34 e :=
  conflict_iff _ _
example : tests check_41a05fc83c29_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第四十条（节选）　难以移动的，车辆驾驶人应当在来车方向150米外设置警示标志，持续开启危险报警闪光灯并且迅速报警。
分句条件义务
-/
def check_41a05fc83c29_40 : Branch := ⟨.d, "难以移动的", "车辆驾驶人", "在来车方向150米外设置警示标志，持续开启危险报警闪光灯并且迅速报警", ""⟩
theorem rule_41a05fc83c29_40 (e) :
    evaluate check_41a05fc83c29_40 e = .opposed ↔ Violated check_41a05fc83c29_40 e :=
  conflict_iff _ _
example : tests check_41a05fc83c29_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第四十二条（节选）　土地经营权流转时，当事人应当对黑土地保护利用的内容进行约定，并按照约定履行保护义务。
条件下的两项义务
-/
def check_66727f392d76_42 : Branch := ⟨.dd, "土地经营权流转时", "当事人", "对黑土地保护利用的内容进行约定", "按照约定履行保护义务"⟩
theorem rule_66727f392d76_42 (e) :
    evaluate check_66727f392d76_42 e = .opposed ↔ Violated check_66727f392d76_42 e :=
  conflict_iff _ _
example : tests check_66727f392d76_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第四十四条（节选）　确需占用的，应当依法严格审批，并补充数量和质量相当的耕地。
条件下的两项义务
-/
def check_66727f392d76_44 : Branch := ⟨.dd, "确需占用的", "", "依法严格审批", "补充数量和质量相当的耕地"⟩
theorem rule_66727f392d76_44 (e) :
    evaluate check_66727f392d76_44 e = .opposed ↔ Violated check_66727f392d76_44 e :=
  conflict_iff _ _
example : tests check_66727f392d76_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
