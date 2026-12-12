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

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第四十五条（节选）　学校教职员工对事故负有责任的，教育行政主管部门或者其他有关部门应当给予批评教育；
分句条件义务
-/
def check_96a78d067c72_45 : Branch := ⟨.d, "学校教职员工对事故负有责任的", "教育行政主管部门或者其他有关部门", "给予批评教育", ""⟩
theorem rule_96a78d067c72_45 (e) :
    evaluate check_96a78d067c72_45 e = .opposed ↔ Violated check_96a78d067c72_45 e :=
  conflict_iff _ _
example : tests check_96a78d067c72_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十二条（节选）　市、县人民政府在编制国土空间总体规划、自然资源部门在组织编制详细规划时，应当按照人均用地不少于0.1平方米的标准，分区分级规划社区养老服务设施用地。
分句条件义务
-/
def check_e0f019f0edb5_12 : Branch := ⟨.d, "市、县人民政府在编制国土空间总体规划、自然资源部门在组织编制详细规划时", "", "按照人均用地不少于0.1平方米的标准，分区分级规划社区养老服务设施用地", ""⟩
theorem rule_e0f019f0edb5_12 (e) :
    evaluate check_e0f019f0edb5_12 e = .opposed ↔ Violated check_e0f019f0edb5_12 e :=
  conflict_iff _ _
example : tests check_e0f019f0edb5_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十四条（节选）　在审查城镇居住区建设项目设计方案时，应当就配套养老服务设施的规划设计要求征求同级民政部门意见。
分句条件义务
-/
def check_e0f019f0edb5_14 : Branch := ⟨.d, "在审查城镇居住区建设项目设计方案时", "", "就配套养老服务设施的规划设计要求征求同级民政部门意见", ""⟩
theorem rule_e0f019f0edb5_14 (e) :
    evaluate check_e0f019f0edb5_14 e = .opposed ↔ Violated check_e0f019f0edb5_14 e :=
  conflict_iff _ _
example : tests check_e0f019f0edb5_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五十三条（节选）　市、县（区）医保部门按照规定受理评估后，应当将符合条件的及时纳入医保定点管理范围，并依法依规支付参保老年人在定点医疗机构发生的医疗费用。
条件下的两项义务
-/
def check_e0f019f0edb5_53 : Branch := ⟨.dd, "市、县（区）医保部门按照规定受理评估后", "", "将符合条件的及时纳入医保定点管理范围", "依法依规支付参保老年人在定点医疗机构发生的医疗费用"⟩
theorem rule_e0f019f0edb5_53 (e) :
    evaluate check_e0f019f0edb5_53 e = .opposed ↔ Violated check_e0f019f0edb5_53 e :=
  conflict_iff _ _
example : tests check_e0f019f0edb5_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第六条（节选）　市、县（区）人民政府应当将南北两山绿化资金纳入年度财政预算，并应当随着绿化成本和绿化标准的提高逐年增加。
两项明确义务
-/
def check_c7b9dc5af577_6 : Branch := ⟨.dd, "", "市、县（区）人民政府", "将南北两山绿化资金纳入年度财政预算", "随着绿化成本和绿化标准的提高逐年增加"⟩
theorem rule_c7b9dc5af577_6 (e) :
    evaluate check_c7b9dc5af577_6 e = .opposed ↔ Violated check_c7b9dc5af577_6 e :=
  conflict_iff _ _
example : tests check_c7b9dc5af577_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第十三条（节选）　村庄规划在报送审批前，应当经村民会议或村民代表会议讨论同意。
分句条件义务
-/
def check_63e4f5ba690c_13 : Branch := ⟨.d, "村庄规划在报送审批前", "", "经村民会议或村民代表会议讨论同意", ""⟩
theorem rule_63e4f5ba690c_13 (e) :
    evaluate check_63e4f5ba690c_13 e = .opposed ↔ Violated check_63e4f5ba690c_13 e :=
  conflict_iff _ _
example : tests check_63e4f5ba690c_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第四十七条（节选）　承接取得规划许可的建设项目的，应当按照符合相关标准的施工图设计文件施工。
分句条件义务
-/
def check_63e4f5ba690c_47 : Branch := ⟨.d, "承接取得规划许可的建设项目的", "", "按照符合相关标准的施工图设计文件施工", ""⟩
theorem rule_63e4f5ba690c_47 (e) :
    evaluate check_63e4f5ba690c_47 e = .opposed ↔ Violated check_63e4f5ba690c_47 e :=
  conflict_iff _ _
example : tests check_63e4f5ba690c_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第六十三条（节选）　被监督检查的单位或者个人应当予以配合，不得阻挠和妨碍。
义务与禁止
-/
def check_63e4f5ba690c_63 : Branch := ⟨.db, "", "被监督检查的单位或者个人", "予以配合", "阻挠和妨碍"⟩
theorem rule_63e4f5ba690c_63 (e) :
    evaluate check_63e4f5ba690c_63 e = .opposed ↔ Violated check_63e4f5ba690c_63 e :=
  conflict_iff _ _
example : tests check_63e4f5ba690c_63 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第十二条（节选）　新建居住小区确定建设公共汽车客运设施的，应当在土地出让条件中明确相关责任，并不得擅自变更；
条件下的义务与禁止
-/
def check_22902c37acd9_12 : Branch := ⟨.db, "新建居住小区确定建设公共汽车客运设施的", "", "在土地出让条件中明确相关责任", "擅自变更"⟩
theorem rule_22902c37acd9_12 (e) :
    evaluate check_22902c37acd9_12 e = .opposed ↔ Violated check_22902c37acd9_12 e :=
  conflict_iff _ _
example : tests check_22902c37acd9_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第十三条（节选）　新建、改建或者扩建城市道路时，规划建设行政主管部门应当按照规划要求和技术规范，同步规划、建设公交专用车道、港湾式停靠站等公共汽车客运设施并应有明确标识。
分句条件义务
-/
def check_22902c37acd9_13 : Branch := ⟨.d, "新建、改建或者扩建城市道路时", "规划建设行政主管部门", "按照规划要求和技术规范，同步规划、建设公交专用车道、港湾式停靠站等公共汽车客运设施并应有明确标识", ""⟩
theorem rule_22902c37acd9_13 (e) :
    evaluate check_22902c37acd9_13 e = .opposed ↔ Violated check_22902c37acd9_13 e :=
  conflict_iff _ _
example : tests check_22902c37acd9_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第七十一条（节选）　在接到投诉举报后，应当及时做出处理，并将处理情况告知投诉举报人。
条件下的两项义务
-/
def check_8329ec8dcfcf_71 : Branch := ⟨.dd, "在接到投诉举报后", "", "及时做出处理", "将处理情况告知投诉举报人"⟩
theorem rule_8329ec8dcfcf_71 (e) :
    evaluate check_8329ec8dcfcf_71 e = .opposed ↔ Violated check_8329ec8dcfcf_71 e :=
  conflict_iff _ _
example : tests check_8329ec8dcfcf_71 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第九条（节选）　新建、扩建、改建、拆除工程开工前，建设单位应当按规定到城市市容环境卫生主管部门办理建筑垃圾处置核准手续，并按要求及时处置。
条件下的两项义务
-/
def check_1fa8fa7fea79_9 : Branch := ⟨.dd, "新建、扩建、改建、拆除工程开工前", "建设单位", "按规定到城市市容环境卫生主管部门办理建筑垃圾处置核准手续", "按要求及时处置"⟩
theorem rule_1fa8fa7fea79_9 (e) :
    evaluate check_1fa8fa7fea79_9 e = .opposed ↔ Violated check_1fa8fa7fea79_9 e :=
  conflict_iff _ _
example : tests check_1fa8fa7fea79_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第十四条（节选）　未达到国家生态环境质量标准时，市人民政府应当依法编制本市大气环境质量限期达标规划，市、县（区）人民政府共同负责做好大气环境质量限期达标规划的落实工作并承担相应责任。
分句条件义务
-/
def check_50618bb65177_14 : Branch := ⟨.d, "未达到国家生态环境质量标准时", "市人民政府", "依法编制本市大气环境质量限期达标规划，市、县（区）人民政府共同负责做好大气环境质量限期达标规划的落实工作并承担相应责任", ""⟩
theorem rule_50618bb65177_14 (e) :
    evaluate check_50618bb65177_14 e = .opposed ↔ Violated check_50618bb65177_14 e :=
  conflict_iff _ _
example : tests check_50618bb65177_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第二十条（节选）　行驶里程未达到六十万千米但使用年限达到八年时，应当退出网约车经营。
分句条件义务
-/
def check_b5f79c8eeb78_20 : Branch := ⟨.d, "行驶里程未达到六十万千米但使用年限达到八年时", "", "退出网约车经营", ""⟩
theorem rule_b5f79c8eeb78_20 (e) :
    evaluate check_b5f79c8eeb78_20 e = .opposed ↔ Violated check_b5f79c8eeb78_20 e :=
  conflict_iff _ _
example : tests check_b5f79c8eeb78_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第二十六条（节选）　客运出租汽车驾驶员注册有效期届满需继续从事出租汽车客运服务的，应当在有效期届满三十日前，向市、县（区）交通运输主管部门申请延续注册。
分句条件义务
-/
def check_b5f79c8eeb78_26 : Branch := ⟨.d, "客运出租汽车驾驶员注册有效期届满需继续从事出租汽车客运服务的", "", "在有效期届满三十日前，向市、县（区）交通运输主管部门申请延续注册", ""⟩
theorem rule_b5f79c8eeb78_26 (e) :
    evaluate check_b5f79c8eeb78_26 e = .opposed ↔ Violated check_b5f79c8eeb78_26 e :=
  conflict_iff _ _
example : tests check_b5f79c8eeb78_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第二十六条（节选）　管线入廊后，管线单位应当自行拆除废弃的管线及其附属设施；
分句条件义务
-/
def check_2d08586e9de8_26 : Branch := ⟨.d, "管线入廊后", "管线单位", "自行拆除废弃的管线及其附属设施", ""⟩
theorem rule_2d08586e9de8_26 (e) :
    evaluate check_2d08586e9de8_26 e = .opposed ↔ Violated check_2d08586e9de8_26 e :=
  conflict_iff _ _
example : tests check_2d08586e9de8_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第三十二条（节选）　需要移动位置、扩大面积、延长时间的，应当提前办理变更审批手续；
分句条件义务
-/
def check_2d08586e9de8_32 : Branch := ⟨.d, "需要移动位置、扩大面积、延长时间的", "", "提前办理变更审批手续", ""⟩
theorem rule_2d08586e9de8_32 (e) :
    evaluate check_2d08586e9de8_32 e = .opposed ↔ Violated check_2d08586e9de8_32 e :=
  conflict_iff _ _
example : tests check_2d08586e9de8_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第三十九条（节选）　任何单位和个人不得在桥下空间存放易燃、易爆、危险化学品，不得使用燃气罐、明火以及从事其他可能危及桥梁安全的行为。
两项禁止
-/
def check_2d08586e9de8_39 : Branch := ⟨.bb, "", "任何单位和个人", "在桥下空间存放易燃、易爆、危险化学品", "使用燃气罐、明火以及从事其他可能危及桥梁安全的行为"⟩
theorem rule_2d08586e9de8_39 (e) :
    evaluate check_2d08586e9de8_39 e = .opposed ↔ Violated check_2d08586e9de8_39 e :=
  conflict_iff _ _
example : tests check_2d08586e9de8_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第六条（节选）　未经许可，任何单位和个人不得生产、经营、储存、运输烟花爆竹，不得举办焰火晚会以及其他大型焰火燃放活动。
条件下的两项禁止
-/
def check_ce5c991bd739_6 : Branch := ⟨.bb, "未经许可", "任何单位和个人", "生产、经营、储存、运输烟花爆竹", "举办焰火晚会以及其他大型焰火燃放活动"⟩
theorem rule_ce5c991bd739_6 (e) :
    evaluate check_ce5c991bd739_6 e = .opposed ↔ Violated check_ce5c991bd739_6 e :=
  conflict_iff _ _
example : tests check_ce5c991bd739_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第十四条（节选）　从事烟花爆竹批发的企业在限制燃放区域允许经营燃放烟花爆竹期限届满后，应当及时回收并妥善处理临时零售经营者未销售的烟花爆竹，不得以任何理由拒绝回收。
条件下的义务与禁止
-/
def check_ce5c991bd739_14 : Branch := ⟨.db, "从事烟花爆竹批发的企业在限制燃放区域允许经营燃放烟花爆竹期限届满后", "", "及时回收并妥善处理临时零售经营者未销售的烟花爆竹", "以任何理由拒绝回收"⟩
theorem rule_ce5c991bd739_14 (e) :
    evaluate check_ce5c991bd739_14 e = .opposed ↔ Violated check_ce5c991bd739_14 e :=
  conflict_iff _ _
example : tests check_ce5c991bd739_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第二十四条（节选）　燃放烟花爆竹的，应当从具有烟花爆竹经营（零售）许可证的网点购买，并应当按照文明、安全方式燃放。
条件下的两项义务
-/
def check_ce5c991bd739_24 : Branch := ⟨.dd, "燃放烟花爆竹的", "", "从具有烟花爆竹经营（零售）许可证的网点购买", "按照文明、安全方式燃放"⟩
theorem rule_ce5c991bd739_24 (e) :
    evaluate check_ce5c991bd739_24 e = .opposed ↔ Violated check_ce5c991bd739_24 e :=
  conflict_iff _ _
example : tests check_ce5c991bd739_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第十一条（节选）　本市新区建设和旧区改造时，应当按照城乡规划和燃气发展规划，配套建设燃气设施或者预留燃气设施建设用地。
分句条件义务
-/
def check_5e104a6dae02_11 : Branch := ⟨.d, "本市新区建设和旧区改造时", "", "按照城乡规划和燃气发展规划，配套建设燃气设施或者预留燃气设施建设用地", ""⟩
theorem rule_5e104a6dae02_11 (e) :
    evaluate check_5e104a6dae02_11 e = .opposed ↔ Violated check_5e104a6dae02_11 e :=
  conflict_iff _ _
example : tests check_5e104a6dae02_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第十八条（节选）　业主为法人或者非法人组织的，应当是其书面授权的自然人代表；
分句条件义务
-/
def check_1688784fbd3c_18 : Branch := ⟨.d, "业主为法人或者非法人组织的", "", "是其书面授权的自然人代表", ""⟩
theorem rule_1688784fbd3c_18 (e) :
    evaluate check_1688784fbd3c_18 e = .opposed ↔ Violated check_1688784fbd3c_18 e :=
  conflict_iff _ _
example : tests check_1688784fbd3c_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第五十条（节选）　物业交付使用前，建设单位应当依照前期物业服务合同的约定向物业服务人支付物业服务费；
分句条件义务
-/
def check_1688784fbd3c_50 : Branch := ⟨.d, "物业交付使用前", "建设单位", "依照前期物业服务合同的约定向物业服务人支付物业服务费", ""⟩
theorem rule_1688784fbd3c_50 (e) :
    evaluate check_1688784fbd3c_50 e = .opposed ↔ Violated check_1688784fbd3c_50 e :=
  conflict_iff _ _
example : tests check_1688784fbd3c_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第五十一条（节选）　由业主委员会自行管理的，应当以业主委员会名义开设账户，不得以任何个人或者其他组织名义进行管理。
条件下的义务与禁止
-/
def check_1688784fbd3c_51 : Branch := ⟨.db, "由业主委员会自行管理的", "", "以业主委员会名义开设账户", "以任何个人或者其他组织名义进行管理"⟩
theorem rule_1688784fbd3c_51 (e) :
    evaluate check_1688784fbd3c_51 e = .opposed ↔ Violated check_1688784fbd3c_51 e :=
  conflict_iff _ _
example : tests check_1688784fbd3c_51 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六十条（节选）　属于其他部门和单位职责的，应当及时转交有关部门和单位并告知投诉人。
分句条件义务
-/
def check_1688784fbd3c_60 : Branch := ⟨.d, "属于其他部门和单位职责的", "", "及时转交有关部门和单位并告知投诉人", ""⟩
theorem rule_1688784fbd3c_60 (e) :
    evaluate check_1688784fbd3c_60 e = .opposed ↔ Violated check_1688784fbd3c_60 e :=
  conflict_iff _ _
example : tests check_1688784fbd3c_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六十八条（节选）　专业单位不得强制物业服务人代收有关费用，不得因物业服务人拒绝代收而停止提供服务。
两项禁止
-/
def check_1688784fbd3c_68 : Branch := ⟨.bb, "", "专业单位", "强制物业服务人代收有关费用", "因物业服务人拒绝代收而停止提供服务"⟩
theorem rule_1688784fbd3c_68 (e) :
    evaluate check_1688784fbd3c_68 e = .opposed ↔ Violated check_1688784fbd3c_68 e :=
  conflict_iff _ _
example : tests check_1688784fbd3c_68 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十四条（节选）　情况紧急的，应当立即组织群众开展自救与互救等先期处置工作。
分句条件义务
-/
def check_a6cc13ee45bf_24 : Branch := ⟨.d, "情况紧急的", "", "立即组织群众开展自救与互救等先期处置工作", ""⟩
theorem rule_a6cc13ee45bf_24 (e) :
    evaluate check_a6cc13ee45bf_24 e = .opposed ↔ Violated check_a6cc13ee45bf_24 e :=
  conflict_iff _ _
example : tests check_a6cc13ee45bf_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二十一条（节选）　在航道进行养护疏浚、清淤清障、打捞作业的，不得污染周围环境，不得将废弃物弃置在航道及河道两侧。
条件下的两项禁止
-/
def check_4f5ac9f18c67_21 : Branch := ⟨.bb, "在航道进行养护疏浚、清淤清障、打捞作业的", "", "污染周围环境", "将废弃物弃置在航道及河道两侧"⟩
theorem rule_4f5ac9f18c67_21 (e) :
    evaluate check_4f5ac9f18c67_21 e = .opposed ↔ Violated check_4f5ac9f18c67_21 e :=
  conflict_iff _ _
example : tests check_4f5ac9f18c67_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二十六条（节选）　在通航水域或者港口码头岸线上设置趸船等浮动设施的，应当报市交通运输主管部门批准；
分句条件义务
-/
def check_4f5ac9f18c67_26 : Branch := ⟨.d, "在通航水域或者港口码头岸线上设置趸船等浮动设施的", "", "报市交通运输主管部门批准", ""⟩
theorem rule_4f5ac9f18c67_26 (e) :
    evaluate check_4f5ac9f18c67_26 e = .opposed ↔ Violated check_4f5ac9f18c67_26 e :=
  conflict_iff _ _
example : tests check_4f5ac9f18c67_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第二十二条（节选）　内包装破损、标示不清、超过有效期的，不得使用。
分句条件禁止
-/
def check_42fd2c4c8f83_22 : Branch := ⟨.b, "内包装破损、标示不清、超过有效期的", "", "使用", ""⟩
theorem rule_42fd2c4c8f83_22 (e) :
    evaluate check_42fd2c4c8f83_22 e = .opposed ↔ Violated check_42fd2c4c8f83_22 e :=
  conflict_iff _ _
example : tests check_42fd2c4c8f83_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第二十四条（节选）　使用过的，应当按照国家有关规定销毁，并作记录。
条件下的两项义务
-/
def check_42fd2c4c8f83_24 : Branch := ⟨.dd, "使用过的", "", "按照国家有关规定销毁", "作记录"⟩
theorem rule_42fd2c4c8f83_24 (e) :
    evaluate check_42fd2c4c8f83_24 e = .opposed ↔ Violated check_42fd2c4c8f83_24 e :=
  conflict_iff _ _
example : tests check_42fd2c4c8f83_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第十九条（节选）　因轨道交通建设需要占用、拆除、报废人防工程的，应当按照人防工程占用、拆除、报废的审批程序办理相关手续，费用由轨道交通建设单位承担。
分句条件义务
-/
def check_2472ad7ec116_19 : Branch := ⟨.d, "因轨道交通建设需要占用、拆除、报废人防工程的", "", "按照人防工程占用、拆除、报废的审批程序办理相关手续，费用由轨道交通建设单位承担", ""⟩
theorem rule_2472ad7ec116_19 (e) :
    evaluate check_2472ad7ec116_19 e = .opposed ↔ Violated check_2472ad7ec116_19 e :=
  conflict_iff _ _
example : tests check_2472ad7ec116_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第二十七条（节选）　住房和城乡建设、交通运输、应急管理等主管部门接到有关危及或者可能危及轨道交通安全行为的报告后，应当及时组织有关部门调查处理；
分句条件义务
-/
def check_2472ad7ec116_27 : Branch := ⟨.d, "住房和城乡建设、交通运输、应急管理等主管部门接到有关危及或者可能危及轨道交通安全行为的报告后", "", "及时组织有关部门调查处理", ""⟩
theorem rule_2472ad7ec116_27 (e) :
    evaluate check_2472ad7ec116_27 e = .opposed ↔ Violated check_2472ad7ec116_27 e :=
  conflict_iff _ _
example : tests check_2472ad7ec116_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第四十五条（节选）　无正当理由不接受安全检查的，安全检查人员应当拒绝其进站乘车；
分句条件义务
-/
def check_2472ad7ec116_45 : Branch := ⟨.d, "无正当理由不接受安全检查的", "安全检查人员", "拒绝其进站乘车", ""⟩
theorem rule_2472ad7ec116_45 (e) :
    evaluate check_2472ad7ec116_45 e = .opposed ↔ Violated check_2472ad7ec116_45 e :=
  conflict_iff _ _
example : tests check_2472ad7ec116_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第十一条（节选）　机动车在城市道路上发生故障的，驾驶人应当将机动车移至不妨碍交通的地方停放或者就近驶离城市快速道路；
分句条件义务
-/
def check_8e6dd975685d_11 : Branch := ⟨.d, "机动车在城市道路上发生故障的", "驾驶人", "将机动车移至不妨碍交通的地方停放或者就近驶离城市快速道路", ""⟩
theorem rule_8e6dd975685d_11 (e) :
    evaluate check_8e6dd975685d_11 e = .opposed ↔ Violated check_8e6dd975685d_11 e :=
  conflict_iff _ _
example : tests check_8e6dd975685d_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第二十三条（节选）　共享自行车运营单位应当按照城市管理部门划定的共享自行车停放区域设置电子围栏，不得擅自设置、变更停放区域或者电子围栏。
义务与禁止
-/
def check_8e6dd975685d_23 : Branch := ⟨.db, "", "共享自行车运营单位", "按照城市管理部门划定的共享自行车停放区域设置电子围栏", "擅自设置、变更停放区域或者电子围栏"⟩
theorem rule_8e6dd975685d_23 (e) :
    evaluate check_8e6dd975685d_23 e = .opposed ↔ Violated check_8e6dd975685d_23 e :=
  conflict_iff _ _
example : tests check_8e6dd975685d_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第三十三条（节选）　道路施工需要车辆绕行的，施工单位应当在进入该作业路段路口的显著位置，设置清晰、醒目的车辆分流引导标志。
分句条件义务
-/
def check_8e6dd975685d_33 : Branch := ⟨.d, "道路施工需要车辆绕行的", "施工单位", "在进入该作业路段路口的显著位置，设置清晰、醒目的车辆分流引导标志", ""⟩
theorem rule_8e6dd975685d_33 (e) :
    evaluate check_8e6dd975685d_33 e = .opposed ↔ Violated check_8e6dd975685d_33 e :=
  conflict_iff _ _
example : tests check_8e6dd975685d_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第五十条（节选）　有关部门接到投诉、举报后，应当依法及时处理，并对投诉、举报人的个人信息保密。
条件下的两项义务
-/
def check_e5b7f3e671d2_50 : Branch := ⟨.dd, "有关部门接到投诉、举报后", "", "依法及时处理", "对投诉、举报人的个人信息保密"⟩
theorem rule_e5b7f3e671d2_50 (e) :
    evaluate check_e5b7f3e671d2_50 e = .opposed ↔ Violated check_e5b7f3e671d2_50 e :=
  conflict_iff _ _
example : tests check_e5b7f3e671d2_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第十八条（节选）　造成损害的，必须采取补救措施。
分句条件义务
-/
def check_0f0b676b9184_18 : Branch := ⟨.d, "造成损害的", "", "采取补救措施", ""⟩
theorem rule_0f0b676b9184_18 (e) :
    evaluate check_0f0b676b9184_18 e = .opposed ↔ Violated check_0f0b676b9184_18 e :=
  conflict_iff _ _
example : tests check_0f0b676b9184_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
