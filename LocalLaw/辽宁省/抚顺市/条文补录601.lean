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

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第三十四条（节选）　市、县（区）人民政府及其有关部门应当依法清理对民营经济组织的行政事业性收费，不得收取国家和省规定以外的费用。
义务与禁止
-/
def check_80aaaaa7d9dc_34 : Branch := ⟨.db, "", "市、县（区）人民政府及其有关部门", "依法清理对民营经济组织的行政事业性收费", "收取国家和省规定以外的费用"⟩
theorem rule_80aaaaa7d9dc_34 (e) :
    evaluate check_80aaaaa7d9dc_34 e = .opposed ↔ Violated check_80aaaaa7d9dc_34 e :=
  conflict_iff _ _
example : tests check_80aaaaa7d9dc_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第十一条（节选）　地方铁路线路停止使用三年以上且未纳入地方铁路发展建设规划的，铁路线路产权单位应当按照程序报有关部门批准后予以拆除，拆除后的土地按照《中华人民共和国土地管理法》的有关规定办理。
分句条件义务
-/
def check_970e82d344b8_11 : Branch := ⟨.d, "地方铁路线路停止使用三年以上且未纳入地方铁路发展建设规划的", "铁路线路产权单位", "按照程序报有关部门批准后予以拆除，拆除后的土地按照《中华人民共和国土地管理法》的有关规定办理", ""⟩
theorem rule_970e82d344b8_11 (e) :
    evaluate check_970e82d344b8_11 e = .opposed ↔ Violated check_970e82d344b8_11 e :=
  conflict_iff _ _
example : tests check_970e82d344b8_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第五十条（节选）　因撤销行政许可给当事人合法权益造成损失的，作出行政许可的机关应当依法给予赔偿。
分句条件义务
-/
def check_65f26fa73389_50 : Branch := ⟨.d, "因撤销行政许可给当事人合法权益造成损失的", "作出行政许可的机关", "依法给予赔偿", ""⟩
theorem rule_65f26fa73389_50 (e) :
    evaluate check_65f26fa73389_50 e = .opposed ↔ Violated check_65f26fa73389_50 e :=
  conflict_iff _ _
example : tests check_65f26fa73389_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第十一条（节选）　验收合格后，建设单位应当按照有关档案管理的规定，及时向建设行政主管部门及供水管理单位移交建设项目档案。
分句条件义务
-/
def check_80292d0d0b18_11 : Branch := ⟨.d, "验收合格后", "建设单位", "按照有关档案管理的规定，及时向建设行政主管部门及供水管理单位移交建设项目档案", ""⟩
theorem rule_80292d0d0b18_11 (e) :
    evaluate check_80292d0d0b18_11 e = .opposed ↔ Violated check_80292d0d0b18_11 e :=
  conflict_iff _ _
example : tests check_80292d0d0b18_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第二十四条（节选）　无检测能力的，应当委托具有相应资质的水质检测部门进行检测。
分句条件义务
-/
def check_80292d0d0b18_24 : Branch := ⟨.d, "无检测能力的", "", "委托具有相应资质的水质检测部门进行检测", ""⟩
theorem rule_80292d0d0b18_24 (e) :
    evaluate check_80292d0d0b18_24 e = .opposed ↔ Violated check_80292d0d0b18_24 e :=
  conflict_iff _ _
example : tests check_80292d0d0b18_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第六条（节选）　城市供热规划经批准后，任何单位和个人不得擅自变更；
分句条件禁止
-/
def check_8169b94bbb00_6 : Branch := ⟨.b, "城市供热规划经批准后", "任何单位和个人", "擅自变更", ""⟩
theorem rule_8169b94bbb00_6 (e) :
    evaluate check_8169b94bbb00_6 e = .opposed ↔ Violated check_8169b94bbb00_6 e :=
  conflict_iff _ _
example : tests check_8169b94bbb00_6 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第三十五条（节选）　发生供热突发事件时，应当按照应急预案组织抢险，及时启动备用热源调剂供热。
分句条件义务
-/
def check_8169b94bbb00_35 : Branch := ⟨.d, "发生供热突发事件时", "", "按照应急预案组织抢险，及时启动备用热源调剂供热", ""⟩
theorem rule_8169b94bbb00_35 (e) :
    evaluate check_8169b94bbb00_35 e = .opposed ↔ Violated check_8169b94bbb00_35 e :=
  conflict_iff _ _
example : tests check_8169b94bbb00_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第三十八条（节选）　实施应急接管的，应当听取被接管单位的陈述申辩，并在供热范围内公告。
条件下的两项义务
-/
def check_8169b94bbb00_38 : Branch := ⟨.dd, "实施应急接管的", "", "听取被接管单位的陈述申辩", "在供热范围内公告"⟩
theorem rule_8169b94bbb00_38 (e) :
    evaluate check_8169b94bbb00_38 e = .opposed ↔ Violated check_8169b94bbb00_38 e :=
  conflict_iff _ _
example : tests check_8169b94bbb00_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第十一条（节选）　单行路符合条件的，应当允许城市公共汽车客运车辆双向通行。
分句条件义务
-/
def check_3b5b6e0a5ba0_11 : Branch := ⟨.d, "单行路符合条件的", "", "允许城市公共汽车客运车辆双向通行", ""⟩
theorem rule_3b5b6e0a5ba0_11 (e) :
    evaluate check_3b5b6e0a5ba0_11 e = .opposed ↔ Violated check_3b5b6e0a5ba0_11 e :=
  conflict_iff _ _
example : tests check_3b5b6e0a5ba0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第九条（节选）　新区开发、旧区改造时，建设单位应当将环境卫生设施建设所需经费纳入建设工程概算，做到与主体工程同时设计、同时施工、同时验收。
分句条件义务
-/
def check_06e405dce61d_9 : Branch := ⟨.d, "新区开发、旧区改造时", "建设单位", "将环境卫生设施建设所需经费纳入建设工程概算，做到与主体工程同时设计、同时施工、同时验收", ""⟩
theorem rule_06e405dce61d_9 (e) :
    evaluate check_06e405dce61d_9 e = .opposed ↔ Violated check_06e405dce61d_9 e :=
  conflict_iff _ _
example : tests check_06e405dce61d_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第九条（节选）　居住区绿地和单位附属绿地绿化工程设计方案按照基本建设程序审批时，必须征得市城市绿化行政主管部门同意。
分句条件义务
-/
def check_f6ee7d367eff_9 : Branch := ⟨.d, "居住区绿地和单位附属绿地绿化工程设计方案按照基本建设程序审批时", "", "征得市城市绿化行政主管部门同意", ""⟩
theorem rule_f6ee7d367eff_9 (e) :
    evaluate check_f6ee7d367eff_9 e = .opposed ↔ Violated check_f6ee7d367eff_9 e :=
  conflict_iff _ _
example : tests check_f6ee7d367eff_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第十八条（节选）　城市道路管理行政部门及有关产权单位发现城市道路损坏影响交通安全时，应当立即设置危险警示标志和组织维修，并及时通知公安交通管理部门；
条件下的两项义务
-/
def check_2a502540e6cd_18 : Branch := ⟨.dd, "城市道路管理行政部门及有关产权单位发现城市道路损坏影响交通安全时", "", "立即设置危险警示标志和组织维修", "及时通知公安交通管理部门"⟩
theorem rule_2a502540e6cd_18 (e) :
    evaluate check_2a502540e6cd_18 e = .opposed ↔ Violated check_2a502540e6cd_18 e :=
  conflict_iff _ _
example : tests check_2a502540e6cd_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第二十条（节选）　出现破损、移位或者缺失时，设施管护责任单位应当在规定的时间内修复、正位或者补缺；
分句条件义务
-/
def check_2a502540e6cd_20 : Branch := ⟨.d, "出现破损、移位或者缺失时", "设施管护责任单位", "在规定的时间内修复、正位或者补缺", ""⟩
theorem rule_2a502540e6cd_20 (e) :
    evaluate check_2a502540e6cd_20 e = .opposed ↔ Violated check_2a502540e6cd_20 e :=
  conflict_iff _ _
example : tests check_2a502540e6cd_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文节选
第七条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取防风抑尘网等有效覆盖措施；
条件下的两项义务
-/
def check_b6e44c453ae2_7 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取防风抑尘网等有效覆盖措施"⟩
theorem rule_b6e44c453ae2_7 (e) :
    evaluate check_b6e44c453ae2_7 e = .opposed ↔ Violated check_b6e44c453ae2_7 e :=
  conflict_iff _ _
example : tests check_b6e44c453ae2_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文节选
第九条（节选）　在场地内堆放的，应当采用密闭或者防尘网、防尘布遮盖；
分句条件义务
-/
def check_b6e44c453ae2_9 : Branch := ⟨.d, "在场地内堆放的", "", "采用密闭或者防尘网、防尘布遮盖", ""⟩
theorem rule_b6e44c453ae2_9 (e) :
    evaluate check_b6e44c453ae2_9 e = .opposed ↔ Violated check_b6e44c453ae2_9 e :=
  conflict_iff _ _
example : tests check_b6e44c453ae2_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第二十条（节选）　志愿者组织在组织志愿服务活动时，应当进行安全教育，并为发生意外伤害的志愿者提供必要的援助。
条件下的两项义务
-/
def check_50f6d1ab0b4c_20 : Branch := ⟨.dd, "志愿者组织在组织志愿服务活动时", "", "进行安全教育", "为发生意外伤害的志愿者提供必要的援助"⟩
theorem rule_50f6d1ab0b4c_20 (e) :
    evaluate check_50f6d1ab0b4c_20 e = .opposed ↔ Violated check_50f6d1ab0b4c_20 e :=
  conflict_iff _ _
example : tests check_50f6d1ab0b4c_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第十条（节选）　未建设连接管网等设施的，不得投入使用。
分句条件禁止
-/
def check_dab99ad0a425_10 : Branch := ⟨.b, "未建设连接管网等设施的", "", "投入使用", ""⟩
theorem rule_dab99ad0a425_10 (e) :
    evaluate check_dab99ad0a425_10 e = .opposed ↔ Violated check_dab99ad0a425_10 e :=
  conflict_iff _ _
example : tests check_dab99ad0a425_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第十二条（节选）　学校、幼儿园、托儿所、校车运营单位不得使用不符合安全条件的校车，不得雇用不具备资质的校车司机。
两项禁止
-/
def check_010531181eae_12 : Branch := ⟨.bb, "", "学校、幼儿园、托儿所、校车运营单位", "使用不符合安全条件的校车", "雇用不具备资质的校车司机"⟩
theorem rule_010531181eae_12 (e) :
    evaluate check_010531181eae_12 e = .opposed ↔ Violated check_010531181eae_12 e :=
  conflict_iff _ _
example : tests check_010531181eae_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第二十四条（节选）　接到投诉、举报的单位应当及时采取救助措施，不得拒绝、推诿。
义务与禁止
-/
def check_010531181eae_24 : Branch := ⟨.db, "", "接到投诉、举报的单位", "及时采取救助措施", "拒绝、推诿"⟩
theorem rule_010531181eae_24 (e) :
    evaluate check_010531181eae_24 e = .opposed ↔ Violated check_010531181eae_24 e :=
  conflict_iff _ _
example : tests check_010531181eae_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第十九条（节选）　业主要求承租车位、车库的，建设单位应当予以出租。
分句条件义务
-/
def check_6ed75a1ca7b4_19 : Branch := ⟨.d, "业主要求承租车位、车库的", "建设单位", "予以出租", ""⟩
theorem rule_6ed75a1ca7b4_19 (e) :
    evaluate check_6ed75a1ca7b4_19 e = .opposed ↔ Violated check_6ed75a1ca7b4_19 e :=
  conflict_iff _ _
example : tests check_6ed75a1ca7b4_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第十八条（节选）　属于永久性建设用地的，用地单位或者个人应当在应急处置工作结束后六个月内补办使用林地审核和建设用地审批手续。
分句条件义务
-/
def check_6de4a3562e15_18 : Branch := ⟨.d, "属于永久性建设用地的", "用地单位或者个人", "在应急处置工作结束后六个月内补办使用林地审核和建设用地审批手续", ""⟩
theorem rule_6de4a3562e15_18 (e) :
    evaluate check_6de4a3562e15_18 e = .opposed ↔ Violated check_6de4a3562e15_18 e :=
  conflict_iff _ _
example : tests check_6de4a3562e15_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870
原文节选
第十四条（节选）　燃放B级烟花爆竹产品五千发以上的，应当经公安机关批准后由专业燃放人员在批准的燃放地点燃放。
分句条件义务
-/
def check_228142670d22_14 : Branch := ⟨.d, "燃放B级烟花爆竹产品五千发以上的", "", "经公安机关批准后由专业燃放人员在批准的燃放地点燃放", ""⟩
theorem rule_228142670d22_14 (e) :
    evaluate check_228142670d22_14 e = .opposed ↔ Violated check_228142670d22_14 e :=
  conflict_iff _ _
example : tests check_228142670d22_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870
原文节选
第十七条（节选）　燃放烟花爆竹的，应当遵守社会公德，不得影响环境卫生和他人生活。
条件下的义务与禁止
-/
def check_228142670d22_17 : Branch := ⟨.db, "燃放烟花爆竹的", "", "遵守社会公德", "影响环境卫生和他人生活"⟩
theorem rule_228142670d22_17 (e) :
    evaluate check_228142670d22_17 e = .opposed ↔ Violated check_228142670d22_17 e :=
  conflict_iff _ _
example : tests check_228142670d22_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第十五条（节选）　推选业主代表参加业主大会会议的，业主代表应当于参加业主大会会议3日前，就业主大会会议拟讨论的事项书面征求其所代表的业主的意见。
分句条件义务
-/
def check_59f22f234ef8_15 : Branch := ⟨.d, "推选业主代表参加业主大会会议的", "业主代表", "于参加业主大会会议3日前，就业主大会会议拟讨论的事项书面征求其所代表的业主的意见", ""⟩
theorem rule_59f22f234ef8_15 (e) :
    evaluate check_59f22f234ef8_15 e = .opposed ↔ Violated check_59f22f234ef8_15 e :=
  conflict_iff _ _
example : tests check_59f22f234ef8_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第四十三条（节选）　业主大会决定续聘物业服务人的，应当在物业服务合同期限届满前与物业服务人续签物业服务合同；
分句条件义务
-/
def check_59f22f234ef8_43 : Branch := ⟨.d, "业主大会决定续聘物业服务人的", "", "在物业服务合同期限届满前与物业服务人续签物业服务合同", ""⟩
theorem rule_59f22f234ef8_43 (e) :
    evaluate check_59f22f234ef8_43 e = .opposed ↔ Violated check_59f22f234ef8_43 e :=
  conflict_iff _ _
example : tests check_59f22f234ef8_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第十一条（节选）　采矿权人在城市规划区内井工开采煤炭资源的，应当遵守城市总体规划，不得超越采煤沉陷影响地面界线。
条件下的义务与禁止
-/
def check_c77d50ab62f6_11 : Branch := ⟨.db, "采矿权人在城市规划区内井工开采煤炭资源的", "", "遵守城市总体规划", "超越采煤沉陷影响地面界线"⟩
theorem rule_c77d50ab62f6_11 (e) :
    evaluate check_c77d50ab62f6_11 e = .opposed ↔ Violated check_c77d50ab62f6_11 e :=
  conflict_iff _ _
example : tests check_c77d50ab62f6_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第十一条（节选）　房产、国土资源、公证等部门在办理房屋权属或者租赁手续变更时，应当征得老年人同意并签字。
分句条件义务
-/
def check_1d737ae02982_11 : Branch := ⟨.d, "房产、国土资源、公证等部门在办理房屋权属或者租赁手续变更时", "", "征得老年人同意并签字", ""⟩
theorem rule_1d737ae02982_11 (e) :
    evaluate check_1d737ae02982_11 e = .opposed ↔ Violated check_1d737ae02982_11 e :=
  conflict_iff _ _
example : tests check_1d737ae02982_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二十四条（节选）　在房屋动迁安置时，房屋开发单位应当根据本人意愿，为七十周岁以上老年人或者瘫痪老年人优先安排低层居住。
分句条件义务
-/
def check_1d737ae02982_24 : Branch := ⟨.d, "在房屋动迁安置时", "房屋开发单位", "根据本人意愿，为七十周岁以上老年人或者瘫痪老年人优先安排低层居住", ""⟩
theorem rule_1d737ae02982_24 (e) :
    evaluate check_1d737ae02982_24 e = .opposed ↔ Violated check_1d737ae02982_24 e :=
  conflict_iff _ _
example : tests check_1d737ae02982_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第十条（节选）　用人单位应当以法定货币形式按期支付职工工资，不得克扣或者无故拖欠。
义务与禁止
-/
def check_429bfc4bafa0_10 : Branch := ⟨.db, "", "用人单位", "以法定货币形式按期支付职工工资", "克扣或者无故拖欠"⟩
theorem rule_429bfc4bafa0_10 (e) :
    evaluate check_429bfc4bafa0_10 e = .opposed ↔ Violated check_429bfc4bafa0_10 e :=
  conflict_iff _ _
example : tests check_429bfc4bafa0_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第十三条（节选）　用人单位应当依法保护女职工在经期、孕期、产期、哺乳期的合法权益和特殊利益，不得降低保护标准和相应待遇。
义务与禁止
-/
def check_429bfc4bafa0_13 : Branch := ⟨.db, "", "用人单位", "依法保护女职工在经期、孕期、产期、哺乳期的合法权益和特殊利益", "降低保护标准和相应待遇"⟩
theorem rule_429bfc4bafa0_13 (e) :
    evaluate check_429bfc4bafa0_13 e = .opposed ↔ Violated check_429bfc4bafa0_13 e :=
  conflict_iff _ _
example : tests check_429bfc4bafa0_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第十五条（节选）　用工单位应当向被派遣职工提供与工作岗位相关的福利待遇，不得歧视被派遣职工。
义务与禁止
-/
def check_429bfc4bafa0_15 : Branch := ⟨.db, "", "用工单位", "向被派遣职工提供与工作岗位相关的福利待遇", "歧视被派遣职工"⟩
theorem rule_429bfc4bafa0_15 (e) :
    evaluate check_429bfc4bafa0_15 e = .opposed ↔ Violated check_429bfc4bafa0_15 e :=
  conflict_iff _ _
example : tests check_429bfc4bafa0_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第十七条（节选）　给职工造成损害的，应当承担赔偿责任。
分句条件义务
-/
def check_429bfc4bafa0_17 : Branch := ⟨.d, "给职工造成损害的", "", "承担赔偿责任", ""⟩
theorem rule_429bfc4bafa0_17 (e) :
    evaluate check_429bfc4bafa0_17 e = .opposed ↔ Violated check_429bfc4bafa0_17 e :=
  conflict_iff _ _
example : tests check_429bfc4bafa0_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
