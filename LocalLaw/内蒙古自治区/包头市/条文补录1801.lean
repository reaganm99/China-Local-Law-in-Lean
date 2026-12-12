import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第九条（节选）　市、旗县区人民政府应当根据供水专项规划，统筹安排利用地表水和地下水，
依明示要求办理
-/
def check_dd076b7da067_9 : Rule := ⟨"市、旗县区人民政府", .instruction, "根据供水专项规划", "统筹安排利用地表水和地下水"⟩
theorem rule_dd076b7da067_9 (e : Evidence) :
    review check_dd076b7da067_9 e = .missing ↔ gap check_dd076b7da067_9 e :=
  gap_iff check_dd076b7da067_9 e
example : tests check_dd076b7da067_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三十条（节选）　供水主管部门应当根据公共输（配）水主干管线到居民用水户分界点范围内供水设施破损实际，制定年度管网更新改造计划，
根据实际情况办理
-/
def check_dd076b7da067_30 : Rule := ⟨"供水主管部门", .circumstance, "根据公共输（配）水主干管线到居民用水户分界点范围内供水设施破损实际", "制定年度管网更新改造计划"⟩
theorem rule_dd076b7da067_30 (e : Evidence) :
    review check_dd076b7da067_30 e = .missing ↔ gap check_dd076b7da067_30 e :=
  gap_iff check_dd076b7da067_30 e
example : tests check_dd076b7da067_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第五条（节选）　编制涉及水资源的专项规划，应当结合再生水的用水需求、供水能力和设施布局，明确再生水配置量、用途等。
结合特定情况办理
-/
def check_17accc1d7e15_5 : Rule := ⟨"编制涉及水资源的专项规划，", .consider, "结合再生水的用水需求、供水能力和设施布局", "明确再生水配置量、用途等"⟩
theorem rule_17accc1d7e15_5 (e : Evidence) :
    review check_17accc1d7e15_5 e = .missing ↔ gap check_17accc1d7e15_5 e :=
  gap_iff check_17accc1d7e15_5 e
example : tests check_17accc1d7e15_5 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第七条（节选）　用人单位与劳动者签订的劳动合同，应当根据国家有关规定和本单位的工资支付制度，明确约定劳动者所在岗位相对应的工资支付标准、支付时间、违约责任和双方约定的其他工资事项。
依明示要求办理
-/
def check_14d503fd401a_7 : Rule := ⟨"用人单位与劳动者签订的劳动合同，", .instruction, "根据国家有关规定和本单位的工资支付制度", "明确约定劳动者所在岗位相对应的工资支付标准、支付时间、违约责任和双方约定的其他工资事项"⟩
theorem rule_14d503fd401a_7 (e : Evidence) :
    review check_14d503fd401a_7 e = .missing ↔ gap check_14d503fd401a_7 e :=
  gap_iff check_14d503fd401a_7 e
example : tests check_14d503fd401a_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第六条（节选）　计划、规划、土地、建设、工商等有关行政主管部门应当按照各自工作职责，协同商业网点行政主管部门做好商业网点管理工作。
依明示要求办理
-/
def check_16cacf10d39e_6 : Rule := ⟨"计划、规划、土地、建设、工商等有关行政主管部门", .instruction, "按照各自工作职责", "协同商业网点行政主管部门做好商业网点管理工作"⟩
theorem rule_16cacf10d39e_6 (e : Evidence) :
    review check_16cacf10d39e_6 e = .missing ↔ gap check_16cacf10d39e_6 e :=
  gap_iff check_16cacf10d39e_6 e
example : tests check_16cacf10d39e_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第二十六条（节选）　市和旗县区人民政府有关主管部门应当根据编制城乡规划的需要，及时提供有关基础资料。
根据实际情况办理
-/
def check_4bcc27febdad_26 : Rule := ⟨"市和旗县区人民政府有关主管部门", .circumstance, "根据编制城乡规划的需要", "及时提供有关基础资料"⟩
theorem rule_4bcc27febdad_26 (e : Evidence) :
    review check_4bcc27febdad_26 e = .missing ↔ gap check_4bcc27febdad_26 e :=
  gap_iff check_4bcc27febdad_26 e
example : tests check_4bcc27febdad_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十二条（节选）　市和旗县区、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_4bcc27febdad_32 : Rule := ⟨"市和旗县区、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_4bcc27febdad_32 (e : Evidence) :
    review check_4bcc27febdad_32 e = .missing ↔ gap check_4bcc27febdad_32 e :=
  gap_iff check_4bcc27febdad_32 e
example : tests check_4bcc27febdad_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第二十条（节选）　市、旗县区人民政府城市公共交通主管部门应当依据城市公共交通发展专项规划，合理设置和调整城市公共汽车线路，
依明示要求办理
-/
def check_843d252c2bb0_20 : Rule := ⟨"市、旗县区人民政府城市公共交通主管部门", .instruction, "依据城市公共交通发展专项规划", "合理设置和调整城市公共汽车线路"⟩
theorem rule_843d252c2bb0_20 (e : Evidence) :
    review check_843d252c2bb0_20 e = .missing ↔ gap check_843d252c2bb0_20 e :=
  gap_iff check_843d252c2bb0_20 e
example : tests check_843d252c2bb0_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第二十一条（节选）　重要的公园绿地、风景林地以及具有重要自然生态功能和历史文化价值的绿地，应当依据《内蒙古自治区城镇绿化条例》的规定，纳入永久性绿地名录。
依明示要求办理
-/
def check_fb6ea4ccd338_21 : Rule := ⟨"重要的公园绿地、风景林地以及具有重要自然生态功能和历史文化价值的绿地，", .instruction, "依据《内蒙古自治区城镇绿化条例》的规定", "纳入永久性绿地名录"⟩
theorem rule_fb6ea4ccd338_21 (e : Evidence) :
    review check_fb6ea4ccd338_21 e = .missing ↔ gap check_fb6ea4ccd338_21 e :=
  gap_iff check_fb6ea4ccd338_21 e
example : tests check_fb6ea4ccd338_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第五条（节选）　工业园区管理机构应当按照旗县区人民政府的要求，负责本园区的大气污染防治相关工作。
依明示要求办理
-/
def check_c5a1cc5473a8_5 : Rule := ⟨"工业园区管理机构", .instruction, "按照旗县区人民政府的要求", "负责本园区的大气污染防治相关工作"⟩
theorem rule_c5a1cc5473a8_5 (e : Evidence) :
    review check_c5a1cc5473a8_5 e = .missing ↔ gap check_c5a1cc5473a8_5 e :=
  gap_iff check_c5a1cc5473a8_5 e
example : tests check_c5a1cc5473a8_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第九条（节选）　编制、修订和实施国土空间总体规划，应当按照有利于大气污染物扩散的基本要求，优化城市空间布局，
依明示要求办理
-/
def check_c5a1cc5473a8_9 : Rule := ⟨"编制、修订和实施国土空间总体规划，", .instruction, "按照有利于大气污染物扩散的基本要求", "优化城市空间布局"⟩
theorem rule_c5a1cc5473a8_9 (e : Evidence) :
    review check_c5a1cc5473a8_9 e = .missing ↔ gap check_c5a1cc5473a8_9 e :=
  gap_iff check_c5a1cc5473a8_9 e
example : tests check_c5a1cc5473a8_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第七条（节选）　市、旗县区人民政府及有关部门、单位，应当按照相关规定，开展对英雄模范、时代楷模、北疆楷模、道德模范、身边好人、新时代好少年等各类先进典型的礼遇工作。
依明示要求办理
-/
def check_c2caa68dc84c_7 : Rule := ⟨"市、旗县区人民政府及有关部门、单位，", .instruction, "按照相关规定", "开展对英雄模范、时代楷模、北疆楷模、道德模范、身边好人、新时代好少年等各类先进典型的礼遇工作"⟩
theorem rule_c2caa68dc84c_7 (e : Evidence) :
    review check_c2caa68dc84c_7 e = .missing ↔ gap check_c2caa68dc84c_7 e :=
  gap_iff check_c2caa68dc84c_7 e
example : tests check_c2caa68dc84c_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第九条（节选）　石拐区、白云鄂博矿区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府市政设施主管部门应当根据市政设施专项规划和城乡建设发展需要，编制本地区市政设施年度建设计划，
根据实际情况办理
-/
def check_2adbdcce9b70_9 : Rule := ⟨"石拐区、白云鄂博矿区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府市政设施主管部门", .circumstance, "根据市政设施专项规划和城乡建设发展需要", "编制本地区市政设施年度建设计划"⟩
theorem rule_2adbdcce9b70_9 (e : Evidence) :
    review check_2adbdcce9b70_9 e = .missing ↔ gap check_2adbdcce9b70_9 e :=
  gap_iff check_2adbdcce9b70_9 e
example : tests check_2adbdcce9b70_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第十三条（节选）　新建、改建、扩建排水设施应当按照雨水、污（废）水分流和商业用房、住宅用房分设的原则，进行设计、施工。
依明示要求办理
-/
def check_2adbdcce9b70_13 : Rule := ⟨"新建、改建、扩建排水设施", .instruction, "按照雨水、污（废）水分流和商业用房、住宅用房分设的原则", "进行设计、施工"⟩
theorem rule_2adbdcce9b70_13 (e : Evidence) :
    review check_2adbdcce9b70_13 e = .missing ↔ gap check_2adbdcce9b70_13 e :=
  gap_iff check_2adbdcce9b70_13 e
example : tests check_2adbdcce9b70_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第四十条（节选）　公安、住房和城乡建设、城市管理、市场监督管理等部门应当按照各自职责，加强对学校餐饮、建筑物构筑物装饰装修、设备设施和周边提供餐饮服务、销售食品、文具、玩具等市场的监督管理，
依明示要求办理
-/
def check_99d6c6655cee_40 : Rule := ⟨"公安、住房和城乡建设、城市管理、市场监督管理等部门", .instruction, "按照各自职责", "加强对学校餐饮、建筑物构筑物装饰装修、设备设施和周边提供餐饮服务、销售食品、文具、玩具等市场的监督管理"⟩
theorem rule_99d6c6655cee_40 (e : Evidence) :
    review check_99d6c6655cee_40 e = .missing ↔ gap check_99d6c6655cee_40 e :=
  gap_iff check_99d6c6655cee_40 e
example : tests check_99d6c6655cee_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第八条（节选）　市、旗县区人民政府应当根据气象灾害防御规划，组织有关部门有计划地建设气象灾害监测站点及其设施、应急移动气象设施以及气象灾害预警信息接收、播发设施等气象灾害防御设施。
依明示要求办理
-/
def check_fbcaefad7311_8 : Rule := ⟨"市、旗县区人民政府", .instruction, "根据气象灾害防御规划", "组织有关部门有计划地建设气象灾害监测站点及其设施、应急移动气象设施以及气象灾害预警信息接收、播发设施等气象灾害防御设施"⟩
theorem rule_fbcaefad7311_8 (e : Evidence) :
    review check_fbcaefad7311_8 e = .missing ↔ gap check_fbcaefad7311_8 e :=
  gap_iff check_fbcaefad7311_8 e
example : tests check_fbcaefad7311_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第十七条（节选）　气象灾害防御重点单位应当根据本单位特点，确定气象灾害防御重点部位和关键环节，
根据实际情况办理
-/
def check_fbcaefad7311_17 : Rule := ⟨"气象灾害防御重点单位", .circumstance, "根据本单位特点", "确定气象灾害防御重点部位和关键环节"⟩
theorem rule_fbcaefad7311_17 (e : Evidence) :
    review check_fbcaefad7311_17 e = .missing ↔ gap check_fbcaefad7311_17 e :=
  gap_iff check_fbcaefad7311_17 e
example : tests check_fbcaefad7311_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二十七条（节选）　市、旗县区人民政府应当根据气象灾害防御需要，整合完善气象灾害监测信息网络，
根据实际情况办理
-/
def check_fbcaefad7311_27 : Rule := ⟨"市、旗县区人民政府", .circumstance, "根据气象灾害防御需要", "整合完善气象灾害监测信息网络"⟩
theorem rule_fbcaefad7311_27 (e : Evidence) :
    review check_fbcaefad7311_27 e = .missing ↔ gap check_fbcaefad7311_27 e :=
  gap_iff check_fbcaefad7311_27 e
example : tests check_fbcaefad7311_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第十八条（节选）　在生产建设项目投产使用前，生产建设单位应当依据经批复的水土保持方案及批复意见，组织第三方机构编制水土保持设施验收报告，
根据实际情况办理
-/
def check_c36a0377ffda_18 : Rule := ⟨"在生产建设项目投产使用前，生产建设单位", .circumstance, "依据经批复的水土保持方案及批复意见", "组织第三方机构编制水土保持设施验收报告"⟩
theorem rule_c36a0377ffda_18 (e : Evidence) :
    review check_c36a0377ffda_18 e = .missing ↔ gap check_c36a0377ffda_18 e :=
  gap_iff check_c36a0377ffda_18 e
example : tests check_c36a0377ffda_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第十五条（节选）　市、旗县区人民政府农牧部门和生态环境部门应当按照各自职责建立完善使用、处理、回收等制度，加强永久基本农田使用化肥、农药、农用薄膜等农业投入品的监管，
依明示要求办理
-/
def check_e86f86c458f6_15 : Rule := ⟨"市、旗县区人民政府农牧部门和生态环境部门", .instruction, "按照各自职责建立完善使用、处理、回收等制度", "加强永久基本农田使用化肥、农药、农用薄膜等农业投入品的监管"⟩
theorem rule_e86f86c458f6_15 (e : Evidence) :
    review check_e86f86c458f6_15 e = .missing ↔ gap check_e86f86c458f6_15 e :=
  gap_iff check_e86f86c458f6_15 e
example : tests check_e86f86c458f6_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第四条（节选）　发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、城市管理、交通运输、农牧、文化和旅游、应急管理、林业和草原等行政管理部门和大青山自然保护区管理机构应当按照各自职责，共同做好河道管理的相关工作。
依明示要求办理
-/
def check_882f73f9d970_4 : Rule := ⟨"发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、城市管理、交通运输、农牧、文化和旅游、应急管理、林业和草原等行政管理部门和大青山自然保护区管理机构", .instruction, "按照各自职责", "共同做好河道管理的相关工作"⟩
theorem rule_882f73f9d970_4 (e : Evidence) :
    review check_882f73f9d970_4 e = .missing ↔ gap check_882f73f9d970_4 e :=
  gap_iff check_882f73f9d970_4 e
example : tests check_882f73f9d970_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第十条（节选）　国家机关、社会团体、企业事业单位以及其他组织，应当按照爱国卫生工作要求，建立健全卫生管理制度，
依明示要求办理
-/
def check_a9f5e7c9cad1_10 : Rule := ⟨"国家机关、社会团体、企业事业单位以及其他组织，", .instruction, "按照爱国卫生工作要求", "建立健全卫生管理制度"⟩
theorem rule_a9f5e7c9cad1_10 (e : Evidence) :
    review check_a9f5e7c9cad1_10 e = .missing ↔ gap check_a9f5e7c9cad1_10 e :=
  gap_iff check_a9f5e7c9cad1_10 e
example : tests check_a9f5e7c9cad1_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第十五条（节选）　国家机关、社会团体、企业事业单位以及其他组织应当按照健康促进与教育工作规范的要求，采取多种形式，
依明示要求办理
-/
def check_a9f5e7c9cad1_15 : Rule := ⟨"国家机关、社会团体、企业事业单位以及其他组织", .instruction, "按照健康促进与教育工作规范的要求", "采取多种形式"⟩
theorem rule_a9f5e7c9cad1_15 (e : Evidence) :
    review check_a9f5e7c9cad1_15 e = .missing ↔ gap check_a9f5e7c9cad1_15 e :=
  gap_iff check_a9f5e7c9cad1_15 e
example : tests check_a9f5e7c9cad1_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第十五条（节选）　动物园、植物园、自然保护区等场所应当结合各自特点，开展有关环境、生态和生物多样性保护方面的科普宣传活动。
结合特定情况办理
-/
def check_db1eac3e8e24_15 : Rule := ⟨"动物园、植物园、自然保护区等场所", .consider, "结合各自特点", "开展有关环境、生态和生物多样性保护方面的科普宣传活动"⟩
theorem rule_db1eac3e8e24_15 (e : Evidence) :
    review check_db1eac3e8e24_15 e = .missing ↔ gap check_db1eac3e8e24_15 e :=
  gap_iff check_db1eac3e8e24_15 e
example : tests check_db1eac3e8e24_15 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十四条（节选）　开发区内的企业、事业单位及其他经济组织必须依照劳动法的有关规定，保障职工享有的劳动、休息、休假、技能培训、取得劳动报酬、获得劳动保护以及法律法规规定的其他权利；
依明示要求办理
-/
def check_5fef78e1f209_24 : Rule := ⟨"开发区内的企业、事业单位及其他经济组织", .instruction, "依照劳动法的有关规定", "保障职工享有的劳动、休息、休假、技能培训、取得劳动报酬、获得劳动保护以及法律法规规定的其他权利"⟩
theorem rule_5fef78e1f209_24 (e : Evidence) :
    review check_5fef78e1f209_24 e = .missing ↔ gap check_5fef78e1f209_24 e :=
  gap_iff check_5fef78e1f209_24 e
example : tests check_5fef78e1f209_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第四条（节选）　各级国家机关和社会应当根据本地区经济社会发展实际，采取措施，
根据实际情况办理
-/
def check_a54a85d9a01c_4 : Rule := ⟨"各级国家机关和社会", .circumstance, "根据本地区经济社会发展实际", "采取措施"⟩
theorem rule_a54a85d9a01c_4 (e : Evidence) :
    review check_a54a85d9a01c_4 e = .missing ↔ gap check_a54a85d9a01c_4 e :=
  gap_iff check_a54a85d9a01c_4 e
example : tests check_a54a85d9a01c_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第五条（节选）　市和旗县区人民政府应当根据国家、自治区老龄事业发展规划、年度计划，制定老龄事业发展规划、年度计划，
依明示要求办理
-/
def check_a54a85d9a01c_5 : Rule := ⟨"市和旗县区人民政府", .instruction, "根据国家、自治区老龄事业发展规划、年度计划", "制定老龄事业发展规划、年度计划"⟩
theorem rule_a54a85d9a01c_5 (e : Evidence) :
    review check_a54a85d9a01c_5 e = .missing ↔ gap check_a54a85d9a01c_5 e :=
  gap_iff check_a54a85d9a01c_5 e
example : tests check_a54a85d9a01c_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位和其他组织应当按照各自职责，做好老年人权益保障工作。
依明示要求办理
-/
def check_a54a85d9a01c_7 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .instruction, "按照各自职责", "做好老年人权益保障工作"⟩
theorem rule_a54a85d9a01c_7 (e : Evidence) :
    review check_a54a85d9a01c_7 e = .missing ↔ gap check_a54a85d9a01c_7 e :=
  gap_iff check_a54a85d9a01c_7 e
example : tests check_a54a85d9a01c_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第三十九条（节选）　供水、供电、供热、供气、电信、银行、商业、餐饮、家政服务等各类服务行业及其他与老年服务有关的企业事业单位，应当根据行业特点和单位情况，给予老年人优先提供服务等优待照顾。
根据实际情况办理
-/
def check_a54a85d9a01c_39 : Rule := ⟨"供水、供电、供热、供气、电信、银行、商业、餐饮、家政服务等各类服务行业及其他与老年服务有关的企业事业单位，", .circumstance, "根据行业特点和单位情况", "给予老年人优先提供服务等优待照顾"⟩
theorem rule_a54a85d9a01c_39 (e : Evidence) :
    review check_a54a85d9a01c_39 e = .missing ↔ gap check_a54a85d9a01c_39 e :=
  gap_iff check_a54a85d9a01c_39 e
example : tests check_a54a85d9a01c_39 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第九条（节选）　编制《赛汗塔拉城中草原保护规划》应当根据城中草原功能特点和水资源、动植物资源状况以及现有规模、布局，确定保护范围和措施，
根据实际情况办理
-/
def check_36e36358ffd1_9 : Rule := ⟨"编制《赛汗塔拉城中草原保护规划》", .circumstance, "根据城中草原功能特点和水资源、动植物资源状况以及现有规模、布局", "确定保护范围和措施"⟩
theorem rule_36e36358ffd1_9 (e : Evidence) :
    review check_36e36358ffd1_9 e = .missing ↔ gap check_36e36358ffd1_9 e :=
  gap_iff check_36e36358ffd1_9 e
example : tests check_36e36358ffd1_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
