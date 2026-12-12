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

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第二十一条（节选）　已经发布招展信息、会展活动广告和宣传信息的，举办单位不得随意变更会展活动名称、主题、范围、时间、地点等事项或者取消会展活动；
分句条件禁止
-/
def check_b283db976a91_21 : Branch := ⟨.b, "已经发布招展信息、会展活动广告和宣传信息的", "举办单位", "随意变更会展活动名称、主题、范围、时间、地点等事项或者取消会展活动", ""⟩
theorem rule_b283db976a91_21 (e) :
    evaluate check_b283db976a91_21 e = .opposed ↔ Violated check_b283db976a91_21 e :=
  conflict_iff _ _
example : tests check_b283db976a91_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第二十六条（节选）　会展活动期间发生突发事件的，举办单位应当立即启动应急预案，并依法向会展活动举办地县（市、区）人民政府报告。
条件下的两项义务
-/
def check_b283db976a91_26 : Branch := ⟨.dd, "会展活动期间发生突发事件的", "举办单位", "立即启动应急预案", "依法向会展活动举办地县（市、区）人民政府报告"⟩
theorem rule_b283db976a91_26 (e) :
    evaluate check_b283db976a91_26 e = .opposed ↔ Violated check_b283db976a91_26 e :=
  conflict_iff _ _
example : tests check_b283db976a91_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第二十一条（节选）　安装机械式停车设备的，应当符合相关要求和技术标准，不得影响消防安全、通行安全和建筑物的结构安全。
条件下的义务与禁止
-/
def check_22daafd5699d_21 : Branch := ⟨.db, "安装机械式停车设备的", "", "符合相关要求和技术标准", "影响消防安全、通行安全和建筑物的结构安全"⟩
theorem rule_22daafd5699d_21 (e) :
    evaluate check_22daafd5699d_21 e = .opposed ↔ Violated check_22daafd5699d_21 e :=
  conflict_iff _ _
example : tests check_22daafd5699d_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第二十六条（节选）　业主要求承租停车位、车库的，建设单位不得只售不租。
分句条件禁止
-/
def check_22daafd5699d_26 : Branch := ⟨.b, "业主要求承租停车位、车库的", "建设单位", "只售不租", ""⟩
theorem rule_22daafd5699d_26 (e) :
    evaluate check_22daafd5699d_26 e = .opposed ↔ Violated check_22daafd5699d_26 e :=
  conflict_iff _ _
example : tests check_22daafd5699d_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第八条（节选）　因公共利益确需修改的，应当按照原审批程序报批。
分句条件义务
-/
def check_53f630ee850d_8 : Branch := ⟨.d, "因公共利益确需修改的", "", "按照原审批程序报批", ""⟩
theorem rule_53f630ee850d_8 (e) :
    evaluate check_53f630ee850d_8 e = .opposed ↔ Violated check_53f630ee850d_8 e :=
  conflict_iff _ _
example : tests check_53f630ee850d_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第二十五条（节选）　市、县（区）人民政府应当按时足额向公益林林权权利人发放经济补偿费，不得克扣、挪用。
义务与禁止
-/
def check_849f0217b32c_25 : Branch := ⟨.db, "", "市、县（区）人民政府", "按时足额向公益林林权权利人发放经济补偿费", "克扣、挪用"⟩
theorem rule_849f0217b32c_25 (e) :
    evaluate check_849f0217b32c_25 e = .opposed ↔ Violated check_849f0217b32c_25 e :=
  conflict_iff _ _
example : tests check_849f0217b32c_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第九条（节选）　从事巡游车客运经营的，应当具备企业法人资格，并依法取得巡游车客运经营权。
条件下的两项义务
-/
def check_402b60b11e76_9 : Branch := ⟨.dd, "从事巡游车客运经营的", "", "具备企业法人资格", "依法取得巡游车客运经营权"⟩
theorem rule_402b60b11e76_9 (e) :
    evaluate check_402b60b11e76_9 e = .opposed ↔ Violated check_402b60b11e76_9 e :=
  conflict_iff _ _
example : tests check_402b60b11e76_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第二十二条（节选）　确需绕道行驶的，应当向乘客说明，不得擅自绕道行驶；
条件下的义务与禁止
-/
def check_402b60b11e76_22 : Branch := ⟨.db, "确需绕道行驶的", "", "向乘客说明", "擅自绕道行驶"⟩
theorem rule_402b60b11e76_22 (e) :
    evaluate check_402b60b11e76_22 e = .opposed ↔ Violated check_402b60b11e76_22 e :=
  conflict_iff _ _
example : tests check_402b60b11e76_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第三十三条（节选）　计程计价设备检定有效期满或者失准时，应当暂停载客，并及时检定、维修。
条件下的两项义务
-/
def check_402b60b11e76_33 : Branch := ⟨.dd, "计程计价设备检定有效期满或者失准时", "", "暂停载客", "及时检定、维修"⟩
theorem rule_402b60b11e76_33 (e) :
    evaluate check_402b60b11e76_33 e = .opposed ↔ Violated check_402b60b11e76_33 e :=
  conflict_iff _ _
example : tests check_402b60b11e76_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第十七条（节选）　确需修改的，应当按照规定的权限和程序进行。
分句条件义务
-/
def check_341b2698eb44_17 : Branch := ⟨.d, "确需修改的", "", "按照规定的权限和程序进行", ""⟩
theorem rule_341b2698eb44_17 (e) :
    evaluate check_341b2698eb44_17 e = .opposed ↔ Violated check_341b2698eb44_17 e :=
  conflict_iff _ _
example : tests check_341b2698eb44_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第二十条（节选）　管线单位在管廊内进行管线变更的，应当征求管廊运营单位意见；
分句条件义务
-/
def check_a61a62e2ed06_20 : Branch := ⟨.d, "管线单位在管廊内进行管线变更的", "", "征求管廊运营单位意见", ""⟩
theorem rule_a61a62e2ed06_20 (e) :
    evaluate check_a61a62e2ed06_20 e = .opposed ↔ Violated check_a61a62e2ed06_20 e :=
  conflict_iff _ _
example : tests check_a61a62e2ed06_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第十九条（节选）　因技术原因或者地下管位限制等其他特殊原因无法埋地敷设的，应当隐蔽设置。
分句条件义务
-/
def check_51533e75f860_19 : Branch := ⟨.d, "因技术原因或者地下管位限制等其他特殊原因无法埋地敷设的", "", "隐蔽设置", ""⟩
theorem rule_51533e75f860_19 (e) :
    evaluate check_51533e75f860_19 e = .opposed ↔ Violated check_51533e75f860_19 e :=
  conflict_iff _ _
example : tests check_51533e75f860_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第十三条（节选）　自检能力达不到国家规定要求的，应当委托有资质的水质检测机构进行检测。
分句条件义务
-/
def check_517714ca337b_13 : Branch := ⟨.d, "自检能力达不到国家规定要求的", "", "委托有资质的水质检测机构进行检测", ""⟩
theorem rule_517714ca337b_13 (e) :
    evaluate check_517714ca337b_13 e = .opposed ↔ Violated check_517714ca337b_13 e :=
  conflict_iff _ _
example : tests check_517714ca337b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第十六条（节选）　因维修城市供水设施影响市政、园林等相关设施的，城市供水企业应当按照规定向有关部门办理手续；
分句条件义务
-/
def check_517714ca337b_16 : Branch := ⟨.d, "因维修城市供水设施影响市政、园林等相关设施的", "城市供水企业", "按照规定向有关部门办理手续", ""⟩
theorem rule_517714ca337b_16 (e) :
    evaluate check_517714ca337b_16 e = .opposed ↔ Violated check_517714ca337b_16 e :=
  conflict_iff _ _
example : tests check_517714ca337b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第十三条（节选）　因结合建设给其利益造成损失的，城市轨道交通建设单位应当依法予以补偿或者赔偿。
分句条件义务
-/
def check_809b243de5be_13 : Branch := ⟨.d, "因结合建设给其利益造成损失的", "城市轨道交通建设单位", "依法予以补偿或者赔偿", ""⟩
theorem rule_809b243de5be_13 (e) :
    evaluate check_809b243de5be_13 e = .opposed ↔ Violated check_809b243de5be_13 e :=
  conflict_iff _ _
example : tests check_809b243de5be_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第十六条（节选）　需要使用管廊（线）、人防工程及其他建（构）筑物、设施档案资料的，相关部门、产权单位、测绘（勘测）单位、工程档案管理机构应当依法提供；
分句条件义务
-/
def check_809b243de5be_16 : Branch := ⟨.d, "需要使用管廊（线）、人防工程及其他建（构）筑物、设施档案资料的", "相关部门、产权单位、测绘（勘测）单位、工程档案管理机构", "依法提供", ""⟩
theorem rule_809b243de5be_16 (e) :
    evaluate check_809b243de5be_16 e = .opposed ↔ Violated check_809b243de5be_16 e :=
  conflict_iff _ _
example : tests check_809b243de5be_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第三十五条（节选）　确需关闭的，应当征得城市轨道交通运营单位同意，并提前向社会公告。
条件下的两项义务
-/
def check_809b243de5be_35 : Branch := ⟨.dd, "确需关闭的", "", "征得城市轨道交通运营单位同意", "提前向社会公告"⟩
theorem rule_809b243de5be_35 (e) :
    evaluate check_809b243de5be_35 e = .opposed ↔ Violated check_809b243de5be_35 e :=
  conflict_iff _ _
example : tests check_809b243de5be_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第九条（节选）　已建成住宅的阳台、露台排水管道未接入住宅小区内部污水管网的，城镇排水主管部门应当制定改造或者整治计划并逐步实施。
分句条件义务
-/
def check_67da9d6cf326_9 : Branch := ⟨.d, "已建成住宅的阳台、露台排水管道未接入住宅小区内部污水管网的", "城镇排水主管部门", "制定改造或者整治计划并逐步实施", ""⟩
theorem rule_67da9d6cf326_9 (e) :
    evaluate check_67da9d6cf326_9 e = .opposed ↔ Violated check_67da9d6cf326_9 e :=
  conflict_iff _ _
example : tests check_67da9d6cf326_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第十四条（节选）　集中收集运输粪水粪渣的单位或者个人应当将粪水粪渣排入指定的城镇排水与污水处理设施，不得任意倾倒、排放。
义务与禁止
-/
def check_67da9d6cf326_14 : Branch := ⟨.db, "", "集中收集运输粪水粪渣的单位或者个人", "将粪水粪渣排入指定的城镇排水与污水处理设施", "任意倾倒、排放"⟩
theorem rule_67da9d6cf326_14 (e) :
    evaluate check_67da9d6cf326_14 e = .opposed ↔ Violated check_67da9d6cf326_14 e :=
  conflict_iff _ _
example : tests check_67da9d6cf326_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第十七条（节选）　任何单位和个人不得损毁或者擅自关闭、移动、拆除、闲置在线监测系统或者设备，不得篡改、伪造、瞒报监控数据。
两项禁止
-/
def check_67da9d6cf326_17 : Branch := ⟨.bb, "", "任何单位和个人", "损毁或者擅自关闭、移动、拆除、闲置在线监测系统或者设备", "篡改、伪造、瞒报监控数据"⟩
theorem rule_67da9d6cf326_17 (e) :
    evaluate check_67da9d6cf326_17 e = .opposed ↔ Violated check_67da9d6cf326_17 e :=
  conflict_iff _ _
example : tests check_67da9d6cf326_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第十一条（节选）　已经建成的，应当逐步改造或者拆除。
分句条件义务
-/
def check_73f5c7c48a90_11 : Branch := ⟨.d, "已经建成的", "", "逐步改造或者拆除", ""⟩
theorem rule_73f5c7c48a90_11 (e) :
    evaluate check_73f5c7c48a90_11 e = .opposed ↔ Violated check_73f5c7c48a90_11 e :=
  conflict_iff _ _
example : tests check_73f5c7c48a90_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第七条（节选）　医疗机构应当及时组织救治，不得以任何理由推诿、拒绝或者拖延治疗。
义务与禁止
-/
def check_d3a0b07802f0_7 : Branch := ⟨.db, "", "医疗机构", "及时组织救治", "以任何理由推诿、拒绝或者拖延治疗"⟩
theorem rule_d3a0b07802f0_7 (e) :
    evaluate check_d3a0b07802f0_7 e = .opposed ↔ Violated check_d3a0b07802f0_7 e :=
  conflict_iff _ _
example : tests check_d3a0b07802f0_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第十条（节选）　委托城市公共供水企业运行、维护和管理的，应当签订委托合同，并按照约定将二次供水设施的项目档案和图文资料移交城市公共供水企业。
条件下的两项义务
-/
def check_add27807f3fc_10 : Branch := ⟨.dd, "委托城市公共供水企业运行、维护和管理的", "", "签订委托合同", "按照约定将二次供水设施的项目档案和图文资料移交城市公共供水企业"⟩
theorem rule_add27807f3fc_10 (e) :
    evaluate check_add27807f3fc_10 e = .opposed ↔ Violated check_add27807f3fc_10 e :=
  conflict_iff _ _
example : tests check_add27807f3fc_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第十二条（节选）　任何单位或个人需要在城市道路上修建车辆出入道口的，应当经市规划部门和市政主管部门同意，并向市政主管部门缴纳挖掘修复费。
条件下的两项义务
-/
def check_8307063fe04e_12 : Branch := ⟨.dd, "任何单位或个人需要在城市道路上修建车辆出入道口的", "", "经市规划部门和市政主管部门同意", "向市政主管部门缴纳挖掘修复费"⟩
theorem rule_8307063fe04e_12 (e) :
    evaluate check_8307063fe04e_12 e = .opposed ↔ Violated check_8307063fe04e_12 e :=
  conflict_iff _ _
example : tests check_8307063fe04e_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第九条（节选）　志愿服务组织和志愿服务团队使用本组织或者本团队志愿服务标志的，不得违反法律、法规的规定，不得违背公序良俗。
条件下的两项禁止
-/
def check_7f8e15064049_9 : Branch := ⟨.bb, "志愿服务组织和志愿服务团队使用本组织或者本团队志愿服务标志的", "", "违反法律、法规的规定", "违背公序良俗"⟩
theorem rule_7f8e15064049_9 (e) :
    evaluate check_7f8e15064049_9 e = .opposed ↔ Violated check_7f8e15064049_9 e :=
  conflict_iff _ _
example : tests check_7f8e15064049_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第十三条（节选）　超过三个月的，应当采取绿化、铺装等防尘措施。
分句条件义务
-/
def check_24ad716a342c_13 : Branch := ⟨.d, "超过三个月的", "", "采取绿化、铺装等防尘措施", ""⟩
theorem rule_24ad716a342c_13 (e) :
    evaluate check_24ad716a342c_13 e = .opposed ↔ Violated check_24ad716a342c_13 e :=
  conflict_iff _ _
example : tests check_24ad716a342c_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第九条（节选）　编制镇规划、乡规划和村庄规划涉及昆仑关及其保护控制区、昆仑关战役遗址群的，应当征求昆仑关管理机构的意见，并与昆仑关有关规划相衔接。
条件下的两项义务
-/
def check_7ffb79c0b015_9 : Branch := ⟨.dd, "编制镇规划、乡规划和村庄规划涉及昆仑关及其保护控制区、昆仑关战役遗址群的", "", "征求昆仑关管理机构的意见", "与昆仑关有关规划相衔接"⟩
theorem rule_7ffb79c0b015_9 (e) :
    evaluate check_7ffb79c0b015_9 e = .opposed ↔ Violated check_7ffb79c0b015_9 e :=
  conflict_iff _ _
example : tests check_7ffb79c0b015_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第二十四条（节选）　治理后仍不符合控制区保护要求的，应当逐步迁出。
分句条件义务
-/
def check_7ffb79c0b015_24 : Branch := ⟨.d, "治理后仍不符合控制区保护要求的", "", "逐步迁出", ""⟩
theorem rule_7ffb79c0b015_24 (e) :
    evaluate check_7ffb79c0b015_24 e = .opposed ↔ Violated check_7ffb79c0b015_24 e :=
  conflict_iff _ _
example : tests check_7ffb79c0b015_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第十条（节选）　生产建设项目停建缓建或者停工停产的，生产建设单位应当对已经形成的土地裸露面、废弃的砂、石、土、矸石、尾矿、废渣等采取覆盖、拦挡、坡面防护、防洪排导等水土保持措施，消除水土流失隐患和危害。
分句条件义务
-/
def check_760497c8118b_10 : Branch := ⟨.d, "生产建设项目停建缓建或者停工停产的", "生产建设单位", "对已经形成的土地裸露面、废弃的砂、石、土、矸石、尾矿、废渣等采取覆盖、拦挡、坡面防护、防洪排导等水土保持措施，消除水土流失隐患和危害", ""⟩
theorem rule_760497c8118b_10 (e) :
    evaluate check_760497c8118b_10 e = .opposed ↔ Violated check_760497c8118b_10 e :=
  conflict_iff _ _
example : tests check_760497c8118b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第十八条（节选）　发现安全隐患的，应当向水库管理机构或者水库所有人提出整改意见；
分句条件义务
-/
def check_1577178cee66_18 : Branch := ⟨.d, "发现安全隐患的", "", "向水库管理机构或者水库所有人提出整改意见", ""⟩
theorem rule_1577178cee66_18 (e) :
    evaluate check_1577178cee66_18 e = .opposed ↔ Violated check_1577178cee66_18 e :=
  conflict_iff _ _
example : tests check_1577178cee66_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第四条（节选）　燃气设施建设工程的施工图设计文件未经审查合格的，不得使用；
分句条件禁止
-/
def check_03e98c852a3e_4 : Branch := ⟨.b, "燃气设施建设工程的施工图设计文件未经审查合格的", "", "使用", ""⟩
theorem rule_03e98c852a3e_4 (e) :
    evaluate check_03e98c852a3e_4 e = .opposed ↔ Violated check_03e98c852a3e_4 e :=
  conflict_iff _ _
example : tests check_03e98c852a3e_4 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第三十四条（节选）　单位和个人应当分类投放生活垃圾，不得随意抛弃、倾倒、堆放生活垃圾。
义务与禁止
-/
def check_5c3f6b84805c_34 : Branch := ⟨.db, "", "单位和个人", "分类投放生活垃圾", "随意抛弃、倾倒、堆放生活垃圾"⟩
theorem rule_5c3f6b84805c_34 (e) :
    evaluate check_5c3f6b84805c_34 e = .opposed ↔ Violated check_5c3f6b84805c_34 e :=
  conflict_iff _ _
example : tests check_5c3f6b84805c_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第九条（节选）　从业人员是外籍人员的，应当留存其有效工作许可证件和工作类居留证件的复印件。
分句条件义务
-/
def check_18dd069506f0_9 : Branch := ⟨.d, "从业人员是外籍人员的", "", "留存其有效工作许可证件和工作类居留证件的复印件", ""⟩
theorem rule_18dd069506f0_9 (e) :
    evaluate check_18dd069506f0_9 e = .opposed ↔ Violated check_18dd069506f0_9 e :=
  conflict_iff _ _
example : tests check_18dd069506f0_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第十九条（节选）　献血者获得无偿献血荣誉卡的，有关部门应当记入个人诚信档案，并纳入公共信用信息平台。
条件下的两项义务
-/
def check_5e714a29ce6d_19 : Branch := ⟨.dd, "献血者获得无偿献血荣誉卡的", "有关部门", "记入个人诚信档案", "纳入公共信用信息平台"⟩
theorem rule_5e714a29ce6d_19 (e) :
    evaluate check_5e714a29ce6d_19 e = .opposed ↔ Violated check_5e714a29ce6d_19 e :=
  conflict_iff _ _
example : tests check_5e714a29ce6d_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第四十五条（节选）　有关部门接到举报、投诉后，应当依法处理，并将处理结果及时告知举报、投诉人。
条件下的两项义务
-/
def check_6a263c1c4962_45 : Branch := ⟨.dd, "有关部门接到举报、投诉后", "", "依法处理", "将处理结果及时告知举报、投诉人"⟩
theorem rule_6a263c1c4962_45 (e) :
    evaluate check_6a263c1c4962_45 e = .opposed ↔ Violated check_6a263c1c4962_45 e :=
  conflict_iff _ _
example : tests check_6a263c1c4962_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第九条（节选）　更换电动机的，应当在发票中载明更换的电动机编码；
分句条件义务
-/
def check_35a80e532b79_9 : Branch := ⟨.d, "更换电动机的", "", "在发票中载明更换的电动机编码", ""⟩
theorem rule_35a80e532b79_9 (e) :
    evaluate check_35a80e532b79_9 e = .opposed ↔ Violated check_35a80e532b79_9 e :=
  conflict_iff _ _
example : tests check_35a80e532b79_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第二十一条（节选）　不再延续的，公安机关交通管理部门应当注销其号牌。
分句条件义务
-/
def check_35a80e532b79_21 : Branch := ⟨.d, "不再延续的", "公安机关交通管理部门", "注销其号牌", ""⟩
theorem rule_35a80e532b79_21 (e) :
    evaluate check_35a80e532b79_21 e = .opposed ↔ Violated check_35a80e532b79_21 e :=
  conflict_iff _ _
example : tests check_35a80e532b79_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三十五条（节选）　物业服务企业、主管单位和村民委员会、居民委员会发现电动自行车违规停放、充电的，应当制止并组织清理；
分句条件义务
-/
def check_35a80e532b79_35 : Branch := ⟨.d, "物业服务企业、主管单位和村民委员会、居民委员会发现电动自行车违规停放、充电的", "", "制止并组织清理", ""⟩
theorem rule_35a80e532b79_35 (e) :
    evaluate check_35a80e532b79_35 e = .opposed ↔ Violated check_35a80e532b79_35 e :=
  conflict_iff _ _
example : tests check_35a80e532b79_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第七条（节选）　行为人拒不清理的，责任人应当及时向查处机关报告。
分句条件义务
-/
def check_cdbf14db2846_7 : Branch := ⟨.d, "行为人拒不清理的", "责任人", "及时向查处机关报告", ""⟩
theorem rule_cdbf14db2846_7 (e) :
    evaluate check_cdbf14db2846_7 e = .opposed ↔ Violated check_cdbf14db2846_7 e :=
  conflict_iff _ _
example : tests check_cdbf14db2846_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第八条（节选）　已经办理的，应当予以注销或者变更。
分句条件义务
-/
def check_c3eb31063bae_8 : Branch := ⟨.d, "已经办理的", "", "予以注销或者变更", ""⟩
theorem rule_c3eb31063bae_8 (e) :
    evaluate check_c3eb31063bae_8 e = .opposed ↔ Violated check_c3eb31063bae_8 e :=
  conflict_iff _ _
example : tests check_c3eb31063bae_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第二十四条（节选）　对违法建（构）筑物实施强制拆除（含代履行）时，应当现场拍照、录音录像，并附卷保存。
条件下的两项义务
-/
def check_c3eb31063bae_24 : Branch := ⟨.dd, "对违法建（构）筑物实施强制拆除（含代履行）时", "", "现场拍照、录音录像", "附卷保存"⟩
theorem rule_c3eb31063bae_24 (e) :
    evaluate check_c3eb31063bae_24 e = .opposed ↔ Violated check_c3eb31063bae_24 e :=
  conflict_iff _ _
example : tests check_c3eb31063bae_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第十八条（节选）　遇到行人正在通过人行横道的，应当停车让行。
分句条件义务
-/
def check_c0ea741b3101_18 : Branch := ⟨.d, "遇到行人正在通过人行横道的", "", "停车让行", ""⟩
theorem rule_c0ea741b3101_18 (e) :
    evaluate check_c0ea741b3101_18 e = .opposed ↔ Violated check_c0ea741b3101_18 e :=
  conflict_iff _ _
example : tests check_c0ea741b3101_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第二十三条（节选）　非机动车进入设置有非机动车等候区的路口等候放行信号的，应当根据信号灯指示行驶，并避让被放行的车辆、行人。
条件下的两项义务
-/
def check_c0ea741b3101_23 : Branch := ⟨.dd, "非机动车进入设置有非机动车等候区的路口等候放行信号的", "", "根据信号灯指示行驶", "避让被放行的车辆、行人"⟩
theorem rule_c0ea741b3101_23 (e) :
    evaluate check_c0ea741b3101_23 e = .opposed ↔ Violated check_c0ea741b3101_23 e :=
  conflict_iff _ _
example : tests check_c0ea741b3101_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第二十五条（节选）　牵引故障机动车的，应当在道路最右侧机动车道行驶；
分句条件义务
-/
def check_c0ea741b3101_25 : Branch := ⟨.d, "牵引故障机动车的", "", "在道路最右侧机动车道行驶", ""⟩
theorem rule_c0ea741b3101_25 (e) :
    evaluate check_c0ea741b3101_25 e = .opposed ↔ Violated check_c0ea741b3101_25 e :=
  conflict_iff _ _
example : tests check_c0ea741b3101_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第二十六条（节选）　没有儿童安全座椅的，应当有驾驶人以外的成年人看护，并在后排乘坐。
条件下的两项义务
-/
def check_c0ea741b3101_26 : Branch := ⟨.dd, "没有儿童安全座椅的", "", "有驾驶人以外的成年人看护", "在后排乘坐"⟩
theorem rule_c0ea741b3101_26 (e) :
    evaluate check_c0ea741b3101_26 e = .opposed ↔ Violated check_c0ea741b3101_26 e :=
  conflict_iff _ _
example : tests check_c0ea741b3101_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第九条（节选）　市人民政府批准邕江滨水区域专项规划前，应当提请市人民代表大会常务委员会审议，并对常务委员会组成人员的审议意见进行研究处理。
条件下的两项义务
-/
def check_720546f42490_9 : Branch := ⟨.dd, "市人民政府批准邕江滨水区域专项规划前", "", "提请市人民代表大会常务委员会审议", "对常务委员会组成人员的审议意见进行研究处理"⟩
theorem rule_720546f42490_9 (e) :
    evaluate check_720546f42490_9 e = .opposed ↔ Violated check_720546f42490_9 e :=
  conflict_iff _ _
example : tests check_720546f42490_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十一条（节选）　在邕江滨水区域内新建、改建、扩建建筑物、构筑物的，应当符合规划要求；
分句条件义务
-/
def check_720546f42490_11 : Branch := ⟨.d, "在邕江滨水区域内新建、改建、扩建建筑物、构筑物的", "", "符合规划要求", ""⟩
theorem rule_720546f42490_11 (e) :
    evaluate check_720546f42490_11 e = .opposed ↔ Violated check_720546f42490_11 e :=
  conflict_iff _ _
example : tests check_720546f42490_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第十三条（节选）　经批准设置排污口直接向水体排放水污染物的，应当按照有关规定和要求设置排污口、污水采样口，并在污水采样口设立标示排放污染物的种类、数量和浓度等内容的标识牌。
条件下的两项义务
-/
def check_04302eb74247_13 : Branch := ⟨.dd, "经批准设置排污口直接向水体排放水污染物的", "", "按照有关规定和要求设置排污口、污水采样口", "在污水采样口设立标示排放污染物的种类、数量和浓度等内容的标识牌"⟩
theorem rule_04302eb74247_13 (e) :
    evaluate check_04302eb74247_13 e = .opposed ↔ Violated check_04302eb74247_13 e :=
  conflict_iff _ _
example : tests check_04302eb74247_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
