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

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第十七条（节选）　确需修改的，应当按照原程序进行。
分句条件义务
-/
def check_f0485f73fb01_17 : Branch := ⟨.d, "确需修改的", "", "按照原程序进行", ""⟩
theorem rule_f0485f73fb01_17 (e) :
    evaluate check_f0485f73fb01_17 e = .opposed ↔ Violated check_f0485f73fb01_17 e :=
  conflict_iff _ _
example : tests check_f0485f73fb01_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第二十四条（节选）　确需新建驳岸、水埠、码头、桥梁的，应当体现传统特色，并具备水上交通、景观游览、安全救生等配套功能。
条件下的两项义务
-/
def check_f0485f73fb01_24 : Branch := ⟨.dd, "确需新建驳岸、水埠、码头、桥梁的", "", "体现传统特色", "具备水上交通、景观游览、安全救生等配套功能"⟩
theorem rule_f0485f73fb01_24 (e) :
    evaluate check_f0485f73fb01_24 e = .opposed ↔ Violated check_f0485f73fb01_24 e :=
  conflict_iff _ _
example : tests check_f0485f73fb01_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第二十五条（节选）　事故处理结束后，学校应当将事故处理结果书面向教育行政主管部门及有关部门报告；
分句条件义务
-/
def check_a34320c337fa_25 : Branch := ⟨.d, "事故处理结束后", "学校", "将事故处理结果书面向教育行政主管部门及有关部门报告", ""⟩
theorem rule_a34320c337fa_25 (e) :
    evaluate check_a34320c337fa_25 e = .opposed ↔ Violated check_a34320c337fa_25 e :=
  conflict_iff _ _
example : tests check_a34320c337fa_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第八条（节选）　有关单位应当保护举报人，不得泄露举报人个人信息和举报内容等相关材料。
义务与禁止
-/
def check_c2dd2bc45fb5_8 : Branch := ⟨.db, "", "有关单位", "保护举报人", "泄露举报人个人信息和举报内容等相关材料"⟩
theorem rule_c2dd2bc45fb5_8 (e) :
    evaluate check_c2dd2bc45fb5_8 e = .opposed ↔ Violated check_c2dd2bc45fb5_8 e :=
  conflict_iff _ _
example : tests check_c2dd2bc45fb5_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第十九条（节选）　任何单位和个人不得擅自占用村庄公共绿地，不得损坏公共绿化及其附属设施。
两项禁止
-/
def check_c2dd2bc45fb5_19 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用村庄公共绿地", "损坏公共绿化及其附属设施"⟩
theorem rule_c2dd2bc45fb5_19 (e) :
    evaluate check_c2dd2bc45fb5_19 e = .opposed ↔ Violated check_c2dd2bc45fb5_19 e :=
  conflict_iff _ _
example : tests check_c2dd2bc45fb5_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第四十条（节选）　在新址建设农村住房的，镇人民政府应当对地基地质情况进行勘察，确保建设的安全性。
分句条件义务
-/
def check_c2dd2bc45fb5_40 : Branch := ⟨.d, "在新址建设农村住房的", "镇人民政府", "对地基地质情况进行勘察，确保建设的安全性", ""⟩
theorem rule_c2dd2bc45fb5_40 (e) :
    evaluate check_c2dd2bc45fb5_40 e = .opposed ↔ Violated check_c2dd2bc45fb5_40 e :=
  conflict_iff _ _
example : tests check_c2dd2bc45fb5_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第五十四条（节选）　提供人工智能公共服务的，应当充分考虑老年人、残疾人、未成年人等特殊群体的需求，并设置必要的替代方案。
条件下的两项义务
-/
def check_0bcad175eeac_54 : Branch := ⟨.dd, "提供人工智能公共服务的", "", "充分考虑老年人、残疾人、未成年人等特殊群体的需求", "设置必要的替代方案"⟩
theorem rule_0bcad175eeac_54 (e) :
    evaluate check_0bcad175eeac_54 e = .opposed ↔ Violated check_0bcad175eeac_54 e :=
  conflict_iff _ _
example : tests check_0bcad175eeac_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第七条（节选）　不附法规草案文本的，应当提出立法的必要性、有关依据和规范的主要内容。
分句条件义务
-/
def check_7041f0cb600a_7 : Branch := ⟨.d, "不附法规草案文本的", "", "提出立法的必要性、有关依据和规范的主要内容", ""⟩
theorem rule_7041f0cb600a_7 (e) :
    evaluate check_7041f0cb600a_7 e = .opposed ↔ Violated check_7041f0cb600a_7 e :=
  conflict_iff _ _
example : tests check_7041f0cb600a_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第十七条（节选）　市人民代表大会有关专门委员会或者常务委员会有关工作机构审议、研究代表议案时，应当通过走访、调研、座谈等方式，听取提出议案的代表和其他有关方面的意见。
分句条件义务
-/
def check_7041f0cb600a_17 : Branch := ⟨.d, "市人民代表大会有关专门委员会或者常务委员会有关工作机构审议、研究代表议案时", "", "通过走访、调研、座谈等方式，听取提出议案的代表和其他有关方面的意见", ""⟩
theorem rule_7041f0cb600a_17 (e) :
    evaluate check_7041f0cb600a_17 e = .opposed ↔ Violated check_7041f0cb600a_17 e :=
  conflict_iff _ _
example : tests check_7041f0cb600a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第五十四条（节选）　行政机关能够依法直接处理或者通过调解方式化解纠纷的，应当及时处理，不得拒绝申请。
条件下的义务与禁止
-/
def check_2395f509a9ed_54 : Branch := ⟨.db, "行政机关能够依法直接处理或者通过调解方式化解纠纷的", "", "及时处理", "拒绝申请"⟩
theorem rule_2395f509a9ed_54 (e) :
    evaluate check_2395f509a9ed_54 e = .opposed ↔ Violated check_2395f509a9ed_54 e :=
  conflict_iff _ _
example : tests check_2395f509a9ed_54 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第三十三条（节选）　新建物业出售前，建设单位应当将划定的物业管理区域向物业所在地的县级市（区）物业管理行政主管部门备案，并将经备案的物业管理区域在商品房买卖合同中明示。
条件下的两项义务
-/
def check_fe2ad679a073_33 : Branch := ⟨.dd, "新建物业出售前", "建设单位", "将划定的物业管理区域向物业所在地的县级市（区）物业管理行政主管部门备案", "将经备案的物业管理区域在商品房买卖合同中明示"⟩
theorem rule_fe2ad679a073_33 (e) :
    evaluate check_fe2ad679a073_33 e = .opposed ↔ Violated check_fe2ad679a073_33 e :=
  conflict_iff _ _
example : tests check_fe2ad679a073_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第三十六条（节选）　建设单位制定临时管理规约的，应当在销售物业时向物业买受人明示，并予以说明。
条件下的两项义务
-/
def check_fe2ad679a073_36 : Branch := ⟨.dd, "建设单位制定临时管理规约的", "", "在销售物业时向物业买受人明示", "予以说明"⟩
theorem rule_fe2ad679a073_36 (e) :
    evaluate check_fe2ad679a073_36 e = .opposed ↔ Violated check_fe2ad679a073_36 e :=
  conflict_iff _ _
example : tests check_fe2ad679a073_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第六十七条（节选）　业主、物业使用人未采取措施消除安全隐患的，物业服务人应当采取必要的防范措施，并向业主委员会、居（村）民委员会报告。
条件下的两项义务
-/
def check_fe2ad679a073_67 : Branch := ⟨.dd, "业主、物业使用人未采取措施消除安全隐患的", "物业服务人", "采取必要的防范措施", "向业主委员会、居（村）民委员会报告"⟩
theorem rule_fe2ad679a073_67 (e) :
    evaluate check_fe2ad679a073_67 e = .opposed ↔ Violated check_fe2ad679a073_67 e :=
  conflict_iff _ _
example : tests check_fe2ad679a073_67 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第七十五条（节选）　住宅专项维修资金余额不足首期筹集金额百分之三十的，业主应当按照有关规定以及业主大会的决定，续筹住宅专项维修资金。
分句条件义务
-/
def check_fe2ad679a073_75 : Branch := ⟨.d, "住宅专项维修资金余额不足首期筹集金额百分之三十的", "业主", "按照有关规定以及业主大会的决定，续筹住宅专项维修资金", ""⟩
theorem rule_fe2ad679a073_75 (e) :
    evaluate check_fe2ad679a073_75 e = .opposed ↔ Violated check_fe2ad679a073_75 e :=
  conflict_iff _ _
example : tests check_fe2ad679a073_75 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第十九条（节选）　申请从事公共汽车客运经营的，应当向交通运输主管部门提出申请，并提交符合国家、省规定条件的相关材料。
条件下的两项义务
-/
def check_b348a4d7de94_19 : Branch := ⟨.dd, "申请从事公共汽车客运经营的", "", "向交通运输主管部门提出申请", "提交符合国家、省规定条件的相关材料"⟩
theorem rule_b348a4d7de94_19 (e) :
    evaluate check_b348a4d7de94_19 e = .opposed ↔ Violated check_b348a4d7de94_19 e :=
  conflict_iff _ _
example : tests check_b348a4d7de94_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第三十四条（节选）　设置电子报站设备的，应当正确使用电子报站设备。
分句条件义务
-/
def check_b348a4d7de94_34 : Branch := ⟨.d, "设置电子报站设备的", "", "正确使用电子报站设备", ""⟩
theorem rule_b348a4d7de94_34 (e) :
    evaluate check_b348a4d7de94_34 e = .opposed ↔ Violated check_b348a4d7de94_34 e :=
  conflict_iff _ _
example : tests check_b348a4d7de94_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第四十二条（节选）　发现其身体、心理状况不适合从事驾驶工作或者行为异常的，应当及时调整工作岗位或者暂停工作。
分句条件义务
-/
def check_b348a4d7de94_42 : Branch := ⟨.d, "发现其身体、心理状况不适合从事驾驶工作或者行为异常的", "", "及时调整工作岗位或者暂停工作", ""⟩
theorem rule_b348a4d7de94_42 (e) :
    evaluate check_b348a4d7de94_42 e = .opposed ↔ Violated check_b348a4d7de94_42 e :=
  conflict_iff _ _
example : tests check_b348a4d7de94_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十三条（节选）　建设单位设置国道、省道、县道公路标志、标线的，应当征求市公路管理机构的意见；
分句条件义务
-/
def check_730129860432_23 : Branch := ⟨.d, "建设单位设置国道、省道、县道公路标志、标线的", "", "征求市公路管理机构的意见", ""⟩
theorem rule_730129860432_23 (e) :
    evaluate check_730129860432_23 e = .opposed ↔ Violated check_730129860432_23 e :=
  conflict_iff _ _
example : tests check_730129860432_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第三十二条（节选）　任何单位和个人不得故意堵塞收费道口、强行冲卡、殴打收费公路管理人员，不得破坏、擅自移动收费公路设施或者从事其他扰乱收费公路经营管理秩序的活动。
两项禁止
-/
def check_730129860432_32 : Branch := ⟨.bb, "", "任何单位和个人", "故意堵塞收费道口、强行冲卡、殴打收费公路管理人员", "破坏、擅自移动收费公路设施或者从事其他扰乱收费公路经营管理秩序的活动"⟩
theorem rule_730129860432_32 (e) :
    evaluate check_730129860432_32 e = .opposed ↔ Violated check_730129860432_32 e :=
  conflict_iff _ _
example : tests check_730129860432_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第四十一条（节选）　严重影响车辆正常通行的，市交通运输主管部门应当协助公安机关采取交通管制措施，并报省交通运输主管部门依法处理。
条件下的两项义务
-/
def check_730129860432_41 : Branch := ⟨.dd, "严重影响车辆正常通行的", "市交通运输主管部门", "协助公安机关采取交通管制措施", "报省交通运输主管部门依法处理"⟩
theorem rule_730129860432_41 (e) :
    evaluate check_730129860432_41 e = .opposed ↔ Violated check_730129860432_41 e :=
  conflict_iff _ _
example : tests check_730129860432_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第二十九条（节选）　临时性停泊的，不得妨碍其他船舶航行、停泊和作业。
分句条件禁止
-/
def check_633b3e8c3d07_29 : Branch := ⟨.b, "临时性停泊的", "", "妨碍其他船舶航行、停泊和作业", ""⟩
theorem rule_633b3e8c3d07_29 (e) :
    evaluate check_633b3e8c3d07_29 e = .opposed ↔ Violated check_633b3e8c3d07_29 e :=
  conflict_iff _ _
example : tests check_633b3e8c3d07_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第十六条（节选）　承租人是境外人员的，应当及时办理临时住宿登记。
分句条件义务
-/
def check_04ff206d1311_16 : Branch := ⟨.d, "承租人是境外人员的", "", "及时办理临时住宿登记", ""⟩
theorem rule_04ff206d1311_16 (e) :
    evaluate check_04ff206d1311_16 e = .opposed ↔ Violated check_04ff206d1311_16 e :=
  conflict_iff _ _
example : tests check_04ff206d1311_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第十七条（节选）　未经出租人同意，承租人不得擅自转租其承租的房屋；
分句条件禁止
-/
def check_04ff206d1311_17 : Branch := ⟨.b, "未经出租人同意", "承租人", "擅自转租其承租的房屋", ""⟩
theorem rule_04ff206d1311_17 (e) :
    evaluate check_04ff206d1311_17 e = .opposed ↔ Violated check_04ff206d1311_17 e :=
  conflict_iff _ _
example : tests check_04ff206d1311_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第十九条（节选）　出租人、承租人不得占用、堵塞、封闭出租房屋所在建筑的疏散通道、安全出口，不得占用防火间距。
两项禁止
-/
def check_04ff206d1311_19 : Branch := ⟨.bb, "", "出租人、承租人", "占用、堵塞、封闭出租房屋所在建筑的疏散通道、安全出口", "占用防火间距"⟩
theorem rule_04ff206d1311_19 (e) :
    evaluate check_04ff206d1311_19 e = .opposed ↔ Violated check_04ff206d1311_19 e :=
  conflict_iff _ _
example : tests check_04ff206d1311_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第二十一条（节选）　出租人、承租人不得擅自改装、移动、拆除燃气设施，不得在不具备安全条件的场所内使用燃气。
两项禁止
-/
def check_04ff206d1311_21 : Branch := ⟨.bb, "", "出租人、承租人", "擅自改装、移动、拆除燃气设施", "在不具备安全条件的场所内使用燃气"⟩
theorem rule_04ff206d1311_21 (e) :
    evaluate check_04ff206d1311_21 e = .opposed ↔ Violated check_04ff206d1311_21 e :=
  conflict_iff _ _
example : tests check_04ff206d1311_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第二十二条（节选）　对拒不改正的，应当及时向镇人民政府、街道办事处或者有关部门报告。
分句条件义务
-/
def check_04ff206d1311_22 : Branch := ⟨.d, "对拒不改正的", "", "及时向镇人民政府、街道办事处或者有关部门报告", ""⟩
theorem rule_04ff206d1311_22 (e) :
    evaluate check_04ff206d1311_22 e = .opposed ↔ Violated check_04ff206d1311_22 e :=
  conflict_iff _ _
example : tests check_04ff206d1311_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第十六条（节选）　市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构、市人民政府部门提出立法规划项目建议的，应当在每届市人民代表大会第一次会议后的三个月内报送项目建议书，说明立法的必要性、可行性、拟规范的主要内容；
分句条件义务
-/
def check_7b2fa61a8f39_16 : Branch := ⟨.d, "市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构、市人民政府部门提出立法规划项目建议的", "", "在每届市人民代表大会第一次会议后的三个月内报送项目建议书，说明立法的必要性、可行性、拟规范的主要内容", ""⟩
theorem rule_7b2fa61a8f39_16 (e) :
    evaluate check_7b2fa61a8f39_16 e = .opposed ↔ Violated check_7b2fa61a8f39_16 e :=
  conflict_iff _ _
example : tests check_7b2fa61a8f39_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第二十二条（节选）　提出地方性法规案的，应当按照市人民代表大会主席团（以下简称主席团）或者常务委员会规定的时间、文本格式和数量要求，一并报送地方性法规草案及其说明、必要的参阅资料；
分句条件义务
-/
def check_7b2fa61a8f39_22 : Branch := ⟨.d, "提出地方性法规案的", "", "按照市人民代表大会主席团（以下简称主席团）或者常务委员会规定的时间、文本格式和数量要求，一并报送地方性法规草案及其说明、必要的参阅资料", ""⟩
theorem rule_7b2fa61a8f39_22 (e) :
    evaluate check_7b2fa61a8f39_22 e = .opposed ↔ Violated check_7b2fa61a8f39_22 e :=
  conflict_iff _ _
example : tests check_7b2fa61a8f39_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第十一条（节选）　确需拆除的，应当事先征得省文物行政主管部门同意。
分句条件义务
-/
def check_f7da12695197_11 : Branch := ⟨.d, "确需拆除的", "", "事先征得省文物行政主管部门同意", ""⟩
theorem rule_f7da12695197_11 (e) :
    evaluate check_f7da12695197_11 e = .opposed ↔ Violated check_f7da12695197_11 e :=
  conflict_iff _ _
example : tests check_f7da12695197_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第十四条（节选）　单位和个人自筹资金修缮古建筑的，当地人民政府应当根据其修缮的面积和程度给予奖励；
分句条件义务
-/
def check_f7da12695197_14 : Branch := ⟨.d, "单位和个人自筹资金修缮古建筑的", "当地人民政府", "根据其修缮的面积和程度给予奖励", ""⟩
theorem rule_f7da12695197_14 (e) :
    evaluate check_f7da12695197_14 e = .opposed ↔ Violated check_f7da12695197_14 e :=
  conflict_iff _ _
example : tests check_f7da12695197_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第十三条（节选）　确需修改的，镇人民政府应当按照法定程序报批。
分句条件义务
-/
def check_4b4dd3722bfd_13 : Branch := ⟨.d, "确需修改的", "镇人民政府", "按照法定程序报批", ""⟩
theorem rule_4b4dd3722bfd_13 (e) :
    evaluate check_4b4dd3722bfd_13 e = .opposed ↔ Violated check_4b4dd3722bfd_13 e :=
  conflict_iff _ _
example : tests check_4b4dd3722bfd_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第二十二条（节选）　确需移动或者拆除地名标志的，应当经设置单位、管理单位同意后实施，并报市、县级市地名主管部门备案。
条件下的两项义务
-/
def check_6990b51241d3_22 : Branch := ⟨.dd, "确需移动或者拆除地名标志的", "", "经设置单位、管理单位同意后实施", "报市、县级市地名主管部门备案"⟩
theorem rule_6990b51241d3_22 (e) :
    evaluate check_6990b51241d3_22 e = .opposed ↔ Violated check_6990b51241d3_22 e :=
  conflict_iff _ _
example : tests check_6990b51241d3_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第十七条（节选）　实施主体在编制项目实施方案过程中，应当与相关物业权利人充分协商，并征询利害关系人的意见。
条件下的两项义务
-/
def check_58fa8103b34b_17 : Branch := ⟨.dd, "实施主体在编制项目实施方案过程中", "", "与相关物业权利人充分协商", "征询利害关系人的意见"⟩
theorem rule_58fa8103b34b_17 (e) :
    evaluate check_58fa8103b34b_17 e = .opposed ↔ Violated check_58fa8103b34b_17 e :=
  conflict_iff _ _
example : tests check_58fa8103b34b_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第二十三条（节选）　完成产权归集的，应当依法办理用地手续，并按照市人民政府有关规定确定地价。
条件下的两项义务
-/
def check_58fa8103b34b_23 : Branch := ⟨.dd, "完成产权归集的", "", "依法办理用地手续", "按照市人民政府有关规定确定地价"⟩
theorem rule_58fa8103b34b_23 (e) :
    evaluate check_58fa8103b34b_23 e = .opposed ↔ Violated check_58fa8103b34b_23 e :=
  conflict_iff _ _
example : tests check_58fa8103b34b_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第二十一条（节选）　超过六个月且具备绿化条件的，应当按照城市绿化行政主管部门的要求进行绿化，并公告为临时绿化。
条件下的两项义务
-/
def check_9df9532956e3_21 : Branch := ⟨.dd, "超过六个月且具备绿化条件的", "", "按照城市绿化行政主管部门的要求进行绿化", "公告为临时绿化"⟩
theorem rule_9df9532956e3_21 (e) :
    evaluate check_9df9532956e3_21 e = .opposed ↔ Violated check_9df9532956e3_21 e :=
  conflict_iff _ _
example : tests check_9df9532956e3_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第二十四条（节选）　涉及重大公共利益的，应当开展风险评估。
分句条件义务
-/
def check_9df9532956e3_24 : Branch := ⟨.d, "涉及重大公共利益的", "", "开展风险评估", ""⟩
theorem rule_9df9532956e3_24 (e) :
    evaluate check_9df9532956e3_24 e = .opposed ↔ Violated check_9df9532956e3_24 e :=
  conflict_iff _ _
example : tests check_9df9532956e3_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第三十三条（节选）　开发利用公园绿地、防护绿地、广场用地地下空间的，应当符合国家、省、市有关标准和规范，并保留符合植物生长要求的覆土层。
条件下的两项义务
-/
def check_9df9532956e3_33 : Branch := ⟨.dd, "开发利用公园绿地、防护绿地、广场用地地下空间的", "", "符合国家、省、市有关标准和规范", "保留符合植物生长要求的覆土层"⟩
theorem rule_9df9532956e3_33 (e) :
    evaluate check_9df9532956e3_33 e = .opposed ↔ Violated check_9df9532956e3_33 e :=
  conflict_iff _ _
example : tests check_9df9532956e3_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三十三条（节选）　市、县级市（区）人民政府在建设公共设施时，应当按照有关规范和标准，保障妇女的特殊需要。
分句条件义务
-/
def check_d1d6580b7926_33 : Branch := ⟨.d, "市、县级市（区）人民政府在建设公共设施时", "", "按照有关规范和标准，保障妇女的特殊需要", ""⟩
theorem rule_d1d6580b7926_33 (e) :
    evaluate check_d1d6580b7926_33 e = .opposed ↔ Violated check_d1d6580b7926_33 e :=
  conflict_iff _ _
example : tests check_d1d6580b7926_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三十七条（节选）　在为职工安排健康检查时，应当为女职工安排妇科健康检查，并承担检查所需的费用。
条件下的两项义务
-/
def check_d1d6580b7926_37 : Branch := ⟨.dd, "在为职工安排健康检查时", "", "为女职工安排妇科健康检查", "承担检查所需的费用"⟩
theorem rule_d1d6580b7926_37 (e) :
    evaluate check_d1d6580b7926_37 e = .opposed ↔ Violated check_d1d6580b7926_37 e :=
  conflict_iff _ _
example : tests check_d1d6580b7926_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第二十五条（节选）　生产经营单位在保险机构开展服务时，应当予以配合，并对评估发现的生产安全事故隐患进行整改。
条件下的两项义务
-/
def check_a9176b608e05_25 : Branch := ⟨.dd, "生产经营单位在保险机构开展服务时", "", "予以配合", "对评估发现的生产安全事故隐患进行整改"⟩
theorem rule_a9176b608e05_25 (e) :
    evaluate check_a9176b608e05_25 e = .opposed ↔ Violated check_a9176b608e05_25 e :=
  conflict_iff _ _
example : tests check_a9176b608e05_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第十条（节选）　从事巡游车经营的，应当事先取得车辆经营权，并依法取得道路运输经营许可证；
条件下的两项义务
-/
def check_b777bb285ffe_10 : Branch := ⟨.dd, "从事巡游车经营的", "", "事先取得车辆经营权", "依法取得道路运输经营许可证"⟩
theorem rule_b777bb285ffe_10 (e) :
    evaluate check_b777bb285ffe_10 e = .opposed ↔ Violated check_b777bb285ffe_10 e :=
  conflict_iff _ _
example : tests check_b777bb285ffe_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第十六条（节选）　所有人或者管理人自行使用的，应当按照城市道路的标准进行养护、维修，并接受市政设施行政主管部门的监督。
条件下的两项义务
-/
def check_8cac99031325_16 : Branch := ⟨.dd, "所有人或者管理人自行使用的", "", "按照城市道路的标准进行养护、维修", "接受市政设施行政主管部门的监督"⟩
theorem rule_8cac99031325_16 (e) :
    evaluate check_8cac99031325_16 e = .opposed ↔ Violated check_8cac99031325_16 e :=
  conflict_iff _ _
example : tests check_8cac99031325_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第四十一条（节选）　因不可抗力致使树木严重危及城市照明设施安全运行的，市政设施行政主管部门应当采取紧急措施，并及时通知园林和绿化管理部门处理。
条件下的两项义务
-/
def check_8cac99031325_41 : Branch := ⟨.dd, "因不可抗力致使树木严重危及城市照明设施安全运行的", "市政设施行政主管部门", "采取紧急措施", "及时通知园林和绿化管理部门处理"⟩
theorem rule_8cac99031325_41 (e) :
    evaluate check_8cac99031325_41 e = .opposed ↔ Violated check_8cac99031325_41 e :=
  conflict_iff _ _
example : tests check_8cac99031325_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第九条（节选）　已经建成的，应当按照有关规定进行整合，并逐步归并于统一的公共数据平台。
条件下的两项义务
-/
def check_d4fabcc0b2f3_9 : Branch := ⟨.dd, "已经建成的", "", "按照有关规定进行整合", "逐步归并于统一的公共数据平台"⟩
theorem rule_d4fabcc0b2f3_9 (e) :
    evaluate check_d4fabcc0b2f3_9 e = .opposed ↔ Violated check_d4fabcc0b2f3_9 e :=
  conflict_iff _ _
example : tests check_d4fabcc0b2f3_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第十一条（节选）　涉及自然人、法人和非法人组织数据的，相关自然人、法人和非法人组织应当予以配合。
分句条件义务
-/
def check_d4fabcc0b2f3_11 : Branch := ⟨.d, "涉及自然人、法人和非法人组织数据的", "相关自然人、法人和非法人组织", "予以配合", ""⟩
theorem rule_d4fabcc0b2f3_11 (e) :
    evaluate check_d4fabcc0b2f3_11 e = .opposed ↔ Violated check_d4fabcc0b2f3_11 e :=
  conflict_iff _ _
example : tests check_d4fabcc0b2f3_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三十一条（节选）　数据处理者在利用数据进行自动化决策时，应当保证决策的透明度和结果公平、公正，不得利用数据分析对平等条件的对象实施不合理的差别待遇。
条件下的义务与禁止
-/
def check_d4fabcc0b2f3_31 : Branch := ⟨.db, "数据处理者在利用数据进行自动化决策时", "", "保证决策的透明度和结果公平、公正", "利用数据分析对平等条件的对象实施不合理的差别待遇"⟩
theorem rule_d4fabcc0b2f3_31 (e) :
    evaluate check_d4fabcc0b2f3_31 e = .opposed ↔ Violated check_d4fabcc0b2f3_31 e :=
  conflict_iff _ _
example : tests check_d4fabcc0b2f3_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二十八条（节选）　河道管理范围内的工程设施开工前，建设单位或者个人应当将施工方案报项目所在地水行政主管部门备案，并按照施工方案进行施工；
条件下的两项义务
-/
def check_11feb2690c8f_28 : Branch := ⟨.dd, "河道管理范围内的工程设施开工前", "建设单位或者个人", "将施工方案报项目所在地水行政主管部门备案", "按照施工方案进行施工"⟩
theorem rule_11feb2690c8f_28 (e) :
    evaluate check_11feb2690c8f_28 e = .opposed ↔ Violated check_11feb2690c8f_28 e :=
  conflict_iff _ _
example : tests check_11feb2690c8f_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第十八条（节选）　洞庭山碧螺春茶生产者、经营者建设茶叶加工厂的，市、吴中区人民政府应当依法保障合理建设用地需求；
分句条件义务
-/
def check_00c0b51e63f3_18 : Branch := ⟨.d, "洞庭山碧螺春茶生产者、经营者建设茶叶加工厂的", "市、吴中区人民政府", "依法保障合理建设用地需求", ""⟩
theorem rule_00c0b51e63f3_18 (e) :
    evaluate check_00c0b51e63f3_18 e = .opposed ↔ Violated check_00c0b51e63f3_18 e :=
  conflict_iff _ _
example : tests check_00c0b51e63f3_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第十一条（节选）　消防供水不足或者取水困难的，应当修建消防水池等储水设施。
分句条件义务
-/
def check_cc9c866624d6_11 : Branch := ⟨.d, "消防供水不足或者取水困难的", "", "修建消防水池等储水设施", ""⟩
theorem rule_cc9c866624d6_11 (e) :
    evaluate check_cc9c866624d6_11 e = .opposed ↔ Violated check_cc9c866624d6_11 e :=
  conflict_iff _ _
example : tests check_cc9c866624d6_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第十七条（节选）　临时建筑物、构筑物的使用单位和个人应当加强消防安全管理，不得擅自改变核准的使用性质。
义务与禁止
-/
def check_cc9c866624d6_17 : Branch := ⟨.db, "", "临时建筑物、构筑物的使用单位和个人", "加强消防安全管理", "擅自改变核准的使用性质"⟩
theorem rule_cc9c866624d6_17 (e) :
    evaluate check_cc9c866624d6_17 e = .opposed ↔ Violated check_cc9c866624d6_17 e :=
  conflict_iff _ _
example : tests check_cc9c866624d6_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第二十四条（节选）　确需设置在建筑物其他楼层的，应当符合国家有关规定和建筑设计防火规范的特殊要求。
分句条件义务
-/
def check_cc9c866624d6_24 : Branch := ⟨.d, "确需设置在建筑物其他楼层的", "", "符合国家有关规定和建筑设计防火规范的特殊要求", ""⟩
theorem rule_cc9c866624d6_24 (e) :
    evaluate check_cc9c866624d6_24 e = .opposed ↔ Violated check_cc9c866624d6_24 e :=
  conflict_iff _ _
example : tests check_cc9c866624d6_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第三十一条（节选）　通过用血费用核销等信息系统无法查明的，血站和医疗机构应当按照有关规定核验。
分句条件义务
-/
def check_c99da1dd989b_31 : Branch := ⟨.d, "通过用血费用核销等信息系统无法查明的", "血站和医疗机构", "按照有关规定核验", ""⟩
theorem rule_c99da1dd989b_31 (e) :
    evaluate check_c99da1dd989b_31 e = .opposed ↔ Violated check_c99da1dd989b_31 e :=
  conflict_iff _ _
example : tests check_c99da1dd989b_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第二十条（节选）　生态补偿对象未按照承诺书履行生态保护责任的，市、县级市（区）农林、水利（水务）、园林和绿化等有关部门应当责令限期整改；
分句条件义务
-/
def check_e4caa582a66f_20 : Branch := ⟨.d, "生态补偿对象未按照承诺书履行生态保护责任的", "市、县级市（区）农林、水利（水务）、园林和绿化等有关部门", "责令限期整改", ""⟩
theorem rule_e4caa582a66f_20 (e) :
    evaluate check_e4caa582a66f_20 e = .opposed ↔ Violated check_e4caa582a66f_20 e :=
  conflict_iff _ _
example : tests check_e4caa582a66f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第三十三条（节选）　住宿经营者应当优先采购可重复使用、可再生利用产品，不得在经营活动中主动提供客房一次性日用品。
义务与禁止
-/
def check_bf401be61809_33 : Branch := ⟨.db, "", "住宿经营者", "优先采购可重复使用、可再生利用产品", "在经营活动中主动提供客房一次性日用品"⟩
theorem rule_bf401be61809_33 (e) :
    evaluate check_bf401be61809_33 e = .opposed ↔ Violated check_bf401be61809_33 e :=
  conflict_iff _ _
example : tests check_bf401be61809_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第十五条（节选）　发现电梯存在严重事故隐患时，应当立即告知电梯使用单位，并向特种设备安全监督管理部门报告。
条件下的两项义务
-/
def check_e4260a4354b5_15 : Branch := ⟨.dd, "发现电梯存在严重事故隐患时", "", "立即告知电梯使用单位", "向特种设备安全监督管理部门报告"⟩
theorem rule_e4260a4354b5_15 (e) :
    evaluate check_e4260a4354b5_15 e = .opposed ↔ Violated check_e4260a4354b5_15 e :=
  conflict_iff _ _
example : tests check_e4260a4354b5_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第十八条（节选）　电梯安装、重大修理、改造完成并经监督检验合格后，施工单位应当将随机文件、技术资料、钥匙等移交给电梯使用单位，办理交付手续。
分句条件义务
-/
def check_e4260a4354b5_18 : Branch := ⟨.d, "电梯安装、重大修理、改造完成并经监督检验合格后", "施工单位", "将随机文件、技术资料、钥匙等移交给电梯使用单位，办理交付手续", ""⟩
theorem rule_e4260a4354b5_18 (e) :
    evaluate check_e4260a4354b5_18 e = .opposed ↔ Violated check_e4260a4354b5_18 e :=
  conflict_iff _ _
example : tests check_e4260a4354b5_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第三十七条（节选）　政府投资项目涉及专利权的，申请人应当对相关技术的专利权权属及稳定性进行检索、评估，并提交专利文献检索、评估报告；
条件下的两项义务
-/
def check_8b84fdd07b63_37 : Branch := ⟨.dd, "政府投资项目涉及专利权的", "申请人", "对相关技术的专利权权属及稳定性进行检索、评估", "提交专利文献检索、评估报告"⟩
theorem rule_8b84fdd07b63_37 (e) :
    evaluate check_8b84fdd07b63_37 e = .opposed ↔ Violated check_8b84fdd07b63_37 e :=
  conflict_iff _ _
example : tests check_8b84fdd07b63_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第十三条（节选）　对不听劝阻的，应当及时向公安机关报告。
分句条件义务
-/
def check_0e1e336e9ed1_13 : Branch := ⟨.d, "对不听劝阻的", "", "及时向公安机关报告", ""⟩
theorem rule_0e1e336e9ed1_13 (e) :
    evaluate check_0e1e336e9ed1_13 e = .opposed ↔ Violated check_0e1e336e9ed1_13 e :=
  conflict_iff _ _
example : tests check_0e1e336e9ed1_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第四十六条（节选）　卫生健康、民政、公安、残疾人联合会等部门和组织以及镇人民政府、街道办事处、村民委员会、居民委员会在工作中发现精神障碍患者的监护人怠于履行监护职责的，应当对其进行批评、教育，督促其履行监护职责；
分句条件义务
-/
def check_d5bf01dbb330_46 : Branch := ⟨.d, "卫生健康、民政、公安、残疾人联合会等部门和组织以及镇人民政府、街道办事处、村民委员会、居民委员会在工作中发现精神障碍患者的监护人怠于履行监护职责的", "", "对其进行批评、教育，督促其履行监护职责", ""⟩
theorem rule_d5bf01dbb330_46 (e) :
    evaluate check_d5bf01dbb330_46 e = .opposed ↔ Violated check_d5bf01dbb330_46 e :=
  conflict_iff _ _
example : tests check_d5bf01dbb330_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第十三条（节选）　轨道交通经营单位结合轨道交通工程实施综合开发的，应当依法办理规划、用地等审批手续，并与轨道交通工程一体化设计、统一实施。
条件下的两项义务
-/
def check_b805f67a0e0e_13 : Branch := ⟨.dd, "轨道交通经营单位结合轨道交通工程实施综合开发的", "", "依法办理规划、用地等审批手续", "与轨道交通工程一体化设计、统一实施"⟩
theorem rule_b805f67a0e0e_13 (e) :
    evaluate check_b805f67a0e0e_13 e = .opposed ↔ Violated check_b805f67a0e0e_13 e :=
  conflict_iff _ _
example : tests check_b805f67a0e0e_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第三十八条（节选）　强行进站、乘车或者扰乱安全检查现场秩序的，安全检查人员应当制止并报公安机关依法处理。
分句条件义务
-/
def check_b805f67a0e0e_38 : Branch := ⟨.d, "强行进站、乘车或者扰乱安全检查现场秩序的", "安全检查人员", "制止并报公安机关依法处理", ""⟩
theorem rule_b805f67a0e0e_38 (e) :
    evaluate check_b805f67a0e0e_38 e = .opposed ↔ Violated check_b805f67a0e0e_38 e :=
  conflict_iff _ _
example : tests check_b805f67a0e0e_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第八条（节选）　市、县级市人民政府采取控制机动车保有量、限制机动车使用频率的交通拥堵治理措施的，应当经同级人民代表大会常务委员会审议，并在实施三十日以前向社会公告。
条件下的两项义务
-/
def check_8c99fac24514_8 : Branch := ⟨.dd, "市、县级市人民政府采取控制机动车保有量、限制机动车使用频率的交通拥堵治理措施的", "", "经同级人民代表大会常务委员会审议", "在实施三十日以前向社会公告"⟩
theorem rule_8c99fac24514_8 (e) :
    evaluate check_8c99fac24514_8 e = .opposed ↔ Violated check_8c99fac24514_8 e :=
  conflict_iff _ _
example : tests check_8c99fac24514_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第十二条（节选）　自然资源和规划部门编制国土空间总体规划、详细规划、专项规划涉及道路交通安全的，应当开展交通专项研究，并征求公安机关交通管理部门的意见。
条件下的两项义务
-/
def check_8c99fac24514_12 : Branch := ⟨.dd, "自然资源和规划部门编制国土空间总体规划、详细规划、专项规划涉及道路交通安全的", "", "开展交通专项研究", "征求公安机关交通管理部门的意见"⟩
theorem rule_8c99fac24514_12 (e) :
    evaluate check_8c99fac24514_12 e = .opposed ↔ Violated check_8c99fac24514_12 e :=
  conflict_iff _ _
example : tests check_8c99fac24514_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第十四条（节选）　具备条件的，应当将交通技术监控设备、交通流量采集系统、交通信息发布系统等智能交通安全设备纳入主体工程同步实施，并接入公安机关交通管理部门的指挥监控系统。
条件下的两项义务
-/
def check_8c99fac24514_14 : Branch := ⟨.dd, "具备条件的", "", "将交通技术监控设备、交通流量采集系统、交通信息发布系统等智能交通安全设备纳入主体工程同步实施", "接入公安机关交通管理部门的指挥监控系统"⟩
theorem rule_8c99fac24514_14 (e) :
    evaluate check_8c99fac24514_14 e = .opposed ↔ Violated check_8c99fac24514_14 e :=
  conflict_iff _ _
example : tests check_8c99fac24514_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第十二条（节选）　客货运输驾驶员、教练员被依法吊销、注销、撤销驾驶证的，公安部门应当及时向交通运输主管部门和其所属企业通报；
分句条件义务
-/
def check_03489d847355_12 : Branch := ⟨.d, "客货运输驾驶员、教练员被依法吊销、注销、撤销驾驶证的", "公安部门", "及时向交通运输主管部门和其所属企业通报", ""⟩
theorem rule_03489d847355_12 (e) :
    evaluate check_03489d847355_12 e = .opposed ↔ Violated check_03489d847355_12 e :=
  conflict_iff _ _
example : tests check_03489d847355_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十七条（节选）　涉及历史文化名城、名镇、名村、街区的，应当执行有关法律、法规的规定，并协调好物质文化遗产保护与非物质文化遗产保护的关系。
条件下的两项义务
-/
def check_188240b1d970_17 : Branch := ⟨.dd, "涉及历史文化名城、名镇、名村、街区的", "", "执行有关法律、法规的规定", "协调好物质文化遗产保护与非物质文化遗产保护的关系"⟩
theorem rule_188240b1d970_17 (e) :
    evaluate check_188240b1d970_17 e = .opposed ↔ Violated check_188240b1d970_17 e :=
  conflict_iff _ _
example : tests check_188240b1d970_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
