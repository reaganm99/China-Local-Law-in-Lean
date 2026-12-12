import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第二十一条（节选）　县级以上人民政府发展改革、自然资源、住房城乡建设等有关部门应当会同气象主管机构开展城市通风廊道规划设计、城市暴雨强度公式修编，建设城市内涝气象监测预警系统，开展极端天气对供水、供电、供气、供热、通讯等城市安全运行的影响评估工作，增强城市气候适应性和重大气象灾害防控能力。
县级以上职责
-/
def check_f6cfb5b52b2d_21 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、自然资源、住房城乡建设等有关部门", "会同气象主管机构开展城市通风廊道规划设计、城市暴雨强度公式修编，建设城市内涝气象监测预警系统，开展极端天气对供水、供电、供气、供热、通讯等城市安全运行的影响评估工作，增强城市气候适应性和重大气象灾害防控能力", false⟩
theorem rule_f6cfb5b52b2d_21 (xs : List Entry) :
    review check_f6cfb5b52b2d_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6cfb5b52b2d_21 x :=
  witness _ _
example : tests check_f6cfb5b52b2d_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第九条（节选）　乡（镇）人民政府和街道办事处应当在县（市、区）人民政府领导和有关职能部门的指导下，开展水污染防治宣传教育工作。
乡镇和街道职责
-/
def check_59572cad7cb7_9 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "在县（市、区）人民政府领导和有关职能部门的指导下，开展水污染防治宣传教育工作", false⟩
theorem rule_59572cad7cb7_9 (xs : List Entry) :
    review check_59572cad7cb7_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59572cad7cb7_9 x :=
  witness _ _
example : tests check_59572cad7cb7_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第十四条（节选）　县级以上人民政府应当根据生态保护目标、水环境容量、水环境质量状况等因素，合理分解落实重点水污染物排放总量控制指标。
县级以上职责
-/
def check_59572cad7cb7_14 : Rule := ⟨.countyUp, "县级以上人民政府", "根据生态保护目标、水环境容量、水环境质量状况等因素，合理分解落实重点水污染物排放总量控制指标", false⟩
theorem rule_59572cad7cb7_14 (xs : List Entry) :
    review check_59572cad7cb7_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59572cad7cb7_14 x :=
  witness _ _
example : tests check_59572cad7cb7_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第二十七条（节选）　各级人民政府及有关部门应当依法对水污染防治、水生态保护公益诉讼提起人提供查阅、复制相关资料等便利。
各级职责
-/
def check_59572cad7cb7_27 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "依法对水污染防治、水生态保护公益诉讼提起人提供查阅、复制相关资料等便利", false⟩
theorem rule_59572cad7cb7_27 (xs : List Entry) :
    review check_59572cad7cb7_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59572cad7cb7_27 x :=
  witness _ _
example : tests check_59572cad7cb7_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当支持并协助有关职能部门做好本辖区内的治理货运车辆超限超载工作。
乡镇和街道职责
-/
def check_980af972a570_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "支持并协助有关职能部门做好本辖区内的治理货运车辆超限超载工作", false⟩
theorem rule_980af972a570_5 (xs : List Entry) :
    review check_980af972a570_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_980af972a570_5 x :=
  witness _ _
example : tests check_980af972a570_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第四条（节选）　各级人民政府应当加强对消费者权益保护工作的领导，组织、协调和督促有关部门依法履行保护消费者合法权益的职责，支持一切组织和个人对损害消费者合法权益的行为进行社会监督。
各级职责
-/
def check_c45a9b0f604d_4 : Rule := ⟨.localLevels, "各级人民政府", "加强对消费者权益保护工作的领导，组织、协调和督促有关部门依法履行保护消费者合法权益的职责，支持一切组织和个人对损害消费者合法权益的行为进行社会监督", false⟩
theorem rule_c45a9b0f604d_4 (xs : List Entry) :
    review check_c45a9b0f604d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c45a9b0f604d_4 x :=
  witness _ _
example : tests check_c45a9b0f604d_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第三条（节选）　各级人民政府应当将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应。
各级职责
-/
def check_c61207ddad50_3 : Rule := ⟨.localLevels, "各级人民政府", "将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应", false⟩
theorem rule_c61207ddad50_3 (xs : List Entry) :
    review check_c61207ddad50_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c61207ddad50_3 x :=
  witness _ _
example : tests check_c61207ddad50_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当确定消防安全管理人，组织消防安全检查，督促整改火灾隐患，定期检查指导村（居）民委员会开展群众性消防工作。
乡镇和街道职责
-/
def check_c61207ddad50_15 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定消防安全管理人，组织消防安全检查，督促整改火灾隐患，定期检查指导村（居）民委员会开展群众性消防工作", false⟩
theorem rule_c61207ddad50_15 (xs : List Entry) :
    review check_c61207ddad50_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c61207ddad50_15 x :=
  witness _ _
example : tests check_c61207ddad50_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第七条（节选）　任何单位和个人不得贪污、截留、挪用、调换、私存、私分、坐支、损毁、违规使用或者处理涉案财物。
普遍禁止
-/
def check_7a7a9e3bc31f_7 : Rule := ⟨.publicActors, "任何单位和个人", "贪污、截留、挪用、调换、私存、私分、坐支、损毁、违规使用或者处理涉案财物", true⟩
theorem rule_7a7a9e3bc31f_7 (xs : List Entry) :
    review check_7a7a9e3bc31f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a7a9e3bc31f_7 x :=
  witness _ _
example : tests check_7a7a9e3bc31f_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第八条（节选）　县级以上人民政府应当对在湿地保护工作中做出突出贡献的单位和个人给予表彰和奖励。
县级以上职责
-/
def check_759913f3cad4_8 : Rule := ⟨.countyUp, "县级以上人民政府", "对在湿地保护工作中做出突出贡献的单位和个人给予表彰和奖励", false⟩
theorem rule_759913f3cad4_8 (xs : List Entry) :
    review check_759913f3cad4_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_759913f3cad4_8 x :=
  witness _ _
example : tests check_759913f3cad4_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第二十二条（节选）　任何单位和个人不得损毁、涂改、擅自移动湿地保护标志。
普遍禁止
-/
def check_759913f3cad4_22 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改、擅自移动湿地保护标志", true⟩
theorem rule_759913f3cad4_22 (xs : List Entry) :
    review check_759913f3cad4_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_759913f3cad4_22 x :=
  witness _ _
example : tests check_759913f3cad4_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第十条（节选）　县级以上人民政府应当将城市燃气管道老化更新改造作为城市更新的重要内容，与城镇老旧小区改造充分衔接，加大财政支持力度，建立合理的更新改造资金共担机制，有效推动城镇老旧小区燃气管道更新改造。
县级以上职责
-/
def check_1132a22bf4fd_10 : Rule := ⟨.countyUp, "县级以上人民政府", "将城市燃气管道老化更新改造作为城市更新的重要内容，与城镇老旧小区改造充分衔接，加大财政支持力度，建立合理的更新改造资金共担机制，有效推动城镇老旧小区燃气管道更新改造", false⟩
theorem rule_1132a22bf4fd_10 (xs : List Entry) :
    review check_1132a22bf4fd_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1132a22bf4fd_10 x :=
  witness _ _
example : tests check_1132a22bf4fd_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第二十八条（节选）　县级以上人民政府物业管理行政主管部门应当逐步建立业主决策信息平台，供业主、业主委员会和业主大会免费使用。
县级以上职责
-/
def check_f97e84ca3def_28 : Rule := ⟨.countyUp, "县级以上人民政府物业管理行政主管部门", "逐步建立业主决策信息平台，供业主、业主委员会和业主大会免费使用", false⟩
theorem rule_f97e84ca3def_28 (xs : List Entry) :
    review check_f97e84ca3def_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f97e84ca3def_28 x :=
  witness _ _
example : tests check_f97e84ca3def_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好电信基础设施建设、保护等方面的相关工作。
乡镇和街道职责
-/
def check_c2668f00ea28_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好电信基础设施建设、保护等方面的相关工作", false⟩
theorem rule_c2668f00ea28_5 (xs : List Entry) :
    review check_c2668f00ea28_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2668f00ea28_5 x :=
  witness _ _
example : tests check_c2668f00ea28_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第二十五条（节选）　任何单位和个人不得擅自使用、转让、出租电信网码号资源或者改变电信网码号资源的用途。
普遍禁止
-/
def check_c2668f00ea28_25 : Rule := ⟨.publicActors, "任何单位和个人", "擅自使用、转让、出租电信网码号资源或者改变电信网码号资源的用途", true⟩
theorem rule_c2668f00ea28_25 (xs : List Entry) :
    review check_c2668f00ea28_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2668f00ea28_25 x :=
  witness _ _
example : tests check_c2668f00ea28_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第四十八条（节选）　任何单位和个人不得破坏和擅自涂改、挪动警示标识。
普遍禁止
-/
def check_c2668f00ea28_48 : Rule := ⟨.publicActors, "任何单位和个人", "破坏和擅自涂改、挪动警示标识", true⟩
theorem rule_c2668f00ea28_48 (xs : List Entry) :
    review check_c2668f00ea28_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2668f00ea28_48 x :=
  witness _ _
example : tests check_c2668f00ea28_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照有关规定，做好本辖区畜牧业发展相关工作。
乡镇和街道职责
-/
def check_f4d2cdaac189_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照有关规定，做好本辖区畜牧业发展相关工作", false⟩
theorem rule_f4d2cdaac189_5 (xs : List Entry) :
    review check_f4d2cdaac189_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4d2cdaac189_5 x :=
  witness _ _
example : tests check_f4d2cdaac189_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第六条（节选）　县级以上人民政府应当保障国家设立的畜牧兽医技术推广机构从事公益性技术服务的工作经费。
县级以上职责
-/
def check_f4d2cdaac189_6 : Rule := ⟨.countyUp, "县级以上人民政府", "保障国家设立的畜牧兽医技术推广机构从事公益性技术服务的工作经费", false⟩
theorem rule_f4d2cdaac189_6 (xs : List Entry) :
    review check_f4d2cdaac189_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4d2cdaac189_6 x :=
  witness _ _
example : tests check_f4d2cdaac189_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第五十二条（节选）　县级以上人民政府畜牧业主管部门以及相关部门应当加强畜禽生产和畜禽产品市场监测预警，提供信息服务，指导畜禽生产者合理安排生产。
县级以上职责
-/
def check_f4d2cdaac189_52 : Rule := ⟨.countyUp, "县级以上人民政府畜牧业主管部门以及相关部门", "加强畜禽生产和畜禽产品市场监测预警，提供信息服务，指导畜禽生产者合理安排生产", false⟩
theorem rule_f4d2cdaac189_52 (xs : List Entry) :
    review check_f4d2cdaac189_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4d2cdaac189_52 x :=
  witness _ _
example : tests check_f4d2cdaac189_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第十三条（节选）　各级人民政府及其有关部门、人民法院、人民检察院应当坚持源头预防，将预防矛盾纠纷贯穿重大决策、行政执法、司法等全过程，减少矛盾纠纷的发生。
各级职责
-/
def check_2b4ffb3c0643_13 : Rule := ⟨.localLevels, "各级人民政府及其有关部门、人民法院、人民检察院", "坚持源头预防，将预防矛盾纠纷贯穿重大决策、行政执法、司法等全过程，减少矛盾纠纷的发生", false⟩
theorem rule_2b4ffb3c0643_13 (xs : List Entry) :
    review check_2b4ffb3c0643_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b4ffb3c0643_13 x :=
  witness _ _
example : tests check_2b4ffb3c0643_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第五条（节选）　县级以上人民政府应当会同同级监察委员会、人民法院、人民检察院等相关单位建立联席会议制度，解决社会信用建设中的重大问题。
县级以上职责
-/
def check_d26d6050f7b1_5 : Rule := ⟨.countyUp, "县级以上人民政府", "会同同级监察委员会、人民法院、人民检察院等相关单位建立联席会议制度，解决社会信用建设中的重大问题", false⟩
theorem rule_d26d6050f7b1_5 (xs : List Entry) :
    review check_d26d6050f7b1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d26d6050f7b1_5 x :=
  witness _ _
example : tests check_d26d6050f7b1_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第五条（节选）　县级以上人民政府应当把社会治安综合治理工作纳入国民经济和社会发展规划。
县级以上职责
-/
def check_e3c15382db1c_5 : Rule := ⟨.countyUp, "县级以上人民政府", "把社会治安综合治理工作纳入国民经济和社会发展规划", false⟩
theorem rule_e3c15382db1c_5 (xs : List Entry) :
    review check_e3c15382db1c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3c15382db1c_5 x :=
  witness _ _
example : tests check_e3c15382db1c_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当加强对基层群众性自治组织建设，尤其是村民委员会建设的指导工作。
乡镇和街道职责
-/
def check_e3c15382db1c_18 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对基层群众性自治组织建设，尤其是村民委员会建设的指导工作", false⟩
theorem rule_e3c15382db1c_18 (xs : List Entry) :
    review check_e3c15382db1c_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3c15382db1c_18 x :=
  witness _ _
example : tests check_e3c15382db1c_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第十三条（节选）　县级以上人民政府生态环境、农业农村、商务、市场监督管理等有关部门应当建立举报受理处理机制，将举报方式向社会公布，并及时处理举报事项。
县级以上职责
-/
def check_ac3f254e8c13_13 : Rule := ⟨.countyUp, "县级以上人民政府生态环境、农业农村、商务、市场监督管理等有关部门", "建立举报受理处理机制，将举报方式向社会公布，并及时处理举报事项", false⟩
theorem rule_ac3f254e8c13_13 (xs : List Entry) :
    review check_ac3f254e8c13_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac3f254e8c13_13 x :=
  witness _ _
example : tests check_ac3f254e8c13_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第三十一条（节选）　乡镇人民政府、街道办事处应当根据工作需要成立社区戒毒工作领导小组，明确具体承担社区戒毒工作的机构，配备社区戒毒专职工作人员，并向社会公布社区戒毒工作机构的地址和联系方式。
乡镇和街道职责
-/
def check_cfdbd5f9f651_31 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据工作需要成立社区戒毒工作领导小组，明确具体承担社区戒毒工作的机构，配备社区戒毒专职工作人员，并向社会公布社区戒毒工作机构的地址和联系方式", false⟩
theorem rule_cfdbd5f9f651_31 (xs : List Entry) :
    review check_cfdbd5f9f651_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfdbd5f9f651_31 x :=
  witness _ _
example : tests check_cfdbd5f9f651_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第四十四条（节选）　各级人民政府和公安、司法行政、卫生健康、人力资源社会保障等部门应当采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险。
各级职责
-/
def check_cfdbd5f9f651_44 : Rule := ⟨.localLevels, "各级人民政府和公安、司法行政、卫生健康、人力资源社会保障等部门", "采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险", false⟩
theorem rule_cfdbd5f9f651_44 (xs : List Entry) :
    review check_cfdbd5f9f651_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfdbd5f9f651_44 x :=
  witness _ _
example : tests check_cfdbd5f9f651_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当组织开展本辖区的科普活动。
乡镇和街道职责
-/
def check_0f80bf35f19a_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织开展本辖区的科普活动", false⟩
theorem rule_0f80bf35f19a_6 (xs : List Entry) :
    review check_0f80bf35f19a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f80bf35f19a_6 x :=
  witness _ _
example : tests check_0f80bf35f19a_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法做好耕地保护、促进粮食生产、应急等粮食安全保障相关工作。
乡镇和街道职责
-/
def check_0ff8642d12ef_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好耕地保护、促进粮食生产、应急等粮食安全保障相关工作", false⟩
theorem rule_0ff8642d12ef_4 (xs : List Entry) :
    review check_0ff8642d12ef_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ff8642d12ef_4 x :=
  witness _ _
example : tests check_0ff8642d12ef_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第二十一条（节选）　县级以上人民政府应当建立地方政府粮食储备，用于调节粮食供求、稳定粮食市场、应对突发事件等。
县级以上职责
-/
def check_0ff8642d12ef_21 : Rule := ⟨.countyUp, "县级以上人民政府", "建立地方政府粮食储备，用于调节粮食供求、稳定粮食市场、应对突发事件等", false⟩
theorem rule_0ff8642d12ef_21 (xs : List Entry) :
    review check_0ff8642d12ef_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ff8642d12ef_21 x :=
  witness _ _
example : tests check_0ff8642d12ef_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第二十七条（节选）　县级以上人民政府财政部门应当按照程序将地方政府粮食储备监督检查、质量检测、信息化系统建设与运行等所需资金纳入同级财政预算。
县级以上职责
-/
def check_0ff8642d12ef_27 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "按照程序将地方政府粮食储备监督检查、质量检测、信息化系统建设与运行等所需资金纳入同级财政预算", false⟩
theorem rule_0ff8642d12ef_27 (xs : List Entry) :
    review check_0ff8642d12ef_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ff8642d12ef_27 x :=
  witness _ _
example : tests check_0ff8642d12ef_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第四十五条（节选）　任何单位和个人不得编造、散布虚假的粮食安全相关信息。
普遍禁止
-/
def check_0ff8642d12ef_45 : Rule := ⟨.publicActors, "任何单位和个人", "编造、散布虚假的粮食安全相关信息", true⟩
theorem rule_0ff8642d12ef_45 (xs : List Entry) :
    review check_0ff8642d12ef_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ff8642d12ef_45 x :=
  witness _ _
example : tests check_0ff8642d12ef_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第五十五条（节选）　县级以上人民政府发展改革、农业农村、粮食和储备等主管部门应当加强粮食安全信用体系建设，建立粮食生产经营者信用记录，记录日常监督检查结果、违法行为查处情况，并根据信用记录实施分类监管。
县级以上职责
-/
def check_0ff8642d12ef_55 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、农业农村、粮食和储备等主管部门", "加强粮食安全信用体系建设，建立粮食生产经营者信用记录，记录日常监督检查结果、违法行为查处情况，并根据信用记录实施分类监管", false⟩
theorem rule_0ff8642d12ef_55 (xs : List Entry) :
    review check_0ff8642d12ef_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ff8642d12ef_55 x :=
  witness _ _
example : tests check_0ff8642d12ef_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第三条（节选）　各级人民政府、各有关部门应当加强对统计工作的组织领导，建立健全统计组织体系，将统计工作所需经费列入财政预算，为统计工作提供必要的保障。
各级职责
-/
def check_13b32714f667_3 : Rule := ⟨.localLevels, "各级人民政府、各有关部门", "加强对统计工作的组织领导，建立健全统计组织体系，将统计工作所需经费列入财政预算，为统计工作提供必要的保障", false⟩
theorem rule_13b32714f667_3 (xs : List Entry) :
    review check_13b32714f667_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13b32714f667_3 x :=
  witness _ _
example : tests check_13b32714f667_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第五条（节选）　各级人民政府应当加强统计信息化建设，推动现代信息技术与统计工作深度融合，促进统计信息搜集、处理、传输、共享、存储技术和统计数据库体系的现代化。
各级职责
-/
def check_13b32714f667_5 : Rule := ⟨.localLevels, "各级人民政府", "加强统计信息化建设，推动现代信息技术与统计工作深度融合，促进统计信息搜集、处理、传输、共享、存储技术和统计数据库体系的现代化", false⟩
theorem rule_13b32714f667_5 (xs : List Entry) :
    review check_13b32714f667_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13b32714f667_5 x :=
  witness _ _
example : tests check_13b32714f667_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第九条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当根据有关规定，将防范和惩治统计造假、弄虚作假纳入依法行政、依法履职责任范围，建立健全相关责任制，加强对领导干部统计工作的考核管理，依法对统计造假、弄虚作假行为追究法律责任。
县级以上职责
-/
def check_13b32714f667_9 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "根据有关规定，将防范和惩治统计造假、弄虚作假纳入依法行政、依法履职责任范围，建立健全相关责任制，加强对领导干部统计工作的考核管理，依法对统计造假、弄虚作假行为追究法律责任", false⟩
theorem rule_13b32714f667_9 (xs : List Entry) :
    review check_13b32714f667_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13b32714f667_9 x :=
  witness _ _
example : tests check_13b32714f667_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当明确负责统计工作的机构、配备专职或者兼职统计人员，依法管理本辖区统计工作，组织实施统计调查，在统计业务上受上级人民政府统计机构的领导。
乡镇和街道职责
-/
def check_13b32714f667_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确负责统计工作的机构、配备专职或者兼职统计人员，依法管理本辖区统计工作，组织实施统计调查，在统计业务上受上级人民政府统计机构的领导", false⟩
theorem rule_13b32714f667_12 (xs : List Entry) :
    review check_13b32714f667_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13b32714f667_12 x :=
  witness _ _
example : tests check_13b32714f667_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第二十八条（节选）　县级以上人民政府统计机构应当建立统计资料灾难备份系统，防止统计资料灭失。
县级以上职责
-/
def check_13b32714f667_28 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "建立统计资料灾难备份系统，防止统计资料灭失", false⟩
theorem rule_13b32714f667_28 (xs : List Entry) :
    review check_13b32714f667_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13b32714f667_28 x :=
  witness _ _
example : tests check_13b32714f667_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第二十二条（节选）　县级以上人民政府应当加强绿色建筑科技研发，促进科技成果转化。
县级以上职责
-/
def check_9e22f5844bb1_22 : Rule := ⟨.countyUp, "县级以上人民政府", "加强绿色建筑科技研发，促进科技成果转化", false⟩
theorem rule_9e22f5844bb1_22 (xs : List Entry) :
    review check_9e22f5844bb1_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e22f5844bb1_22 x :=
  witness _ _
example : tests check_9e22f5844bb1_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第三十一条（节选）　县级以上人民政府住房城乡建设主管部门应当会同同级节能部门建立健全建筑能耗统计、能耗监测等建筑能耗监管制度，为科学、高效监管绿色建筑运行提供依据。
县级以上职责
-/
def check_9e22f5844bb1_31 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设主管部门", "会同同级节能部门建立健全建筑能耗统计、能耗监测等建筑能耗监管制度，为科学、高效监管绿色建筑运行提供依据", false⟩
theorem rule_9e22f5844bb1_31 (xs : List Entry) :
    review check_9e22f5844bb1_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e22f5844bb1_31 x :=
  witness _ _
example : tests check_9e22f5844bb1_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第十六条（节选）　县级以上人民政府及有关部门应当将网络安全高层次、高技能以及紧缺人才纳入人才体系，在住房、职称评定以及配偶就业、子女入学等方面提供支持。
县级以上职责
-/
def check_01a0511e2fc0_16 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "将网络安全高层次、高技能以及紧缺人才纳入人才体系，在住房、职称评定以及配偶就业、子女入学等方面提供支持", false⟩
theorem rule_01a0511e2fc0_16 (xs : List Entry) :
    review check_01a0511e2fc0_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a0511e2fc0_16 x :=
  witness _ _
example : tests check_01a0511e2fc0_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当建立老年人信息服务平台，做好老年人调查统计、档案记录和服务工作，并确定专门人员负责老年人权益保障工作。
乡镇和街道职责
-/
def check_74d5716a033c_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立老年人信息服务平台，做好老年人调查统计、档案记录和服务工作，并确定专门人员负责老年人权益保障工作", false⟩
theorem rule_74d5716a033c_8 (xs : List Entry) :
    review check_74d5716a033c_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74d5716a033c_8 x :=
  witness _ _
example : tests check_74d5716a033c_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第十六条（节选）　县级以上人民政府教育行政部门、人力资源社会保障行政部门应当按照各自职责，组织实施职业教育的发展规划，指导职业学校的教育教学管理和改革、课程建设、教材建设、专业设置、教学质量评估、实训基地建设等工作。
县级以上职责
-/
def check_c0c90a627d25_16 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门、人力资源社会保障行政部门", "按照各自职责，组织实施职业教育的发展规划，指导职业学校的教育教学管理和改革、课程建设、教材建设、专业设置、教学质量评估、实训基地建设等工作", false⟩
theorem rule_c0c90a627d25_16 (xs : List Entry) :
    review check_c0c90a627d25_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0c90a627d25_16 x :=
  witness _ _
example : tests check_c0c90a627d25_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第六条（节选）　县级以上人民政府应当根据本行政区域节能中长期专项规划和年度节能计划，向下一级人民政府下达节能指标。
县级以上职责
-/
def check_2c3736ee30c7_6 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本行政区域节能中长期专项规划和年度节能计划，向下一级人民政府下达节能指标", false⟩
theorem rule_2c3736ee30c7_6 (xs : List Entry) :
    review check_2c3736ee30c7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c3736ee30c7_6 x :=
  witness _ _
example : tests check_2c3736ee30c7_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当协助做好本辖区内的节能监督管理工作。
乡镇和街道职责
-/
def check_2c3736ee30c7_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好本辖区内的节能监督管理工作", false⟩
theorem rule_2c3736ee30c7_9 (xs : List Entry) :
    review check_2c3736ee30c7_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c3736ee30c7_9 x :=
  witness _ _
example : tests check_2c3736ee30c7_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第十二条（节选）　县级以上人民政府应当采取措施控制能源消费总量和强度，根据区域和行业能源消费特点，按照差别化原则，将能源消费总量和强度控制指标纳入对下级人民政府年度考核内容。
县级以上职责
-/
def check_2c3736ee30c7_12 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施控制能源消费总量和强度，根据区域和行业能源消费特点，按照差别化原则，将能源消费总量和强度控制指标纳入对下级人民政府年度考核内容", false⟩
theorem rule_2c3736ee30c7_12 (xs : List Entry) :
    review check_2c3736ee30c7_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c3736ee30c7_12 x :=
  witness _ _
example : tests check_2c3736ee30c7_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当加强公共充电桩设施建设，设置非机动车道，方便群众出行。
县级以上职责
-/
def check_2c3736ee30c7_24 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加强公共充电桩设施建设，设置非机动车道，方便群众出行", false⟩
theorem rule_2c3736ee30c7_24 (xs : List Entry) :
    review check_2c3736ee30c7_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c3736ee30c7_24 x :=
  witness _ _
example : tests check_2c3736ee30c7_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第二十五条（节选）　县级以上人民政府公安机关应当明确专门的辅警管理部门，负责辅警管理的日常工作。
县级以上职责
-/
def check_7a31d4aad759_25 : Rule := ⟨.countyUp, "县级以上人民政府公安机关", "明确专门的辅警管理部门，负责辅警管理的日常工作", false⟩
theorem rule_7a31d4aad759_25 (xs : List Entry) :
    review check_7a31d4aad759_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a31d4aad759_25 x :=
  witness _ _
example : tests check_7a31d4aad759_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第八条（节选）　任何单位和个人不得骗取、伪造、转让、租用或借用《制造计量器具许可证》、《修理计量器具许可证》。
普遍禁止
-/
def check_12406aee531a_8 : Rule := ⟨.publicActors, "任何单位和个人", "骗取、伪造、转让、租用或借用《制造计量器具许可证》、《修理计量器具许可证》", true⟩
theorem rule_12406aee531a_8 (xs : List Entry) :
    review check_12406aee531a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12406aee531a_8 x :=
  witness _ _
example : tests check_12406aee531a_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第七条（节选）　县级以上人民政府文化和旅游、教育和广播电视等部门应当加大宣传力度，组织开展豫剧传播推广、展演等活动，提高豫剧文化影响力。
县级以上职责
-/
def check_53b46cfad359_7 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游、教育和广播电视等部门", "加大宣传力度，组织开展豫剧传播推广、展演等活动，提高豫剧文化影响力", false⟩
theorem rule_53b46cfad359_7 (xs : List Entry) :
    review check_53b46cfad359_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53b46cfad359_7 x :=
  witness _ _
example : tests check_53b46cfad359_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第十五条（节选）　县级以上人民政府及文化和旅游、人力资源社会保障、教育等有关部门应当加强豫剧人才队伍保障，完善豫剧人才培养、引进、管理和使用制度，制定豫剧人才规划和培养计划，支持豫剧表演团体、科研机构和个人参加重大艺术赛事等活动，加大对豫剧领军人物、急需紧缺人才和后备人才的培育力度。
县级以上职责
-/
def check_53b46cfad359_15 : Rule := ⟨.countyUp, "县级以上人民政府及文化和旅游、人力资源社会保障、教育等有关部门", "加强豫剧人才队伍保障，完善豫剧人才培养、引进、管理和使用制度，制定豫剧人才规划和培养计划，支持豫剧表演团体、科研机构和个人参加重大艺术赛事等活动，加大对豫剧领军人物、急需紧缺人才和后备人才的培育力度", false⟩
theorem rule_53b46cfad359_15 (xs : List Entry) :
    review check_53b46cfad359_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53b46cfad359_15 x :=
  witness _ _
example : tests check_53b46cfad359_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第九条（节选）　县级以上人民政府交通运输主管部门应当依托省综合交通运输管理服务平台，完善省、市、县三级道路运输管理服务体系，建立信息收集、分析、研判、预警、处置、通报等运行机制，定期发布道路运输经济运行、市场供求等信息，整合利用信息资源服务道路运输业高质量发展。
县级以上职责
-/
def check_aaf8dcfed04b_9 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "依托省综合交通运输管理服务平台，完善省、市、县三级道路运输管理服务体系，建立信息收集、分析、研判、预警、处置、通报等运行机制，定期发布道路运输经济运行、市场供求等信息，整合利用信息资源服务道路运输业高质量发展", false⟩
theorem rule_aaf8dcfed04b_9 (xs : List Entry) :
    review check_aaf8dcfed04b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aaf8dcfed04b_9 x :=
  witness _ _
example : tests check_aaf8dcfed04b_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第二十二条（节选）　县级以上人民政府及其有关部门应当推动巡游出租车与网络预约出租车融合发展。
县级以上职责
-/
def check_aaf8dcfed04b_22 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "推动巡游出租车与网络预约出租车融合发展", false⟩
theorem rule_aaf8dcfed04b_22 (xs : List Entry) :
    review check_aaf8dcfed04b_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aaf8dcfed04b_22 x :=
  witness _ _
example : tests check_aaf8dcfed04b_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第二十三条（节选）　县级以上人民政府交通运输主管部门应当定期发布网络预约出租车市场供求状况，提示经营风险，合理引导经营者和从业人员，推动网络预约出租车有序发展。
县级以上职责
-/
def check_aaf8dcfed04b_23 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "定期发布网络预约出租车市场供求状况，提示经营风险，合理引导经营者和从业人员，推动网络预约出租车有序发展", false⟩
theorem rule_aaf8dcfed04b_23 (xs : List Entry) :
    review check_aaf8dcfed04b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aaf8dcfed04b_23 x :=
  witness _ _
example : tests check_aaf8dcfed04b_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门应当采取措施，为鲜活农产品运输、货物配送和快递服务等货运车辆，在城市通行、停靠、装卸作业等提供便利条件。
县级以上职责
-/
def check_aaf8dcfed04b_36 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "采取措施，为鲜活农产品运输、货物配送和快递服务等货运车辆，在城市通行、停靠、装卸作业等提供便利条件", false⟩
theorem rule_aaf8dcfed04b_36 (xs : List Entry) :
    review check_aaf8dcfed04b_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aaf8dcfed04b_36 x :=
  witness _ _
example : tests check_aaf8dcfed04b_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第五十八条（节选）　县级以上人民政府交通运输主管部门应当为投诉人、举报人保密。
县级以上职责
-/
def check_aaf8dcfed04b_58 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "为投诉人、举报人保密", false⟩
theorem rule_aaf8dcfed04b_58 (xs : List Entry) :
    review check_aaf8dcfed04b_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aaf8dcfed04b_58 x :=
  witness _ _
example : tests check_aaf8dcfed04b_58 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第四十条（节选）　县级以上人民政府、邮政管理部门应当鼓励支持邮政企业结合本地旅游资源建设主题邮局、开发特色邮政文化产品等，促进邮政服务与文化旅游融合发展。
县级以上职责
-/
def check_4bce119aadf3_40 : Rule := ⟨.countyUp, "县级以上人民政府、邮政管理部门", "鼓励支持邮政企业结合本地旅游资源建设主题邮局、开发特色邮政文化产品等，促进邮政服务与文化旅游融合发展", false⟩
theorem rule_4bce119aadf3_40 (xs : List Entry) :
    review check_4bce119aadf3_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bce119aadf3_40 x :=
  witness _ _
example : tests check_4bce119aadf3_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第四十三条（节选）　县级以上人民政府、邮政管理部门应当鼓励支持邮政业在包装、中转、运输、仓储等环节的绿色发展。
县级以上职责
-/
def check_4bce119aadf3_43 : Rule := ⟨.countyUp, "县级以上人民政府、邮政管理部门", "鼓励支持邮政业在包装、中转、运输、仓储等环节的绿色发展", false⟩
theorem rule_4bce119aadf3_43 (xs : List Entry) :
    review check_4bce119aadf3_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bce119aadf3_43 x :=
  witness _ _
example : tests check_4bce119aadf3_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第四十四条（节选）　县级以上人民政府公安、交通运输等部门和邮政管理部门应当加强协调配合，建立健全邮件、快件运输保障机制，为邮政快递服务车辆道路通行和临时停靠提供便利。
县级以上职责
-/
def check_4bce119aadf3_44 : Rule := ⟨.countyUp, "县级以上人民政府公安、交通运输等部门和邮政管理部门", "加强协调配合，建立健全邮件、快件运输保障机制，为邮政快递服务车辆道路通行和临时停靠提供便利", false⟩
theorem rule_4bce119aadf3_44 (xs : List Entry) :
    review check_4bce119aadf3_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bce119aadf3_44 x :=
  witness _ _
example : tests check_4bce119aadf3_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第四条（节选）　县级以上人民政府应当将防震减灾工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并随着财政收入增长逐步提高。
县级以上职责
-/
def check_8ce0bf711ffe_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将防震减灾工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并随着财政收入增长逐步提高", false⟩
theorem rule_8ce0bf711ffe_4 (xs : List Entry) :
    review check_8ce0bf711ffe_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ce0bf711ffe_4 x :=
  witness _ _
example : tests check_8ce0bf711ffe_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第二十二条（节选）　任何单位和个人不得制造、散布地震谣言。
普遍禁止
-/
def check_8ce0bf711ffe_22 : Rule := ⟨.publicActors, "任何单位和个人", "制造、散布地震谣言", true⟩
theorem rule_8ce0bf711ffe_22 (xs : List Entry) :
    review check_8ce0bf711ffe_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ce0bf711ffe_22 x :=
  witness _ _
example : tests check_8ce0bf711ffe_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第三十八条（节选）　县级以上人民政府地震工作主管部门应当指导、协助、督促有关单位做好防震减灾知识宣传教育、防震减灾科普教育基地建设和地震应急避险、救援演练等工作。
县级以上职责
-/
def check_8ce0bf711ffe_38 : Rule := ⟨.countyUp, "县级以上人民政府地震工作主管部门", "指导、协助、督促有关单位做好防震减灾知识宣传教育、防震减灾科普教育基地建设和地震应急避险、救援演练等工作", false⟩
theorem rule_8ce0bf711ffe_38 (xs : List Entry) :
    review check_8ce0bf711ffe_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ce0bf711ffe_38 x :=
  witness _ _
example : tests check_8ce0bf711ffe_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当协助县级以上人民政府文化主管部门做好非物质文化遗产的保护、保存工作。
乡镇和街道职责
-/
def check_29e69fa4323d_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助县级以上人民政府文化主管部门做好非物质文化遗产的保护、保存工作", false⟩
theorem rule_29e69fa4323d_6 (xs : List Entry) :
    review check_29e69fa4323d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29e69fa4323d_6 x :=
  witness _ _
example : tests check_29e69fa4323d_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第六条（节选）　县级以上人民政府其他有关部门应当按照职责分工，做好革命老区振兴发展促进相关工作。
县级以上职责
-/
def check_55b46a71c163_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照职责分工，做好革命老区振兴发展促进相关工作", false⟩
theorem rule_55b46a71c163_6 (xs : List Entry) :
    review check_55b46a71c163_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55b46a71c163_6 x :=
  witness _ _
example : tests check_55b46a71c163_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第三十六条（节选）　县级以上人民政府应当支持建设、改造、提升革命博物馆、革命纪念馆等场馆，支持革命遗址、旧址和烈士陵园的修缮养护。
县级以上职责
-/
def check_55b46a71c163_36 : Rule := ⟨.countyUp, "县级以上人民政府", "支持建设、改造、提升革命博物馆、革命纪念馆等场馆，支持革命遗址、旧址和烈士陵园的修缮养护", false⟩
theorem rule_55b46a71c163_36 (xs : List Entry) :
    review check_55b46a71c163_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55b46a71c163_36 x :=
  witness _ _
example : tests check_55b46a71c163_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第三十八条（节选）　县级以上人民政府应当定期评选表彰对红色基因传承做出突出贡献的单位和个人。
县级以上职责
-/
def check_55b46a71c163_38 : Rule := ⟨.countyUp, "县级以上人民政府", "定期评选表彰对红色基因传承做出突出贡献的单位和个人", false⟩
theorem rule_55b46a71c163_38 (xs : List Entry) :
    review check_55b46a71c163_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_55b46a71c163_38 x :=
  witness _ _
example : tests check_55b46a71c163_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第二十六条（节选）　县级以上人民政府应当将研究处理情况向本级人民代表大会常务委员会提出书面报告。
县级以上职责
-/
def check_cf2a0aa1c7dd_26 : Rule := ⟨.countyUp, "县级以上人民政府", "将研究处理情况向本级人民代表大会常务委员会提出书面报告", false⟩
theorem rule_cf2a0aa1c7dd_26 (xs : List Entry) :
    review check_cf2a0aa1c7dd_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf2a0aa1c7dd_26 x :=
  witness _ _
example : tests check_cf2a0aa1c7dd_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第四十八条（节选）　县级以上人民政府应当加强审计结果的运用，将审计结果及整改情况作为考核、奖惩、问责的重要依据。
县级以上职责
-/
def check_cf2a0aa1c7dd_48 : Rule := ⟨.countyUp, "县级以上人民政府", "加强审计结果的运用，将审计结果及整改情况作为考核、奖惩、问责的重要依据", false⟩
theorem rule_cf2a0aa1c7dd_48 (xs : List Entry) :
    review check_cf2a0aa1c7dd_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf2a0aa1c7dd_48 x :=
  witness _ _
example : tests check_cf2a0aa1c7dd_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第三十一条（节选）　县级以上人民政府环境保护行政主管部门应当会同水行政主管部门加强对高标准粮田灌溉用水的水质监测。
县级以上职责
-/
def check_5a858afb2679_31 : Rule := ⟨.countyUp, "县级以上人民政府环境保护行政主管部门", "会同水行政主管部门加强对高标准粮田灌溉用水的水质监测", false⟩
theorem rule_5a858afb2679_31 (xs : List Entry) :
    review check_5a858afb2679_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a858afb2679_31 x :=
  witness _ _
example : tests check_5a858afb2679_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第五条（节选）　任何单位和个人不得截留、挪用黄河防汛、救灾资金和物资。
普遍禁止
-/
def check_ae42efeacc0d_5 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用黄河防汛、救灾资金和物资", true⟩
theorem rule_ae42efeacc0d_5 (xs : List Entry) :
    review check_ae42efeacc0d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ae42efeacc0d_5 x :=
  witness _ _
example : tests check_ae42efeacc0d_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
