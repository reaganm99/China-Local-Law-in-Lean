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

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第四十四条（节选）　高等学校开展临床医学教育的，应当将中医药基础理论列为专业必修课；
分句条件义务
-/
def check_ff926fcc50f5_44 : Branch := ⟨.d, "高等学校开展临床医学教育的", "", "将中医药基础理论列为专业必修课", ""⟩
theorem rule_ff926fcc50f5_44 (e) :
    evaluate check_ff926fcc50f5_44 e = .opposed ↔ Violated check_ff926fcc50f5_44 e :=
  conflict_iff _ _
example : tests check_ff926fcc50f5_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第十条（节选）　乡镇人民代表大会举行会议时，乡镇人民政府领导人员应当列席会议；
分句条件义务
-/
def check_a5e50f10c443_10 : Branch := ⟨.d, "乡镇人民代表大会举行会议时", "乡镇人民政府领导人员", "列席会议", ""⟩
theorem rule_a5e50f10c443_10 (e) :
    evaluate check_a5e50f10c443_10 e = .opposed ↔ Violated check_a5e50f10c443_10 e :=
  conflict_iff _ _
example : tests check_a5e50f10c443_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第十八条（节选）　对涉及面广、处理难度大的，应当自交办之日起六个月内答复；
分句条件义务
-/
def check_a5e50f10c443_18 : Branch := ⟨.d, "对涉及面广、处理难度大的", "", "自交办之日起六个月内答复", ""⟩
theorem rule_a5e50f10c443_18 (e) :
    evaluate check_a5e50f10c443_18 e = .opposed ↔ Violated check_a5e50f10c443_18 e :=
  conflict_iff _ _
example : tests check_a5e50f10c443_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第十五条（节选）　对能够及时解决的，应当予以解决；
分句条件义务
-/
def check_9ec88050963a_15 : Branch := ⟨.d, "对能够及时解决的", "", "予以解决", ""⟩
theorem rule_9ec88050963a_15 (e) :
    evaluate check_9ec88050963a_15 e = .opposed ↔ Violated check_9ec88050963a_15 e :=
  conflict_iff _ _
example : tests check_9ec88050963a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第二十一条（节选）　对省人民代表大会会议期间代表提出的或者会前集中视察收集的代表建议、批评和意见办理完毕后，省人民政府、省高级人民法院、省人民检察院和省人大人事委员会应当向省人大常委会作出办理情况的报告，印发下次人民代表大会会议。
分句条件义务
-/
def check_9ec88050963a_21 : Branch := ⟨.d, "对省人民代表大会会议期间代表提出的或者会前集中视察收集的代表建议、批评和意见办理完毕后", "省人民政府、省高级人民法院、省人民检察院和省人大人事委员会", "向省人大常委会作出办理情况的报告，印发下次人民代表大会会议", ""⟩
theorem rule_9ec88050963a_21 (e) :
    evaluate check_9ec88050963a_21 e = .opposed ↔ Violated check_9ec88050963a_21 e :=
  conflict_iff _ _
example : tests check_9ec88050963a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十三条（节选）　省人民政府有关部门在起草法规草案过程中，省人民代表大会专门委员会、常务委员会法制工作机构应当了解法规起草情况，并参与调查研究和论证工作。
条件下的两项义务
-/
def check_56ec4f7d4708_33 : Branch := ⟨.dd, "省人民政府有关部门在起草法规草案过程中", "省人民代表大会专门委员会、常务委员会法制工作机构", "了解法规起草情况", "参与调查研究和论证工作"⟩
theorem rule_56ec4f7d4708_33 (e) :
    evaluate check_56ec4f7d4708_33 e = .opposed ↔ Violated check_56ec4f7d4708_33 e :=
  conflict_iff _ _
example : tests check_56ec4f7d4708_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第十五条（节选）　因病或者其他特殊原因不能出席的，应当向常务委员会书面请假。
分句条件义务
-/
def check_7e6495edd671_15 : Branch := ⟨.d, "因病或者其他特殊原因不能出席的", "", "向常务委员会书面请假", ""⟩
theorem rule_7e6495edd671_15 (e) :
    evaluate check_7e6495edd671_15 e = .opposed ↔ Violated check_7e6495edd671_15 e :=
  conflict_iff _ _
example : tests check_7e6495edd671_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_7e6495edd671_20 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_7e6495edd671_20 (e) :
    evaluate check_7e6495edd671_20 e = .opposed ↔ Violated check_7e6495edd671_20 e :=
  conflict_iff _ _
example : tests check_7e6495edd671_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四十二条（节选）　省人民代表大会每年举行会议时，省人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、本年度国民经济和社会发展计划草案，关于上一年度预算执行情况与本年度预算草案的报告、本年度预算草案。
分句条件义务
-/
def check_812790524f39_42 : Branch := ⟨.d, "省人民代表大会每年举行会议时", "省人民政府", "向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、本年度国民经济和社会发展计划草案，关于上一年度预算执行情况与本年度预算草案的报告、本年度预算草案", ""⟩
theorem rule_812790524f39_42 (e) :
    evaluate check_812790524f39_42 e = .opposed ↔ Violated check_812790524f39_42 e :=
  conflict_iff _ _
example : tests check_812790524f39_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第四十二条（节选）　因政府原因导致市场主体仅履行部分义务的，应当按照相应比例予以解决。
分句条件义务
-/
def check_d525f3e32ae3_42 : Branch := ⟨.d, "因政府原因导致市场主体仅履行部分义务的", "", "按照相应比例予以解决", ""⟩
theorem rule_d525f3e32ae3_42 (e) :
    evaluate check_d525f3e32ae3_42 e = .opposed ↔ Violated check_d525f3e32ae3_42 e :=
  conflict_iff _ _
example : tests check_d525f3e32ae3_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第四十四条（节选）　对于按照规定能够补办规划验收等手续的，应当依法依规处理并补办相关核实手续后办理不动产登记；
分句条件义务
-/
def check_d525f3e32ae3_44 : Branch := ⟨.d, "对于按照规定能够补办规划验收等手续的", "", "依法依规处理并补办相关核实手续后办理不动产登记", ""⟩
theorem rule_d525f3e32ae3_44 (e) :
    evaluate check_d525f3e32ae3_44 e = .opposed ↔ Violated check_d525f3e32ae3_44 e :=
  conflict_iff _ _
example : tests check_d525f3e32ae3_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第四十八条（节选）　县级以上人民政府及其派出机构和有关部门不得规避和推卸责任，不得强行要求市场主体提起诉讼、申请仲裁。
两项禁止
-/
def check_d525f3e32ae3_48 : Branch := ⟨.bb, "", "县级以上人民政府及其派出机构和有关部门", "规避和推卸责任", "强行要求市场主体提起诉讼、申请仲裁"⟩
theorem rule_d525f3e32ae3_48 (e) :
    evaluate check_d525f3e32ae3_48 e = .opposed ↔ Violated check_d525f3e32ae3_48 e :=
  conflict_iff _ _
example : tests check_d525f3e32ae3_48 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第六十一条（节选）　依法决定不予立案的，应当出具不予立案通知书，并列明不予立案理由。
条件下的两项义务
-/
def check_d525f3e32ae3_61 : Branch := ⟨.dd, "依法决定不予立案的", "", "出具不予立案通知书", "列明不予立案理由"⟩
theorem rule_d525f3e32ae3_61 (e) :
    evaluate check_d525f3e32ae3_61 e = .opposed ↔ Violated check_d525f3e32ae3_61 e :=
  conflict_iff _ _
example : tests check_d525f3e32ae3_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第八十一条（节选）　各级人民政府和有关部门能够依法直接处理或者通过调解方式化解纠纷的，应当及时处理，不得拒绝申请。
条件下的义务与禁止
-/
def check_d525f3e32ae3_81 : Branch := ⟨.db, "各级人民政府和有关部门能够依法直接处理或者通过调解方式化解纠纷的", "", "及时处理", "拒绝申请"⟩
theorem rule_d525f3e32ae3_81 (e) :
    evaluate check_d525f3e32ae3_81 e = .opposed ↔ Violated check_d525f3e32ae3_81 e :=
  conflict_iff _ _
example : tests check_d525f3e32ae3_81 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第八十三条（节选）　依法需要采取上述强制措施的，应当按照规定时限通知家属。
分句条件义务
-/
def check_d525f3e32ae3_83 : Branch := ⟨.d, "依法需要采取上述强制措施的", "", "按照规定时限通知家属", ""⟩
theorem rule_d525f3e32ae3_83 (e) :
    evaluate check_d525f3e32ae3_83 e = .opposed ↔ Violated check_d525f3e32ae3_83 e :=
  conflict_iff _ _
example : tests check_d525f3e32ae3_83 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第八十六条（节选）　未按期整改的，应当追究责任。
分句条件义务
-/
def check_d525f3e32ae3_86 : Branch := ⟨.d, "未按期整改的", "", "追究责任", ""⟩
theorem rule_d525f3e32ae3_86 (e) :
    evaluate check_d525f3e32ae3_86 e = .opposed ↔ Violated check_d525f3e32ae3_86 e :=
  conflict_iff _ _
example : tests check_d525f3e32ae3_86 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第八条（节选）　物业服务用房、供水、供气、供热、供电、消防、人防等配套设施设备和相关共用场地不能分割的，应当划分为一个物业管理区域；
分句条件义务
-/
def check_e2ed5c52b1e0_8 : Branch := ⟨.d, "物业服务用房、供水、供气、供热、供电、消防、人防等配套设施设备和相关共用场地不能分割的", "", "划分为一个物业管理区域", ""⟩
theorem rule_e2ed5c52b1e0_8 (e) :
    evaluate check_e2ed5c52b1e0_8 e = .opposed ↔ Violated check_e2ed5c52b1e0_8 e :=
  conflict_iff _ _
example : tests check_e2ed5c52b1e0_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第三十五条（节选）　物业服务人承接前期物业服务项目时，应当按照国家有关规定与建设单位对物业共用部位、共用设施设备进行承接查验，承接查验相关费用由建设单位和物业服务人在前期物业服务合同中约定。
分句条件义务
-/
def check_e2ed5c52b1e0_35 : Branch := ⟨.d, "物业服务人承接前期物业服务项目时", "", "按照国家有关规定与建设单位对物业共用部位、共用设施设备进行承接查验，承接查验相关费用由建设单位和物业服务人在前期物业服务合同中约定", ""⟩
theorem rule_e2ed5c52b1e0_35 (e) :
    evaluate check_e2ed5c52b1e0_35 e = .opposed ↔ Violated check_e2ed5c52b1e0_35 e :=
  conflict_iff _ _
example : tests check_e2ed5c52b1e0_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第四十九条（节选）　街道办事处或者乡镇人民政府、县级物业行政主管部门接到业主委员会或者物业管理委员会报告后，应当组织调解；
分句条件义务
-/
def check_e2ed5c52b1e0_49 : Branch := ⟨.d, "街道办事处或者乡镇人民政府、县级物业行政主管部门接到业主委员会或者物业管理委员会报告后", "", "组织调解", ""⟩
theorem rule_e2ed5c52b1e0_49 (e) :
    evaluate check_e2ed5c52b1e0_49 e = .opposed ↔ Violated check_e2ed5c52b1e0_49 e :=
  conflict_iff _ _
example : tests check_e2ed5c52b1e0_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第五十五条（节选）　由业主委员会或者物业管理委员会自行管理的，应当接受业主和居（村）民委员会的监督。
分句条件义务
-/
def check_e2ed5c52b1e0_55 : Branch := ⟨.d, "由业主委员会或者物业管理委员会自行管理的", "", "接受业主和居（村）民委员会的监督", ""⟩
theorem rule_e2ed5c52b1e0_55 (e) :
    evaluate check_e2ed5c52b1e0_55 e = .opposed ↔ Violated check_e2ed5c52b1e0_55 e :=
  conflict_iff _ _
example : tests check_e2ed5c52b1e0_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第五十六条（节选）　有停水、停电、停热、停气等情形的，施工单位应当在物业管理区域显著位置公告，公告内容包括施工周期、地点。
分句条件义务
-/
def check_e2ed5c52b1e0_56 : Branch := ⟨.d, "有停水、停电、停热、停气等情形的", "施工单位", "在物业管理区域显著位置公告，公告内容包括施工周期、地点", ""⟩
theorem rule_e2ed5c52b1e0_56 (e) :
    evaluate check_e2ed5c52b1e0_56 e = .opposed ↔ Violated check_e2ed5c52b1e0_56 e :=
  conflict_iff _ _
example : tests check_e2ed5c52b1e0_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第六十条（节选）　需要新增建设用地的，应当在当年新增建设用地计划中优先予以安排。
分句条件义务
-/
def check_c60da1b0126d_60 : Branch := ⟨.d, "需要新增建设用地的", "", "在当年新增建设用地计划中优先予以安排", ""⟩
theorem rule_c60da1b0126d_60 (e) :
    evaluate check_c60da1b0126d_60 e = .opposed ↔ Violated check_c60da1b0126d_60 e :=
  conflict_iff _ _
example : tests check_c60da1b0126d_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第五十七条（节选）　县级以上人民政府旅游主管部门审核旅游经营业务或者其他与旅游活动相关的申请时，应当查阅申请人信用状况，并作为重要参考依据。
条件下的两项义务
-/
def check_1d49744e4d96_57 : Branch := ⟨.dd, "县级以上人民政府旅游主管部门审核旅游经营业务或者其他与旅游活动相关的申请时", "", "查阅申请人信用状况", "作为重要参考依据"⟩
theorem rule_1d49744e4d96_57 (e) :
    evaluate check_1d49744e4d96_57 e = .opposed ↔ Violated check_1d49744e4d96_57 e :=
  conflict_iff _ _
example : tests check_1d49744e4d96_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第十四条（节选）　项目验收时，应当将科技成果转化情况纳入项目验收范围；
分句条件义务
-/
def check_e2406d99cb28_14 : Branch := ⟨.d, "项目验收时", "", "将科技成果转化情况纳入项目验收范围", ""⟩
theorem rule_e2406d99cb28_14 (e) :
    evaluate check_e2406d99cb28_14 e = .opposed ↔ Violated check_e2406d99cb28_14 e :=
  conflict_iff _ _
example : tests check_e2406d99cb28_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第十三条（节选）　内部审计人员不得兼任财务以及其他经营性工作，不得参与原经办业务的内部审计工作。
两项禁止
-/
def check_b8a8b0246b34_13 : Branch := ⟨.bb, "", "内部审计人员", "兼任财务以及其他经营性工作", "参与原经办业务的内部审计工作"⟩
theorem rule_b8a8b0246b34_13 (e) :
    evaluate check_b8a8b0246b34_13 e = .opposed ↔ Violated check_b8a8b0246b34_13 e :=
  conflict_iff _ _
example : tests check_b8a8b0246b34_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第三十三条（节选）　审计机关、主管部门发现单位领导人员或者被审计对象打击报复内部审计人员的，应当责令改正；
分句条件义务
-/
def check_b8a8b0246b34_33 : Branch := ⟨.d, "审计机关、主管部门发现单位领导人员或者被审计对象打击报复内部审计人员的", "", "责令改正", ""⟩
theorem rule_b8a8b0246b34_33 (e) :
    evaluate check_b8a8b0246b34_33 e = .opposed ↔ Violated check_b8a8b0246b34_33 e :=
  conflict_iff _ _
example : tests check_b8a8b0246b34_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第十八条（节选）　未经检验或者经检验质量不合格的，任何单位和个人不得生产、销售。
分句条件禁止
-/
def check_fbffbd5cd8bd_18 : Branch := ⟨.b, "未经检验或者经检验质量不合格的", "任何单位和个人", "生产、销售", ""⟩
theorem rule_fbffbd5cd8bd_18 (e) :
    evaluate check_fbffbd5cd8bd_18 e = .opposed ↔ Violated check_fbffbd5cd8bd_18 e :=
  conflict_iff _ _
example : tests check_fbffbd5cd8bd_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第四十二条（节选）　农村可再生能源开发利用工程未达到设计、施工标准或者质量、安全要求的，承担设计、施工的单位应当采取补救措施；
分句条件义务
-/
def check_fbffbd5cd8bd_42 : Branch := ⟨.d, "农村可再生能源开发利用工程未达到设计、施工标准或者质量、安全要求的", "承担设计、施工的单位", "采取补救措施", ""⟩
theorem rule_fbffbd5cd8bd_42 (e) :
    evaluate check_fbffbd5cd8bd_42 e = .opposed ↔ Violated check_fbffbd5cd8bd_42 e :=
  conflict_iff _ _
example : tests check_fbffbd5cd8bd_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第十五条（节选）　确需变更的，应当按照项目确定程序重新办理。
分句条件义务
-/
def check_3fe91283670b_15 : Branch := ⟨.d, "确需变更的", "", "按照项目确定程序重新办理", ""⟩
theorem rule_3fe91283670b_15 (e) :
    evaluate check_3fe91283670b_15 e = .opposed ↔ Violated check_3fe91283670b_15 e :=
  conflict_iff _ _
example : tests check_3fe91283670b_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第六条（节选）　任何组织不得以任何方式向农村集体经济组织及其成员进行摊派，不得强制农村集体经济组织及其成员提供劳务或者捐助。
两项禁止
-/
def check_dfdb2f762c2a_6 : Branch := ⟨.bb, "", "任何组织", "以任何方式向农村集体经济组织及其成员进行摊派", "强制农村集体经济组织及其成员提供劳务或者捐助"⟩
theorem rule_dfdb2f762c2a_6 (e) :
    evaluate check_dfdb2f762c2a_6 e = .opposed ↔ Violated check_dfdb2f762c2a_6 e :=
  conflict_iff _ _
example : tests check_dfdb2f762c2a_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第二十一条（节选）　夫妻关系、有直系血亲关系或者其他近亲属关系的，不得同时参选同一农村集体经济组织理事或者监事；
分句条件禁止
-/
def check_dfdb2f762c2a_21 : Branch := ⟨.b, "夫妻关系、有直系血亲关系或者其他近亲属关系的", "", "同时参选同一农村集体经济组织理事或者监事", ""⟩
theorem rule_dfdb2f762c2a_21 (e) :
    evaluate check_dfdb2f762c2a_21 e = .opposed ↔ Violated check_dfdb2f762c2a_21 e :=
  conflict_iff _ _
example : tests check_dfdb2f762c2a_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第二十六条（节选）　农村集体经济组织所有的建筑物、设施、设备等,使用年限在一年以上或者单位价值在一千元以上的，应当列为固定资产。
分句条件义务
-/
def check_dfdb2f762c2a_26 : Branch := ⟨.d, "农村集体经济组织所有的建筑物、设施、设备等,使用年限在一年以上或者单位价值在一千元以上的", "", "列为固定资产", ""⟩
theorem rule_dfdb2f762c2a_26 (e) :
    evaluate check_dfdb2f762c2a_26 e = .opposed ↔ Violated check_dfdb2f762c2a_26 e :=
  conflict_iff _ _
example : tests check_dfdb2f762c2a_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二十六条（节选）　任何单位和个人不得侵犯农民专业合作社的合法财产，不得违法向农民专业合作社及其成员集资、收费、摊派。
两项禁止
-/
def check_6d6745983cbc_26 : Branch := ⟨.bb, "", "任何单位和个人", "侵犯农民专业合作社的合法财产", "违法向农民专业合作社及其成员集资、收费、摊派"⟩
theorem rule_6d6745983cbc_26 (e) :
    evaluate check_6d6745983cbc_26 e = .opposed ↔ Violated check_6d6745983cbc_26 e :=
  conflict_iff _ _
example : tests check_6d6745983cbc_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第二十三条（节选）　依照国家规定确需占用的，应当经管理该灌排工程的水行政主管部门批准。
分句条件义务
-/
def check_342de8a767b8_23 : Branch := ⟨.d, "依照国家规定确需占用的", "", "经管理该灌排工程的水行政主管部门批准", ""⟩
theorem rule_342de8a767b8_23 (e) :
    evaluate check_342de8a767b8_23 e = .opposed ↔ Violated check_342de8a767b8_23 e :=
  conflict_iff _ _
example : tests check_342de8a767b8_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第二十四条（节选）　造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_342de8a767b8_24 : Branch := ⟨.d, "造成损失的", "", "依法给予补偿", ""⟩
theorem rule_342de8a767b8_24 (e) :
    evaluate check_342de8a767b8_24 e = .opposed ↔ Violated check_342de8a767b8_24 e :=
  conflict_iff _ _
example : tests check_342de8a767b8_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十七条（节选）　当事人对价格主管部门作出的处罚决定不服的，应当先依法申请行政复议；
分句条件义务
-/
def check_5381e953ac77_17 : Branch := ⟨.d, "当事人对价格主管部门作出的处罚决定不服的", "", "先依法申请行政复议", ""⟩
theorem rule_5381e953ac77_17 (e) :
    evaluate check_5381e953ac77_17 e = .opposed ↔ Violated check_5381e953ac77_17 e :=
  conflict_iff _ _
example : tests check_5381e953ac77_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第三十三条（节选）　给劳动者造成损害的，应当承担赔偿责任。
分句条件义务
-/
def check_87247e0a3ac6_33 : Branch := ⟨.d, "给劳动者造成损害的", "", "承担赔偿责任", ""⟩
theorem rule_87247e0a3ac6_33 (e) :
    evaluate check_87247e0a3ac6_33 e = .opposed ↔ Violated check_87247e0a3ac6_33 e :=
  conflict_iff _ _
example : tests check_87247e0a3ac6_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第二十七条（节选）　城市市容环境卫生行政主管部门依照有关法律、法规批准前，应当征得城市、县文物和城乡规划主管部门同意。
分句条件义务
-/
def check_6a7768162515_27 : Branch := ⟨.d, "城市市容环境卫生行政主管部门依照有关法律、法规批准前", "", "征得城市、县文物和城乡规划主管部门同意", ""⟩
theorem rule_6a7768162515_27 (e) :
    evaluate check_6a7768162515_27 e = .opposed ↔ Violated check_6a7768162515_27 e :=
  conflict_iff _ _
example : tests check_6a7768162515_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第三十八条（节选）　对涉嫌犯罪的，应当依法立案侦查。
分句条件义务
-/
def check_ad98c66443ab_38 : Branch := ⟨.d, "对涉嫌犯罪的", "", "依法立案侦查", ""⟩
theorem rule_ad98c66443ab_38 (e) :
    evaluate check_ad98c66443ab_38 e = .opposed ↔ Violated check_ad98c66443ab_38 e :=
  conflict_iff _ _
example : tests check_ad98c66443ab_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第四十八条（节选）　电力行政管理部门或者供电企业对窃电行为认定、处理错误的，应当为当事人恢复名誉；
分句条件义务
-/
def check_ad98c66443ab_48 : Branch := ⟨.d, "电力行政管理部门或者供电企业对窃电行为认定、处理错误的", "", "为当事人恢复名誉", ""⟩
theorem rule_ad98c66443ab_48 (e) :
    evaluate check_ad98c66443ab_48 e = .opposed ↔ Violated check_ad98c66443ab_48 e :=
  conflict_iff _ _
example : tests check_ad98c66443ab_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第十四条（节选）　受到停止执业处罚期满后未到五年的，不得担任司法鉴定机构负责人。
分句条件禁止
-/
def check_a7757cac9279_14 : Branch := ⟨.b, "受到停止执业处罚期满后未到五年的", "", "担任司法鉴定机构负责人", ""⟩
theorem rule_a7757cac9279_14 (e) :
    evaluate check_a7757cac9279_14 e = .opposed ↔ Violated check_a7757cac9279_14 e :=
  conflict_iff _ _
example : tests check_a7757cac9279_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第三十二条（节选）　司法鉴定完成后，司法鉴定机构应当按照司法鉴定文书规范要求向委托人出具司法鉴定文书，并加盖司法鉴定专用章。
条件下的两项义务
-/
def check_a7757cac9279_32 : Branch := ⟨.dd, "司法鉴定完成后", "司法鉴定机构", "按照司法鉴定文书规范要求向委托人出具司法鉴定文书", "加盖司法鉴定专用章"⟩
theorem rule_a7757cac9279_32 (e) :
    evaluate check_a7757cac9279_32 e = .opposed ↔ Violated check_a7757cac9279_32 e :=
  conflict_iff _ _
example : tests check_a7757cac9279_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十二条（节选）　不提请审议的，应当向人大常委会会议报告或者向提案人说明情况。
分句条件义务
-/
def check_bfd7338bf585_12 : Branch := ⟨.d, "不提请审议的", "", "向人大常委会会议报告或者向提案人说明情况", ""⟩
theorem rule_bfd7338bf585_12 (e) :
    evaluate check_bfd7338bf585_12 e = .opposed ↔ Violated check_bfd7338bf585_12 e :=
  conflict_iff _ _
example : tests check_bfd7338bf585_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第十五条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当按照省有关规定缴纳耕地开垦费，专款用于开垦新的耕地。
分句条件义务
-/
def check_c35184502caf_15 : Branch := ⟨.d, "没有条件开垦或者开垦的耕地不符合要求的", "", "按照省有关规定缴纳耕地开垦费，专款用于开垦新的耕地", ""⟩
theorem rule_c35184502caf_15 (e) :
    evaluate check_c35184502caf_15 e = .opposed ↔ Violated check_c35184502caf_15 e :=
  conflict_iff _ _
example : tests check_c35184502caf_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四十二条（节选）　农村村民申请宅基地的，应当以户为单位向农村集体经济组织提出申请；
分句条件义务
-/
def check_c35184502caf_42 : Branch := ⟨.d, "农村村民申请宅基地的", "", "以户为单位向农村集体经济组织提出申请", ""⟩
theorem rule_c35184502caf_42 (e) :
    evaluate check_c35184502caf_42 e = .opposed ↔ Violated check_c35184502caf_42 e :=
  conflict_iff _ _
example : tests check_c35184502caf_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第十八条（节选）　修改城市设计的，应当按照原批准程序进行；
分句条件义务
-/
def check_2f5df1a2147b_18 : Branch := ⟨.d, "修改城市设计的", "", "按照原批准程序进行", ""⟩
theorem rule_2f5df1a2147b_18 (e) :
    evaluate check_2f5df1a2147b_18 e = .opposed ↔ Violated check_2f5df1a2147b_18 e :=
  conflict_iff _ _
example : tests check_2f5df1a2147b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第四十九条（节选）　不属于本部门职责范围的，应当及时转告相关部门并告知举报人。
分句条件义务
-/
def check_2f5df1a2147b_49 : Branch := ⟨.d, "不属于本部门职责范围的", "", "及时转告相关部门并告知举报人", ""⟩
theorem rule_2f5df1a2147b_49 (e) :
    evaluate check_2f5df1a2147b_49 e = .opposed ↔ Violated check_2f5df1a2147b_49 e :=
  conflict_iff _ _
example : tests check_2f5df1a2147b_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十五条（节选）　原有分散锅炉改造后并入集中供热管网的，不得向居民用户收取供热基础设施配套费；
分句条件禁止
-/
def check_4e963ceef32e_15 : Branch := ⟨.b, "原有分散锅炉改造后并入集中供热管网的", "", "向居民用户收取供热基础设施配套费", ""⟩
theorem rule_4e963ceef32e_15 (e) :
    evaluate check_4e963ceef32e_15 e = .opposed ↔ Violated check_4e963ceef32e_15 e :=
  conflict_iff _ _
example : tests check_4e963ceef32e_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第四十条（节选）　已安装供热计量装置和室温调控装置的，应当推行热计量收费；
分句条件义务
-/
def check_4e963ceef32e_40 : Branch := ⟨.d, "已安装供热计量装置和室温调控装置的", "", "推行热计量收费", ""⟩
theorem rule_4e963ceef32e_40 (e) :
    evaluate check_4e963ceef32e_40 e = .opposed ↔ Violated check_4e963ceef32e_40 e :=
  conflict_iff _ _
example : tests check_4e963ceef32e_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第四十九条（节选）　造成损失的，应当赔偿。
分句条件义务
-/
def check_4e963ceef32e_49 : Branch := ⟨.d, "造成损失的", "", "赔偿", ""⟩
theorem rule_4e963ceef32e_49 (e) :
    evaluate check_4e963ceef32e_49 e = .opposed ↔ Violated check_4e963ceef32e_49 e :=
  conflict_iff _ _
example : tests check_4e963ceef32e_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第五十五条（节选）　抢修后，现场四方负责人应当在抢修单上签字，并共同做好用户相关财产的安全保障工作。
条件下的两项义务
-/
def check_4e963ceef32e_55 : Branch := ⟨.dd, "抢修后", "现场四方负责人", "在抢修单上签字", "共同做好用户相关财产的安全保障工作"⟩
theorem rule_4e963ceef32e_55 (e) :
    evaluate check_4e963ceef32e_55 e = .opposed ↔ Violated check_4e963ceef32e_55 e :=
  conflict_iff _ _
example : tests check_4e963ceef32e_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第十六条（节选）　经批准临时占用道路的，占用单位或者个人应当保持占用道路周围环境卫生整洁，并及时清除相关废弃物。
条件下的两项义务
-/
def check_0de4efdd2590_16 : Branch := ⟨.dd, "经批准临时占用道路的", "占用单位或者个人", "保持占用道路周围环境卫生整洁", "及时清除相关废弃物"⟩
theorem rule_0de4efdd2590_16 (e) :
    evaluate check_0de4efdd2590_16 e = .opposed ↔ Violated check_0de4efdd2590_16 e :=
  conflict_iff _ _
example : tests check_0de4efdd2590_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第十八条（节选）　机动车拉运建筑垃圾及散装货物、液体货物的，应当覆盖、密封，不得遗撒、泄漏污染道路。
条件下的义务与禁止
-/
def check_0de4efdd2590_18 : Branch := ⟨.db, "机动车拉运建筑垃圾及散装货物、液体货物的", "", "覆盖、密封", "遗撒、泄漏污染道路"⟩
theorem rule_0de4efdd2590_18 (e) :
    evaluate check_0de4efdd2590_18 e = .opposed ↔ Violated check_0de4efdd2590_18 e :=
  conflict_iff _ _
example : tests check_0de4efdd2590_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第十四条（节选）　开发企业取得开发项目后，应当依法办理土地使用权审批手续，取得土地使用权。
分句条件义务
-/
def check_cd1a5c8936f2_14 : Branch := ⟨.d, "开发企业取得开发项目后", "", "依法办理土地使用权审批手续，取得土地使用权", ""⟩
theorem rule_cd1a5c8936f2_14 (e) :
    evaluate check_cd1a5c8936f2_14 e = .opposed ↔ Violated check_cd1a5c8936f2_14 e :=
  conflict_iff _ _
example : tests check_cd1a5c8936f2_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第十五条（节选）　开发企业在房地产开发建设过程中，应当严格执行开发项目建设合同和规划批准文件，不得擅自改变规划设计条件；
条件下的义务与禁止
-/
def check_cd1a5c8936f2_15 : Branch := ⟨.db, "开发企业在房地产开发建设过程中", "", "严格执行开发项目建设合同和规划批准文件", "擅自改变规划设计条件"⟩
theorem rule_cd1a5c8936f2_15 (e) :
    evaluate check_cd1a5c8936f2_15 e = .opposed ↔ Violated check_cd1a5c8936f2_15 e :=
  conflict_iff _ _
example : tests check_cd1a5c8936f2_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第二十三条（节选）　检定不合格的，应当及时维修或者更换。
分句条件义务
-/
def check_0a5e361c8c30_23 : Branch := ⟨.d, "检定不合格的", "", "及时维修或者更换", ""⟩
theorem rule_0a5e361c8c30_23 (e) :
    evaluate check_0a5e361c8c30_23 e = .opposed ↔ Violated check_0a5e361c8c30_23 e :=
  conflict_iff _ _
example : tests check_0a5e361c8c30_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第四十四条（节选）　拒不改正的，不得投入使用。
分句条件禁止
-/
def check_0a5e361c8c30_44 : Branch := ⟨.b, "拒不改正的", "", "投入使用", ""⟩
theorem rule_0a5e361c8c30_44 (e) :
    evaluate check_0a5e361c8c30_44 e = .opposed ↔ Violated check_0a5e361c8c30_44 e :=
  conflict_iff _ _
example : tests check_0a5e361c8c30_44 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第十八条（节选）　举报的违法行为属于本部门职责范围的，应当及时核实、处理，并答复实名举报人；
条件下的两项义务
-/
def check_97badc8bd6e7_18 : Branch := ⟨.dd, "举报的违法行为属于本部门职责范围的", "", "及时核实、处理", "答复实名举报人"⟩
theorem rule_97badc8bd6e7_18 (e) :
    evaluate check_97badc8bd6e7_18 e = .opposed ↔ Violated check_97badc8bd6e7_18 e :=
  conflict_iff _ _
example : tests check_97badc8bd6e7_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第二十七条（节选）　已经建成的，应当按照国家和省有关规定进行技术改造。
分句条件义务
-/
def check_97badc8bd6e7_27 : Branch := ⟨.d, "已经建成的", "", "按照国家和省有关规定进行技术改造", ""⟩
theorem rule_97badc8bd6e7_27 (e) :
    evaluate check_97badc8bd6e7_27 e = .opposed ↔ Violated check_97badc8bd6e7_27 e :=
  conflict_iff _ _
example : tests check_97badc8bd6e7_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第五十四条（节选）　在错峰生产期间，大型建设工程和产能过剩行业企业应当对生产经营活动进行调整，减少或者停止排放大气污染物的生产、作业。
分句条件义务
-/
def check_97badc8bd6e7_54 : Branch := ⟨.d, "在错峰生产期间", "大型建设工程和产能过剩行业企业", "对生产经营活动进行调整，减少或者停止排放大气污染物的生产、作业", ""⟩
theorem rule_97badc8bd6e7_54 (e) :
    evaluate check_97badc8bd6e7_54 e = .opposed ↔ Violated check_97badc8bd6e7_54 e :=
  conflict_iff _ _
example : tests check_97badc8bd6e7_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第六十条（节选）　预警信息发布后，人民政府及其有关部门应当通过电视、广播、网络、短信等途径告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动。
分句条件义务
-/
def check_97badc8bd6e7_60 : Branch := ⟨.d, "预警信息发布后", "人民政府及其有关部门", "通过电视、广播、网络、短信等途径告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动", ""⟩
theorem rule_97badc8bd6e7_60 (e) :
    evaluate check_97badc8bd6e7_60 e = .opposed ↔ Violated check_97badc8bd6e7_60 e :=
  conflict_iff _ _
example : tests check_97badc8bd6e7_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第十一条（节选）　不能安排补休的，应当按照女职工应休未休产假、休假天数工资标准的200%支付女职工工资报酬。
分句条件义务
-/
def check_5fdd8cd342ff_11 : Branch := ⟨.d, "不能安排补休的", "", "按照女职工应休未休产假、休假天数工资标准的200%支付女职工工资报酬", ""⟩
theorem rule_5fdd8cd342ff_11 (e) :
    evaluate check_5fdd8cd342ff_11 e = .opposed ↔ Violated check_5fdd8cd342ff_11 e :=
  conflict_iff _ _
example : tests check_5fdd8cd342ff_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第十五条（节选）　不足三个月的，应当在培训前报县级以上宗教事务部门备案。
分句条件义务
-/
def check_38e54e2cbd06_15 : Branch := ⟨.d, "不足三个月的", "", "在培训前报县级以上宗教事务部门备案", ""⟩
theorem rule_38e54e2cbd06_15 (e) :
    evaluate check_38e54e2cbd06_15 e = .opposed ↔ Violated check_38e54e2cbd06_15 e :=
  conflict_iff _ _
example : tests check_38e54e2cbd06_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三十三条（节选）　活动举行前，应当将活动方案报县级以上宗教事务部门备案。
分句条件义务
-/
def check_38e54e2cbd06_33 : Branch := ⟨.d, "活动举行前", "", "将活动方案报县级以上宗教事务部门备案", ""⟩
theorem rule_38e54e2cbd06_33 (e) :
    evaluate check_38e54e2cbd06_33 e = .opposed ↔ Violated check_38e54e2cbd06_33 e :=
  conflict_iff _ _
example : tests check_38e54e2cbd06_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第四十一条（节选）　一万元以上十万元以下的，应当向县级以上宗教事务部门报备。
分句条件义务
-/
def check_38e54e2cbd06_41 : Branch := ⟨.d, "一万元以上十万元以下的", "", "向县级以上宗教事务部门报备", ""⟩
theorem rule_38e54e2cbd06_41 (e) :
    evaluate check_38e54e2cbd06_41 e = .opposed ↔ Violated check_38e54e2cbd06_41 e :=
  conflict_iff _ _
example : tests check_38e54e2cbd06_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第二十条（节选）　常务委员会对专项工作报告作出决议的，人民政府、监察委员会、人民法院或者人民检察院应当在决议规定的期限内，将执行决议情况向常务委员会报告。
分句条件义务
-/
def check_4c1bc09cc0a7_20 : Branch := ⟨.d, "常务委员会对专项工作报告作出决议的", "人民政府、监察委员会、人民法院或者人民检察院", "在决议规定的期限内，将执行决议情况向常务委员会报告", ""⟩
theorem rule_4c1bc09cc0a7_20 (e) :
    evaluate check_4c1bc09cc0a7_20 e = .opposed ↔ Violated check_4c1bc09cc0a7_20 e :=
  conflict_iff _ _
example : tests check_4c1bc09cc0a7_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第二十九条（节选）　经济运行发生重大变化时，县级以上人民政府应当向本级人民代表大会常务委员会报告，作出说明。
分句条件义务
-/
def check_4c1bc09cc0a7_29 : Branch := ⟨.d, "经济运行发生重大变化时", "县级以上人民政府", "向本级人民代表大会常务委员会报告，作出说明", ""⟩
theorem rule_4c1bc09cc0a7_29 (e) :
    evaluate check_4c1bc09cc0a7_29 e = .opposed ↔ Violated check_4c1bc09cc0a7_29 e :=
  conflict_iff _ _
example : tests check_4c1bc09cc0a7_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第十七条（节选）　企业事业单位改革时，不得以任何理由歧视女职工，损害女职工的利益。
分句条件禁止
-/
def check_2e9ac0e0265f_17 : Branch := ⟨.b, "企业事业单位改革时", "", "以任何理由歧视女职工，损害女职工的利益", ""⟩
theorem rule_2e9ac0e0265f_17 (e) :
    evaluate check_2e9ac0e0265f_17 e = .opposed ↔ Violated check_2e9ac0e0265f_17 e :=
  conflict_iff _ _
example : tests check_2e9ac0e0265f_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十六条（节选）　任何组织或者个人不得强索、侵吞、冒领、截留、克扣侨汇，也不得强行摊派、借贷。
两项禁止
-/
def check_4a7fc570db0b_16 : Branch := ⟨.bb, "", "任何组织或者个人", "强索、侵吞、冒领、截留、克扣侨汇", "强行摊派、借贷"⟩
theorem rule_4a7fc570db0b_16 (e) :
    evaluate check_4a7fc570db0b_16 e = .opposed ↔ Violated check_4a7fc570db0b_16 e :=
  conflict_iff _ _
example : tests check_4a7fc570db0b_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第六条（节选）　省人民政府、辖有民族自治地方的市人民政府（以下简称上级人民政府）及其职能部门在制定国民经济和社会发展中长期规划时，应当有推动民族自治地方加快发展的目标和任务的专门规定，并有相应的保障措施。
条件下的两项义务
-/
def check_4304734b002e_6 : Branch := ⟨.dd, "省人民政府、辖有民族自治地方的市人民政府（以下简称上级人民政府）及其职能部门在制定国民经济和社会发展中长期规划时", "", "有推动民族自治地方加快发展的目标和任务的专门规定", "有相应的保障措施"⟩
theorem rule_4304734b002e_6 (e) :
    evaluate check_4304734b002e_6 e = .opposed ↔ Violated check_4304734b002e_6 e :=
  conflict_iff _ _
example : tests check_4304734b002e_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第二十三条（节选）　在换届选举时，应当依法和按照有关规定配齐、配强少数民族干部。
分句条件义务
-/
def check_4304734b002e_23 : Branch := ⟨.d, "在换届选举时", "", "依法和按照有关规定配齐、配强少数民族干部", ""⟩
theorem rule_4304734b002e_23 (e) :
    evaluate check_4304734b002e_23 e = .opposed ↔ Violated check_4304734b002e_23 e :=
  conflict_iff _ _
example : tests check_4304734b002e_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第十五条（节选）　广播、电视播出单位改变气象预报节目播发时间安排的，应当事先征得有关气象台站的同意；
分句条件义务
-/
def check_7e0b5c96dda3_15 : Branch := ⟨.d, "广播、电视播出单位改变气象预报节目播发时间安排的", "", "事先征得有关气象台站的同意", ""⟩
theorem rule_7e0b5c96dda3_15 (e) :
    evaluate check_7e0b5c96dda3_15 e = .opposed ↔ Violated check_7e0b5c96dda3_15 e :=
  conflict_iff _ _
example : tests check_7e0b5c96dda3_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二十五条（节选）　执法人员在履行监督检查职责时，应当向被检查的单位和个人出示行政执法证件，遵守执法程序。
分句条件义务
-/
def check_7e0b5c96dda3_25 : Branch := ⟨.d, "执法人员在履行监督检查职责时", "", "向被检查的单位和个人出示行政执法证件，遵守执法程序", ""⟩
theorem rule_7e0b5c96dda3_25 (e) :
    evaluate check_7e0b5c96dda3_25 e = .opposed ↔ Violated check_7e0b5c96dda3_25 e :=
  conflict_iff _ _
example : tests check_7e0b5c96dda3_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第二十四条（节选）　饮用水水源保护区经省人民政府依法划定后，市、县人民政府应当设置明显标志，并予以公告。
条件下的两项义务
-/
def check_abb45b412ec9_24 : Branch := ⟨.dd, "饮用水水源保护区经省人民政府依法划定后", "市、县人民政府", "设置明显标志", "予以公告"⟩
theorem rule_abb45b412ec9_24 (e) :
    evaluate check_abb45b412ec9_24 e = .opposed ↔ Violated check_abb45b412ec9_24 e :=
  conflict_iff _ _
example : tests check_abb45b412ec9_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第二十一条（节选）　种子管理部门进行监督检查时，当事人应当协助、配合，不得拒绝、阻挠。
条件下的义务与禁止
-/
def check_9c206fe880b5_21 : Branch := ⟨.db, "种子管理部门进行监督检查时", "当事人", "协助、配合", "拒绝、阻挠"⟩
theorem rule_9c206fe880b5_21 (e) :
    evaluate check_9c206fe880b5_21 e = .opposed ↔ Violated check_9c206fe880b5_21 e :=
  conflict_iff _ _
example : tests check_9c206fe880b5_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第九条（节选）　未设专职工会主席或者副主席的，应当配备工会专职或者兼职工作人员。
分句条件义务
-/
def check_d15cef4cd80c_9 : Branch := ⟨.d, "未设专职工会主席或者副主席的", "", "配备工会专职或者兼职工作人员", ""⟩
theorem rule_d15cef4cd80c_9 (e) :
    evaluate check_d15cef4cd80c_9 e = .opposed ↔ Violated check_d15cef4cd80c_9 e :=
  conflict_iff _ _
example : tests check_d15cef4cd80c_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第十七条（节选）　工会及其工作人员应当保守调查中知悉的商业秘密和工作秘密，不得泄露当事人的个人信息。
义务与禁止
-/
def check_d15cef4cd80c_17 : Branch := ⟨.db, "", "工会及其工作人员", "保守调查中知悉的商业秘密和工作秘密", "泄露当事人的个人信息"⟩
theorem rule_d15cef4cd80c_17 (e) :
    evaluate check_d15cef4cd80c_17 e = .opposed ↔ Violated check_d15cef4cd80c_17 e :=
  conflict_iff _ _
example : tests check_d15cef4cd80c_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第三十五条（节选）　工程结算过程中因计量或者计价发生争议的，应当按照合同约定的争议解决方式处理；
分句条件义务
-/
def check_ad3088d52116_35 : Branch := ⟨.d, "工程结算过程中因计量或者计价发生争议的", "", "按照合同约定的争议解决方式处理", ""⟩
theorem rule_ad3088d52116_35 (e) :
    evaluate check_ad3088d52116_35 e = .opposed ↔ Violated check_ad3088d52116_35 e :=
  conflict_iff _ _
example : tests check_ad3088d52116_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第四十八条（节选）　县级以上人民政府住房和城乡建设行政主管部门的监督检查人员开展监督检查时，应当依法进行，出示有效行政执法证件；
分句条件义务
-/
def check_ad3088d52116_48 : Branch := ⟨.d, "县级以上人民政府住房和城乡建设行政主管部门的监督检查人员开展监督检查时", "", "依法进行，出示有效行政执法证件", ""⟩
theorem rule_ad3088d52116_48 (e) :
    evaluate check_ad3088d52116_48 e = .opposed ↔ Violated check_ad3088d52116_48 e :=
  conflict_iff _ _
example : tests check_ad3088d52116_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第十一条（节选）　未受聘于勘察、设计单位的，不得从事勘察、设计活动。
分句条件禁止
-/
def check_c2c080fa5a85_11 : Branch := ⟨.b, "未受聘于勘察、设计单位的", "", "从事勘察、设计活动", ""⟩
theorem rule_c2c080fa5a85_11 (e) :
    evaluate check_c2c080fa5a85_11 e = .opposed ↔ Violated check_c2c080fa5a85_11 e :=
  conflict_iff _ _
example : tests check_c2c080fa5a85_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第十一条（节选）　工程质量监督机构对建设工程项目实施质量监督前，应当将《建设工程项目质量监督工作方案》送达建设单位、施工单位和监理单位，并对相关单位进行技术交底。
条件下的两项义务
-/
def check_751d72f078e2_11 : Branch := ⟨.dd, "工程质量监督机构对建设工程项目实施质量监督前", "", "将《建设工程项目质量监督工作方案》送达建设单位、施工单位和监理单位", "对相关单位进行技术交底"⟩
theorem rule_751d72f078e2_11 (e) :
    evaluate check_751d72f078e2_11 e = .opposed ↔ Violated check_751d72f078e2_11 e :=
  conflict_iff _ _
example : tests check_751d72f078e2_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第五十条（节选）　任何组织和个人不得强行指派志愿者、志愿服务组织提供服务，不得以志愿服务名义进行营利性或者与志愿服务无关的活动。
两项禁止
-/
def check_73d48fc7b4ed_50 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿者、志愿服务组织提供服务", "以志愿服务名义进行营利性或者与志愿服务无关的活动"⟩
theorem rule_73d48fc7b4ed_50 (e) :
    evaluate check_73d48fc7b4ed_50 e = .opposed ↔ Violated check_73d48fc7b4ed_50 e :=
  conflict_iff _ _
example : tests check_73d48fc7b4ed_50 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第三十一条（节选）　各级人民政府及其投资促进主管部门、发展和改革、工业和信息化等有关部门应当履行向投资者依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_bd7007b3b854_31 : Branch := ⟨.db, "", "各级人民政府及其投资促进主管部门、发展和改革、工业和信息化等有关部门", "履行向投资者依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_bd7007b3b854_31 (e) :
    evaluate check_bd7007b3b854_31 e = .opposed ↔ Violated check_bd7007b3b854_31 e :=
  conflict_iff _ _
example : tests check_bd7007b3b854_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十一条（节选）　父母或者其他监护人应当依法保证适龄的未成年子女或者被监护的未成年人接受义务教育，不得迫使其辍学。
义务与禁止
-/
def check_8e306630cda0_11 : Branch := ⟨.db, "", "父母或者其他监护人", "依法保证适龄的未成年子女或者被监护的未成年人接受义务教育", "迫使其辍学"⟩
theorem rule_8e306630cda0_11 (e) :
    evaluate check_8e306630cda0_11 e = .opposed ↔ Violated check_8e306630cda0_11 e :=
  conflict_iff _ _
example : tests check_8e306630cda0_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十一条（节选）　对强奸、嫖宿、拐卖未成年人或者诱骗、胁迫、组织、教唆未成年人进行违法犯罪活动的，应当依法从重惩处。
分句条件义务
-/
def check_8e306630cda0_51 : Branch := ⟨.d, "对强奸、嫖宿、拐卖未成年人或者诱骗、胁迫、组织、教唆未成年人进行违法犯罪活动的", "", "依法从重惩处", ""⟩
theorem rule_8e306630cda0_51 (e) :
    evaluate check_8e306630cda0_51 e = .opposed ↔ Violated check_8e306630cda0_51 e :=
  conflict_iff _ _
example : tests check_8e306630cda0_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第三十条（节选）　各级机关应当根据工作需要和机关运行经费预算制定公务接待费、公务用车购置和运行费、因公出国（境）费支出计划，不得挪用其他预算资金用于公务接待、公务用车购置和运行或者因公出国（境）。
义务与禁止
-/
def check_cfbe950072cf_30 : Branch := ⟨.db, "", "各级机关", "根据工作需要和机关运行经费预算制定公务接待费、公务用车购置和运行费、因公出国（境）费支出计划", "挪用其他预算资金用于公务接待、公务用车购置和运行或者因公出国（境）"⟩
theorem rule_cfbe950072cf_30 (e) :
    evaluate check_cfbe950072cf_30 e = .opposed ↔ Violated check_cfbe950072cf_30 e :=
  conflict_iff _ _
example : tests check_cfbe950072cf_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第二十三条（节选）　任何单位和个人不得侵占、挪用国家档案馆的馆舍，不得擅自改变国家档案馆馆舍的功能和用途。
两项禁止
-/
def check_ed81c7c294a7_23 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、挪用国家档案馆的馆舍", "擅自改变国家档案馆馆舍的功能和用途"⟩
theorem rule_ed81c7c294a7_23 (e) :
    evaluate check_ed81c7c294a7_23 e = .opposed ↔ Violated check_ed81c7c294a7_23 e :=
  conflict_iff _ _
example : tests check_ed81c7c294a7_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三十四条（节选）　没有约定的，应当征得档案所有者的同意。
分句条件义务
-/
def check_ed81c7c294a7_34 : Branch := ⟨.d, "没有约定的", "", "征得档案所有者的同意", ""⟩
theorem rule_ed81c7c294a7_34 (e) :
    evaluate check_ed81c7c294a7_34 e = .opposed ↔ Violated check_ed81c7c294a7_34 e :=
  conflict_iff _ _
example : tests check_ed81c7c294a7_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第五十一条（节选）　机关、团体、企业事业单位和其他组织向档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
分句条件义务
-/
def check_ed81c7c294a7_51 : Branch := ⟨.d, "机关、团体、企业事业单位和其他组织向档案馆移交档案时", "", "对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作", ""⟩
theorem rule_ed81c7c294a7_51 (e) :
    evaluate check_ed81c7c294a7_51 e = .opposed ↔ Violated check_ed81c7c294a7_51 e :=
  conflict_iff _ _
example : tests check_ed81c7c294a7_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第三十七条（节选）　当事人无行为能力的，应当经其监护人签字同意。
分句条件义务
-/
def check_2faecfb8e650_37 : Branch := ⟨.d, "当事人无行为能力的", "", "经其监护人签字同意", ""⟩
theorem rule_2faecfb8e650_37 (e) :
    evaluate check_2faecfb8e650_37 e = .opposed ↔ Violated check_2faecfb8e650_37 e :=
  conflict_iff _ _
example : tests check_2faecfb8e650_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第四十八条（节选）　民办学校变更举办者或者在举办者内部调整出资比例的，应当报审批机关核准，并办理相应的变更登记手续。
条件下的两项义务
-/
def check_22f965fc617c_48 : Branch := ⟨.dd, "民办学校变更举办者或者在举办者内部调整出资比例的", "", "报审批机关核准", "办理相应的变更登记手续"⟩
theorem rule_22f965fc617c_48 (e) :
    evaluate check_22f965fc617c_48 e = .opposed ↔ Violated check_22f965fc617c_48 e :=
  conflict_iff _ _
example : tests check_22f965fc617c_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第四十九条（节选）　民办学校变更学校地址或者在审批机关批准的区域外增设教学地点的，应当重新办理审批、登记手续；
分句条件义务
-/
def check_22f965fc617c_49 : Branch := ⟨.d, "民办学校变更学校地址或者在审批机关批准的区域外增设教学地点的", "", "重新办理审批、登记手续", ""⟩
theorem rule_22f965fc617c_49 (e) :
    evaluate check_22f965fc617c_49 e = .opposed ↔ Violated check_22f965fc617c_49 e :=
  conflict_iff _ _
example : tests check_22f965fc617c_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第五十一条（节选）　有关部门向民办学校收取费用时，应当出示法定依据，并向民办学校出具收费票据。
条件下的两项义务
-/
def check_22f965fc617c_51 : Branch := ⟨.dd, "有关部门向民办学校收取费用时", "", "出示法定依据", "向民办学校出具收费票据"⟩
theorem rule_22f965fc617c_51 (e) :
    evaluate check_22f965fc617c_51 e = .opposed ↔ Violated check_22f965fc617c_51 e :=
  conflict_iff _ _
example : tests check_22f965fc617c_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第十一条（节选）　任何单位和个人在传播公众气象信息时，不得更改信息内容和结论，不得传播虚假信息和通过非法渠道获得的信息。
条件下的两项禁止
-/
def check_c50aadf5543a_11 : Branch := ⟨.bb, "任何单位和个人在传播公众气象信息时", "", "更改信息内容和结论", "传播虚假信息和通过非法渠道获得的信息"⟩
theorem rule_c50aadf5543a_11 (e) :
    evaluate check_c50aadf5543a_11 e = .opposed ↔ Violated check_c50aadf5543a_11 e :=
  conflict_iff _ _
example : tests check_c50aadf5543a_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第二十七条（节选）　气象灾害发生地的单位和个人应当向调查人员如实提供情况，不得以任何理由隐瞒、谎报或者授意他人隐瞒、谎报气象灾害情况。
义务与禁止
-/
def check_4d08e0b01843_27 : Branch := ⟨.db, "", "气象灾害发生地的单位和个人", "向调查人员如实提供情况", "以任何理由隐瞒、谎报或者授意他人隐瞒、谎报气象灾害情况"⟩
theorem rule_4d08e0b01843_27 (e) :
    evaluate check_4d08e0b01843_27 e = .opposed ↔ Violated check_4d08e0b01843_27 e :=
  conflict_iff _ _
example : tests check_4d08e0b01843_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二十四条（节选）　暂时停止原因消除的，应当立即恢复水上搜寻救助行动。
分句条件义务
-/
def check_918676760e8d_24 : Branch := ⟨.d, "暂时停止原因消除的", "", "立即恢复水上搜寻救助行动", ""⟩
theorem rule_918676760e8d_24 (e) :
    evaluate check_918676760e8d_24 e = .opposed ↔ Violated check_918676760e8d_24 e :=
  conflict_iff _ _
example : tests check_918676760e8d_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第二十二条（节选）　在五度以上十五度以下荒坡地开垦种植农作物的，应当根据不同情况，采取修建梯田、坡面水系整治、蓄水保土耕作等水土保持措施。
分句条件义务
-/
def check_6a7349b3b443_22 : Branch := ⟨.d, "在五度以上十五度以下荒坡地开垦种植农作物的", "", "根据不同情况，采取修建梯田、坡面水系整治、蓄水保土耕作等水土保持措施", ""⟩
theorem rule_6a7349b3b443_22 (e) :
    evaluate check_6a7349b3b443_22 e = .opposed ↔ Violated check_6a7349b3b443_22 e :=
  conflict_iff _ _
example : tests check_6a7349b3b443_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第三十五条（节选）　已在十五度以上的坡地开垦种植农作物的，县级人民政府应当制定限期退耕还林、还草计划，并组织落实；
条件下的两项义务
-/
def check_6a7349b3b443_35 : Branch := ⟨.dd, "已在十五度以上的坡地开垦种植农作物的", "县级人民政府", "制定限期退耕还林、还草计划", "组织落实"⟩
theorem rule_6a7349b3b443_35 (e) :
    evaluate check_6a7349b3b443_35 e = .opposed ↔ Violated check_6a7349b3b443_35 e :=
  conflict_iff _ _
example : tests check_6a7349b3b443_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第十六条（节选）　已经围垦的，应当按照国家规定的防洪标准进行治理，有计划地退地还湖。
分句条件义务
-/
def check_e30c4a30459d_16 : Branch := ⟨.d, "已经围垦的", "", "按照国家规定的防洪标准进行治理，有计划地退地还湖", ""⟩
theorem rule_e30c4a30459d_16 (e) :
    evaluate check_e30c4a30459d_16 e = .opposed ↔ Violated check_e30c4a30459d_16 e :=
  conflict_iff _ _
example : tests check_e30c4a30459d_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第十九条（节选）　任何单位和个人不得任意裁弯取直、改变河道岸线，不得擅自填堵、缩窄、硬化河道。
两项禁止
-/
def check_e30c4a30459d_19 : Branch := ⟨.bb, "", "任何单位和个人", "任意裁弯取直、改变河道岸线", "擅自填堵、缩窄、硬化河道"⟩
theorem rule_e30c4a30459d_19 (e) :
    evaluate check_e30c4a30459d_19 e = .opposed ↔ Violated check_e30c4a30459d_19 e :=
  conflict_iff _ _
example : tests check_e30c4a30459d_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第三十三条（节选）　发现影响堤防工程安全问题时，堤防管理单位或者跨河、穿河、穿堤建筑物或者设施的管理单位应当立即采取应急措施，并报告当地县级人民政府水行政主管部门。
条件下的两项义务
-/
def check_e30c4a30459d_33 : Branch := ⟨.dd, "发现影响堤防工程安全问题时", "堤防管理单位或者跨河、穿河、穿堤建筑物或者设施的管理单位", "立即采取应急措施", "报告当地县级人民政府水行政主管部门"⟩
theorem rule_e30c4a30459d_33 (e) :
    evaluate check_e30c4a30459d_33 e = .opposed ↔ Violated check_e30c4a30459d_33 e :=
  conflict_iff _ _
example : tests check_e30c4a30459d_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第四十五条（节选）　司法行政部门接到投诉后，应当依照有关规定受理和调查处理，并及时向投诉人告知处理结果。
条件下的两项义务
-/
def check_f3f7af0b30d0_45 : Branch := ⟨.dd, "司法行政部门接到投诉后", "", "依照有关规定受理和调查处理", "及时向投诉人告知处理结果"⟩
theorem rule_f3f7af0b30d0_45 (e) :
    evaluate check_f3f7af0b30d0_45 e = .opposed ↔ Violated check_f3f7af0b30d0_45 e :=
  conflict_iff _ _
example : tests check_f3f7af0b30d0_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第四十七条（节选）　法律援助机构按照有关规定申请使用法律援助补贴、宣传、培训、案件质量评估等法律援助经费的，财政部门应当及时拨付，不得拖延或者拒绝拨付。
条件下的义务与禁止
-/
def check_f3f7af0b30d0_47 : Branch := ⟨.db, "法律援助机构按照有关规定申请使用法律援助补贴、宣传、培训、案件质量评估等法律援助经费的", "财政部门", "及时拨付", "拖延或者拒绝拨付"⟩
theorem rule_f3f7af0b30d0_47 (e) :
    evaluate check_f3f7af0b30d0_47 e = .opposed ↔ Violated check_f3f7af0b30d0_47 e :=
  conflict_iff _ _
example : tests check_f3f7af0b30d0_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第六条（节选）　没有强制性国家标准、行业标准和地方标准的，应当符合社会公认的安全要求。
分句条件义务
-/
def check_5f56872ff003_6 : Branch := ⟨.d, "没有强制性国家标准、行业标准和地方标准的", "", "符合社会公认的安全要求", ""⟩
theorem rule_5f56872ff003_6 (e) :
    evaluate check_5f56872ff003_6 e = .opposed ↔ Violated check_5f56872ff003_6 e :=
  conflict_iff _ _
example : tests check_5f56872ff003_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第二十一条（节选）　经营进口商品的，应当用中文在商品或者其包装上标明代理商的名称、地址、商品原产地；
分句条件义务
-/
def check_5f56872ff003_21 : Branch := ⟨.d, "经营进口商品的", "", "用中文在商品或者其包装上标明代理商的名称、地址、商品原产地", ""⟩
theorem rule_5f56872ff003_21 (e) :
    evaluate check_5f56872ff003_21 e = .opposed ↔ Violated check_5f56872ff003_21 e :=
  conflict_iff _ _
example : tests check_5f56872ff003_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第二十三条（节选）　经营者不出具发票的，应当按照规定或者消费者要求向消费者提供信誉卡，信誉卡由消费者协会监制。
分句条件义务
-/
def check_5f56872ff003_23 : Branch := ⟨.d, "经营者不出具发票的", "", "按照规定或者消费者要求向消费者提供信誉卡，信誉卡由消费者协会监制", ""⟩
theorem rule_5f56872ff003_23 (e) :
    evaluate check_5f56872ff003_23 e = .opposed ↔ Violated check_5f56872ff003_23 e :=
  conflict_iff _ _
example : tests check_5f56872ff003_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第二十九条（节选）　公用事业经营者因自身原因或者消费者未支付费用等原因停止提供商品或者服务的，应当事先告知消费者，并为消费者留出必要的准备时间。
条件下的两项义务
-/
def check_5f56872ff003_29 : Branch := ⟨.dd, "公用事业经营者因自身原因或者消费者未支付费用等原因停止提供商品或者服务的", "", "事先告知消费者", "为消费者留出必要的准备时间"⟩
theorem rule_5f56872ff003_29 (e) :
    evaluate check_5f56872ff003_29 e = .opposed ↔ Violated check_5f56872ff003_29 e :=
  conflict_iff _ _
example : tests check_5f56872ff003_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第二十三条（节选）　劝阻、制止无效的，应当及时报告消防救援机构依法处理。
分句条件义务
-/
def check_b3b514684164_23 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告消防救援机构依法处理", ""⟩
theorem rule_b3b514684164_23 (e) :
    evaluate check_b3b514684164_23 e = .opposed ↔ Violated check_b3b514684164_23 e :=
  conflict_iff _ _
example : tests check_b3b514684164_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第四十二条（节选）　消防救援机构在消防监督检查中发现火灾隐患的，应当通知有关单位或者个人立即采取措施消除隐患；
分句条件义务
-/
def check_b3b514684164_42 : Branch := ⟨.d, "消防救援机构在消防监督检查中发现火灾隐患的", "", "通知有关单位或者个人立即采取措施消除隐患", ""⟩
theorem rule_b3b514684164_42 (e) :
    evaluate check_b3b514684164_42 e = .opposed ↔ Violated check_b3b514684164_42 e :=
  conflict_iff _ _
example : tests check_b3b514684164_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二十四条（节选）　任何单位及个人不得雇用他人冒名献血，不得伪造、涂改、出租、买卖、转借《无偿献血证》。
两项禁止
-/
def check_0bad8bc0616e_24 : Branch := ⟨.bb, "", "任何单位及个人", "雇用他人冒名献血", "伪造、涂改、出租、买卖、转借《无偿献血证》"⟩
theorem rule_0bad8bc0616e_24 (e) :
    evaluate check_0bad8bc0616e_24 e = .opposed ↔ Violated check_0bad8bc0616e_24 e :=
  conflict_iff _ _
example : tests check_0bad8bc0616e_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第十九条（节选）　在施工结束后，应当将施工过程中损坏的建筑物、小区绿地、道路等恢复原状；
分句条件义务
-/
def check_dd381af9db56_19 : Branch := ⟨.d, "在施工结束后", "", "将施工过程中损坏的建筑物、小区绿地、道路等恢复原状", ""⟩
theorem rule_dd381af9db56_19 (e) :
    evaluate check_dd381af9db56_19 e = .opposed ↔ Violated check_dd381af9db56_19 e :=
  conflict_iff _ _
example : tests check_dd381af9db56_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第二十三条（节选）　造成人身、财产损害的，应当依法承担赔偿责任。
分句条件义务
-/
def check_dd381af9db56_23 : Branch := ⟨.d, "造成人身、财产损害的", "", "依法承担赔偿责任", ""⟩
theorem rule_dd381af9db56_23 (e) :
    evaluate check_dd381af9db56_23 e = .opposed ↔ Violated check_dd381af9db56_23 e :=
  conflict_iff _ _
example : tests check_dd381af9db56_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第十七条（节选）　未设置停放地点或者在道路上临时停车的，不得妨碍其他车辆和行人通行。
分句条件禁止
-/
def check_687c4032369b_17 : Branch := ⟨.b, "未设置停放地点或者在道路上临时停车的", "", "妨碍其他车辆和行人通行", ""⟩
theorem rule_687c4032369b_17 (e) :
    evaluate check_687c4032369b_17 e = .opposed ↔ Violated check_687c4032369b_17 e :=
  conflict_iff _ _
example : tests check_687c4032369b_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第二十条（节选）　劝阻、制止无效的，应当及时报告消防救援机构依法处理。
分句条件义务
-/
def check_687c4032369b_20 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告消防救援机构依法处理", ""⟩
theorem rule_687c4032369b_20 (e) :
    evaluate check_687c4032369b_20 e = .opposed ↔ Violated check_687c4032369b_20 e :=
  conflict_iff _ _
example : tests check_687c4032369b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第二十一条（节选）　电动车所有人应当将属于危险废物的电动车废旧电池交售给具有危险废物回收资质的单位，不得随意丢弃。
义务与禁止
-/
def check_687c4032369b_21 : Branch := ⟨.db, "", "电动车所有人", "将属于危险废物的电动车废旧电池交售给具有危险废物回收资质的单位", "随意丢弃"⟩
theorem rule_687c4032369b_21 (e) :
    evaluate check_687c4032369b_21 e = .opposed ↔ Violated check_687c4032369b_21 e :=
  conflict_iff _ _
example : tests check_687c4032369b_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第二十九条（节选）　期满后，不得上道路行驶。
分句条件禁止
-/
def check_687c4032369b_29 : Branch := ⟨.b, "期满后", "", "上道路行驶", ""⟩
theorem rule_687c4032369b_29 (e) :
    evaluate check_687c4032369b_29 e = .opposed ↔ Violated check_687c4032369b_29 e :=
  conflict_iff _ _
example : tests check_687c4032369b_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第十六条（节选）　电梯经营单位销售电梯时，应当验明电梯的设计文件、产品质量合格证明、安装以及使用维护保养说明等技术资料和文件，并建立检查验收和销售记录。
条件下的两项义务
-/
def check_d706d33accc0_16 : Branch := ⟨.dd, "电梯经营单位销售电梯时", "", "验明电梯的设计文件、产品质量合格证明、安装以及使用维护保养说明等技术资料和文件", "建立检查验收和销售记录"⟩
theorem rule_d706d33accc0_16 (e) :
    evaluate check_d706d33accc0_16 e = .opposed ↔ Violated check_d706d33accc0_16 e :=
  conflict_iff _ _
example : tests check_d706d33accc0_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第二十一条（节选）　没有相应资质的，应当委托取得电梯制造、安装、改造、修理资质的单位维护保养电梯；
分句条件义务
-/
def check_d706d33accc0_21 : Branch := ⟨.d, "没有相应资质的", "", "委托取得电梯制造、安装、改造、修理资质的单位维护保养电梯", ""⟩
theorem rule_d706d33accc0_21 (e) :
    evaluate check_d706d33accc0_21 e = .opposed ↔ Violated check_d706d33accc0_21 e :=
  conflict_iff _ _
example : tests check_d706d33accc0_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第七条（节选）　生产经营者应当对其生产、加工、销售的畜禽产品的质量安全负责，不得生产、加工、销售不符合法定要求的畜禽产品。
义务与禁止
-/
def check_3ad135230c5a_7 : Branch := ⟨.db, "", "生产经营者", "对其生产、加工、销售的畜禽产品的质量安全负责", "生产、加工、销售不符合法定要求的畜禽产品"⟩
theorem rule_3ad135230c5a_7 (e) :
    evaluate check_3ad135230c5a_7 e = .opposed ↔ Violated check_3ad135230c5a_7 e :=
  conflict_iff _ _
example : tests check_3ad135230c5a_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十八条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_0ec45ceee83f_58 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_0ec45ceee83f_58 (e) :
    evaluate check_0ec45ceee83f_58 e = .opposed ↔ Violated check_0ec45ceee83f_58 e :=
  conflict_iff _ _
example : tests check_0ec45ceee83f_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第二十八条（节选）　认定为严重失信主体的，应当作出书面决定，并告知其相应的理由、依据、期限、移出条件和救济途径。
条件下的两项义务
-/
def check_2d20dc786b57_28 : Branch := ⟨.dd, "认定为严重失信主体的", "", "作出书面决定", "告知其相应的理由、依据、期限、移出条件和救济途径"⟩
theorem rule_2d20dc786b57_28 (e) :
    evaluate check_2d20dc786b57_28 e = .opposed ↔ Violated check_2d20dc786b57_28 e :=
  conflict_iff _ _
example : tests check_2d20dc786b57_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第四十五条（节选）　书面承诺符合相关规定并提交有关材料后，应当当场作出行政许可决定。
分句条件义务
-/
def check_2d20dc786b57_45 : Branch := ⟨.d, "书面承诺符合相关规定并提交有关材料后", "", "当场作出行政许可决定", ""⟩
theorem rule_2d20dc786b57_45 (e) :
    evaluate check_2d20dc786b57_45 e = .opposed ↔ Violated check_2d20dc786b57_45 e :=
  conflict_iff _ _
example : tests check_2d20dc786b57_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第十四条（节选）　行政机关应当依照职责进行行政调解、行政裁决和行政复议，应当对本领域行业性、专业性调解组织的工作予以支持、指导和监督。
两项明确义务
-/
def check_982cf178c284_14 : Branch := ⟨.dd, "", "行政机关", "依照职责进行行政调解、行政裁决和行政复议", "对本领域行业性、专业性调解组织的工作予以支持、指导和监督"⟩
theorem rule_982cf178c284_14 (e) :
    evaluate check_982cf178c284_14 e = .opposed ↔ Violated check_982cf178c284_14 e :=
  conflict_iff _ _
example : tests check_982cf178c284_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第二十八条（节选）　政府部门调解不成的，应当及时向本级政府报告；
分句条件义务
-/
def check_982cf178c284_28 : Branch := ⟨.d, "政府部门调解不成的", "", "及时向本级政府报告", ""⟩
theorem rule_982cf178c284_28 (e) :
    evaluate check_982cf178c284_28 e = .opposed ↔ Violated check_982cf178c284_28 e :=
  conflict_iff _ _
example : tests check_982cf178c284_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四十条（节选）　未提出书面异议的，应当继续调解。
分句条件义务
-/
def check_982cf178c284_40 : Branch := ⟨.d, "未提出书面异议的", "", "继续调解", ""⟩
theorem rule_982cf178c284_40 (e) :
    evaluate check_982cf178c284_40 e = .opposed ↔ Violated check_982cf178c284_40 e :=
  conflict_iff _ _
example : tests check_982cf178c284_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第五十八条（节选）　当事人符合社会救助条件的，民政、卫生计生、教育、住房城乡建设、人力资源社会保障等部门应当依法予以救助；
分句条件义务
-/
def check_982cf178c284_58 : Branch := ⟨.d, "当事人符合社会救助条件的", "民政、卫生计生、教育、住房城乡建设、人力资源社会保障等部门", "依法予以救助", ""⟩
theorem rule_982cf178c284_58 (e) :
    evaluate check_982cf178c284_58 e = .opposed ↔ Violated check_982cf178c284_58 e :=
  conflict_iff _ _
example : tests check_982cf178c284_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第八条（节选）　税务机关、财政部门及有关部门和单位在提供、使用和保管涉税信息时，应当对涉税信息涉及的国家秘密、商业秘密、个人隐私予以保密，不得将涉税信息用于履行法定职责之外的用途。
条件下的义务与禁止
-/
def check_edb296c1ed6e_8 : Branch := ⟨.db, "税务机关、财政部门及有关部门和单位在提供、使用和保管涉税信息时", "", "对涉税信息涉及的国家秘密、商业秘密、个人隐私予以保密", "将涉税信息用于履行法定职责之外的用途"⟩
theorem rule_edb296c1ed6e_8 (e) :
    evaluate check_edb296c1ed6e_8 e = .opposed ↔ Violated check_edb296c1ed6e_8 e :=
  conflict_iff _ _
example : tests check_edb296c1ed6e_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第十四条（节选）　公安机关出入境管理部门收到税务机关依照有关规定作出的通知后，应当依法阻止未结清应纳税款、滞纳金，又不提供纳税担保的纳税人或者其法定代表人出境。
分句条件义务
-/
def check_edb296c1ed6e_14 : Branch := ⟨.d, "公安机关出入境管理部门收到税务机关依照有关规定作出的通知后", "", "依法阻止未结清应纳税款、滞纳金，又不提供纳税担保的纳税人或者其法定代表人出境", ""⟩
theorem rule_edb296c1ed6e_14 (e) :
    evaluate check_edb296c1ed6e_14 e = .opposed ↔ Violated check_edb296c1ed6e_14 e :=
  conflict_iff _ _
example : tests check_edb296c1ed6e_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第十五条（节选）　人民法院拍卖、变卖被执行人财产时，应当协助税务机关依法征收该财产在交易过程中产生的应纳税款；
分句条件义务
-/
def check_edb296c1ed6e_15 : Branch := ⟨.d, "人民法院拍卖、变卖被执行人财产时", "", "协助税务机关依法征收该财产在交易过程中产生的应纳税款", ""⟩
theorem rule_edb296c1ed6e_15 (e) :
    evaluate check_edb296c1ed6e_15 e = .opposed ↔ Violated check_edb296c1ed6e_15 e :=
  conflict_iff _ _
example : tests check_edb296c1ed6e_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第十八条（节选）　税务机关应当依照法律、行政法规规定的权限和程序征收税款，不得违法开征、停征、多征、少征、提前征收、延缓征收或者摊派税款。
义务与禁止
-/
def check_edb296c1ed6e_18 : Branch := ⟨.db, "", "税务机关", "依照法律、行政法规规定的权限和程序征收税款", "违法开征、停征、多征、少征、提前征收、延缓征收或者摊派税款"⟩
theorem rule_edb296c1ed6e_18 (e) :
    evaluate check_edb296c1ed6e_18 e = .opposed ↔ Violated check_edb296c1ed6e_18 e :=
  conflict_iff _ _
example : tests check_edb296c1ed6e_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十三条（节选）　执法人员在监督检查时，应当出示执法检查证件；
分句条件义务
-/
def check_b37d833d52df_33 : Branch := ⟨.d, "执法人员在监督检查时", "", "出示执法检查证件", ""⟩
theorem rule_b37d833d52df_33 (e) :
    evaluate check_b37d833d52df_33 e = .opposed ↔ Violated check_b37d833d52df_33 e :=
  conflict_iff _ _
example : tests check_b37d833d52df_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十九条（节选）　赡养人、扶养人不履行赡养、扶养义务的，村（居）民委员会（社区）、老年人组织或者赡养人、扶养人所在单位应当督促其履行。
分句条件义务
-/
def check_73a0691bbe17_19 : Branch := ⟨.d, "赡养人、扶养人不履行赡养、扶养义务的", "村（居）民委员会（社区）、老年人组织或者赡养人、扶养人所在单位", "督促其履行", ""⟩
theorem rule_73a0691bbe17_19 (e) :
    evaluate check_73a0691bbe17_19 e = .opposed ↔ Violated check_73a0691bbe17_19 e :=
  conflict_iff _ _
example : tests check_73a0691bbe17_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第二十一条（节选）　经依法批准占用耕地的，用地单位应当负责开垦与所占用耕地数量、质量相当的耕地；
分句条件义务
-/
def check_cb770fcd9e39_21 : Branch := ⟨.d, "经依法批准占用耕地的", "用地单位", "负责开垦与所占用耕地数量、质量相当的耕地", ""⟩
theorem rule_cb770fcd9e39_21 (e) :
    evaluate check_cb770fcd9e39_21 e = .opposed ↔ Violated check_cb770fcd9e39_21 e :=
  conflict_iff _ _
example : tests check_cb770fcd9e39_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第二十七条（节选）　农药使用者、农药经营单位以及农药废弃包装物运输、处置单位应当妥善保管农药废弃包装物，不得随意丢弃和堆放。
义务与禁止
-/
def check_cb770fcd9e39_27 : Branch := ⟨.db, "", "农药使用者、农药经营单位以及农药废弃包装物运输、处置单位", "妥善保管农药废弃包装物", "随意丢弃和堆放"⟩
theorem rule_cb770fcd9e39_27 (e) :
    evaluate check_cb770fcd9e39_27 e = .opposed ↔ Violated check_cb770fcd9e39_27 e :=
  conflict_iff _ _
example : tests check_cb770fcd9e39_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第三十三条（节选）　发现扩散、残留或者其废弃物造成环境污染的，应当立即采取有效措施加以控制和消除，并向当地县级农业农村行政主管部门报告。
条件下的两项义务
-/
def check_cb770fcd9e39_33 : Branch := ⟨.dd, "发现扩散、残留或者其废弃物造成环境污染的", "", "立即采取有效措施加以控制和消除", "向当地县级农业农村行政主管部门报告"⟩
theorem rule_cb770fcd9e39_33 (e) :
    evaluate check_cb770fcd9e39_33 e = .opposed ↔ Violated check_cb770fcd9e39_33 e :=
  conflict_iff _ _
example : tests check_cb770fcd9e39_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第八条（节选）　省交通运输主管部门编制渠化河流、通航河流、规划通航河流和人工运河航道发展规划和进行与水利、水电有关的航道工程设计时，应当符合江河、湖泊流域、区域综合规划，并应当事先征求水利、水电主管部门的意见。
条件下的两项义务
-/
def check_05babb19b552_8 : Branch := ⟨.dd, "省交通运输主管部门编制渠化河流、通航河流、规划通航河流和人工运河航道发展规划和进行与水利、水电有关的航道工程设计时", "", "符合江河、湖泊流域、区域综合规划", "事先征求水利、水电主管部门的意见"⟩
theorem rule_05babb19b552_8 (e) :
    evaluate check_05babb19b552_8 e = .opposed ↔ Violated check_05babb19b552_8 e :=
  conflict_iff _ _
example : tests check_05babb19b552_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第十四条（节选）　任何单位和个人不得阻挠航道勘测、设置航行标志、勘测标志和为保障航道畅通进行的航道建设活动，不得违法索取费用。
两项禁止
-/
def check_05babb19b552_14 : Branch := ⟨.bb, "", "任何单位和个人", "阻挠航道勘测、设置航行标志、勘测标志和为保障航道畅通进行的航道建设活动", "违法索取费用"⟩
theorem rule_05babb19b552_14 (e) :
    evaluate check_05babb19b552_14 e = .opposed ↔ Violated check_05babb19b552_14 e :=
  conflict_iff _ _
example : tests check_05babb19b552_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第十九条（节选）　任何单位或者个人在通航河道内开采砂石、砂金涉及航道的，应当经水行政主管部门会同航务管理机构批准；
分句条件义务
-/
def check_05babb19b552_19 : Branch := ⟨.d, "任何单位或者个人在通航河道内开采砂石、砂金涉及航道的", "", "经水行政主管部门会同航务管理机构批准", ""⟩
theorem rule_05babb19b552_19 (e) :
    evaluate check_05babb19b552_19 e = .opposed ↔ Violated check_05babb19b552_19 e :=
  conflict_iff _ _
example : tests check_05babb19b552_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第二十七条（节选）　规划行政主管部门在批准建设项目控制性详细规划和方案设计之前，应当考虑建筑布局、朝向、体形系数和窗墙比对建筑节能的影响；
分句条件义务
-/
def check_bfb2189f743e_27 : Branch := ⟨.d, "规划行政主管部门在批准建设项目控制性详细规划和方案设计之前", "", "考虑建筑布局、朝向、体形系数和窗墙比对建筑节能的影响", ""⟩
theorem rule_bfb2189f743e_27 (e) :
    evaluate check_bfb2189f743e_27 e = .opposed ↔ Violated check_bfb2189f743e_27 e :=
  conflict_iff _ _
example : tests check_bfb2189f743e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第三十二条（节选）　建设民用建筑不符合民用建筑节能强制性标准的，不得出具竣工验收合格报告。
分句条件禁止
-/
def check_bfb2189f743e_32 : Branch := ⟨.b, "建设民用建筑不符合民用建筑节能强制性标准的", "", "出具竣工验收合格报告", ""⟩
theorem rule_bfb2189f743e_32 (e) :
    evaluate check_bfb2189f743e_32 e = .opposed ↔ Violated check_bfb2189f743e_32 e :=
  conflict_iff _ _
example : tests check_bfb2189f743e_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
