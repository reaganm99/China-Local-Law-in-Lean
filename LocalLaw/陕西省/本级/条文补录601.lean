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

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第十一条（节选）　任何单位和个人不得改变延安革命遗址原状，不得在延安革命遗址保护范围内进行其他建设工程。
两项禁止
-/
def check_da67c7d32c61_11 : Branch := ⟨.bb, "", "任何单位和个人", "改变延安革命遗址原状", "在延安革命遗址保护范围内进行其他建设工程"⟩
theorem rule_da67c7d32c61_11 (e) :
    evaluate check_da67c7d32c61_11 e = .opposed ↔ Violated check_da67c7d32c61_11 e :=
  conflict_iff _ _
example : tests check_da67c7d32c61_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第十三条（节选）　获准拍摄的，不得使用危害文物安全的设备和手段拍摄文物。
分句条件禁止
-/
def check_da67c7d32c61_13 : Branch := ⟨.b, "获准拍摄的", "", "使用危害文物安全的设备和手段拍摄文物", ""⟩
theorem rule_da67c7d32c61_13 (e) :
    evaluate check_da67c7d32c61_13 e = .opposed ↔ Violated check_da67c7d32c61_13 e :=
  conflict_iff _ _
example : tests check_da67c7d32c61_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第十四条（节选）　建设其他设施的，不得排放超过规定标准的废气、废水、粉尘及其他污染物。
分句条件禁止
-/
def check_da67c7d32c61_14 : Branch := ⟨.b, "建设其他设施的", "", "排放超过规定标准的废气、废水、粉尘及其他污染物", ""⟩
theorem rule_da67c7d32c61_14 (e) :
    evaluate check_da67c7d32c61_14 e = .opposed ↔ Violated check_da67c7d32c61_14 e :=
  conflict_iff _ _
example : tests check_da67c7d32c61_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第二十四条（节选）　负责专利执法的部门、管理专利工作的部门依法行使前两款规定的职权时，当事人应当予以协助、配合，不得拒绝、阻挠。
条件下的义务与禁止
-/
def check_f7f5119d8a14_24 : Branch := ⟨.db, "负责专利执法的部门、管理专利工作的部门依法行使前两款规定的职权时", "当事人", "予以协助、配合", "拒绝、阻挠"⟩
theorem rule_f7f5119d8a14_24 (e) :
    evaluate check_f7f5119d8a14_24 e = .opposed ↔ Violated check_f7f5119d8a14_24 e :=
  conflict_iff _ _
example : tests check_f7f5119d8a14_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第十三条（节选）　个体工商户登记事项变更的，应当向登记机关申请办理变更登记；
分句条件义务
-/
def check_2b3f3302ce0d_13 : Branch := ⟨.d, "个体工商户登记事项变更的", "", "向登记机关申请办理变更登记", ""⟩
theorem rule_2b3f3302ce0d_13 (e) :
    evaluate check_2b3f3302ce0d_13 e = .opposed ↔ Violated check_2b3f3302ce0d_13 e :=
  conflict_iff _ _
example : tests check_2b3f3302ce0d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第二十七条（节选）　因城市建设拆迁的，应当按照有关法律、法规规定妥善安置；
分句条件义务
-/
def check_2b3f3302ce0d_27 : Branch := ⟨.d, "因城市建设拆迁的", "", "按照有关法律、法规规定妥善安置", ""⟩
theorem rule_2b3f3302ce0d_27 (e) :
    evaluate check_2b3f3302ce0d_27 e = .opposed ↔ Violated check_2b3f3302ce0d_27 e :=
  conflict_iff _ _
example : tests check_2b3f3302ce0d_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第五十条（节选）　任何组织或者个人不得对中医药作虚假、夸大宣传，不得冒用中医药名义牟取不正当利益。
两项禁止
-/
def check_c552c996af78_50 : Branch := ⟨.bb, "", "任何组织或者个人", "对中医药作虚假、夸大宣传", "冒用中医药名义牟取不正当利益"⟩
theorem rule_c552c996af78_50 (e) :
    evaluate check_c552c996af78_50 e = .opposed ↔ Violated check_c552c996af78_50 e :=
  conflict_iff _ _
example : tests check_c552c996af78_50 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第十六条（节选）　任何单位和个人必须服从规划要求和用地调整，不得阻挠规划的实施。
义务与禁止
-/
def check_8cf4d2f42fa4_16 : Branch := ⟨.db, "", "任何单位和个人", "服从规划要求和用地调整", "阻挠规划的实施"⟩
theorem rule_8cf4d2f42fa4_16 (e) :
    evaluate check_8cf4d2f42fa4_16 e = .opposed ↔ Violated check_8cf4d2f42fa4_16 e :=
  conflict_iff _ _
example : tests check_8cf4d2f42fa4_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第三十二条（节选）　乡（镇）人民政府和村民委员会因实施乡村规划给单位和个人合法权益造成损失的，应当按照县级人民政府规定的标准给予补偿；
分句条件义务
-/
def check_8cf4d2f42fa4_32 : Branch := ⟨.d, "乡（镇）人民政府和村民委员会因实施乡村规划给单位和个人合法权益造成损失的", "", "按照县级人民政府规定的标准给予补偿", ""⟩
theorem rule_8cf4d2f42fa4_32 (e) :
    evaluate check_8cf4d2f42fa4_32 e = .opposed ↔ Violated check_8cf4d2f42fa4_32 e :=
  conflict_iff _ _
example : tests check_8cf4d2f42fa4_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第十三条（节选）　质询案以口头答复的，应当由乡镇人民政府的负责人到会答复；
分句条件义务
-/
def check_3a51a5bc3d4f_13 : Branch := ⟨.d, "质询案以口头答复的", "", "由乡镇人民政府的负责人到会答复", ""⟩
theorem rule_3a51a5bc3d4f_13 (e) :
    evaluate check_3a51a5bc3d4f_13 e = .opposed ↔ Violated check_3a51a5bc3d4f_13 e :=
  conflict_iff _ _
example : tests check_3a51a5bc3d4f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第二十三条（节选）　生产者、销售者申请刊播、设置、张贴广告时，应当提供相关的质量证明文件；
分句条件义务
-/
def check_e3da6f85d14c_23 : Branch := ⟨.d, "生产者、销售者申请刊播、设置、张贴广告时", "", "提供相关的质量证明文件", ""⟩
theorem rule_e3da6f85d14c_23 (e) :
    evaluate check_e3da6f85d14c_23 e = .opposed ↔ Violated check_e3da6f85d14c_23 e :=
  conflict_iff _ _
example : tests check_e3da6f85d14c_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第二十七条（节选）　个人求职时，应当如实提供个人基本信息、有效的身份证明以及与应聘岗位相关的知识技能、工作经历、就业现状等信息，不得有隐瞒、欺诈等行为。
条件下的义务与禁止
-/
def check_0d5e7ec4a0ea_27 : Branch := ⟨.db, "个人求职时", "", "如实提供个人基本信息、有效的身份证明以及与应聘岗位相关的知识技能、工作经历、就业现状等信息", "有隐瞒、欺诈等行为"⟩
theorem rule_0d5e7ec4a0ea_27 (e) :
    evaluate check_0d5e7ec4a0ea_27 e = .opposed ↔ Violated check_0d5e7ec4a0ea_27 e :=
  conflict_iff _ _
example : tests check_0d5e7ec4a0ea_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十四条（节选）　提请任命新设机构负责人职务的，应当附上级机关批准设立该机构的文件；
分句条件义务
-/
def check_c57462ae784f_14 : Branch := ⟨.d, "提请任命新设机构负责人职务的", "", "附上级机关批准设立该机构的文件", ""⟩
theorem rule_c57462ae784f_14 (e) :
    evaluate check_c57462ae784f_14 e = .opposed ↔ Violated check_c57462ae784f_14 e :=
  conflict_iff _ _
example : tests check_c57462ae784f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第十二条（节选）　省人民代表大会有关专门委员会、常务委员会有关工作委员会审议、审查重大事项报告时，应当加强合法性可行性审查，并采取多种形式听取省人大代表及常务委员会组成人员的意见和建议。
条件下的两项义务
-/
def check_27f331869016_12 : Branch := ⟨.dd, "省人民代表大会有关专门委员会、常务委员会有关工作委员会审议、审查重大事项报告时", "", "加强合法性可行性审查", "采取多种形式听取省人大代表及常务委员会组成人员的意见和建议"⟩
theorem rule_27f331869016_12 (e) :
    evaluate check_27f331869016_12 e = .opposed ↔ Violated check_27f331869016_12 e :=
  conflict_iff _ _
example : tests check_27f331869016_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十七条（节选）　常务委员会举行会议时，常务委员会组成人员和列席人员应当签到，不得委托他人签到。
条件下的义务与禁止
-/
def check_52d9ef2a5f71_17 : Branch := ⟨.db, "常务委员会举行会议时", "常务委员会组成人员和列席人员", "签到", "委托他人签到"⟩
theorem rule_52d9ef2a5f71_17 (e) :
    evaluate check_52d9ef2a5f71_17 e = .opposed ↔ Violated check_52d9ef2a5f71_17 e :=
  conflict_iff _ _
example : tests check_52d9ef2a5f71_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第十七条（节选）　因病或者其他原因不能出席会议的，应当按规定履行书面请假手续。
分句条件义务
-/
def check_39dd36ea59f5_17 : Branch := ⟨.d, "因病或者其他原因不能出席会议的", "", "按规定履行书面请假手续", ""⟩
theorem rule_39dd36ea59f5_17 (e) :
    evaluate check_39dd36ea59f5_17 e = .opposed ↔ Violated check_39dd36ea59f5_17 e :=
  conflict_iff _ _
example : tests check_39dd36ea59f5_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十二条（节选）　纠纷有可能激化的，应当疏导、缓解并及时通知有关部门。
分句条件义务
-/
def check_5f75d21c9deb_22 : Branch := ⟨.d, "纠纷有可能激化的", "", "疏导、缓解并及时通知有关部门", ""⟩
theorem rule_5f75d21c9deb_22 (e) :
    evaluate check_5f75d21c9deb_22 e = .opposed ↔ Violated check_5f75d21c9deb_22 e :=
  conflict_iff _ _
example : tests check_5f75d21c9deb_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第三十七条（节选）　对纠纷有可能激化的，应当疏导、缓解并及时通知有关部门。
分句条件义务
-/
def check_5f75d21c9deb_37 : Branch := ⟨.d, "对纠纷有可能激化的", "", "疏导、缓解并及时通知有关部门", ""⟩
theorem rule_5f75d21c9deb_37 (e) :
    evaluate check_5f75d21c9deb_37 e = .opposed ↔ Violated check_5f75d21c9deb_37 e :=
  conflict_iff _ _
example : tests check_5f75d21c9deb_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十七条（节选）　发现人民调解员违反调解工作纪律的，应当及时向有关司法行政部门或者人民调解委员会提出纠正建议。
分句条件义务
-/
def check_5f75d21c9deb_47 : Branch := ⟨.d, "发现人民调解员违反调解工作纪律的", "", "及时向有关司法行政部门或者人民调解委员会提出纠正建议", ""⟩
theorem rule_5f75d21c9deb_47 (e) :
    evaluate check_5f75d21c9deb_47 e = .opposed ↔ Violated check_5f75d21c9deb_47 e :=
  conflict_iff _ _
example : tests check_5f75d21c9deb_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第二十二条（节选）　记录人员应当如实记录，不得泄漏协商进程和企业商业秘密。
义务与禁止
-/
def check_99a20e2e8c05_22 : Branch := ⟨.db, "", "记录人员", "如实记录", "泄漏协商进程和企业商业秘密"⟩
theorem rule_99a20e2e8c05_22 (e) :
    evaluate check_99a20e2e8c05_22 e = .opposed ↔ Violated check_99a20e2e8c05_22 e :=
  conflict_iff _ _
example : tests check_99a20e2e8c05_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第二十五条（节选）　工资集体协商期间，企业及其职工应当维护本企业正常的生产、工作秩序，不得采取影响生产、工作秩序或者社会稳定的行为。
条件下的义务与禁止
-/
def check_99a20e2e8c05_25 : Branch := ⟨.db, "工资集体协商期间", "企业及其职工", "维护本企业正常的生产、工作秩序", "采取影响生产、工作秩序或者社会稳定的行为"⟩
theorem rule_99a20e2e8c05_25 (e) :
    evaluate check_99a20e2e8c05_25 e = .opposed ↔ Violated check_99a20e2e8c05_25 e :=
  conflict_iff _ _
example : tests check_99a20e2e8c05_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第十九条（节选）　集体合同经双方协商一致变更的，企业应当在七日内报送劳动行政主管部门；
分句条件义务
-/
def check_2ad3164c83ee_19 : Branch := ⟨.d, "集体合同经双方协商一致变更的", "企业", "在七日内报送劳动行政主管部门", ""⟩
theorem rule_2ad3164c83ee_19 (e) :
    evaluate check_2ad3164c83ee_19 e = .opposed ↔ Violated check_2ad3164c83ee_19 e :=
  conflict_iff _ _
example : tests check_2ad3164c83ee_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第十八条（节选）　各级人民政府及其有关部门应当严格落实全国统一的市场准入负面清单制度，不得另行制定市场准入性质的负面清单。
义务与禁止
-/
def check_7d5f79c19065_18 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "严格落实全国统一的市场准入负面清单制度", "另行制定市场准入性质的负面清单"⟩
theorem rule_7d5f79c19065_18 (e) :
    evaluate check_7d5f79c19065_18 e = .opposed ↔ Violated check_7d5f79c19065_18 e :=
  conflict_iff _ _
example : tests check_7d5f79c19065_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第三十三条（节选）　各级人民政府及其有关部门、事业单位不得违约拖欠市场主体的货物、工程、服务等账款，不得要求市场主体接受不合理的付款期限、方式、条件和违约责任等交易条件。
两项禁止
-/
def check_7d5f79c19065_33 : Branch := ⟨.bb, "", "各级人民政府及其有关部门、事业单位", "违约拖欠市场主体的货物、工程、服务等账款", "要求市场主体接受不合理的付款期限、方式、条件和违约责任等交易条件"⟩
theorem rule_7d5f79c19065_33 (e) :
    evaluate check_7d5f79c19065_33 e = .opposed ↔ Violated check_7d5f79c19065_33 e :=
  conflict_iff _ _
example : tests check_7d5f79c19065_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第七十六条（节选）　优化营商环境工作主管部门或者有关部门发现损害营商环境行为的，应当督促同级人民政府相关部门或者下级人民政府限期改正；
分句条件义务
-/
def check_7d5f79c19065_76 : Branch := ⟨.d, "优化营商环境工作主管部门或者有关部门发现损害营商环境行为的", "", "督促同级人民政府相关部门或者下级人民政府限期改正", ""⟩
theorem rule_7d5f79c19065_76 (e) :
    evaluate check_7d5f79c19065_76 e = .opposed ↔ Violated check_7d5f79c19065_76 e :=
  conflict_iff _ _
example : tests check_7d5f79c19065_76 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第十四条（节选）　任何组织和个人不得侵占、破坏公共体育场馆，不得擅自改变公共体育场馆的用途。
两项禁止
-/
def check_cbecf423e4da_14 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、破坏公共体育场馆", "擅自改变公共体育场馆的用途"⟩
theorem rule_cbecf423e4da_14 (e) :
    evaluate check_cbecf423e4da_14 e = .opposed ↔ Violated check_cbecf423e4da_14 e :=
  conflict_iff _ _
example : tests check_cbecf423e4da_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第四十三条（节选）　以作价投资方式转化科技成果的，应当在股权登记或者变更时完成股权奖励。
分句条件义务
-/
def check_5ca6a00e416d_43 : Branch := ⟨.d, "以作价投资方式转化科技成果的", "", "在股权登记或者变更时完成股权奖励", ""⟩
theorem rule_5ca6a00e416d_43 (e) :
    evaluate check_5ca6a00e416d_43 e = .opposed ↔ Violated check_5ca6a00e416d_43 e :=
  conflict_iff _ _
example : tests check_5ca6a00e416d_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第二十一条（节选）　保健用品生产企业应当按照保健用品生产质量管理规范组织生产，不得委托生产。
义务与禁止
-/
def check_96f5d98f296a_21 : Branch := ⟨.db, "", "保健用品生产企业", "按照保健用品生产质量管理规范组织生产", "委托生产"⟩
theorem rule_96f5d98f296a_21 (e) :
    evaluate check_96f5d98f296a_21 e = .opposed ↔ Violated check_96f5d98f296a_21 e :=
  conflict_iff _ _
example : tests check_96f5d98f296a_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第二十五条（节选）　未取得保健用品生产批准证书的，不得使用陕西省保健用品统一标志。
分句条件禁止
-/
def check_96f5d98f296a_25 : Branch := ⟨.b, "未取得保健用品生产批准证书的", "", "使用陕西省保健用品统一标志", ""⟩
theorem rule_96f5d98f296a_25 (e) :
    evaluate check_96f5d98f296a_25 e = .opposed ↔ Violated check_96f5d98f296a_25 e :=
  conflict_iff _ _
example : tests check_96f5d98f296a_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第八条（节选）　举报的事实有证据或者查证线索的，受理机构应当受理；
分句条件义务
-/
def check_b7a54b5d0b4a_8 : Branch := ⟨.d, "举报的事实有证据或者查证线索的", "受理机构", "受理", ""⟩
theorem rule_b7a54b5d0b4a_8 (e) :
    evaluate check_b7a54b5d0b4a_8 e = .opposed ↔ Violated check_b7a54b5d0b4a_8 e :=
  conflict_iff _ _
example : tests check_b7a54b5d0b4a_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第二十八条（节选）　已建成的住宅区体育设施未达到建设标准的，应当按照国家和本省有关规定，因地制宜配建体育设施。
分句条件义务
-/
def check_754ec10b081f_28 : Branch := ⟨.d, "已建成的住宅区体育设施未达到建设标准的", "", "按照国家和本省有关规定，因地制宜配建体育设施", ""⟩
theorem rule_754ec10b081f_28 (e) :
    evaluate check_754ec10b081f_28 e = .opposed ↔ Violated check_754ec10b081f_28 e :=
  conflict_iff _ _
example : tests check_754ec10b081f_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十一条（节选）　尚未建立业务管理信息系统的，应当根据本单位实际采取建立业务管理信息系统、行业信用数据库或者电子信用档案的方式整合行业信用信息。
分句条件义务
-/
def check_dc5012fa6e24_11 : Branch := ⟨.d, "尚未建立业务管理信息系统的", "", "根据本单位实际采取建立业务管理信息系统、行业信用数据库或者电子信用档案的方式整合行业信用信息", ""⟩
theorem rule_dc5012fa6e24_11 (e) :
    evaluate check_dc5012fa6e24_11 e = .opposed ↔ Violated check_dc5012fa6e24_11 e :=
  conflict_iff _ _
example : tests check_dc5012fa6e24_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第三十八条（节选）　当事人有异议的，检查人员应当将超限车辆引导至邻近的超限检测站或者卸货场，按照静态检测磅秤复检结果进行处理。
分句条件义务
-/
def check_d932bb9df816_38 : Branch := ⟨.d, "当事人有异议的", "检查人员", "将超限车辆引导至邻近的超限检测站或者卸货场，按照静态检测磅秤复检结果进行处理", ""⟩
theorem rule_d932bb9df816_38 (e) :
    evaluate check_d932bb9df816_38 e = .opposed ↔ Violated check_d932bb9df816_38 e :=
  conflict_iff _ _
example : tests check_d932bb9df816_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十二条（节选）　其开启的收费道口和在岗的收费人员应当满足车辆快速安全通过的需要，不得造成车辆堵塞。
义务与禁止
-/
def check_d932bb9df816_52 : Branch := ⟨.db, "", "其开启的收费道口和在岗的收费人员", "满足车辆快速安全通过的需要", "造成车辆堵塞"⟩
theorem rule_d932bb9df816_52 (e) :
    evaluate check_d932bb9df816_52 e = .opposed ↔ Violated check_d932bb9df816_52 e :=
  conflict_iff _ _
example : tests check_d932bb9df816_52 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十三条（节选）　经核查无法确定通行里程的，应当按照驾驶人提供的驶入站信息收取车辆通行费。
分句条件义务
-/
def check_d932bb9df816_53 : Branch := ⟨.d, "经核查无法确定通行里程的", "", "按照驾驶人提供的驶入站信息收取车辆通行费", ""⟩
theorem rule_d932bb9df816_53 (e) :
    evaluate check_d932bb9df816_53 e = .opposed ↔ Violated check_d932bb9df816_53 e :=
  conflict_iff _ _
example : tests check_d932bb9df816_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第十三条（节选）　核准报废前，任何单位和个人不得占用、处置公路和公路用地。
分句条件禁止
-/
def check_ac112346eb59_13 : Branch := ⟨.b, "核准报废前", "任何单位和个人", "占用、处置公路和公路用地", ""⟩
theorem rule_ac112346eb59_13 (e) :
    evaluate check_ac112346eb59_13 e = .opposed ↔ Violated check_ac112346eb59_13 e :=
  conflict_iff _ _
example : tests check_ac112346eb59_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第二十八条（节选）　在公路建筑控制区内进行采石采矿、挖沙取土等活动的，应当采取必要的防护措施，不得危及公路安全。
条件下的义务与禁止
-/
def check_ac112346eb59_28 : Branch := ⟨.db, "在公路建筑控制区内进行采石采矿、挖沙取土等活动的", "", "采取必要的防护措施", "危及公路安全"⟩
theorem rule_ac112346eb59_28 (e) :
    evaluate check_ac112346eb59_28 e = .opposed ↔ Violated check_ac112346eb59_28 e :=
  conflict_iff _ _
example : tests check_ac112346eb59_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第三十二条（节选）　因城乡建设规划造成国道、省道改线的，当地人民政府应当提供相应的公路建设用地，并承担改线工程的建设费用。
条件下的两项义务
-/
def check_ac112346eb59_32 : Branch := ⟨.dd, "因城乡建设规划造成国道、省道改线的", "当地人民政府", "提供相应的公路建设用地", "承担改线工程的建设费用"⟩
theorem rule_ac112346eb59_32 (e) :
    evaluate check_ac112346eb59_32 e = .opposed ↔ Violated check_ac112346eb59_32 e :=
  conflict_iff _ _
example : tests check_ac112346eb59_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第十八条（节选）　经法定程序批准改变养老服务设施建设用地用途、使用性质或者拆除的，应当按照不低于原有规模和标准的要求，就近及时补建或者置换。
分句条件义务
-/
def check_a2b3d4085241_18 : Branch := ⟨.d, "经法定程序批准改变养老服务设施建设用地用途、使用性质或者拆除的", "", "按照不低于原有规模和标准的要求，就近及时补建或者置换", ""⟩
theorem rule_a2b3d4085241_18 (e) :
    evaluate check_a2b3d4085241_18 e = .opposed ↔ Violated check_a2b3d4085241_18 e :=
  conflict_iff _ _
example : tests check_a2b3d4085241_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第四十二条（节选）　医疗卫生机构依法设立养老机构的，应当向民政部门备案，按照规定享受养老机构相关补贴和扶持政策。
分句条件义务
-/
def check_a2b3d4085241_42 : Branch := ⟨.d, "医疗卫生机构依法设立养老机构的", "", "向民政部门备案，按照规定享受养老机构相关补贴和扶持政策", ""⟩
theorem rule_a2b3d4085241_42 (e) :
    evaluate check_a2b3d4085241_42 e = .opposed ↔ Violated check_a2b3d4085241_42 e :=
  conflict_iff _ _
example : tests check_a2b3d4085241_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第二十八条（节选）　国家和本省没有制定标准的，应当按照双方签订的作业合同或协议约定的标准执行。
分句条件义务
-/
def check_711a5c838513_28 : Branch := ⟨.d, "国家和本省没有制定标准的", "", "按照双方签订的作业合同或协议约定的标准执行", ""⟩
theorem rule_711a5c838513_28 (e) :
    evaluate check_711a5c838513_28 e = .opposed ↔ Violated check_711a5c838513_28 e :=
  conflict_iff _ _
example : tests check_711a5c838513_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门不得要求经营者更新未达到报废年限的车辆，不得指定车辆经销商。
两项禁止
-/
def check_10a1aa0ae19d_28 : Branch := ⟨.bb, "", "县级以上人民政府及其有关部门", "要求经营者更新未达到报废年限的车辆", "指定车辆经销商"⟩
theorem rule_10a1aa0ae19d_28 (e) :
    evaluate check_10a1aa0ae19d_28 e = .opposed ↔ Violated check_10a1aa0ae19d_28 e :=
  conflict_iff _ _
example : tests check_10a1aa0ae19d_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第二十九条（节选）　出租汽车改装为双燃料车辆的，应当经具有资质的企业改装，并符合国家压力容器管理的有关规定。
条件下的两项义务
-/
def check_10a1aa0ae19d_29 : Branch := ⟨.dd, "出租汽车改装为双燃料车辆的", "", "经具有资质的企业改装", "符合国家压力容器管理的有关规定"⟩
theorem rule_10a1aa0ae19d_29 (e) :
    evaluate check_10a1aa0ae19d_29 e = .opposed ↔ Violated check_10a1aa0ae19d_29 e :=
  conflict_iff _ _
example : tests check_10a1aa0ae19d_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第十三条（节选）　已经建设的，应当按照华山风景名胜区规划逐步迁出。
分句条件义务
-/
def check_c4b4f35d218b_13 : Branch := ⟨.d, "已经建设的", "", "按照华山风景名胜区规划逐步迁出", ""⟩
theorem rule_c4b4f35d218b_13 (e) :
    evaluate check_c4b4f35d218b_13 e = .opposed ↔ Violated check_c4b4f35d218b_13 e :=
  conflict_iff _ _
example : tests check_c4b4f35d218b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第三十六条（节选）　华山风景名胜区管理机构不得从事以营利为目的的经营活动，不得将规划、管理和监督等行政管理职能委托给企业或者个人行使。
两项禁止
-/
def check_c4b4f35d218b_36 : Branch := ⟨.bb, "", "华山风景名胜区管理机构", "从事以营利为目的的经营活动", "将规划、管理和监督等行政管理职能委托给企业或者个人行使"⟩
theorem rule_c4b4f35d218b_36 (e) :
    evaluate check_c4b4f35d218b_36 e = .opposed ↔ Violated check_c4b4f35d218b_36 e :=
  conflict_iff _ _
example : tests check_c4b4f35d218b_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第四十一条（节选）　非国有历史建筑保护责任人维护和修缮历史建筑的，市、县（区）人民政府应当按照规定的标准给予补助。
分句条件义务
-/
def check_d3e0ed22b841_41 : Branch := ⟨.d, "非国有历史建筑保护责任人维护和修缮历史建筑的", "市、县（区）人民政府", "按照规定的标准给予补助", ""⟩
theorem rule_d3e0ed22b841_41 (e) :
    evaluate check_d3e0ed22b841_41 e = .opposed ↔ Violated check_d3e0ed22b841_41 e :=
  conflict_iff _ _
example : tests check_d3e0ed22b841_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第四十四条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市、县历史文化名城名镇名村保护主管部门会同文物主管部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_d3e0ed22b841_44 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市、县历史文化名城名镇名村保护主管部门会同文物主管部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_d3e0ed22b841_44 (e) :
    evaluate check_d3e0ed22b841_44 e = .opposed ↔ Violated check_d3e0ed22b841_44 e :=
  conflict_iff _ _
example : tests check_d3e0ed22b841_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第十一条（节选）　不属于本街道职权范围的，应当向设立其的县级人大常委会报告并按照有关规定办理。
分句条件义务
-/
def check_87fbb739f86f_11 : Branch := ⟨.d, "不属于本街道职权范围的", "", "向设立其的县级人大常委会报告并按照有关规定办理", ""⟩
theorem rule_87fbb739f86f_11 (e) :
    evaluate check_87fbb739f86f_11 e = .opposed ↔ Violated check_87fbb739f86f_11 e :=
  conflict_iff _ _
example : tests check_87fbb739f86f_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三十一条（节选）　发现古树名木生长有异常或者环境状况影响古树名木生长的，县级古树名木主管部门应当及时采取保护和救治措施，并将有关情况记入古树名木图文档案。
条件下的两项义务
-/
def check_b81869629ec6_31 : Branch := ⟨.dd, "发现古树名木生长有异常或者环境状况影响古树名木生长的", "县级古树名木主管部门", "及时采取保护和救治措施", "将有关情况记入古树名木图文档案"⟩
theorem rule_b81869629ec6_31 (e) :
    evaluate check_b81869629ec6_31 e = .opposed ↔ Violated check_b81869629ec6_31 e :=
  conflict_iff _ _
example : tests check_b81869629ec6_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第十三条（节选）　有效期满后需要延续的，应当在有效期满三十日前，向省司法行政部门提出延续申请。
分句条件义务
-/
def check_081fce7e2528_13 : Branch := ⟨.d, "有效期满后需要延续的", "", "在有效期满三十日前，向省司法行政部门提出延续申请", ""⟩
theorem rule_081fce7e2528_13 (e) :
    evaluate check_081fce7e2528_13 e = .opposed ↔ Violated check_081fce7e2528_13 e :=
  conflict_iff _ _
example : tests check_081fce7e2528_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第二十二条（节选）　司法鉴定的委托人应当向司法鉴定机构提供真实、合法、完整的鉴定材料，不得要求或者暗示司法鉴定机构、司法鉴定人按其意图作出鉴定意见。
义务与禁止
-/
def check_081fce7e2528_22 : Branch := ⟨.db, "", "司法鉴定的委托人", "向司法鉴定机构提供真实、合法、完整的鉴定材料", "要求或者暗示司法鉴定机构、司法鉴定人按其意图作出鉴定意见"⟩
theorem rule_081fce7e2528_22 (e) :
    evaluate check_081fce7e2528_22 e = .opposed ↔ Violated check_081fce7e2528_22 e :=
  conflict_iff _ _
example : tests check_081fce7e2528_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第二十九条（节选）　司法鉴定机构受理鉴定委托后，应当指定本机构两名以上具有该司法鉴定事项执业资格的司法鉴定人实施鉴定；
分句条件义务
-/
def check_081fce7e2528_29 : Branch := ⟨.d, "司法鉴定机构受理鉴定委托后", "", "指定本机构两名以上具有该司法鉴定事项执业资格的司法鉴定人实施鉴定", ""⟩
theorem rule_081fce7e2528_29 (e) :
    evaluate check_081fce7e2528_29 e = .opposed ↔ Violated check_081fce7e2528_29 e :=
  conflict_iff _ _
example : tests check_081fce7e2528_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第四十条（节选）　省、设区的市司法行政部门对公民、法人或者其他组织投诉、举报司法鉴定机构或者司法鉴定人的，应当及时调查处理，并将调查处理结果告知投诉人、举报人。
条件下的两项义务
-/
def check_081fce7e2528_40 : Branch := ⟨.dd, "省、设区的市司法行政部门对公民、法人或者其他组织投诉、举报司法鉴定机构或者司法鉴定人的", "", "及时调查处理", "将调查处理结果告知投诉人、举报人"⟩
theorem rule_081fce7e2528_40 (e) :
    evaluate check_081fce7e2528_40 e = .opposed ↔ Violated check_081fce7e2528_40 e :=
  conflict_iff _ _
example : tests check_081fce7e2528_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第二十二条（节选）　需要征求其意见的，有关单位应当及时回复。
分句条件义务
-/
def check_94ecc577ad9b_22 : Branch := ⟨.d, "需要征求其意见的", "有关单位", "及时回复", ""⟩
theorem rule_94ecc577ad9b_22 (e) :
    evaluate check_94ecc577ad9b_22 e = .opposed ↔ Violated check_94ecc577ad9b_22 e :=
  conflict_iff _ _
example : tests check_94ecc577ad9b_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第二十八条（节选）　每年一月底前，制定机关应当将上一年度制定、修改和废止的文件目录，送报备的人大常委会办公厅（室）。
分句条件义务
-/
def check_94ecc577ad9b_28 : Branch := ⟨.d, "每年一月底前", "制定机关", "将上一年度制定、修改和废止的文件目录，送报备的人大常委会办公厅（室）", ""⟩
theorem rule_94ecc577ad9b_28 (e) :
    evaluate check_94ecc577ad9b_28 e = .opposed ↔ Violated check_94ecc577ad9b_28 e :=
  conflict_iff _ _
example : tests check_94ecc577ad9b_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第十四条（节选）　监测数据出现异常的，利用处置单位应当在二十四小时内报告所在地县级生态环境主管部门，并提供相应的处理方案。
条件下的两项义务
-/
def check_6f3bf14badb0_14 : Branch := ⟨.dd, "监测数据出现异常的", "利用处置单位", "在二十四小时内报告所在地县级生态环境主管部门", "提供相应的处理方案"⟩
theorem rule_6f3bf14badb0_14 (e) :
    evaluate check_6f3bf14badb0_14 e = .opposed ↔ Violated check_6f3bf14badb0_14 e :=
  conflict_iff _ _
example : tests check_6f3bf14badb0_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第二十条（节选）　尾矿、煤矸石、废石、废渣等矿业固体废物贮存设施停止使用后，矿山企业应当依法封场绿化或者土地复垦，防止造成环境污染和生态破坏。
分句条件义务
-/
def check_6f3bf14badb0_20 : Branch := ⟨.d, "尾矿、煤矸石、废石、废渣等矿业固体废物贮存设施停止使用后", "矿山企业", "依法封场绿化或者土地复垦，防止造成环境污染和生态破坏", ""⟩
theorem rule_6f3bf14badb0_20 (e) :
    evaluate check_6f3bf14badb0_20 e = .opposed ↔ Violated check_6f3bf14badb0_20 e :=
  conflict_iff _ _
example : tests check_6f3bf14badb0_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第四十四条（节选）　设施服役期满不再继续经营的，应当在经营期限届满前六个月向设区的市生态环境主管部门报告有关情况，做好医疗废物处置衔接工作。
分句条件义务
-/
def check_6f3bf14badb0_44 : Branch := ⟨.d, "设施服役期满不再继续经营的", "", "在经营期限届满前六个月向设区的市生态环境主管部门报告有关情况，做好医疗废物处置衔接工作", ""⟩
theorem rule_6f3bf14badb0_44 (e) :
    evaluate check_6f3bf14badb0_44 e = .opposed ↔ Violated check_6f3bf14badb0_44 e :=
  conflict_iff _ _
example : tests check_6f3bf14badb0_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第十四条（节选）　有关的勘察、设计、代建、施工、监理、供货、咨询等单位接受审计调查时，应当及时提供相关资料，并对所提供资料的真实性、完整性负责。
条件下的两项义务
-/
def check_17f1625481ff_14 : Branch := ⟨.dd, "有关的勘察、设计、代建、施工、监理、供货、咨询等单位接受审计调查时", "", "及时提供相关资料", "对所提供资料的真实性、完整性负责"⟩
theorem rule_17f1625481ff_14 (e) :
    evaluate check_17f1625481ff_14 e = .opposed ↔ Violated check_17f1625481ff_14 e :=
  conflict_iff _ _
example : tests check_17f1625481ff_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第二十七条（节选）　采矿单位或者建设单位应当按照取水许可审批文件及疏干排水方案进行疏干、回收利用或者达标排放，不得擅自扩大疏干区域和变更排放地点。
义务与禁止
-/
def check_5cbe3c1717c0_27 : Branch := ⟨.db, "", "采矿单位或者建设单位", "按照取水许可审批文件及疏干排水方案进行疏干、回收利用或者达标排放", "擅自扩大疏干区域和变更排放地点"⟩
theorem rule_5cbe3c1717c0_27 (e) :
    evaluate check_5cbe3c1717c0_27 e = .opposed ↔ Violated check_5cbe3c1717c0_27 e :=
  conflict_iff _ _
example : tests check_5cbe3c1717c0_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第十条（节选）　省外注册设立的地方金融组织依法在本省行政区域内开展业务活动的，应当按照国家和本省有关规定，定期向地方金融监督管理部门报告业务开展情况。
分句条件义务
-/
def check_7c3dff007c0a_10 : Branch := ⟨.d, "省外注册设立的地方金融组织依法在本省行政区域内开展业务活动的", "", "按照国家和本省有关规定，定期向地方金融监督管理部门报告业务开展情况", ""⟩
theorem rule_7c3dff007c0a_10 (e) :
    evaluate check_7c3dff007c0a_10 e = .opposed ↔ Violated check_7c3dff007c0a_10 e :=
  conflict_iff _ _
example : tests check_7c3dff007c0a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第十六条（节选）　地方金融组织不再经营相关地方金融业务的，应当向地方金融监督管理部门提出书面报告，并提交资产状况证明及债权债务处置方案等材料。
条件下的两项义务
-/
def check_7c3dff007c0a_16 : Branch := ⟨.dd, "地方金融组织不再经营相关地方金融业务的", "", "向地方金融监督管理部门提出书面报告", "提交资产状况证明及债权债务处置方案等材料"⟩
theorem rule_7c3dff007c0a_16 (e) :
    evaluate check_7c3dff007c0a_16 e = .opposed ↔ Violated check_7c3dff007c0a_16 e :=
  conflict_iff _ _
example : tests check_7c3dff007c0a_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第二十四条（节选）　可行性研究报告未包含地质灾害危险性评估结果的，不得批准其可行性研究报告。
分句条件禁止
-/
def check_370b732889c7_24 : Branch := ⟨.b, "可行性研究报告未包含地质灾害危险性评估结果的", "", "批准其可行性研究报告", ""⟩
theorem rule_370b732889c7_24 (e) :
    evaluate check_370b732889c7_24 e = .opposed ↔ Violated check_370b732889c7_24 e :=
  conflict_iff _ _
example : tests check_370b732889c7_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第三十一条（节选）　造成毁损、灭失的，应当给予补偿。
分句条件义务
-/
def check_370b732889c7_31 : Branch := ⟨.d, "造成毁损、灭失的", "", "给予补偿", ""⟩
theorem rule_370b732889c7_31 (e) :
    evaluate check_370b732889c7_31 e = .opposed ↔ Violated check_370b732889c7_31 e :=
  conflict_iff _ _
example : tests check_370b732889c7_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第三十五条（节选）　责任单位为两个以上的，应当划分责任。
分句条件义务
-/
def check_370b732889c7_35 : Branch := ⟨.d, "责任单位为两个以上的", "", "划分责任", ""⟩
theorem rule_370b732889c7_35 (e) :
    evaluate check_370b732889c7_35 e = .opposed ↔ Violated check_370b732889c7_35 e :=
  conflict_iff _ _
example : tests check_370b732889c7_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第三十八条（节选）　竣工验收时，应当有自然资源主管部门参加。
分句条件义务
-/
def check_370b732889c7_38 : Branch := ⟨.d, "竣工验收时", "", "有自然资源主管部门参加", ""⟩
theorem rule_370b732889c7_38 (e) :
    evaluate check_370b732889c7_38 e = .opposed ↔ Violated check_370b732889c7_38 e :=
  conflict_iff _ _
example : tests check_370b732889c7_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第四十四条（节选）　村（居）民已经得到妥善安置的，县级人民政府应当按照搬迁安置协议约定组织拆除房屋、依法收回原有宅基地，并实施环境恢复治理。
条件下的两项义务
-/
def check_370b732889c7_44 : Branch := ⟨.dd, "村（居）民已经得到妥善安置的", "县级人民政府", "按照搬迁安置协议约定组织拆除房屋、依法收回原有宅基地", "实施环境恢复治理"⟩
theorem rule_370b732889c7_44 (e) :
    evaluate check_370b732889c7_44 e = .opposed ↔ Violated check_370b732889c7_44 e :=
  conflict_iff _ _
example : tests check_370b732889c7_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第三十五条（节选）　计量误差超过规定标准的，产权人应当更换水表，并承担检测费用；
条件下的两项义务
-/
def check_d676c5667999_35 : Branch := ⟨.dd, "计量误差超过规定标准的", "产权人", "更换水表", "承担检测费用"⟩
theorem rule_d676c5667999_35 (e) :
    evaluate check_d676c5667999_35 e = .opposed ↔ Violated check_d676c5667999_35 e :=
  conflict_iff _ _
example : tests check_d676c5667999_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第十八条（节选）　城市总体规划、镇总体规划、村庄规划已经批准的，应当单独编制保护规划，并按照国务院《历史文化名城名镇名村保护条例》的规定报批备案。
条件下的两项义务
-/
def check_ec7ce2025d74_18 : Branch := ⟨.dd, "城市总体规划、镇总体规划、村庄规划已经批准的", "", "单独编制保护规划", "按照国务院《历史文化名城名镇名村保护条例》的规定报批备案"⟩
theorem rule_ec7ce2025d74_18 (e) :
    evaluate check_ec7ce2025d74_18 e = .opposed ↔ Violated check_ec7ce2025d74_18 e :=
  conflict_iff _ _
example : tests check_ec7ce2025d74_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第三十一条（节选）　建设项目依照国家规定需要办理选址意见书的，建设单位应当向城乡规划主管部门申请核发选址意见书，并附规划选址论证报告、初审意见以及法律法规规定的其他要件。
条件下的两项义务
-/
def check_ec7ce2025d74_31 : Branch := ⟨.dd, "建设项目依照国家规定需要办理选址意见书的", "建设单位", "向城乡规划主管部门申请核发选址意见书", "附规划选址论证报告、初审意见以及法律法规规定的其他要件"⟩
theorem rule_ec7ce2025d74_31 (e) :
    evaluate check_ec7ce2025d74_31 e = .opposed ↔ Violated check_ec7ce2025d74_31 e :=
  conflict_iff _ _
example : tests check_ec7ce2025d74_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五十四条（节选）　被监督检查的单位和个人应当予以配合，不得妨碍和阻挠城乡规划监督检查活动。
义务与禁止
-/
def check_ec7ce2025d74_54 : Branch := ⟨.db, "", "被监督检查的单位和个人", "予以配合", "妨碍和阻挠城乡规划监督检查活动"⟩
theorem rule_ec7ce2025d74_54 (e) :
    evaluate check_ec7ce2025d74_54 e = .opposed ↔ Violated check_ec7ce2025d74_54 e :=
  conflict_iff _ _
example : tests check_ec7ce2025d74_54 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第三十七条（节选）　出现污浊、破损的，应当及时清洗、更换。
分句条件义务
-/
def check_36bb073df22f_37 : Branch := ⟨.d, "出现污浊、破损的", "", "及时清洗、更换", ""⟩
theorem rule_36bb073df22f_37 (e) :
    evaluate check_36bb073df22f_37 e = .opposed ↔ Violated check_36bb073df22f_37 e :=
  conflict_iff _ _
example : tests check_36bb073df22f_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第十八条（节选）　地下管线工程覆土前，建设单位应当向所在地城乡规划主管部门提交竣工测量资料，申请规划核实。
分句条件义务
-/
def check_9243aba48f93_18 : Branch := ⟨.d, "地下管线工程覆土前", "建设单位", "向所在地城乡规划主管部门提交竣工测量资料，申请规划核实", ""⟩
theorem rule_9243aba48f93_18 (e) :
    evaluate check_9243aba48f93_18 e = .opposed ↔ Violated check_9243aba48f93_18 e :=
  conflict_iff _ _
example : tests check_9243aba48f93_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第十九条（节选）　编制城市道路建设专项计划和城市地下管线建设计划时，应当组织专家论证、征求社会意见，并重点征求道路沿线单位的意见。
条件下的两项义务
-/
def check_9243aba48f93_19 : Branch := ⟨.dd, "编制城市道路建设专项计划和城市地下管线建设计划时", "", "组织专家论证、征求社会意见", "重点征求道路沿线单位的意见"⟩
theorem rule_9243aba48f93_19 (e) :
    evaluate check_9243aba48f93_19 e = .opposed ↔ Violated check_9243aba48f93_19 e :=
  conflict_iff _ _
example : tests check_9243aba48f93_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二十三条（节选）　下管线工程施工前，建设单位应当向住房城乡建设主管部门办理施工许可手续；
分句条件义务
-/
def check_9243aba48f93_23 : Branch := ⟨.d, "下管线工程施工前", "建设单位", "向住房城乡建设主管部门办理施工许可手续", ""⟩
theorem rule_9243aba48f93_23 (e) :
    evaluate check_9243aba48f93_23 e = .opposed ↔ Violated check_9243aba48f93_23 e :=
  conflict_iff _ _
example : tests check_9243aba48f93_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二十八条（节选）　施工中对其他管线或者市政、绿化、人防工程、文物及其他建筑物、构筑物等可能造成影响的，应当采取相应的保护措施，并及时通知有关单位派员到场监督。
条件下的两项义务
-/
def check_9243aba48f93_28 : Branch := ⟨.dd, "施工中对其他管线或者市政、绿化、人防工程、文物及其他建筑物、构筑物等可能造成影响的", "", "采取相应的保护措施", "及时通知有关单位派员到场监督"⟩
theorem rule_9243aba48f93_28 (e) :
    evaluate check_9243aba48f93_28 e = .opposed ↔ Violated check_9243aba48f93_28 e :=
  conflict_iff _ _
example : tests check_9243aba48f93_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三十二条（节选）　地下管线产权、管理单位废弃地下管线的，应当向所在地城乡规划、住房城乡建设主管部门备案，并将废弃的地下管线予以拆除。
条件下的两项义务
-/
def check_9243aba48f93_32 : Branch := ⟨.dd, "地下管线产权、管理单位废弃地下管线的", "", "向所在地城乡规划、住房城乡建设主管部门备案", "将废弃的地下管线予以拆除"⟩
theorem rule_9243aba48f93_32 (e) :
    evaluate check_9243aba48f93_32 e = .opposed ↔ Violated check_9243aba48f93_32 e :=
  conflict_iff _ _
example : tests check_9243aba48f93_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第二十条（节选）　主要街道两侧的建筑物需要与街道分界的，应当按照城市容貌标准的要求，选用或者改用透景、半透景的围墙、栅栏或者绿篱、花坛、草坪等作为分界并保持整洁、美观。
分句条件义务
-/
def check_2e08932e9c88_20 : Branch := ⟨.d, "主要街道两侧的建筑物需要与街道分界的", "", "按照城市容貌标准的要求，选用或者改用透景、半透景的围墙、栅栏或者绿篱、花坛、草坪等作为分界并保持整洁、美观", ""⟩
theorem rule_2e08932e9c88_20 (e) :
    evaluate check_2e08932e9c88_20 e = .opposed ↔ Violated check_2e08932e9c88_20 e :=
  conflict_iff _ _
example : tests check_2e08932e9c88_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第十七条（节选）　经批准占用城市道路的，不得损坏道路及其设施；
分句条件禁止
-/
def check_791e915abcf8_17 : Branch := ⟨.b, "经批准占用城市道路的", "", "损坏道路及其设施", ""⟩
theorem rule_791e915abcf8_17 (e) :
    evaluate check_791e915abcf8_17 e = .opposed ↔ Violated check_791e915abcf8_17 e :=
  conflict_iff _ _
example : tests check_791e915abcf8_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第二十七条（节选）　确需在排水、防洪设施保护范围内临时进行施工作业的，必须经市政公用设施主管部门批准，并按城市排水、防洪设施保护的要求进行。
条件下的两项义务
-/
def check_791e915abcf8_27 : Branch := ⟨.dd, "确需在排水、防洪设施保护范围内临时进行施工作业的", "", "经市政公用设施主管部门批准", "按城市排水、防洪设施保护的要求进行"⟩
theorem rule_791e915abcf8_27 (e) :
    evaluate check_791e915abcf8_27 e = .opposed ↔ Violated check_791e915abcf8_27 e :=
  conflict_iff _ _
example : tests check_791e915abcf8_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第三十三条（节选）　在供水、供热、燃气设施保护范围内从事施工作业的，应当依法审批，并采取相应的保护措施。
条件下的两项义务
-/
def check_791e915abcf8_33 : Branch := ⟨.dd, "在供水、供热、燃气设施保护范围内从事施工作业的", "", "依法审批", "采取相应的保护措施"⟩
theorem rule_791e915abcf8_33 (e) :
    evaluate check_791e915abcf8_33 e = .opposed ↔ Violated check_791e915abcf8_33 e :=
  conflict_iff _ _
example : tests check_791e915abcf8_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第三十四条（节选）　承租人应当爱护并按合同规定使用所承租的房屋及附属设施，不得擅自拆改、扩建。
义务与禁止
-/
def check_08a127f5685d_34 : Branch := ⟨.db, "", "承租人", "爱护并按合同规定使用所承租的房屋及附属设施", "擅自拆改、扩建"⟩
theorem rule_08a127f5685d_34 (e) :
    evaluate check_08a127f5685d_34 e = .opposed ↔ Violated check_08a127f5685d_34 e :=
  conflict_iff _ _
example : tests check_08a127f5685d_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第二十九条（节选）　城市管理综合执法主管部门在作出行政处罚决定之前，应当告知当事人作出行政处罚决定的事实、理由及依据，并告知当事人有陈述申辩、申请回避以及申请听证等的权利；
条件下的两项义务
-/
def check_472d861e4bd9_29 : Branch := ⟨.dd, "城市管理综合执法主管部门在作出行政处罚决定之前", "", "告知当事人作出行政处罚决定的事实、理由及依据", "告知当事人有陈述申辩、申请回避以及申请听证等的权利"⟩
theorem rule_472d861e4bd9_29 (e) :
    evaluate check_472d861e4bd9_29 e = .opposed ↔ Violated check_472d861e4bd9_29 e :=
  conflict_iff _ _
example : tests check_472d861e4bd9_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十三条（节选）　任何机关、单位或者个人不得以任何理由挤占、挪用，也不得用于平衡财政预算。
两项禁止
-/
def check_2445d4f8a228_33 : Branch := ⟨.bb, "", "任何机关、单位或者个人", "以任何理由挤占、挪用", "用于平衡财政预算"⟩
theorem rule_2445d4f8a228_33 (e) :
    evaluate check_2445d4f8a228_33 e = .opposed ↔ Violated check_2445d4f8a228_33 e :=
  conflict_iff _ _
example : tests check_2445d4f8a228_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第二十三条（节选）　政务部门应当依托数据共享交换平台进行跨部门政务数据的共享交换和数据更新，不得重复建设跨部门使用的目录系统和交换系统。
义务与禁止
-/
def check_81c10b79a073_23 : Branch := ⟨.db, "", "政务部门", "依托数据共享交换平台进行跨部门政务数据的共享交换和数据更新", "重复建设跨部门使用的目录系统和交换系统"⟩
theorem rule_81c10b79a073_23 (e) :
    evaluate check_81c10b79a073_23 e = .opposed ↔ Violated check_81c10b79a073_23 e :=
  conflict_iff _ _
example : tests check_81c10b79a073_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第二十九条（节选）　数据提供部门认为不符合有条件共享的，应当向大数据主管部门说明理由并提供依据；
分句条件义务
-/
def check_81c10b79a073_29 : Branch := ⟨.d, "数据提供部门认为不符合有条件共享的", "", "向大数据主管部门说明理由并提供依据", ""⟩
theorem rule_81c10b79a073_29 (e) :
    evaluate check_81c10b79a073_29 e = .opposed ↔ Violated check_81c10b79a073_29 e :=
  conflict_iff _ _
example : tests check_81c10b79a073_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第六十七条（节选）　企业、事业单位不得擅自留存、使用、泄露或者向他人提供获取的政务数据，不得擅自将数据用于商业用途或者向境外提供。
两项禁止
-/
def check_81c10b79a073_67 : Branch := ⟨.bb, "", "企业、事业单位", "擅自留存、使用、泄露或者向他人提供获取的政务数据", "擅自将数据用于商业用途或者向境外提供"⟩
theorem rule_81c10b79a073_67 (e) :
    evaluate check_81c10b79a073_67 e = .opposed ↔ Violated check_81c10b79a073_67 e :=
  conflict_iff _ _
example : tests check_81c10b79a073_67 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五十八条（节选）　在场地内堆存的，应当采用密闭式防尘网遮盖；
分句条件义务
-/
def check_580eaeaf8397_58 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网遮盖", ""⟩
theorem rule_580eaeaf8397_58 (e) :
    evaluate check_580eaeaf8397_58 e = .opposed ↔ Violated check_580eaeaf8397_58 e :=
  conflict_iff _ _
example : tests check_580eaeaf8397_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第十五条（节选）　从业人员不足一百人的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_a97f9804cb12_15 : Branch := ⟨.d, "从业人员不足一百人的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_a97f9804cb12_15 (e) :
    evaluate check_a97f9804cb12_15 e = .opposed ↔ Violated check_a97f9804cb12_15 e :=
  conflict_iff _ _
example : tests check_a97f9804cb12_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二十四条（节选）　生产经营单位发生合并、分立、解散、破产、产权转移等情形时，应当依法明确安全生产责任，落实危险源监控和隐患治理责任。
分句条件义务
-/
def check_a97f9804cb12_24 : Branch := ⟨.d, "生产经营单位发生合并、分立、解散、破产、产权转移等情形时", "", "依法明确安全生产责任，落实危险源监控和隐患治理责任", ""⟩
theorem rule_a97f9804cb12_24 (e) :
    evaluate check_a97f9804cb12_24 e = .opposed ↔ Violated check_a97f9804cb12_24 e :=
  conflict_iff _ _
example : tests check_a97f9804cb12_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二十七条（节选）　危险物品输送管道主管部门接到报告后，应当依法查处危害管道安全的违法行为，及时协调排除或者报请所在地人民政府组织排除事故隐患。
分句条件义务
-/
def check_a97f9804cb12_27 : Branch := ⟨.d, "危险物品输送管道主管部门接到报告后", "", "依法查处危害管道安全的违法行为，及时协调排除或者报请所在地人民政府组织排除事故隐患", ""⟩
theorem rule_a97f9804cb12_27 (e) :
    evaluate check_a97f9804cb12_27 e = .opposed ↔ Violated check_a97f9804cb12_27 e :=
  conflict_iff _ _
example : tests check_a97f9804cb12_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二十九条（节选）　开采煤与瓦斯突出煤层时，应当优先开采保护层。
分句条件义务
-/
def check_a97f9804cb12_29 : Branch := ⟨.d, "开采煤与瓦斯突出煤层时", "", "优先开采保护层", ""⟩
theorem rule_a97f9804cb12_29 (e) :
    evaluate check_a97f9804cb12_29 e = .opposed ↔ Violated check_a97f9804cb12_29 e :=
  conflict_iff _ _
example : tests check_a97f9804cb12_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第三十四条（节选）　生产经营单位将生产经营项目、场所发包或者出租给其他单位的，应当对承包、承租单位安全生产资质、条件进行审核，督促检查承包、承租单位履行安全生产职责。
分句条件义务
-/
def check_a97f9804cb12_34 : Branch := ⟨.d, "生产经营单位将生产经营项目、场所发包或者出租给其他单位的", "", "对承包、承租单位安全生产资质、条件进行审核，督促检查承包、承租单位履行安全生产职责", ""⟩
theorem rule_a97f9804cb12_34 (e) :
    evaluate check_a97f9804cb12_34 e = .opposed ↔ Violated check_a97f9804cb12_34 e :=
  conflict_iff _ _
example : tests check_a97f9804cb12_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第四十条（节选）　生产经营单位使用劳务派遣和灵活用工人员的，应当将其纳入本单位对从业人员安全生产的统一管理，履行安全生产保障责任。
分句条件义务
-/
def check_a97f9804cb12_40 : Branch := ⟨.d, "生产经营单位使用劳务派遣和灵活用工人员的", "", "将其纳入本单位对从业人员安全生产的统一管理，履行安全生产保障责任", ""⟩
theorem rule_a97f9804cb12_40 (e) :
    evaluate check_a97f9804cb12_40 e = .opposed ↔ Violated check_a97f9804cb12_40 e :=
  conflict_iff _ _
example : tests check_a97f9804cb12_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第五十四条（节选）　生产安全事故发生后，事故现场有关人员应当立即向本单位负责人报告；
分句条件义务
-/
def check_a97f9804cb12_54 : Branch := ⟨.d, "生产安全事故发生后", "事故现场有关人员", "立即向本单位负责人报告", ""⟩
theorem rule_a97f9804cb12_54 (e) :
    evaluate check_a97f9804cb12_54 e = .opposed ↔ Violated check_a97f9804cb12_54 e :=
  conflict_iff _ _
example : tests check_a97f9804cb12_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第五十七条（节选）　发生生产安全事故、造成人员伤害需要抢救治疗的，事故发生单位应当及时组织抢救治疗并支付医疗救治、事故救援、善后处理、险情处置等必要费用，并依法给予赔偿。
条件下的两项义务
-/
def check_a97f9804cb12_57 : Branch := ⟨.dd, "发生生产安全事故、造成人员伤害需要抢救治疗的", "事故发生单位", "及时组织抢救治疗并支付医疗救治、事故救援、善后处理、险情处置等必要费用", "依法给予赔偿"⟩
theorem rule_a97f9804cb12_57 (e) :
    evaluate check_a97f9804cb12_57 e = .opposed ↔ Violated check_a97f9804cb12_57 e :=
  conflict_iff _ _
example : tests check_a97f9804cb12_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三条（节选）　任何组织和个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民或者不信仰宗教的公民。
两项禁止
-/
def check_c35710361adb_3 : Branch := ⟨.bb, "", "任何组织和个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民或者不信仰宗教的公民"⟩
theorem rule_c35710361adb_3 (e) :
    evaluate check_c35710361adb_3 e = .opposed ↔ Violated check_c35710361adb_3 e :=
  conflict_iff _ _
example : tests check_c35710361adb_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第十九条（节选）　公民应当尊重宗教习俗，不得携带宗教禁忌物进入宗教活动场所。
义务与禁止
-/
def check_c35710361adb_19 : Branch := ⟨.db, "", "公民", "尊重宗教习俗", "携带宗教禁忌物进入宗教活动场所"⟩
theorem rule_c35710361adb_19 (e) :
    evaluate check_c35710361adb_19 e = .opposed ↔ Violated check_c35710361adb_19 e :=
  conflict_iff _ _
example : tests check_c35710361adb_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第二十三条（节选）　任何组织和个人不得在宗教活动场所内进行不同信仰、不同宗教或者不同教派的宣传和争论，不得在宗教活动场所外布道、传教。
两项禁止
-/
def check_c35710361adb_23 : Branch := ⟨.bb, "", "任何组织和个人", "在宗教活动场所内进行不同信仰、不同宗教或者不同教派的宣传和争论", "在宗教活动场所外布道、传教"⟩
theorem rule_c35710361adb_23 (e) :
    evaluate check_c35710361adb_23 e = .opposed ↔ Violated check_c35710361adb_23 e :=
  conflict_iff _ _
example : tests check_c35710361adb_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十二条（节选）　发生变更时，应当及时办理变更登记手续。
分句条件义务
-/
def check_c35710361adb_32 : Branch := ⟨.d, "发生变更时", "", "及时办理变更登记手续", ""⟩
theorem rule_c35710361adb_32 (e) :
    evaluate check_c35710361adb_32 e = .opposed ↔ Violated check_c35710361adb_32 e :=
  conflict_iff _ _
example : tests check_c35710361adb_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第五十三条（节选）　县级以上人民政府及其有关部门应当依法实施行政许可和行政处罚，不得实施没有法律、法规依据的检查和处罚；
义务与禁止
-/
def check_4bdb5d66fb2b_53 : Branch := ⟨.db, "", "县级以上人民政府及其有关部门", "依法实施行政许可和行政处罚", "实施没有法律、法规依据的检查和处罚"⟩
theorem rule_4bdb5d66fb2b_53 (e) :
    evaluate check_4bdb5d66fb2b_53 e = .opposed ↔ Violated check_4bdb5d66fb2b_53 e :=
  conflict_iff _ _
example : tests check_4bdb5d66fb2b_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第二十条（节选）　县级以上人民政府及其教育行政部门不得以任何名义改变或者变相改变公办学校的性质，不得利用财政资金举办民办学校。
两项禁止
-/
def check_d267e6151080_20 : Branch := ⟨.bb, "", "县级以上人民政府及其教育行政部门", "以任何名义改变或者变相改变公办学校的性质", "利用财政资金举办民办学校"⟩
theorem rule_d267e6151080_20 (e) :
    evaluate check_d267e6151080_20 e = .opposed ↔ Violated check_d267e6151080_20 e :=
  conflict_iff _ _
example : tests check_d267e6151080_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第二十四条（节选）　学校不得违反国家和本省规定向学生收取费用，不得向学生推销或者变相推销商品和服务。
两项禁止
-/
def check_d267e6151080_24 : Branch := ⟨.bb, "", "学校", "违反国家和本省规定向学生收取费用", "向学生推销或者变相推销商品和服务"⟩
theorem rule_d267e6151080_24 (e) :
    evaluate check_d267e6151080_24 e = .opposed ↔ Violated check_d267e6151080_24 e :=
  conflict_iff _ _
example : tests check_d267e6151080_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第二十八条（节选）　经培训仍不能胜任教育教学工作的，应当调离教师岗位或者予以辞退。
分句条件义务
-/
def check_d267e6151080_28 : Branch := ⟨.d, "经培训仍不能胜任教育教学工作的", "", "调离教师岗位或者予以辞退", ""⟩
theorem rule_d267e6151080_28 (e) :
    evaluate check_d267e6151080_28 e = .opposed ↔ Violated check_d267e6151080_28 e :=
  conflict_iff _ _
example : tests check_d267e6151080_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第三十五条（节选）　多个农民专业合作社申报同一项目时，应当根据公平公正的原则，采取招投标、评审等方式依法确定项目实施单位。
分句条件义务
-/
def check_b9076149f48b_35 : Branch := ⟨.d, "多个农民专业合作社申报同一项目时", "", "根据公平公正的原则，采取招投标、评审等方式依法确定项目实施单位", ""⟩
theorem rule_b9076149f48b_35 (e) :
    evaluate check_b9076149f48b_35 e = .opposed ↔ Violated check_b9076149f48b_35 e :=
  conflict_iff _ _
example : tests check_b9076149f48b_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第十六条（节选）　耕地总量减少的，上一级人民政府应当责令在规定期限内组织开垦与所减少耕地的数量与质量相当的耕地；
分句条件义务
-/
def check_1882bff3fd14_16 : Branch := ⟨.d, "耕地总量减少的", "上一级人民政府", "责令在规定期限内组织开垦与所减少耕地的数量与质量相当的耕地", ""⟩
theorem rule_1882bff3fd14_16 (e) :
    evaluate check_1882bff3fd14_16 e = .opposed ↔ Violated check_1882bff3fd14_16 e :=
  conflict_iff _ _
example : tests check_1882bff3fd14_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第二十二条（节选）　一年以上未动工建设的，应当按照规定缴纳土地闲置费用于耕地开垦；
分句条件义务
-/
def check_1882bff3fd14_22 : Branch := ⟨.d, "一年以上未动工建设的", "", "按照规定缴纳土地闲置费用于耕地开垦", ""⟩
theorem rule_1882bff3fd14_22 (e) :
    evaluate check_1882bff3fd14_22 e = .opposed ↔ Violated check_1882bff3fd14_22 e :=
  conflict_iff _ _
example : tests check_1882bff3fd14_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第二十四条（节选）　因挖损、塌陷、压占等造成土地破坏的，用地单位和个人应当履行土地复垦义务；
分句条件义务
-/
def check_1882bff3fd14_24 : Branch := ⟨.d, "因挖损、塌陷、压占等造成土地破坏的", "用地单位和个人", "履行土地复垦义务", ""⟩
theorem rule_1882bff3fd14_24 (e) :
    evaluate check_1882bff3fd14_24 e = .opposed ↔ Violated check_1882bff3fd14_24 e :=
  conflict_iff _ _
example : tests check_1882bff3fd14_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第三十四条（节选）　个别确实难以达成协议的，应当在申请征收土地时如实说明。
分句条件义务
-/
def check_1882bff3fd14_34 : Branch := ⟨.d, "个别确实难以达成协议的", "", "在申请征收土地时如实说明", ""⟩
theorem rule_1882bff3fd14_34 (e) :
    evaluate check_1882bff3fd14_34 e = .opposed ↔ Violated check_1882bff3fd14_34 e :=
  conflict_iff _ _
example : tests check_1882bff3fd14_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第五十四条（节选）　农村村民申请宅基地的，应当以户为单位向农村集体经济组织提出申请；
分句条件义务
-/
def check_1882bff3fd14_54 : Branch := ⟨.d, "农村村民申请宅基地的", "", "以户为单位向农村集体经济组织提出申请", ""⟩
theorem rule_1882bff3fd14_54 (e) :
    evaluate check_1882bff3fd14_54 e = .opposed ↔ Violated check_1882bff3fd14_54 e :=
  conflict_iff _ _
example : tests check_1882bff3fd14_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第二十三条（节选）　居民委员会讨论与其有关的问题需要他们参加时，应当派代表参加，并应遵守居民委员会的有关决定和居民公约。
条件下的两项义务
-/
def check_2d59d7ef1b29_23 : Branch := ⟨.dd, "居民委员会讨论与其有关的问题需要他们参加时", "", "派代表参加", "应遵守居民委员会的有关决定和居民公约"⟩
theorem rule_2d59d7ef1b29_23 (e) :
    evaluate check_2d59d7ef1b29_23 e = .opposed ↔ Violated check_2d59d7ef1b29_23 e :=
  conflict_iff _ _
example : tests check_2d59d7ef1b29_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第二十九条（节选）　女职工在孕期不能适应原劳动的，用人单位应当根据医疗机构的证明，予以减轻劳动量或者安排其他能够适应的劳动。
分句条件义务
-/
def check_14f4b20b85f3_29 : Branch := ⟨.d, "女职工在孕期不能适应原劳动的", "用人单位", "根据医疗机构的证明，予以减轻劳动量或者安排其他能够适应的劳动", ""⟩
theorem rule_14f4b20b85f3_29 (e) :
    evaluate check_14f4b20b85f3_29 e = .opposed ↔ Violated check_14f4b20b85f3_29 e :=
  conflict_iff _ _
example : tests check_14f4b20b85f3_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第三十九条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_14f4b20b85f3_39 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_14f4b20b85f3_39 (e) :
    evaluate check_14f4b20b85f3_39 e = .opposed ↔ Violated check_14f4b20b85f3_39 e :=
  conflict_iff _ _
example : tests check_14f4b20b85f3_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第十二条（节选）　用人单位工会有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_1e5dcf0eaa52_12 : Branch := ⟨.d, "用人单位工会有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_1e5dcf0eaa52_12 (e) :
    evaluate check_1e5dcf0eaa52_12 e = .opposed ↔ Violated check_1e5dcf0eaa52_12 e :=
  conflict_iff _ _
example : tests check_1e5dcf0eaa52_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第十三条（节选）　任何组织和个人不得随意撤销、合并工会组织，也不得把工会组织的工作机构撤销、合并或者归属到其他部门。
两项禁止
-/
def check_1e5dcf0eaa52_13 : Branch := ⟨.bb, "", "任何组织和个人", "随意撤销、合并工会组织", "把工会组织的工作机构撤销、合并或者归属到其他部门"⟩
theorem rule_1e5dcf0eaa52_13 (e) :
    evaluate check_1e5dcf0eaa52_13 e = .opposed ↔ Violated check_1e5dcf0eaa52_13 e :=
  conflict_iff _ _
example : tests check_1e5dcf0eaa52_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三十条（节选）　用人单位发生职工因工伤亡事故或者其他严重危害职工健康问题时，应当立即报告有关部门并通报同级工会；
分句条件义务
-/
def check_1e5dcf0eaa52_30 : Branch := ⟨.d, "用人单位发生职工因工伤亡事故或者其他严重危害职工健康问题时", "", "立即报告有关部门并通报同级工会", ""⟩
theorem rule_1e5dcf0eaa52_30 (e) :
    evaluate check_1e5dcf0eaa52_30 e = .opposed ↔ Violated check_1e5dcf0eaa52_30 e :=
  conflict_iff _ _
example : tests check_1e5dcf0eaa52_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第八条（节选）　对符合低保条件的，应当纳入城乡最低生活保障；
分句条件义务
-/
def check_00cac4a9806e_8 : Branch := ⟨.d, "对符合低保条件的", "", "纳入城乡最低生活保障", ""⟩
theorem rule_00cac4a9806e_8 (e) :
    evaluate check_00cac4a9806e_8 e = .opposed ↔ Violated check_00cac4a9806e_8 e :=
  conflict_iff _ _
example : tests check_00cac4a9806e_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十一条（节选）　受赠单位或者个人应当尊重捐赠人的意愿，不得随意更改命名、损坏捐赠物的标志或者改变捐赠用途。
义务与禁止
-/
def check_00cac4a9806e_11 : Branch := ⟨.db, "", "受赠单位或者个人", "尊重捐赠人的意愿", "随意更改命名、损坏捐赠物的标志或者改变捐赠用途"⟩
theorem rule_00cac4a9806e_11 (e) :
    evaluate check_00cac4a9806e_11 e = .opposed ↔ Violated check_00cac4a9806e_11 e :=
  conflict_iff _ _
example : tests check_00cac4a9806e_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第五十三条（节选）　民政部门、其他有关部门或者慈善行业组织接到投诉、举报后，应当及时调查处理，并将调查处理结果告知投诉人、举报人。
条件下的两项义务
-/
def check_ede803ddb212_53 : Branch := ⟨.dd, "民政部门、其他有关部门或者慈善行业组织接到投诉、举报后", "", "及时调查处理", "将调查处理结果告知投诉人、举报人"⟩
theorem rule_ede803ddb212_53 (e) :
    evaluate check_ede803ddb212_53 e = .opposed ↔ Violated check_ede803ddb212_53 e :=
  conflict_iff _ _
example : tests check_ede803ddb212_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第四条（节选）　任何单位和个人不得违法限制或者排斥本地区、本系统以外的法人或者其他组织参加投标，不得以任何方式非法干涉招标投标活动。
两项禁止
-/
def check_cea0dbc5abea_4 : Branch := ⟨.bb, "", "任何单位和个人", "违法限制或者排斥本地区、本系统以外的法人或者其他组织参加投标", "以任何方式非法干涉招标投标活动"⟩
theorem rule_cea0dbc5abea_4 (e) :
    evaluate check_cea0dbc5abea_4 e = .opposed ↔ Violated check_cea0dbc5abea_4 e :=
  conflict_iff _ _
example : tests check_cea0dbc5abea_4 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第十八条（节选）　招标代理机构不得转让招标代理业务，不得从事所代理的招标项目的投标及投标咨询服务。
两项禁止
-/
def check_cea0dbc5abea_18 : Branch := ⟨.bb, "", "招标代理机构", "转让招标代理业务", "从事所代理的招标项目的投标及投标咨询服务"⟩
theorem rule_cea0dbc5abea_18 (e) :
    evaluate check_cea0dbc5abea_18 e = .opposed ↔ Violated check_cea0dbc5abea_18 e :=
  conflict_iff _ _
example : tests check_cea0dbc5abea_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第七条（节选）　交由他人临时照护或者委托他人代为照护未成年人的，应当符合法律规定。
分句条件义务
-/
def check_22c5cd8c48b6_7 : Branch := ⟨.d, "交由他人临时照护或者委托他人代为照护未成年人的", "", "符合法律规定", ""⟩
theorem rule_22c5cd8c48b6_7 (e) :
    evaluate check_22c5cd8c48b6_7 e = .opposed ↔ Violated check_22c5cd8c48b6_7 e :=
  conflict_iff _ _
example : tests check_22c5cd8c48b6_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第四十八条（节选）　校车运载未成年人时，应当按照经审核确定的线路行驶，并配备随车照管人员。
条件下的两项义务
-/
def check_22c5cd8c48b6_48 : Branch := ⟨.dd, "校车运载未成年人时", "", "按照经审核确定的线路行驶", "配备随车照管人员"⟩
theorem rule_22c5cd8c48b6_48 (e) :
    evaluate check_22c5cd8c48b6_48 e = .opposed ↔ Violated check_22c5cd8c48b6_48 e :=
  conflict_iff _ _
example : tests check_22c5cd8c48b6_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第六十三条（节选）　情节严重的，居民委员会、村民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_22c5cd8c48b6_63 : Branch := ⟨.d, "情节严重的", "居民委员会、村民委员会", "及时向公安机关报告", ""⟩
theorem rule_22c5cd8c48b6_63 (e) :
    evaluate check_22c5cd8c48b6_63 e = .opposed ↔ Violated check_22c5cd8c48b6_63 e :=
  conflict_iff _ _
example : tests check_22c5cd8c48b6_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第三十四条（节选）　经查证确有违法行为的，有关人员应当承担责任。
分句条件义务
-/
def check_30bb1f1dd100_34 : Branch := ⟨.d, "经查证确有违法行为的", "有关人员", "承担责任", ""⟩
theorem rule_30bb1f1dd100_34 (e) :
    evaluate check_30bb1f1dd100_34 e = .opposed ↔ Violated check_30bb1f1dd100_34 e :=
  conflict_iff _ _
example : tests check_30bb1f1dd100_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第五十四条（节选）　县级以上人民政府及有关部门应当履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约。
义务与禁止
-/
def check_5824505e4a11_54 : Branch := ⟨.db, "", "县级以上人民政府及有关部门", "履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约"⟩
theorem rule_5824505e4a11_54 (e) :
    evaluate check_5824505e4a11_54 e = .opposed ↔ Violated check_5824505e4a11_54 e :=
  conflict_iff _ _
example : tests check_5824505e4a11_54 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第二十五条（节选）　给他人生活和生产造成损失的，采矿单位或者建设单位应当依法给予补偿。
分句条件义务
-/
def check_c8ac1cd755d4_25 : Branch := ⟨.d, "给他人生活和生产造成损失的", "采矿单位或者建设单位", "依法给予补偿", ""⟩
theorem rule_c8ac1cd755d4_25 (e) :
    evaluate check_c8ac1cd755d4_25 e = .opposed ↔ Violated check_c8ac1cd755d4_25 e :=
  conflict_iff _ _
example : tests check_c8ac1cd755d4_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第二十八条（节选）　超过强制性用水定额的，应当限期实施节水技术改造。
分句条件义务
-/
def check_c8ac1cd755d4_28 : Branch := ⟨.d, "超过强制性用水定额的", "", "限期实施节水技术改造", ""⟩
theorem rule_c8ac1cd755d4_28 (e) :
    evaluate check_c8ac1cd755d4_28 e = .opposed ↔ Violated check_c8ac1cd755d4_28 e :=
  conflict_iff _ _
example : tests check_c8ac1cd755d4_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第四十二条（节选）　单位之间、个人之间、单位与个人之间发生水事纠纷申请县级以上人民政府或者其授权的部门调解的，应当在查明事实的基础上，公平、公正地进行调解。
分句条件义务
-/
def check_c8ac1cd755d4_42 : Branch := ⟨.d, "单位之间、个人之间、单位与个人之间发生水事纠纷申请县级以上人民政府或者其授权的部门调解的", "", "在查明事实的基础上，公平、公正地进行调解", ""⟩
theorem rule_c8ac1cd755d4_42 (e) :
    evaluate check_c8ac1cd755d4_42 e = .opposed ↔ Violated check_c8ac1cd755d4_42 e :=
  conflict_iff _ _
example : tests check_c8ac1cd755d4_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第二十五条（节选）　建设单位在报批建设项目环境影响报告书（表）前，应当征求项目所在地设区的市渔业行政主管部门意见；
分句条件义务
-/
def check_94e5dbdee1f6_25 : Branch := ⟨.d, "建设单位在报批建设项目环境影响报告书（表）前", "", "征求项目所在地设区的市渔业行政主管部门意见", ""⟩
theorem rule_94e5dbdee1f6_25 (e) :
    evaluate check_94e5dbdee1f6_25 e = .opposed ↔ Violated check_94e5dbdee1f6_25 e :=
  conflict_iff _ _
example : tests check_94e5dbdee1f6_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第三十八条（节选）　同意变更的，应当告知社区戒毒、社区康复人员十五日内到新执行地报到，并通知现执行地乡（镇）人民政府、街道办事处依法转送有关资料。
条件下的两项义务
-/
def check_22c99d627fbe_38 : Branch := ⟨.dd, "同意变更的", "", "告知社区戒毒、社区康复人员十五日内到新执行地报到", "通知现执行地乡（镇）人民政府、街道办事处依法转送有关资料"⟩
theorem rule_22c99d627fbe_38 (e) :
    evaluate check_22c99d627fbe_38 e = .opposed ↔ Violated check_22c99d627fbe_38 e :=
  conflict_iff _ _
example : tests check_22c99d627fbe_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第四十六条（节选）　解除强制隔离戒毒后被责令接受社区康复的，作出社区康复决定的公安机关应当书面通知强制隔离戒毒场所、负责执行社区康复的乡（镇）人民政府、街道办事处，并将决定书送达本人及其家属。
条件下的两项义务
-/
def check_22c99d627fbe_46 : Branch := ⟨.dd, "解除强制隔离戒毒后被责令接受社区康复的", "作出社区康复决定的公安机关", "书面通知强制隔离戒毒场所、负责执行社区康复的乡（镇）人民政府、街道办事处", "将决定书送达本人及其家属"⟩
theorem rule_22c99d627fbe_46 (e) :
    evaluate check_22c99d627fbe_46 e = .opposed ↔ Violated check_22c99d627fbe_46 e :=
  conflict_iff _ _
example : tests check_22c99d627fbe_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第十条（节选）　确不适宜耕种的，县级以上人民政府应当按照政策规定和规划要求，依法合理使用。
分句条件义务
-/
def check_835ba899f1a9_10 : Branch := ⟨.d, "确不适宜耕种的", "县级以上人民政府", "按照政策规定和规划要求，依法合理使用", ""⟩
theorem rule_835ba899f1a9_10 (e) :
    evaluate check_835ba899f1a9_10 e = .opposed ↔ Violated check_835ba899f1a9_10 e :=
  conflict_iff _ _
example : tests check_835ba899f1a9_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三十二条（节选）　任何组织和个人不得阻碍红十字会工作人员依法履行职责，不得编造、发布、传播涉及红十字会的虚假信息。
两项禁止
-/
def check_16098ed68b90_32 : Branch := ⟨.bb, "", "任何组织和个人", "阻碍红十字会工作人员依法履行职责", "编造、发布、传播涉及红十字会的虚假信息"⟩
theorem rule_16098ed68b90_32 (e) :
    evaluate check_16098ed68b90_32 e = .opposed ↔ Violated check_16098ed68b90_32 e :=
  conflict_iff _ _
example : tests check_16098ed68b90_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三十五条（节选）　县级以上红十字会公开向社会募捐的，应当依法向同级民政部门申领公开募捐资格证书，取得公开募捐资格。
分句条件义务
-/
def check_16098ed68b90_35 : Branch := ⟨.d, "县级以上红十字会公开向社会募捐的", "", "依法向同级民政部门申领公开募捐资格证书，取得公开募捐资格", ""⟩
theorem rule_16098ed68b90_35 (e) :
    evaluate check_16098ed68b90_35 e = .opposed ↔ Violated check_16098ed68b90_35 e :=
  conflict_iff _ _
example : tests check_16098ed68b90_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三十八条（节选）　确需改变用途的，应当征得捐赠人的书面同意；
分句条件义务
-/
def check_16098ed68b90_38 : Branch := ⟨.d, "确需改变用途的", "", "征得捐赠人的书面同意", ""⟩
theorem rule_16098ed68b90_38 (e) :
    evaluate check_16098ed68b90_38 e = .opposed ↔ Violated check_16098ed68b90_38 e :=
  conflict_iff _ _
example : tests check_16098ed68b90_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第三十四条（节选）　县级以上人民政府在制定城市总体规划、控制性详细规划时，应当按照人均用地不少于0.1平方米的标准，分区分级规划设置老年人日间照料中心、托老所、老年活动中心等社区养老服务设施。
分句条件义务
-/
def check_d8db80da7842_34 : Branch := ⟨.d, "县级以上人民政府在制定城市总体规划、控制性详细规划时", "", "按照人均用地不少于0.1平方米的标准，分区分级规划设置老年人日间照料中心、托老所、老年活动中心等社区养老服务设施", ""⟩
theorem rule_d8db80da7842_34 (e) :
    evaluate check_d8db80da7842_34 e = .opposed ↔ Violated check_d8db80da7842_34 e :=
  conflict_iff _ _
example : tests check_d8db80da7842_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第二十五条（节选）　新草品种未经国家审定通过的，不得发布广告，不得经营和推广。
条件下的两项禁止
-/
def check_f7d01ea47b07_25 : Branch := ⟨.bb, "新草品种未经国家审定通过的", "", "发布广告", "经营和推广"⟩
theorem rule_f7d01ea47b07_25 (e) :
    evaluate check_f7d01ea47b07_25 e = .opposed ↔ Violated check_f7d01ea47b07_25 e :=
  conflict_iff _ _
example : tests check_f7d01ea47b07_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第二十九条（节选）　在竣（交）工验收时，竣（交）工验收委员会应当有公安机关交通管理、安全生产监督管理等部门参加，并按照国家有关规定进行验收；
条件下的两项义务
-/
def check_d4eb0b0ee6bd_29 : Branch := ⟨.dd, "在竣（交）工验收时", "竣（交）工验收委员会", "有公安机关交通管理、安全生产监督管理等部门参加", "按照国家有关规定进行验收"⟩
theorem rule_d4eb0b0ee6bd_29 (e) :
    evaluate check_d4eb0b0ee6bd_29 e = .opposed ↔ Violated check_d4eb0b0ee6bd_29 e :=
  conflict_iff _ _
example : tests check_d4eb0b0ee6bd_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第三十一条（节选）　能够实行物理隔离的，应当与机动车道进行物理隔离。
分句条件义务
-/
def check_d4eb0b0ee6bd_31 : Branch := ⟨.d, "能够实行物理隔离的", "", "与机动车道进行物理隔离", ""⟩
theorem rule_d4eb0b0ee6bd_31 (e) :
    evaluate check_d4eb0b0ee6bd_31 e = .opposed ↔ Violated check_d4eb0b0ee6bd_31 e :=
  conflict_iff _ _
example : tests check_d4eb0b0ee6bd_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
