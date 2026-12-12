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

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第十五条（节选）　人大代表、代表联络站工作人员对意见建议能够解答回复的，应当及时予以解答回复；
分句条件义务
-/
def check_599152f2ac93_15 : Branch := ⟨.d, "人大代表、代表联络站工作人员对意见建议能够解答回复的", "", "及时予以解答回复", ""⟩
theorem rule_599152f2ac93_15 (e) :
    evaluate check_599152f2ac93_15 e = .opposed ↔ Violated check_599152f2ac93_15 e :=
  conflict_iff _ _
example : tests check_599152f2ac93_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第二十七条（节选）　市、县（市、区）人民政府及其有关部门应当对企业及其经营者依法审慎适用信用惩戒措施，不得随意降低企业信用等级和曝光企业；
义务与禁止
-/
def check_99ca78556179_27 : Branch := ⟨.db, "", "市、县（市、区）人民政府及其有关部门", "对企业及其经营者依法审慎适用信用惩戒措施", "随意降低企业信用等级和曝光企业"⟩
theorem rule_99ca78556179_27 (e) :
    evaluate check_99ca78556179_27 e = .opposed ↔ Violated check_99ca78556179_27 e :=
  conflict_iff _ _
example : tests check_99ca78556179_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第三十二条（节选）　无法解决的，应当及时告知并说明情况。
分句条件义务
-/
def check_99ca78556179_32 : Branch := ⟨.d, "无法解决的", "", "及时告知并说明情况", ""⟩
theorem rule_99ca78556179_32 (e) :
    evaluate check_99ca78556179_32 e = .opposed ↔ Violated check_99ca78556179_32 e :=
  conflict_iff _ _
example : tests check_99ca78556179_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第九条（节选）　市人民政府在批准信安湖保护规划前，应当向市人民代表大会常务委员会报告，听取意见和建议；
分句条件义务
-/
def check_13b9d075f0b8_9 : Branch := ⟨.d, "市人民政府在批准信安湖保护规划前", "", "向市人民代表大会常务委员会报告，听取意见和建议", ""⟩
theorem rule_13b9d075f0b8_9 (e) :
    evaluate check_13b9d075f0b8_9 e = .opposed ↔ Violated check_13b9d075f0b8_9 e :=
  conflict_iff _ _
example : tests check_13b9d075f0b8_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第七条（节选）　劝阻无效的，应当向相关部门报告并协助处理。
分句条件义务
-/
def check_19c6fb9332c4_7 : Branch := ⟨.d, "劝阻无效的", "", "向相关部门报告并协助处理", ""⟩
theorem rule_19c6fb9332c4_7 (e) :
    evaluate check_19c6fb9332c4_7 e = .opposed ↔ Violated check_19c6fb9332c4_7 e :=
  conflict_iff _ _
example : tests check_19c6fb9332c4_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第二十六条（节选）　具备解除扣押情形的，应当依法解除扣押。
分句条件义务
-/
def check_19c6fb9332c4_26 : Branch := ⟨.d, "具备解除扣押情形的", "", "依法解除扣押", ""⟩
theorem rule_19c6fb9332c4_26 (e) :
    evaluate check_19c6fb9332c4_26 e = .opposed ↔ Violated check_19c6fb9332c4_26 e :=
  conflict_iff _ _
example : tests check_19c6fb9332c4_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第二十八条（节选）　综合行政执法部门对流浪犬只能够查明养犬人的，应当通知养犬人认领；
分句条件义务
-/
def check_19c6fb9332c4_28 : Branch := ⟨.d, "综合行政执法部门对流浪犬只能够查明养犬人的", "", "通知养犬人认领", ""⟩
theorem rule_19c6fb9332c4_28 (e) :
    evaluate check_19c6fb9332c4_28 e = .opposed ↔ Violated check_19c6fb9332c4_28 e :=
  conflict_iff _ _
example : tests check_19c6fb9332c4_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第三十三条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议；
分句条件义务
-/
def check_d830d133f043_33 : Branch := ⟨.d, "常务委员会会议审议地方性法规案时", "", "邀请有关的市人民代表大会代表列席会议", ""⟩
theorem rule_d830d133f043_33 (e) :
    evaluate check_d830d133f043_33 e = .opposed ↔ Violated check_d830d133f043_33 e :=
  conflict_iff _ _
example : tests check_d830d133f043_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第二十二条（节选）　已经变更的，应当予以恢复。
分句条件义务
-/
def check_a7216d840af1_22 : Branch := ⟨.d, "已经变更的", "", "予以恢复", ""⟩
theorem rule_a7216d840af1_22 (e) :
    evaluate check_a7216d840af1_22 e = .opposed ↔ Violated check_a7216d840af1_22 e :=
  conflict_iff _ _
example : tests check_a7216d840af1_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第三十条（节选）　涉及历史建筑外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市、县（市）自然资源和规划部门会同同级文物、住房和城乡建设部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_4b0f51f78fb4_30 : Branch := ⟨.dd, "涉及历史建筑外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市、县（市）自然资源和规划部门会同同级文物、住房和城乡建设部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_4b0f51f78fb4_30 (e) :
    evaluate check_4b0f51f78fb4_30 e = .opposed ↔ Violated check_4b0f51f78fb4_30 e :=
  conflict_iff _ _
example : tests check_4b0f51f78fb4_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第二十条（节选）　不能解决的，应当通过信息平台或者其他途径，按照管理职责分别报送村（居）民委员会、乡（镇）人民政府、街道办事处、市、县（市、区）有关部门和单位依法处理。
分句条件义务
-/
def check_5846782de0c8_20 : Branch := ⟨.d, "不能解决的", "", "通过信息平台或者其他途径，按照管理职责分别报送村（居）民委员会、乡（镇）人民政府、街道办事处、市、县（市、区）有关部门和单位依法处理", ""⟩
theorem rule_5846782de0c8_20 (e) :
    evaluate check_5846782de0c8_20 e = .opposed ↔ Violated check_5846782de0c8_20 e :=
  conflict_iff _ _
example : tests check_5846782de0c8_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第六条（节选）　发现有占用、破坏绿地等违法行为的，应当及时予以劝阻；
分句条件义务
-/
def check_18d95c5a4659_6 : Branch := ⟨.d, "发现有占用、破坏绿地等违法行为的", "", "及时予以劝阻", ""⟩
theorem rule_18d95c5a4659_6 (e) :
    evaluate check_18d95c5a4659_6 e = .opposed ↔ Violated check_18d95c5a4659_6 e :=
  conflict_iff _ _
example : tests check_18d95c5a4659_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第十二条（节选）　开发利用公园绿地地下空间的，应当符合绿化相关标准要求，不得影响植物正常生长、绿地使用需要和居民游憩安全。
条件下的义务与禁止
-/
def check_18d95c5a4659_12 : Branch := ⟨.db, "开发利用公园绿地地下空间的", "", "符合绿化相关标准要求", "影响植物正常生长、绿地使用需要和居民游憩安全"⟩
theorem rule_18d95c5a4659_12 (e) :
    evaluate check_18d95c5a4659_12 e = .opposed ↔ Violated check_18d95c5a4659_12 e :=
  conflict_iff _ _
example : tests check_18d95c5a4659_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第十条（节选）　市、县（市、区）自然资源和规划部门在提出新建住宅小区项目拟供应地块规划条件时，应当明确住宅小区居家养老服务用房建筑面积等相关指标，并征求民政部门的意见。
条件下的两项义务
-/
def check_e7d352b9b692_10 : Branch := ⟨.dd, "市、县（市、区）自然资源和规划部门在提出新建住宅小区项目拟供应地块规划条件时", "", "明确住宅小区居家养老服务用房建筑面积等相关指标", "征求民政部门的意见"⟩
theorem rule_e7d352b9b692_10 (e) :
    evaluate check_e7d352b9b692_10 e = .opposed ↔ Violated check_e7d352b9b692_10 e :=
  conflict_iff _ _
example : tests check_e7d352b9b692_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第十六条（节选）　住宅小区配套建设的居家养老服务用房经验收合格后，建设单位应当按照土地使用权出让合同等约定协助办理不动产登记，将居家养老服务用房以及有关建设资料移交所在地乡（镇）人民政府、街道办事处。
分句条件义务
-/
def check_e7d352b9b692_16 : Branch := ⟨.d, "住宅小区配套建设的居家养老服务用房经验收合格后", "建设单位", "按照土地使用权出让合同等约定协助办理不动产登记，将居家养老服务用房以及有关建设资料移交所在地乡（镇）人民政府、街道办事处", ""⟩
theorem rule_e7d352b9b692_16 (e) :
    evaluate check_e7d352b9b692_16 e = .opposed ↔ Violated check_e7d352b9b692_16 e :=
  conflict_iff _ _
example : tests check_e7d352b9b692_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第十四条（节选）　对申请材料不齐全的，应当一次性书面告知需要补充的材料。
分句条件义务
-/
def check_1fa2ea23285b_14 : Branch := ⟨.d, "对申请材料不齐全的", "", "一次性书面告知需要补充的材料", ""⟩
theorem rule_1fa2ea23285b_14 (e) :
    evaluate check_1fa2ea23285b_14 e = .opposed ↔ Violated check_1fa2ea23285b_14 e :=
  conflict_iff _ _
example : tests check_1fa2ea23285b_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第十六条（节选）　已经登记上牌的电动自行车更换车身、车架或者因质量原因更换整车的，电动自行车所有人应当向公安机关交通管理部门交验车辆，申请办理变更登记。
分句条件义务
-/
def check_1fa2ea23285b_16 : Branch := ⟨.d, "已经登记上牌的电动自行车更换车身、车架或者因质量原因更换整车的", "电动自行车所有人", "向公安机关交通管理部门交验车辆，申请办理变更登记", ""⟩
theorem rule_1fa2ea23285b_16 (e) :
    evaluate check_1fa2ea23285b_16 e = .opposed ↔ Violated check_1fa2ea23285b_16 e :=
  conflict_iff _ _
example : tests check_1fa2ea23285b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第三十四条（节选）　劝阻无效的，应当向有关行政主管部门报告。
分句条件义务
-/
def check_96feec3a0e45_34 : Branch := ⟨.d, "劝阻无效的", "", "向有关行政主管部门报告", ""⟩
theorem rule_96feec3a0e45_34 (e) :
    evaluate check_96feec3a0e45_34 e = .opposed ↔ Violated check_96feec3a0e45_34 e :=
  conflict_iff _ _
example : tests check_96feec3a0e45_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第七条（节选）　对符合条件的，应当在规定时间内组织上门评定。
分句条件义务
-/
def check_fd92070b0ad0_7 : Branch := ⟨.d, "对符合条件的", "", "在规定时间内组织上门评定", ""⟩
theorem rule_fd92070b0ad0_7 (e) :
    evaluate check_fd92070b0ad0_7 e = .opposed ↔ Violated check_fd92070b0ad0_7 e :=
  conflict_iff _ _
example : tests check_fd92070b0ad0_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第十九条（节选）　有关部门在道路上施划非机动车停车位时，应当根据道路资源情况设置一定数量的残疾人机动轮椅车专用停车位，并设置显著标志。
条件下的两项义务
-/
def check_fd92070b0ad0_19 : Branch := ⟨.dd, "有关部门在道路上施划非机动车停车位时", "", "根据道路资源情况设置一定数量的残疾人机动轮椅车专用停车位", "设置显著标志"⟩
theorem rule_fd92070b0ad0_19 (e) :
    evaluate check_fd92070b0ad0_19 e = .opposed ↔ Violated check_fd92070b0ad0_19 e :=
  conflict_iff _ _
example : tests check_fd92070b0ad0_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第二十四条（节选）　不能解决的，应当按照管理职责分别报送有关部门和单位，并协助处理。
条件下的两项义务
-/
def check_fd92070b0ad0_24 : Branch := ⟨.dd, "不能解决的", "", "按照管理职责分别报送有关部门和单位", "协助处理"⟩
theorem rule_fd92070b0ad0_24 (e) :
    evaluate check_fd92070b0ad0_24 e = .opposed ↔ Violated check_fd92070b0ad0_24 e :=
  conflict_iff _ _
example : tests check_fd92070b0ad0_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第十六条（节选）　设计单位在方案设计、初步设计和施工图设计时，应当根据海绵城市建设相关的国土空间详细规划、规划条件、建设条件、技术规范等要求进行设计，符合海绵城市建设要求。
分句条件义务
-/
def check_bf81089d071e_16 : Branch := ⟨.d, "设计单位在方案设计、初步设计和施工图设计时", "", "根据海绵城市建设相关的国土空间详细规划、规划条件、建设条件、技术规范等要求进行设计，符合海绵城市建设要求", ""⟩
theorem rule_bf81089d071e_16 (e) :
    evaluate check_bf81089d071e_16 e = .opposed ↔ Violated check_bf81089d071e_16 e :=
  conflict_iff _ _
example : tests check_bf81089d071e_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第十七条（节选）　建设项目竣工时，建设单位应当组织设计单位、施工单位、监理单位等共同对建设项目的海绵城市建设情况进行验收，并在竣工验收报告中载明海绵城市建设要求的落实情况。
条件下的两项义务
-/
def check_bf81089d071e_17 : Branch := ⟨.dd, "建设项目竣工时", "建设单位", "组织设计单位、施工单位、监理单位等共同对建设项目的海绵城市建设情况进行验收", "在竣工验收报告中载明海绵城市建设要求的落实情况"⟩
theorem rule_bf81089d071e_17 (e) :
    evaluate check_bf81089d071e_17 e = .opposed ↔ Violated check_bf81089d071e_17 e :=
  conflict_iff _ _
example : tests check_bf81089d071e_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文节选
第七条（节选）　公安机关作出准予许可决定的，应当核发焰火燃放许可证件，并将许可燃放的时间、地点、种类、规格、数量向社会公告。
条件下的两项义务
-/
def check_b17fc38c2c0d_7 : Branch := ⟨.dd, "公安机关作出准予许可决定的", "", "核发焰火燃放许可证件", "将许可燃放的时间、地点、种类、规格、数量向社会公告"⟩
theorem rule_b17fc38c2c0d_7 (e) :
    evaluate check_b17fc38c2c0d_7 e = .opposed ↔ Violated check_b17fc38c2c0d_7 e :=
  conflict_iff _ _
example : tests check_b17fc38c2c0d_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第十三条（节选）　书面征求意见的，应当将征求意见书送达每一位业主；
分句条件义务
-/
def check_40bd46e35bce_13 : Branch := ⟨.d, "书面征求意见的", "", "将征求意见书送达每一位业主", ""⟩
theorem rule_40bd46e35bce_13 (e) :
    evaluate check_40bd46e35bce_13 e = .opposed ↔ Violated check_40bd46e35bce_13 e :=
  conflict_iff _ _
example : tests check_40bd46e35bce_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第四十二条（节选）　根据前期物业服务合同和物业服务合同约定由物业服务人管理的，物业服务人应当建立专门账户，并定期公开公共收益的详细收支情况；
条件下的两项义务
-/
def check_40bd46e35bce_42 : Branch := ⟨.dd, "根据前期物业服务合同和物业服务合同约定由物业服务人管理的", "物业服务人", "建立专门账户", "定期公开公共收益的详细收支情况"⟩
theorem rule_40bd46e35bce_42 (e) :
    evaluate check_40bd46e35bce_42 e = .opposed ↔ Violated check_40bd46e35bce_42 e :=
  conflict_iff _ _
example : tests check_40bd46e35bce_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第四十七条（节选）　物业服务人发现私拉电线的，应当及时劝阻、制止；
分句条件义务
-/
def check_40bd46e35bce_47 : Branch := ⟨.d, "物业服务人发现私拉电线的", "", "及时劝阻、制止", ""⟩
theorem rule_40bd46e35bce_47 (e) :
    evaluate check_40bd46e35bce_47 e = .opposed ↔ Violated check_40bd46e35bce_47 e :=
  conflict_iff _ _
example : tests check_40bd46e35bce_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第五十一条（节选）　业主大会或者业主委员会未及时组织修缮的，街道办事处、乡（镇）人民政府应当通知业主大会或者业主委员会限期修缮；
分句条件义务
-/
def check_40bd46e35bce_51 : Branch := ⟨.d, "业主大会或者业主委员会未及时组织修缮的", "街道办事处、乡（镇）人民政府", "通知业主大会或者业主委员会限期修缮", ""⟩
theorem rule_40bd46e35bce_51 (e) :
    evaluate check_40bd46e35bce_51 e = .opposed ↔ Violated check_40bd46e35bce_51 e :=
  conflict_iff _ _
example : tests check_40bd46e35bce_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第十三条（节选）　电梯安装、改造或者修理的，施工单位应当于施工前将拟施工的时间、地点和内容以及施工单位名称、施工人员资质等情况告知市特种设备安全监督管理部门；
分句条件义务
-/
def check_3bfcc3faa787_13 : Branch := ⟨.d, "电梯安装、改造或者修理的", "施工单位", "于施工前将拟施工的时间、地点和内容以及施工单位名称、施工人员资质等情况告知市特种设备安全监督管理部门", ""⟩
theorem rule_3bfcc3faa787_13 (e) :
    evaluate check_3bfcc3faa787_13 e = .opposed ↔ Violated check_3bfcc3faa787_13 e :=
  conflict_iff _ _
example : tests check_3bfcc3faa787_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第二十五条（节选）　调解不成的，行政机关应当及时作出行政裁决。
分句条件义务
-/
def check_f84fb5fab109_25 : Branch := ⟨.d, "调解不成的", "行政机关", "及时作出行政裁决", ""⟩
theorem rule_f84fb5fab109_25 (e) :
    evaluate check_f84fb5fab109_25 e = .opposed ↔ Violated check_f84fb5fab109_25 e :=
  conflict_iff _ _
example : tests check_f84fb5fab109_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第二十六条（节选）　经调解达成协议的，行政复议机关应当制作行政复议调解书；
分句条件义务
-/
def check_f84fb5fab109_26 : Branch := ⟨.d, "经调解达成协议的", "行政复议机关", "制作行政复议调解书", ""⟩
theorem rule_f84fb5fab109_26 (e) :
    evaluate check_f84fb5fab109_26 e = .opposed ↔ Violated check_f84fb5fab109_26 e :=
  conflict_iff _ _
example : tests check_f84fb5fab109_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第二十七条（节选）　当事人不同意调解或者调解不成的，应当及时作出裁决。
分句条件义务
-/
def check_f84fb5fab109_27 : Branch := ⟨.d, "当事人不同意调解或者调解不成的", "", "及时作出裁决", ""⟩
theorem rule_f84fb5fab109_27 (e) :
    evaluate check_f84fb5fab109_27 e = .opposed ↔ Violated check_f84fb5fab109_27 e :=
  conflict_iff _ _
example : tests check_f84fb5fab109_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第十四条（节选）　自主科技项目立项时，应当充分结合科创平台主要研究方向，并引导科学技术人员主动申报。
条件下的两项义务
-/
def check_0cd8da420cc0_14 : Branch := ⟨.dd, "自主科技项目立项时", "", "充分结合科创平台主要研究方向", "引导科学技术人员主动申报"⟩
theorem rule_0cd8da420cc0_14 (e) :
    evaluate check_0cd8da420cc0_14 e = .opposed ↔ Violated check_0cd8da420cc0_14 e :=
  conflict_iff _ _
example : tests check_0cd8da420cc0_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文节选
第十条（节选）　市场监督管理部门核发食品经营许可证时，应当告知餐厨垃圾产生单位将餐厨垃圾单独投放、交由收运单位统一收运，并在日常监管中进行督促。
条件下的两项义务
-/
def check_63cf93276334_10 : Branch := ⟨.dd, "市场监督管理部门核发食品经营许可证时", "", "告知餐厨垃圾产生单位将餐厨垃圾单独投放、交由收运单位统一收运", "在日常监管中进行督促"⟩
theorem rule_63cf93276334_10 (e) :
    evaluate check_63cf93276334_10 e = .opposed ↔ Violated check_63cf93276334_10 e :=
  conflict_iff _ _
example : tests check_63cf93276334_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
