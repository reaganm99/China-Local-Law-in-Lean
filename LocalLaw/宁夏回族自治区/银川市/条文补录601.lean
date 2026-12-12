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

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第十二条（节选）　发现设施和设备存在安全隐患的，应当采取防护、警示措施并及时维修或者更换；
分句条件义务
-/
def check_77ce52110c66_12 : Branch := ⟨.d, "发现设施和设备存在安全隐患的", "", "采取防护、警示措施并及时维修或者更换", ""⟩
theorem rule_77ce52110c66_12 (e) :
    evaluate check_77ce52110c66_12 e = .opposed ↔ Violated check_77ce52110c66_12 e :=
  conflict_iff _ _
example : tests check_77ce52110c66_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第十六条（节选）　事故发生后，学校应当及时救助受伤害学生，并及时告知学生的父母或其他监护人。
条件下的两项义务
-/
def check_77ce52110c66_16 : Branch := ⟨.dd, "事故发生后", "学校", "及时救助受伤害学生", "及时告知学生的父母或其他监护人"⟩
theorem rule_77ce52110c66_16 (e) :
    evaluate check_77ce52110c66_16 e = .opposed ↔ Violated check_77ce52110c66_16 e :=
  conflict_iff _ _
example : tests check_77ce52110c66_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第二十二条（节选）　过错方为两方以上的，应当按照过错大小，分别承担相应的责任。
分句条件义务
-/
def check_77ce52110c66_22 : Branch := ⟨.d, "过错方为两方以上的", "", "按照过错大小，分别承担相应的责任", ""⟩
theorem rule_77ce52110c66_22 (e) :
    evaluate check_77ce52110c66_22 e = .opposed ↔ Violated check_77ce52110c66_22 e :=
  conflict_iff _ _
example : tests check_77ce52110c66_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市人民防空警报通信管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
原文节选
第十一条（节选）　安装防空警报通信设备时，通信、广播、电视部门应当提供所需机房、安装位置和相应接口，并协助安装。
条件下的两项义务
-/
def check_fd5faff8e381_11 : Branch := ⟨.dd, "安装防空警报通信设备时", "通信、广播、电视部门", "提供所需机房、安装位置和相应接口", "协助安装"⟩
theorem rule_fd5faff8e381_11 (e) :
    evaluate check_fd5faff8e381_11 e = .opposed ↔ Violated check_fd5faff8e381_11 e :=
  conflict_iff _ _
example : tests check_fd5faff8e381_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市人民防空警报通信管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
原文节选
第十四条（节选）　任何单位和个人不得擅自拆除、迁移防空警报通信设施，不得随意改动警报通信设施的部件和线路。
两项禁止
-/
def check_fd5faff8e381_14 : Branch := ⟨.bb, "", "任何单位和个人", "擅自拆除、迁移防空警报通信设施", "随意改动警报通信设施的部件和线路"⟩
theorem rule_fd5faff8e381_14 (e) :
    evaluate check_fd5faff8e381_14 e = .opposed ↔ Violated check_fd5faff8e381_14 e :=
  conflict_iff _ _
example : tests check_fd5faff8e381_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第十条（节选）　市自然资源主管部门组织新编、修编国土空间详细规划时，应当根据停车场专项规划以及有关技术管理规定，结合实际科学规划停车场。
分句条件义务
-/
def check_ed070bb04c60_10 : Branch := ⟨.d, "市自然资源主管部门组织新编、修编国土空间详细规划时", "", "根据停车场专项规划以及有关技术管理规定，结合实际科学规划停车场", ""⟩
theorem rule_ed070bb04c60_10 (e) :
    evaluate check_ed070bb04c60_10 e = .opposed ↔ Violated check_ed070bb04c60_10 e :=
  conflict_iff _ _
example : tests check_ed070bb04c60_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第十一条（节选）　编制停车场专项规划时，应当根据机动车停放需求状况，优先在停车状况紧张的区域和公共交通与自用车辆换乘的地段规划建设公共停车场。
分句条件义务
-/
def check_ed070bb04c60_11 : Branch := ⟨.d, "编制停车场专项规划时", "", "根据机动车停放需求状况，优先在停车状况紧张的区域和公共交通与自用车辆换乘的地段规划建设公共停车场", ""⟩
theorem rule_ed070bb04c60_11 (e) :
    evaluate check_ed070bb04c60_11 e = .opposed ↔ Violated check_ed070bb04c60_11 e :=
  conflict_iff _ _
example : tests check_ed070bb04c60_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第十三条（节选）　已配建停车场达不到改变功能后的配建停车泊位标准的，应当按照改变功能后的标准配建停车场或者停车泊位。
分句条件义务
-/
def check_ed070bb04c60_13 : Branch := ⟨.d, "已配建停车场达不到改变功能后的配建停车泊位标准的", "", "按照改变功能后的标准配建停车场或者停车泊位", ""⟩
theorem rule_ed070bb04c60_13 (e) :
    evaluate check_ed070bb04c60_13 e = .opposed ↔ Violated check_ed070bb04c60_13 e :=
  conflict_iff _ _
example : tests check_ed070bb04c60_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第十四条（节选）　停车泊位不足的，应当及时改建或者扩建。
分句条件义务
-/
def check_ed070bb04c60_14 : Branch := ⟨.d, "停车泊位不足的", "", "及时改建或者扩建", ""⟩
theorem rule_ed070bb04c60_14 (e) :
    evaluate check_ed070bb04c60_14 e = .opposed ↔ Violated check_ed070bb04c60_14 e :=
  conflict_iff _ _
example : tests check_ed070bb04c60_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第三十七条（节选）　任何单位和个人不得擅自设置或者撤除道路临时停车泊位，不得设置障碍影响道路临时停车泊位的使用。
两项禁止
-/
def check_ed070bb04c60_37 : Branch := ⟨.bb, "", "任何单位和个人", "擅自设置或者撤除道路临时停车泊位", "设置障碍影响道路临时停车泊位的使用"⟩
theorem rule_ed070bb04c60_37 (e) :
    evaluate check_ed070bb04c60_37 e = .opposed ↔ Violated check_ed070bb04c60_37 e :=
  conflict_iff _ _
example : tests check_ed070bb04c60_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第二十一条（节选）　任何单位或者个人不得擅自改变体育设施的建设项目和功能，不得缩小其建设规模和降低其用地指标。
两项禁止
-/
def check_4e84499d2e10_21 : Branch := ⟨.bb, "", "任何单位或者个人", "擅自改变体育设施的建设项目和功能", "缩小其建设规模和降低其用地指标"⟩
theorem rule_4e84499d2e10_21 (e) :
    evaluate check_4e84499d2e10_21 e = .opposed ↔ Violated check_4e84499d2e10_21 e :=
  conflict_iff _ _
example : tests check_4e84499d2e10_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第十四条（节选）　公安机关以及其他行政管理部门不得指定产品的品牌和销售单位，不得指定设计、施工和维修单位。
两项禁止
-/
def check_e87cadd6622b_14 : Branch := ⟨.bb, "", "公安机关以及其他行政管理部门", "指定产品的品牌和销售单位", "指定设计、施工和维修单位"⟩
theorem rule_e87cadd6622b_14 (e) :
    evaluate check_e87cadd6622b_14 e = .opposed ↔ Violated check_e87cadd6622b_14 e :=
  conflict_iff _ _
example : tests check_e87cadd6622b_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第十一条（节选）　建设项目设计方案发生变更的，应当按照原审批程序重新报批。
分句条件义务
-/
def check_136b1c01fea5_11 : Branch := ⟨.d, "建设项目设计方案发生变更的", "", "按照原审批程序重新报批", ""⟩
theorem rule_136b1c01fea5_11 (e) :
    evaluate check_136b1c01fea5_11 e = .opposed ↔ Violated check_136b1c01fea5_11 e :=
  conflict_iff _ _
example : tests check_136b1c01fea5_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第十四条（节选）　与公园管理无关的驻园单位应当逐步迁出，不得在公园内新建、改建、扩建工程。
义务与禁止
-/
def check_136b1c01fea5_14 : Branch := ⟨.db, "", "与公园管理无关的驻园单位", "逐步迁出", "在公园内新建、改建、扩建工程"⟩
theorem rule_136b1c01fea5_14 (e) :
    evaluate check_136b1c01fea5_14 e = .opposed ↔ Violated check_136b1c01fea5_14 e :=
  conflict_iff _ _
example : tests check_136b1c01fea5_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二十七条（节选）　举办活动期间，活动举办单位应当及时清除垃圾等各类废弃物；
分句条件义务
-/
def check_136b1c01fea5_27 : Branch := ⟨.d, "举办活动期间", "活动举办单位", "及时清除垃圾等各类废弃物", ""⟩
theorem rule_136b1c01fea5_27 (e) :
    evaluate check_136b1c01fea5_27 e = .opposed ↔ Violated check_136b1c01fea5_27 e :=
  conflict_iff _ _
example : tests check_136b1c01fea5_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二十二条（节选）　犬只伤害他人的，养犬人或者管理人应当立即将被伤害者送医院诊治，并先行垫付医疗费用。
条件下的两项义务
-/
def check_16373920787c_22 : Branch := ⟨.dd, "犬只伤害他人的", "养犬人或者管理人", "立即将被伤害者送医院诊治", "先行垫付医疗费用"⟩
theorem rule_16373920787c_22 (e) :
    evaluate check_16373920787c_22 e = .opposed ↔ Violated check_16373920787c_22 e :=
  conflict_iff _ _
example : tests check_16373920787c_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第三十一条（节选）　开办犬类诊疗机构应当依法取得《动物诊疗许可证》，不得同时经营人用药品。
义务与禁止
-/
def check_16373920787c_31 : Branch := ⟨.db, "", "开办犬类诊疗机构", "依法取得《动物诊疗许可证》", "同时经营人用药品"⟩
theorem rule_16373920787c_31 (e) :
    evaluate check_16373920787c_31 e = .opposed ↔ Violated check_16373920787c_31 e :=
  conflict_iff _ _
example : tests check_16373920787c_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第二十九条（节选）　机动车、铁路机车车辆、城市轨道交通车辆、机动船舶等交通运输工具运行时，应当按照规定使用喇叭等声响装置，防止噪声污染。
分句条件义务
-/
def check_7ce56fcc2d7c_29 : Branch := ⟨.d, "机动车、铁路机车车辆、城市轨道交通车辆、机动船舶等交通运输工具运行时", "", "按照规定使用喇叭等声响装置，防止噪声污染", ""⟩
theorem rule_7ce56fcc2d7c_29 (e) :
    evaluate check_7ce56fcc2d7c_29 e = .opposed ↔ Violated check_7ce56fcc2d7c_29 e :=
  conflict_iff _ _
example : tests check_7ce56fcc2d7c_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第三十条（节选）　新建、改建、扩建经过噪声敏感建筑物集中区域的高速公路、城市高架、铁路和城市轨道交通线路等的，建设单位应当在可能造成噪声污染的重点路段设置声屏障或者采取其他减少振动、降低噪声的措施，符合有关交通基础设施工程技术规范以及标准要求。
分句条件义务
-/
def check_7ce56fcc2d7c_30 : Branch := ⟨.d, "新建、改建、扩建经过噪声敏感建筑物集中区域的高速公路、城市高架、铁路和城市轨道交通线路等的", "建设单位", "在可能造成噪声污染的重点路段设置声屏障或者采取其他减少振动、降低噪声的措施，符合有关交通基础设施工程技术规范以及标准要求", ""⟩
theorem rule_7ce56fcc2d7c_30 (e) :
    evaluate check_7ce56fcc2d7c_30 e = .opposed ↔ Violated check_7ce56fcc2d7c_30 e :=
  conflict_iff _ _
example : tests check_7ce56fcc2d7c_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第二十三条（节选）　供水水质发生重大污染时，应当立即向所在地人民政府报告，并启动城市供水应急预案。
条件下的两项义务
-/
def check_148f56f02fb0_23 : Branch := ⟨.dd, "供水水质发生重大污染时", "", "立即向所在地人民政府报告", "启动城市供水应急预案"⟩
theorem rule_148f56f02fb0_23 (e) :
    evaluate check_148f56f02fb0_23 e = .opposed ↔ Violated check_148f56f02fb0_23 e :=
  conflict_iff _ _
example : tests check_148f56f02fb0_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第三十九条（节选）　超过强制性用水定额的，应当限期实施节水技术改造。
分句条件义务
-/
def check_148f56f02fb0_39 : Branch := ⟨.d, "超过强制性用水定额的", "", "限期实施节水技术改造", ""⟩
theorem rule_148f56f02fb0_39 (e) :
    evaluate check_148f56f02fb0_39 e = .opposed ↔ Violated check_148f56f02fb0_39 e :=
  conflict_iff _ _
example : tests check_148f56f02fb0_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第十八条（节选）　出租汽车经营者应当在核定的区域内经营，不得异地驻点营运。
义务与禁止
-/
def check_c8cff48f3701_18 : Branch := ⟨.db, "", "出租汽车经营者", "在核定的区域内经营", "异地驻点营运"⟩
theorem rule_c8cff48f3701_18 (e) :
    evaluate check_c8cff48f3701_18 e = .opposed ↔ Violated check_c8cff48f3701_18 e :=
  conflict_iff _ _
example : tests check_c8cff48f3701_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第十七条（节选）　造成场地损坏的，应当修复或者依法给予赔偿。
分句条件义务
-/
def check_0375b653bad7_17 : Branch := ⟨.d, "造成场地损坏的", "", "修复或者依法给予赔偿", ""⟩
theorem rule_0375b653bad7_17 (e) :
    evaluate check_0375b653bad7_17 e = .opposed ↔ Violated check_0375b653bad7_17 e :=
  conflict_iff _ _
example : tests check_0375b653bad7_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三十二条（节选）　建成后，不得擅自改变用途。
分句条件禁止
-/
def check_0375b653bad7_32 : Branch := ⟨.b, "建成后", "", "擅自改变用途", ""⟩
theorem rule_0375b653bad7_32 (e) :
    evaluate check_0375b653bad7_32 e = .opposed ↔ Violated check_0375b653bad7_32 e :=
  conflict_iff _ _
example : tests check_0375b653bad7_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第十七条（节选）　房地产开发企业在房地产开发项目建设过程中，应当按照规划条件进行建设；
分句条件义务
-/
def check_1b968d79ad37_17 : Branch := ⟨.d, "房地产开发企业在房地产开发项目建设过程中", "", "按照规划条件进行建设", ""⟩
theorem rule_1b968d79ad37_17 (e) :
    evaluate check_1b968d79ad37_17 e = .opposed ↔ Violated check_1b968d79ad37_17 e :=
  conflict_iff _ _
example : tests check_1b968d79ad37_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第二十二条（节选）　房地产开发企业转让房地产开发项目的，应当符合《中华人民共和国城市房地产管理法》规定的条件，并依法办理相关手续。
条件下的两项义务
-/
def check_1b968d79ad37_22 : Branch := ⟨.dd, "房地产开发企业转让房地产开发项目的", "", "符合《中华人民共和国城市房地产管理法》规定的条件", "依法办理相关手续"⟩
theorem rule_1b968d79ad37_22 (e) :
    evaluate check_1b968d79ad37_22 e = .opposed ↔ Violated check_1b968d79ad37_22 e :=
  conflict_iff _ _
example : tests check_1b968d79ad37_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第二十六条（节选）　未取得商品房预售许可证的，不得有任何性质预售行为，不得向预购人收取任何预定性质的费用。
条件下的两项禁止
-/
def check_1b968d79ad37_26 : Branch := ⟨.bb, "未取得商品房预售许可证的", "", "有任何性质预售行为", "向预购人收取任何预定性质的费用"⟩
theorem rule_1b968d79ad37_26 (e) :
    evaluate check_1b968d79ad37_26 e = .opposed ↔ Violated check_1b968d79ad37_26 e :=
  conflict_iff _ _
example : tests check_1b968d79ad37_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第十条（节选）　其他建设工程毗邻市政设施的，应当按照规定留出安全间距，并在施工时采取防护措施。
条件下的两项义务
-/
def check_bf4c1a855f11_10 : Branch := ⟨.dd, "其他建设工程毗邻市政设施的", "", "按照规定留出安全间距", "在施工时采取防护措施"⟩
theorem rule_bf4c1a855f11_10 (e) :
    evaluate check_bf4c1a855f11_10 e = .opposed ↔ Violated check_bf4c1a855f11_10 e :=
  conflict_iff _ _
example : tests check_bf4c1a855f11_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第十七条（节选）　确需变更的，应当按照施工图设计文件审查程序重新审查。
分句条件义务
-/
def check_7a9044e63150_17 : Branch := ⟨.d, "确需变更的", "", "按照施工图设计文件审查程序重新审查", ""⟩
theorem rule_7a9044e63150_17 (e) :
    evaluate check_7a9044e63150_17 e = .opposed ↔ Violated check_7a9044e63150_17 e :=
  conflict_iff _ _
example : tests check_7a9044e63150_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第十九条（节选）　经检测不符合建筑节能标准和施工图设计文件要求的，不得使用。
分句条件禁止
-/
def check_7a9044e63150_19 : Branch := ⟨.b, "经检测不符合建筑节能标准和施工图设计文件要求的", "", "使用", ""⟩
theorem rule_7a9044e63150_19 (e) :
    evaluate check_7a9044e63150_19 e = .opposed ↔ Violated check_7a9044e63150_19 e :=
  conflict_iff _ _
example : tests check_7a9044e63150_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第三十二条（节选）　对超过能源消耗指标的，应当要求供热单位制定相应的改进措施，并监督实施。
条件下的两项义务
-/
def check_7a9044e63150_32 : Branch := ⟨.dd, "对超过能源消耗指标的", "", "要求供热单位制定相应的改进措施", "监督实施"⟩
theorem rule_7a9044e63150_32 (e) :
    evaluate check_7a9044e63150_32 e = .opposed ↔ Violated check_7a9044e63150_32 e :=
  conflict_iff _ _
example : tests check_7a9044e63150_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第十三条（节选）　利用广场、绿地、道路、市政设施等公共资源设置户外广告设施的，应当通过招标、拍卖的方式取得使用权，具体办法由市人民政府制定。
分句条件义务
-/
def check_eb1a1ed4a351_13 : Branch := ⟨.d, "利用广场、绿地、道路、市政设施等公共资源设置户外广告设施的", "", "通过招标、拍卖的方式取得使用权，具体办法由市人民政府制定", ""⟩
theorem rule_eb1a1ed4a351_13 (e) :
    evaluate check_eb1a1ed4a351_13 e = .opposed ↔ Violated check_eb1a1ed4a351_13 e :=
  conflict_iff _ _
example : tests check_eb1a1ed4a351_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第十四条（节选）　房地产经纪机构及其从业人员不得发布含有虚假和夸大内容的房地产租售信息，不得发布未经房地产经纪信息网络平台公示的房地产信息。
两项禁止
-/
def check_8ceb8cde86d1_14 : Branch := ⟨.bb, "", "房地产经纪机构及其从业人员", "发布含有虚假和夸大内容的房地产租售信息", "发布未经房地产经纪信息网络平台公示的房地产信息"⟩
theorem rule_8ceb8cde86d1_14 (e) :
    evaluate check_8ceb8cde86d1_14 e = .opposed ↔ Violated check_8ceb8cde86d1_14 e :=
  conflict_iff _ _
example : tests check_8ceb8cde86d1_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第六条（节选）　房屋租赁合同内容发生变化、续租或者租赁关系终止的，房屋租赁当事人应当在三十日内，到房产管理部门办理房屋租赁登记备案的变更、延续或者注销手续。
分句条件义务
-/
def check_a5bef903a226_6 : Branch := ⟨.d, "房屋租赁合同内容发生变化、续租或者租赁关系终止的", "房屋租赁当事人", "在三十日内，到房产管理部门办理房屋租赁登记备案的变更、延续或者注销手续", ""⟩
theorem rule_a5bef903a226_6 (e) :
    evaluate check_a5bef903a226_6 e = .opposed ↔ Violated check_a5bef903a226_6 e :=
  conflict_iff _ _
example : tests check_a5bef903a226_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第十一条（节选）　房屋承租人转租房屋的，应当经房屋出租人书面同意，并到房产管理部门办理房屋租赁登记备案。
条件下的两项义务
-/
def check_a5bef903a226_11 : Branch := ⟨.dd, "房屋承租人转租房屋的", "", "经房屋出租人书面同意", "到房产管理部门办理房屋租赁登记备案"⟩
theorem rule_a5bef903a226_11 (e) :
    evaluate check_a5bef903a226_11 e = .opposed ↔ Violated check_a5bef903a226_11 e :=
  conflict_iff _ _
example : tests check_a5bef903a226_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第三十一条（节选）　接到投诉、举报后，应当及时处理，并将结果反馈投诉、举报人。
条件下的两项义务
-/
def check_c8cd96b0ebe2_31 : Branch := ⟨.dd, "接到投诉、举报后", "", "及时处理", "将结果反馈投诉、举报人"⟩
theorem rule_c8cd96b0ebe2_31 (e) :
    evaluate check_c8cd96b0ebe2_31 e = .opposed ↔ Violated check_c8cd96b0ebe2_31 e :=
  conflict_iff _ _
example : tests check_c8cd96b0ebe2_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第十一条（节选）　智慧城市发展总体规划经批准后，任何单位和个人不得擅自修改或者变更；
分句条件禁止
-/
def check_92b08fe211a7_11 : Branch := ⟨.b, "智慧城市发展总体规划经批准后", "任何单位和个人", "擅自修改或者变更", ""⟩
theorem rule_92b08fe211a7_11 (e) :
    evaluate check_92b08fe211a7_11 e = .opposed ↔ Violated check_92b08fe211a7_11 e :=
  conflict_iff _ _
example : tests check_92b08fe211a7_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第二十三条（节选）　任何组织和个人不得窃取或者以其他非法方式获取公民个人电子信息，不得出售或者非法向他人提供公民个人电子信息。
两项禁止
-/
def check_92b08fe211a7_23 : Branch := ⟨.bb, "", "任何组织和个人", "窃取或者以其他非法方式获取公民个人电子信息", "出售或者非法向他人提供公民个人电子信息"⟩
theorem rule_92b08fe211a7_23 (e) :
    evaluate check_92b08fe211a7_23 e = .opposed ↔ Violated check_92b08fe211a7_23 e :=
  conflict_iff _ _
example : tests check_92b08fe211a7_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十八条（节选）　市、县（市）区人民政府应当使用智慧社区综合信息管理系统，不得自建或者使用不符合智慧城市发展总体规划的信息化系统。
义务与禁止
-/
def check_92b08fe211a7_38 : Branch := ⟨.db, "", "市、县（市）区人民政府", "使用智慧社区综合信息管理系统", "自建或者使用不符合智慧城市发展总体规划的信息化系统"⟩
theorem rule_92b08fe211a7_38 (e) :
    evaluate check_92b08fe211a7_38 e = .opposed ↔ Violated check_92b08fe211a7_38 e :=
  conflict_iff _ _
example : tests check_92b08fe211a7_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第十七条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_7a952116babf_17 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_7a952116babf_17 (e) :
    evaluate check_7a952116babf_17 e = .opposed ↔ Violated check_7a952116babf_17 e :=
  conflict_iff _ _
example : tests check_7a952116babf_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第十三条（节选）　建设单位应当执行海绵城市建设相关技术标准和规范，不得降低海绵城市建设标准和工程质量。
义务与禁止
-/
def check_3d73bede9706_13 : Branch := ⟨.db, "", "建设单位", "执行海绵城市建设相关技术标准和规范", "降低海绵城市建设标准和工程质量"⟩
theorem rule_3d73bede9706_13 (e) :
    evaluate check_3d73bede9706_13 e = .opposed ↔ Violated check_3d73bede9706_13 e :=
  conflict_iff _ _
example : tests check_3d73bede9706_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第二十二条（节选）　通过道路运输燃气的，应当取得危险货物道路运输经营许可证，并遵守法律、法规有关危险货物运输安全的规定。
条件下的两项义务
-/
def check_874ad26f884a_22 : Branch := ⟨.dd, "通过道路运输燃气的", "", "取得危险货物道路运输经营许可证", "遵守法律、法规有关危险货物运输安全的规定"⟩
theorem rule_874ad26f884a_22 (e) :
    evaluate check_874ad26f884a_22 e = .opposed ↔ Violated check_874ad26f884a_22 e :=
  conflict_iff _ _
example : tests check_874ad26f884a_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第四十条（节选）　任何单位和个人不得侵占、毁坏、擅自拆除或者迁移固定燃气设施，不得损坏、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志。
两项禁止
-/
def check_874ad26f884a_40 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁坏、擅自拆除或者迁移固定燃气设施", "损坏、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志"⟩
theorem rule_874ad26f884a_40 (e) :
    evaluate check_874ad26f884a_40 e = .opposed ↔ Violated check_874ad26f884a_40 e :=
  conflict_iff _ _
example : tests check_874ad26f884a_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第三十三条（节选）　业主委员会任期届满仍未进行换届选举的，县（市）区物业主管部门应当责令其在三十日内改正；
分句条件义务
-/
def check_c722dd296872_33 : Branch := ⟨.d, "业主委员会任期届满仍未进行换届选举的", "县（市）区物业主管部门", "责令其在三十日内改正", ""⟩
theorem rule_c722dd296872_33 (e) :
    evaluate check_c722dd296872_33 e = .opposed ↔ Violated check_c722dd296872_33 e :=
  conflict_iff _ _
example : tests check_c722dd296872_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第三十五条（节选）　业主大会、业主委员会应当依法履行职责，不得作出与物业管理无关的决定或者从事与物业管理无关的活动。
义务与禁止
-/
def check_c722dd296872_35 : Branch := ⟨.db, "", "业主大会、业主委员会", "依法履行职责", "作出与物业管理无关的决定或者从事与物业管理无关的活动"⟩
theorem rule_c722dd296872_35 (e) :
    evaluate check_c722dd296872_35 e = .opposed ↔ Violated check_c722dd296872_35 e :=
  conflict_iff _ _
example : tests check_c722dd296872_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第五十三条（节选）　业主大会未重新聘请物业服务企业的，原物业服务企业应当将物业服务用房和有关档案资料移交给业主委员会；
分句条件义务
-/
def check_c722dd296872_53 : Branch := ⟨.d, "业主大会未重新聘请物业服务企业的", "原物业服务企业", "将物业服务用房和有关档案资料移交给业主委员会", ""⟩
theorem rule_c722dd296872_53 (e) :
    evaluate check_c722dd296872_53 e = .opposed ↔ Violated check_c722dd296872_53 e :=
  conflict_iff _ _
example : tests check_c722dd296872_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第五十五条（节选）　业主依法确需改变公共建筑和共用设施设备用途的，应当在依法办理有关手续后告知物业服务企业；
分句条件义务
-/
def check_c722dd296872_55 : Branch := ⟨.d, "业主依法确需改变公共建筑和共用设施设备用途的", "", "在依法办理有关手续后告知物业服务企业", ""⟩
theorem rule_c722dd296872_55 (e) :
    evaluate check_c722dd296872_55 e = .opposed ↔ Violated check_c722dd296872_55 e :=
  conflict_iff _ _
example : tests check_c722dd296872_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第五十六条（节选）　物业服务企业确需临时占用、挖掘道路、场地的，应当征得业主委员会的同意。
分句条件义务
-/
def check_c722dd296872_56 : Branch := ⟨.d, "物业服务企业确需临时占用、挖掘道路、场地的", "", "征得业主委员会的同意", ""⟩
theorem rule_c722dd296872_56 (e) :
    evaluate check_c722dd296872_56 e = .opposed ↔ Violated check_c722dd296872_56 e :=
  conflict_iff _ _
example : tests check_c722dd296872_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第六十三条（节选）　房屋销售前，建设单位应当将规划用于机动车停放的车位、车库的数量、位置、面积、处置方式等向物业买受人明示，并在商品房买卖合同中予以约定。
条件下的两项义务
-/
def check_c722dd296872_63 : Branch := ⟨.dd, "房屋销售前", "建设单位", "将规划用于机动车停放的车位、车库的数量、位置、面积、处置方式等向物业买受人明示", "在商品房买卖合同中予以约定"⟩
theorem rule_c722dd296872_63 (e) :
    evaluate check_c722dd296872_63 e = .opposed ↔ Violated check_c722dd296872_63 e :=
  conflict_iff _ _
example : tests check_c722dd296872_63 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第六十七条（节选）　逾期未聘请的，街道办事处、乡（镇）人民政府应当代为聘请。
分句条件义务
-/
def check_c722dd296872_67 : Branch := ⟨.d, "逾期未聘请的", "街道办事处、乡（镇）人民政府", "代为聘请", ""⟩
theorem rule_c722dd296872_67 (e) :
    evaluate check_c722dd296872_67 e = .opposed ↔ Violated check_c722dd296872_67 e :=
  conflict_iff _ _
example : tests check_c722dd296872_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第十五条（节选）　确有必要关闭、闲置或者拆除的，应当经市、县（市、区）生活垃圾主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_2ca310dfe2c6_15 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经市、县（市、区）生活垃圾主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_2ca310dfe2c6_15 (e) :
    evaluate check_2ca310dfe2c6_15 e = .opposed ↔ Violated check_2ca310dfe2c6_15 e :=
  conflict_iff _ _
example : tests check_2ca310dfe2c6_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第四十五条（节选）　社会监督员发现生活垃圾分类工作存在问题向县（市、区）生活垃圾主管部门反映的，县（市、区）生活垃圾主管部门应当依法及时处置，并反馈处置情况。
条件下的两项义务
-/
def check_2ca310dfe2c6_45 : Branch := ⟨.dd, "社会监督员发现生活垃圾分类工作存在问题向县（市、区）生活垃圾主管部门反映的", "县（市、区）生活垃圾主管部门", "依法及时处置", "反馈处置情况"⟩
theorem rule_2ca310dfe2c6_45 (e) :
    evaluate check_2ca310dfe2c6_45 e = .opposed ↔ Violated check_2ca310dfe2c6_45 e :=
  conflict_iff _ _
example : tests check_2ca310dfe2c6_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第二十一条（节选）　市场监督管理部门对违反法律法规、安全技术规范要求的行为或者电梯存在事故隐患的，应当以书面形式发出特种设备安全监察指令，责令有关单位及时采取措施予以改正或者消除事故隐患。
分句条件义务
-/
def check_5d1210f9f77a_21 : Branch := ⟨.d, "市场监督管理部门对违反法律法规、安全技术规范要求的行为或者电梯存在事故隐患的", "", "以书面形式发出特种设备安全监察指令，责令有关单位及时采取措施予以改正或者消除事故隐患", ""⟩
theorem rule_5d1210f9f77a_21 (e) :
    evaluate check_5d1210f9f77a_21 e = .opposed ↔ Violated check_5d1210f9f77a_21 e :=
  conflict_iff _ _
example : tests check_5d1210f9f77a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第十六条（节选）　在遗产区（保护范围）和缓冲区（建设控制地带）内尚未进行考古调查、勘探的区域进行工程建设的，建设单位应当按照文物保护相关法律、法规的规定，报请自治区人民政府文物行政部门组织从事考古发掘的单位在工程范围内有可能埋藏文物的地方进行考古调查、勘探。
分句条件义务
-/
def check_0214f6837fd9_16 : Branch := ⟨.d, "在遗产区（保护范围）和缓冲区（建设控制地带）内尚未进行考古调查、勘探的区域进行工程建设的", "建设单位", "按照文物保护相关法律、法规的规定，报请自治区人民政府文物行政部门组织从事考古发掘的单位在工程范围内有可能埋藏文物的地方进行考古调查、勘探", ""⟩
theorem rule_0214f6837fd9_16 (e) :
    evaluate check_0214f6837fd9_16 e = .opposed ↔ Violated check_0214f6837fd9_16 e :=
  conflict_iff _ _
example : tests check_0214f6837fd9_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第二十二条（节选）　调拨、交换、借用西夏陵馆藏文物的，必须符合文物保护相关法律、法规规定的条件，并依法履行审批和备案手续；
条件下的两项义务
-/
def check_0214f6837fd9_22 : Branch := ⟨.dd, "调拨、交换、借用西夏陵馆藏文物的", "", "符合文物保护相关法律、法规规定的条件", "依法履行审批和备案手续"⟩
theorem rule_0214f6837fd9_22 (e) :
    evaluate check_0214f6837fd9_22 e = .opposed ↔ Violated check_0214f6837fd9_22 e :=
  conflict_iff _ _
example : tests check_0214f6837fd9_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
原文节选
第十一条（节选）　未经批准，不得颁发建设工程规划许可证和建筑工程施工许可证。
分句条件禁止
-/
def check_2057fc132fb9_11 : Branch := ⟨.b, "未经批准", "", "颁发建设工程规划许可证和建筑工程施工许可证", ""⟩
theorem rule_2057fc132fb9_11 (e) :
    evaluate check_2057fc132fb9_11 e = .opposed ↔ Violated check_2057fc132fb9_11 e :=
  conflict_iff _ _
example : tests check_2057fc132fb9_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第二十条（节选）　医疗机构应当按照首诊负责制的要求立即接诊收治，不得拒绝、推诿或者延误。
义务与禁止
-/
def check_ce036b029e1f_20 : Branch := ⟨.db, "", "医疗机构", "按照首诊负责制的要求立即接诊收治", "拒绝、推诿或者延误"⟩
theorem rule_ce036b029e1f_20 (e) :
    evaluate check_ce036b029e1f_20 e = .opposed ↔ Violated check_ce036b029e1f_20 e :=
  conflict_iff _ _
example : tests check_ce036b029e1f_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文节选
第十三条（节选）　接到投诉或求助的单位或组织应当提供帮助，不得拒绝、推诿。
义务与禁止
-/
def check_ca49136fdf95_13 : Branch := ⟨.db, "", "接到投诉或求助的单位或组织", "提供帮助", "拒绝、推诿"⟩
theorem rule_ca49136fdf95_13 (e) :
    evaluate check_ca49136fdf95_13 e = .opposed ↔ Violated check_ca49136fdf95_13 e :=
  conflict_iff _ _
example : tests check_ca49136fdf95_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
