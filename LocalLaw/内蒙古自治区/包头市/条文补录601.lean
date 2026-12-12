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

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第三十三条（节选）　广告主未提供的，不得设计、制作、发布广告。
分句条件禁止
-/
def check_511dfeb2afa4_33 : Branch := ⟨.b, "广告主未提供的", "", "设计、制作、发布广告", ""⟩
theorem rule_511dfeb2afa4_33 (e) :
    evaluate check_511dfeb2afa4_33 e = .opposed ↔ Violated check_511dfeb2afa4_33 e :=
  conflict_iff _ _
example : tests check_511dfeb2afa4_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十九条（节选）　涉及其他有关方面事项的，应当征求有关机关和组织的意见。
分句条件义务
-/
def check_3cb1c0258161_19 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和组织的意见", ""⟩
theorem rule_3cb1c0258161_19 (e) :
    evaluate check_3cb1c0258161_19 e = .opposed ↔ Violated check_3cb1c0258161_19 e :=
  conflict_iff _ _
example : tests check_3cb1c0258161_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第五十八条（节选）　修改地方性法规的，应当提交修改前后的对照文本；
分句条件义务
-/
def check_3cb1c0258161_58 : Branch := ⟨.d, "修改地方性法规的", "", "提交修改前后的对照文本", ""⟩
theorem rule_3cb1c0258161_58 (e) :
    evaluate check_3cb1c0258161_58 e = .opposed ↔ Violated check_3cb1c0258161_58 e :=
  conflict_iff _ _
example : tests check_3cb1c0258161_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第十七条（节选）　因病或者其他特殊原因不能出席会议的，应当向大会秘书处书面请假。
分句条件义务
-/
def check_d46332588422_17 : Branch := ⟨.d, "因病或者其他特殊原因不能出席会议的", "", "向大会秘书处书面请假", ""⟩
theorem rule_d46332588422_17 (e) :
    evaluate check_d46332588422_17 e = .opposed ↔ Violated check_d46332588422_17 e :=
  conflict_iff _ _
example : tests check_d46332588422_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第十条（节选）　新区建设和旧区改造时，自然资源部门应当按照供水专项规划的要求，预留城镇供水设施建设用地。
分句条件义务
-/
def check_dd076b7da067_10 : Branch := ⟨.d, "新区建设和旧区改造时", "自然资源部门", "按照供水专项规划的要求，预留城镇供水设施建设用地", ""⟩
theorem rule_dd076b7da067_10 (e) :
    evaluate check_dd076b7da067_10 e = .opposed ↔ Violated check_dd076b7da067_10 e :=
  conflict_iff _ _
example : tests check_dd076b7da067_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二十五条（节选）　任何单位和个人在施工作业前，应当查明地下供水设施的情况，并与供水单位商定后采取相应的保护措施；
条件下的两项义务
-/
def check_dd076b7da067_25 : Branch := ⟨.dd, "任何单位和个人在施工作业前", "", "查明地下供水设施的情况", "与供水单位商定后采取相应的保护措施"⟩
theorem rule_dd076b7da067_25 (e) :
    evaluate check_dd076b7da067_25 e = .opposed ↔ Violated check_dd076b7da067_25 e :=
  conflict_iff _ _
example : tests check_dd076b7da067_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第十五条（节选）　热用户确需改变室内供热设施、扩大供热负荷的，应当征得供热单位的同意，并不得影响其他热用户正常用热。
条件下的义务与禁止
-/
def check_62d4cfe243e5_15 : Branch := ⟨.db, "热用户确需改变室内供热设施、扩大供热负荷的", "", "征得供热单位的同意", "影响其他热用户正常用热"⟩
theorem rule_62d4cfe243e5_15 (e) :
    evaluate check_62d4cfe243e5_15 e = .opposed ↔ Violated check_62d4cfe243e5_15 e :=
  conflict_iff _ _
example : tests check_62d4cfe243e5_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第二十一条（节选）　供热单位与建设单位、热用户签订供用热合同前，应当征得热源单位同意，并按照约定办理相关手续。
条件下的两项义务
-/
def check_62d4cfe243e5_21 : Branch := ⟨.dd, "供热单位与建设单位、热用户签订供用热合同前", "", "征得热源单位同意", "按照约定办理相关手续"⟩
theorem rule_62d4cfe243e5_21 (e) :
    evaluate check_62d4cfe243e5_21 e = .opposed ↔ Violated check_62d4cfe243e5_21 e :=
  conflict_iff _ _
example : tests check_62d4cfe243e5_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第十七条（节选）　养犬人、犬类留检所、犬类经营场所和动物诊疗机构应当将死亡的犬只送至动物及动物产品无害化处理场所进行处理，不得自行处置。
义务与禁止
-/
def check_b1f6bf4449de_17 : Branch := ⟨.db, "", "养犬人、犬类留检所、犬类经营场所和动物诊疗机构", "将死亡的犬只送至动物及动物产品无害化处理场所进行处理", "自行处置"⟩
theorem rule_b1f6bf4449de_17 (e) :
    evaluate check_b1f6bf4449de_17 e = .opposed ↔ Violated check_b1f6bf4449de_17 e :=
  conflict_iff _ _
example : tests check_b1f6bf4449de_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第九条（节选）　现有污水集中处理设施未配套再生水利用设施的，园区管理机构应当制定计划逐步配套完善。
分句条件义务
-/
def check_17accc1d7e15_9 : Branch := ⟨.d, "现有污水集中处理设施未配套再生水利用设施的", "园区管理机构", "制定计划逐步配套完善", ""⟩
theorem rule_17accc1d7e15_9 (e) :
    evaluate check_17accc1d7e15_9 e = .opposed ↔ Violated check_17accc1d7e15_9 e :=
  conflict_iff _ _
example : tests check_17accc1d7e15_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第十条（节选）　建设工程施工可能影响再生水利用设施安全的，建设单位或者施工单位应当提前查明再生水利用设施分布情况并采取相应的保护措施；
分句条件义务
-/
def check_17accc1d7e15_10 : Branch := ⟨.d, "建设工程施工可能影响再生水利用设施安全的", "建设单位或者施工单位", "提前查明再生水利用设施分布情况并采取相应的保护措施", ""⟩
theorem rule_17accc1d7e15_10 (e) :
    evaluate check_17accc1d7e15_10 e = .opposed ↔ Violated check_17accc1d7e15_10 e :=
  conflict_iff _ _
example : tests check_17accc1d7e15_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第十六条（节选）　无正当理由未使用再生水的，水行政主管部门应当核减其下一年度常规水源计划用水指标。
分句条件义务
-/
def check_17accc1d7e15_16 : Branch := ⟨.d, "无正当理由未使用再生水的", "水行政主管部门", "核减其下一年度常规水源计划用水指标", ""⟩
theorem rule_17accc1d7e15_16 (e) :
    evaluate check_17accc1d7e15_16 e = .opposed ↔ Violated check_17accc1d7e15_16 e :=
  conflict_iff _ _
example : tests check_17accc1d7e15_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第十四条（节选）　劳动者依法按照劳动合同约定提供正常劳动后，用人单位应当按时足额支付劳动者工资，不得拖欠或者克扣。
条件下的义务与禁止
-/
def check_14d503fd401a_14 : Branch := ⟨.db, "劳动者依法按照劳动合同约定提供正常劳动后", "用人单位", "按时足额支付劳动者工资", "拖欠或者克扣"⟩
theorem rule_14d503fd401a_14 (e) :
    evaluate check_14d503fd401a_14 e = .opposed ↔ Violated check_14d503fd401a_14 e :=
  conflict_iff _ _
example : tests check_14d503fd401a_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第十九条（节选）　超过一个月未安排劳动者劳动的，用人单位应当按照不低于本市城镇居民最低生活保障标准支付生活费，直至解除劳动关系为止。
分句条件义务
-/
def check_14d503fd401a_19 : Branch := ⟨.d, "超过一个月未安排劳动者劳动的", "用人单位", "按照不低于本市城镇居民最低生活保障标准支付生活费，直至解除劳动关系为止", ""⟩
theorem rule_14d503fd401a_19 (e) :
    evaluate check_14d503fd401a_19 e = .opposed ↔ Violated check_14d503fd401a_19 e :=
  conflict_iff _ _
example : tests check_14d503fd401a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第二十二条（节选）　用人单位依法破产或者关闭、解散进行清算时，清算组织应当依照有关法律规定的清偿顺序，首先支付所欠劳动者工资。
分句条件义务
-/
def check_14d503fd401a_22 : Branch := ⟨.d, "用人单位依法破产或者关闭、解散进行清算时", "清算组织", "依照有关法律规定的清偿顺序，首先支付所欠劳动者工资", ""⟩
theorem rule_14d503fd401a_22 (e) :
    evaluate check_14d503fd401a_22 e = .opposed ↔ Violated check_14d503fd401a_22 e :=
  conflict_iff _ _
example : tests check_14d503fd401a_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第十三条（节选）　在新城区建设和旧城区改造时，规划行政主管部门应当按照国家有关规定规划商业网点，并征得商业网点行政主管部门的同意。
条件下的两项义务
-/
def check_16cacf10d39e_13 : Branch := ⟨.dd, "在新城区建设和旧城区改造时", "规划行政主管部门", "按照国家有关规定规划商业网点", "征得商业网点行政主管部门的同意"⟩
theorem rule_16cacf10d39e_13 (e) :
    evaluate check_16cacf10d39e_13 e = .opposed ↔ Violated check_16cacf10d39e_13 e :=
  conflict_iff _ _
example : tests check_16cacf10d39e_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第十八条（节选）　在居民住宅小区进行局部改建时，必须按第十四条、第十五条规定配套建设。
分句条件义务
-/
def check_16cacf10d39e_18 : Branch := ⟨.d, "在居民住宅小区进行局部改建时", "", "按第十四条、第十五条规定配套建设", ""⟩
theorem rule_16cacf10d39e_18 (e) :
    evaluate check_16cacf10d39e_18 e = .opposed ↔ Violated check_16cacf10d39e_18 e :=
  conflict_iff _ _
example : tests check_16cacf10d39e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三条（节选）　对环境有重大影响的规划实施后，应当及时组织规划环境影响的跟踪评价。
分句条件义务
-/
def check_4bcc27febdad_3 : Branch := ⟨.d, "对环境有重大影响的规划实施后", "", "及时组织规划环境影响的跟踪评价", ""⟩
theorem rule_4bcc27febdad_3 (e) :
    evaluate check_4bcc27febdad_3 e = .opposed ↔ Violated check_4bcc27febdad_3 e :=
  conflict_iff _ _
example : tests check_4bcc27febdad_3 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第四十六条（节选）　确需占用的，应当依法办理农用地转用审批手续。
分句条件义务
-/
def check_4bcc27febdad_46 : Branch := ⟨.d, "确需占用的", "", "依法办理农用地转用审批手续", ""⟩
theorem rule_4bcc27febdad_46 (e) :
    evaluate check_4bcc27febdad_46 e = .opposed ↔ Violated check_4bcc27febdad_46 e :=
  conflict_iff _ _
example : tests check_4bcc27febdad_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七十条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_4bcc27febdad_70 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_4bcc27febdad_70 (e) :
    evaluate check_4bcc27febdad_70 e = .opposed ↔ Violated check_4bcc27febdad_70 e :=
  conflict_iff _ _
example : tests check_4bcc27febdad_70 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第十二条（节选）　现有企业未达到绩效分级A级的，应当按照所属人民政府规定时限达到绩效分级A级。
分句条件义务
-/
def check_c5a1cc5473a8_12 : Branch := ⟨.d, "现有企业未达到绩效分级A级的", "", "按照所属人民政府规定时限达到绩效分级A级", ""⟩
theorem rule_c5a1cc5473a8_12 (e) :
    evaluate check_c5a1cc5473a8_12 e = .opposed ↔ Violated check_c5a1cc5473a8_12 e :=
  conflict_iff _ _
example : tests check_c5a1cc5473a8_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第十六条（节选）　父母或者其他监护人应当依法保障适龄女性儿童少年接受义务教育，不得使在校接受义务教育的女性儿童少年辍学。
义务与禁止
-/
def check_a0e9d924ed5c_16 : Branch := ⟨.db, "", "父母或者其他监护人", "依法保障适龄女性儿童少年接受义务教育", "使在校接受义务教育的女性儿童少年辍学"⟩
theorem rule_a0e9d924ed5c_16 (e) :
    evaluate check_a0e9d924ed5c_16 e = .opposed ↔ Violated check_a0e9d924ed5c_16 e :=
  conflict_iff _ _
example : tests check_a0e9d924ed5c_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第二十三条（节选）　设施丢失、损毁、移位、废弃、标识不清的，产权单位或者管理单位应当及时补缺、修复或者移除；
分句条件义务
-/
def check_2adbdcce9b70_23 : Branch := ⟨.d, "设施丢失、损毁、移位、废弃、标识不清的", "产权单位或者管理单位", "及时补缺、修复或者移除", ""⟩
theorem rule_2adbdcce9b70_23 (e) :
    evaluate check_2adbdcce9b70_23 e = .opposed ↔ Violated check_2adbdcce9b70_23 e :=
  conflict_iff _ _
example : tests check_2adbdcce9b70_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十四条（节选）　在新建城市道路时，应当根据市政设施专项规划建设城市地下综合管廊；
分句条件义务
-/
def check_2adbdcce9b70_34 : Branch := ⟨.d, "在新建城市道路时", "", "根据市政设施专项规划建设城市地下综合管廊", ""⟩
theorem rule_2adbdcce9b70_34 (e) :
    evaluate check_2adbdcce9b70_34 e = .opposed ↔ Violated check_2adbdcce9b70_34 e :=
  conflict_iff _ _
example : tests check_2adbdcce9b70_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第九条（节选）　志愿服务组织招募志愿者时，应当公布志愿服务项目和志愿者的条件、招募人数、服务内容、服务对象、培训、管理等必要事项，并告知在从事志愿服务活动过程中可能出现的风险。
条件下的两项义务
-/
def check_194f17f0e88d_9 : Branch := ⟨.dd, "志愿服务组织招募志愿者时", "", "公布志愿服务项目和志愿者的条件、招募人数、服务内容、服务对象、培训、管理等必要事项", "告知在从事志愿服务活动过程中可能出现的风险"⟩
theorem rule_194f17f0e88d_9 (e) :
    evaluate check_194f17f0e88d_9 e = .opposed ↔ Violated check_194f17f0e88d_9 e :=
  conflict_iff _ _
example : tests check_194f17f0e88d_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第二十二条（节选）　不能够提供志愿服务的，应当予以说明。
分句条件义务
-/
def check_194f17f0e88d_22 : Branch := ⟨.d, "不能够提供志愿服务的", "", "予以说明", ""⟩
theorem rule_194f17f0e88d_22 (e) :
    evaluate check_194f17f0e88d_22 e = .opposed ↔ Violated check_194f17f0e88d_22 e :=
  conflict_iff _ _
example : tests check_194f17f0e88d_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第二十四条（节选）　任何单位和个人不得强行指派志愿服务组织提供志愿服务，不得强迫志愿者从事志愿服务活动。
两项禁止
-/
def check_194f17f0e88d_24 : Branch := ⟨.bb, "", "任何单位和个人", "强行指派志愿服务组织提供志愿服务", "强迫志愿者从事志愿服务活动"⟩
theorem rule_194f17f0e88d_24 (e) :
    evaluate check_194f17f0e88d_24 e = .opposed ↔ Violated check_194f17f0e88d_24 e :=
  conflict_iff _ _
example : tests check_194f17f0e88d_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第十四条（节选）　父母或者其他监护人在确定被委托人时，应当综合考虑其道德品质、家庭状况、身心健康状况、与未成年人生活情感上的联系等情况，并听取有表达意愿能力未成年人的意见。
条件下的两项义务
-/
def check_99d6c6655cee_14 : Branch := ⟨.dd, "父母或者其他监护人在确定被委托人时", "", "综合考虑其道德品质、家庭状况、身心健康状况、与未成年人生活情感上的联系等情况", "听取有表达意愿能力未成年人的意见"⟩
theorem rule_99d6c6655cee_14 (e) :
    evaluate check_99d6c6655cee_14 e = .opposed ↔ Violated check_99d6c6655cee_14 e :=
  conflict_iff _ _
example : tests check_99d6c6655cee_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第十七条（节选）　学校应当会同其父母或者其他监护人对行为异常、学习有困难的未成年人进行耐心教育、帮助，不得歧视。
义务与禁止
-/
def check_99d6c6655cee_17 : Branch := ⟨.db, "", "学校", "会同其父母或者其他监护人对行为异常、学习有困难的未成年人进行耐心教育、帮助", "歧视"⟩
theorem rule_99d6c6655cee_17 (e) :
    evaluate check_99d6c6655cee_17 e = .opposed ↔ Violated check_99d6c6655cee_17 e :=
  conflict_iff _ _
example : tests check_99d6c6655cee_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第二十二条（节选）　无法处理或者情况紧急的，应当书面报告教育主管部门或者所在地旗县区人民政府。
分句条件义务
-/
def check_99d6c6655cee_22 : Branch := ⟨.d, "无法处理或者情况紧急的", "", "书面报告教育主管部门或者所在地旗县区人民政府", ""⟩
theorem rule_99d6c6655cee_22 (e) :
    evaluate check_99d6c6655cee_22 e = .opposed ↔ Violated check_99d6c6655cee_22 e :=
  conflict_iff _ _
example : tests check_99d6c6655cee_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第三十条（节选）　对难以判明是否未成年的，应当要求其出示身份证件。
分句条件义务
-/
def check_99d6c6655cee_30 : Branch := ⟨.d, "对难以判明是否未成年的", "", "要求其出示身份证件", ""⟩
theorem rule_99d6c6655cee_30 (e) :
    evaluate check_99d6c6655cee_30 e = .opposed ↔ Violated check_99d6c6655cee_30 e :=
  conflict_iff _ _
example : tests check_99d6c6655cee_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第三十五条（节选）　确因城乡建设需要征用未成年人活动场所时，应当在适宜地理位置先行另建不低于原场所规模的未成年人活动场所，并配置相应的设施。
条件下的两项义务
-/
def check_99d6c6655cee_35 : Branch := ⟨.dd, "确因城乡建设需要征用未成年人活动场所时", "", "在适宜地理位置先行另建不低于原场所规模的未成年人活动场所", "配置相应的设施"⟩
theorem rule_99d6c6655cee_35 (e) :
    evaluate check_99d6c6655cee_35 e = .opposed ↔ Violated check_99d6c6655cee_35 e :=
  conflict_iff _ _
example : tests check_99d6c6655cee_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第四十九条（节选）　情节严重的，居民委员会、嘎查村民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_99d6c6655cee_49 : Branch := ⟨.d, "情节严重的", "居民委员会、嘎查村民委员会", "及时向公安机关报告", ""⟩
theorem rule_99d6c6655cee_49 (e) :
    evaluate check_99d6c6655cee_49 e = .opposed ↔ Violated check_99d6c6655cee_49 e :=
  conflict_iff _ _
example : tests check_99d6c6655cee_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第三十条（节选）　可能发生气象灾害时，气象主管机构所属气象台站以及其他与灾害性天气监测、预报有关的单位应当增加监测时次和预报频次。
分句条件义务
-/
def check_fbcaefad7311_30 : Branch := ⟨.d, "可能发生气象灾害时", "气象主管机构所属气象台站以及其他与灾害性天气监测、预报有关的单位", "增加监测时次和预报频次", ""⟩
theorem rule_fbcaefad7311_30 (e) :
    evaluate check_fbcaefad7311_30 e = .opposed ↔ Violated check_fbcaefad7311_30 e :=
  conflict_iff _ _
example : tests check_fbcaefad7311_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第三十二条（节选）　水土保持监督管理人员依法执行公务时，应当两人以上，并出示执法证件；
条件下的两项义务
-/
def check_c36a0377ffda_32 : Branch := ⟨.dd, "水土保持监督管理人员依法执行公务时", "", "两人以上", "出示执法证件"⟩
theorem rule_c36a0377ffda_32 (e) :
    evaluate check_c36a0377ffda_32 e = .opposed ↔ Violated check_c36a0377ffda_32 e :=
  conflict_iff _ _
example : tests check_c36a0377ffda_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第十四条（节选）　网络货物运输经营者应当遵守车辆装载配载的要求，不得指使或者强令实际承运人超限超载运输。
义务与禁止
-/
def check_9192bddd54e8_14 : Branch := ⟨.db, "", "网络货物运输经营者", "遵守车辆装载配载的要求", "指使或者强令实际承运人超限超载运输"⟩
theorem rule_9192bddd54e8_14 (e) :
    evaluate check_9192bddd54e8_14 e = .opposed ↔ Violated check_9192bddd54e8_14 e :=
  conflict_iff _ _
example : tests check_9192bddd54e8_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第二十三条（节选）　向湿地引进外来物种的，应当按照国家有关规定办理审批手续，并按照有关技术规范进行试验。
条件下的两项义务
-/
def check_3a11f916d54c_23 : Branch := ⟨.dd, "向湿地引进外来物种的", "", "按照国家有关规定办理审批手续", "按照有关技术规范进行试验"⟩
theorem rule_3a11f916d54c_23 (e) :
    evaluate check_3a11f916d54c_23 e = .opposed ↔ Violated check_3a11f916d54c_23 e :=
  conflict_iff _ _
example : tests check_3a11f916d54c_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第九条（节选）　城市建设和旧区改造时，市、旗县区人民政府自然资源主管部门应当按照燃气发展专项规划的要求，预留燃气设施建设用地；
分句条件义务
-/
def check_7ab5320e6888_9 : Branch := ⟨.d, "城市建设和旧区改造时", "市、旗县区人民政府自然资源主管部门", "按照燃气发展专项规划的要求，预留燃气设施建设用地", ""⟩
theorem rule_7ab5320e6888_9 (e) :
    evaluate check_7ab5320e6888_9 e = .opposed ↔ Violated check_7ab5320e6888_9 e :=
  conflict_iff _ _
example : tests check_7ab5320e6888_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第十九条（节选）　燃气企业应当保障燃气正常供应，不得擅自停止供气、更换气种。
义务与禁止
-/
def check_7ab5320e6888_19 : Branch := ⟨.db, "", "燃气企业", "保障燃气正常供应", "擅自停止供气、更换气种"⟩
theorem rule_7ab5320e6888_19 (e) :
    evaluate check_7ab5320e6888_19 e = .opposed ↔ Violated check_7ab5320e6888_19 e :=
  conflict_iff _ _
example : tests check_7ab5320e6888_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第三十七条（节选）　因施工造成燃气设施损坏的，施工单位应当协助燃气企业在规定时限内进行抢修，并依法承担相应的赔偿责任。
条件下的两项义务
-/
def check_7ab5320e6888_37 : Branch := ⟨.dd, "因施工造成燃气设施损坏的", "施工单位", "协助燃气企业在规定时限内进行抢修", "依法承担相应的赔偿责任"⟩
theorem rule_7ab5320e6888_37 (e) :
    evaluate check_7ab5320e6888_37 e = .opposed ↔ Violated check_7ab5320e6888_37 e :=
  conflict_iff _ _
example : tests check_7ab5320e6888_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第三十一条（节选）　物业服务人提供服务未达到标准或者减少服务项目的，旗县区人民政府物业行政主管部门应当责令其限期整改，并将其记入物业服务人信用档案。
条件下的两项义务
-/
def check_e2279b50fbf3_31 : Branch := ⟨.dd, "物业服务人提供服务未达到标准或者减少服务项目的", "旗县区人民政府物业行政主管部门", "责令其限期整改", "将其记入物业服务人信用档案"⟩
theorem rule_e2279b50fbf3_31 (e) :
    evaluate check_e2279b50fbf3_31 e = .opposed ↔ Violated check_e2279b50fbf3_31 e :=
  conflict_iff _ _
example : tests check_e2279b50fbf3_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第二十三条（节选）　对捐赠财物用于科普事业或者投资建设科普场馆、设施的，应当依法减免相关费用。
分句条件义务
-/
def check_db1eac3e8e24_23 : Branch := ⟨.d, "对捐赠财物用于科普事业或者投资建设科普场馆、设施的", "", "依法减免相关费用", ""⟩
theorem rule_db1eac3e8e24_23 (e) :
    evaluate check_db1eac3e8e24_23 e = .opposed ↔ Violated check_db1eac3e8e24_23 e :=
  conflict_iff _ _
example : tests check_db1eac3e8e24_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第十四条（节选）　自然资源、公安等部门在办理老年人的住房权属变更和户口迁移等手续时，应当就办理事项是否为老年人的真实意思表示进行询问，并依法优先办理。
条件下的两项义务
-/
def check_a54a85d9a01c_14 : Branch := ⟨.dd, "自然资源、公安等部门在办理老年人的住房权属变更和户口迁移等手续时", "", "就办理事项是否为老年人的真实意思表示进行询问", "依法优先办理"⟩
theorem rule_a54a85d9a01c_14 (e) :
    evaluate check_a54a85d9a01c_14 e = .opposed ↔ Violated check_a54a85d9a01c_14 e :=
  conflict_iff _ _
example : tests check_a54a85d9a01c_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第二十五条（节选）　市和旗县区人民政府在制定城乡规划时，应当根据人口老龄化发展趋势、老年人口分布和老年人的特点，统筹考虑适合老年人的公共基础设施、生活服务设施、医疗卫生设施和文化体育设施建设。
分句条件义务
-/
def check_a54a85d9a01c_25 : Branch := ⟨.d, "市和旗县区人民政府在制定城乡规划时", "", "根据人口老龄化发展趋势、老年人口分布和老年人的特点，统筹考虑适合老年人的公共基础设施、生活服务设施、医疗卫生设施和文化体育设施建设", ""⟩
theorem rule_a54a85d9a01c_25 (e) :
    evaluate check_a54a85d9a01c_25 e = .opposed ↔ Violated check_a54a85d9a01c_25 e :=
  conflict_iff _ _
example : tests check_a54a85d9a01c_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第三十条（节选）　养老机构变更或者终止的，应当妥善安置收住的老年人，并依照规定到有关部门办理手续。
条件下的两项义务
-/
def check_a54a85d9a01c_30 : Branch := ⟨.dd, "养老机构变更或者终止的", "", "妥善安置收住的老年人", "依照规定到有关部门办理手续"⟩
theorem rule_a54a85d9a01c_30 (e) :
    evaluate check_a54a85d9a01c_30 e = .opposed ↔ Violated check_a54a85d9a01c_30 e :=
  conflict_iff _ _
example : tests check_a54a85d9a01c_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第十二条（节选）　任何单位和个人不得侵占、买卖、转让、租赁或者破坏城中草原，不得改变城中草原性质或者减少城中草原面积。
两项禁止
-/
def check_36e36358ffd1_12 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、买卖、转让、租赁或者破坏城中草原", "改变城中草原性质或者减少城中草原面积"⟩
theorem rule_36e36358ffd1_12 (e) :
    evaluate check_36e36358ffd1_12 e = .opposed ↔ Violated check_36e36358ffd1_12 e :=
  conflict_iff _ _
example : tests check_36e36358ffd1_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第二十三条（节选）　因养护植被或者防火需要确需割草的，应当经城中草原行政主管部门批准，并在规定的时限和范围内进行。
条件下的两项义务
-/
def check_36e36358ffd1_23 : Branch := ⟨.dd, "因养护植被或者防火需要确需割草的", "", "经城中草原行政主管部门批准", "在规定的时限和范围内进行"⟩
theorem rule_36e36358ffd1_23 (e) :
    evaluate check_36e36358ffd1_23 e = .opposed ↔ Violated check_36e36358ffd1_23 e :=
  conflict_iff _ _
example : tests check_36e36358ffd1_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
