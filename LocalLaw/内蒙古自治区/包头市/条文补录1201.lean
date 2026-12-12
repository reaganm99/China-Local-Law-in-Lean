import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第十六条（节选）　企业、科研机构、高等院校等单位的科技成果，应当及时申请专利。
及时办理
-/
def check_511dfeb2afa4_16 : Rule := ⟨.time, "企业、科研机构、高等院校等单位的科技成果，", "及时", "申请专利"⟩
theorem rule_511dfeb2afa4_16 (e : Evidence) :
    review check_511dfeb2afa4_16 e = .complete ↔ fulfilled check_511dfeb2afa4_16 e :=
  complete_iff check_511dfeb2afa4_16 e
example : tests check_511dfeb2afa4_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第二十二条（节选）　利用五当召保护范围和建设控制地带的文物及其建筑物进行拍摄电影、电视等艺术创作活动，应当按照法律、法规有关规定办理手续。
依指定依据办理
-/
def check_4028106d266e_22 : Rule := ⟨.basis, "利用五当召保护范围和建设控制地带的文物及其建筑物进行拍摄电影、电视等艺术创作活动，", "按照法律、法规有关规定", "办理手续"⟩
theorem rule_4028106d266e_22 (e : Evidence) :
    review check_4028106d266e_22 e = .complete ↔ fulfilled check_4028106d266e_22 e :=
  complete_iff check_4028106d266e_22 e
example : tests check_4028106d266e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第二十条（节选）　市劳动和社会保障、人事行政主管部门应当定期向社会公布各类职业、工种的工资指导价位。
周期办理
-/
def check_114b03176ccc_20 : Rule := ⟨.period, "市劳动和社会保障、人事行政主管部门", "定期", "向社会公布各类职业、工种的工资指导价位"⟩
theorem rule_114b03176ccc_20 (e : Evidence) :
    review check_114b03176ccc_20 e = .complete ↔ fulfilled check_114b03176ccc_20 e :=
  complete_iff check_114b03176ccc_20 e
example : tests check_114b03176ccc_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第八十一条（节选）　通过且经批准的地方性法规，应当及时在《包头市人民代表大会常务委员会公报》和《包头日报》以及包头人大网上刊载。
及时办理
-/
def check_d46332588422_81 : Rule := ⟨.time, "通过且经批准的地方性法规，", "及时", "在《包头市人民代表大会常务委员会公报》和《包头日报》以及包头人大网上刊载"⟩
theorem rule_d46332588422_81 (e : Evidence) :
    review check_d46332588422_81 e = .complete ↔ fulfilled check_d46332588422_81 e :=
  complete_iff check_d46332588422_81 e
example : tests check_d46332588422_81 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四十七条（节选）　制定与市场主体生产经营活动密切相关的规章、行政规范性文件，应当按照有关规定进行公平竞争审查和宏观政策一致性评估。
依指定依据办理
-/
def check_bdab6769688f_47 : Rule := ⟨.basis, "制定与市场主体生产经营活动密切相关的规章、行政规范性文件，", "按照有关规定", "进行公平竞争审查和宏观政策一致性评估"⟩
theorem rule_bdab6769688f_47 (e : Evidence) :
    review check_bdab6769688f_47 e = .complete ↔ fulfilled check_bdab6769688f_47 e :=
  complete_iff check_bdab6769688f_47 e
example : tests check_bdab6769688f_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二十八条（节选）　新建、改建、扩建住宅应当按照一户一表、计量出户的规定进行设计和施工。
依指定依据办理
-/
def check_dd076b7da067_28 : Rule := ⟨.basis, "新建、改建、扩建住宅", "按照一户一表、计量出户的规定", "进行设计和施工"⟩
theorem rule_dd076b7da067_28 (e : Evidence) :
    review check_dd076b7da067_28 e = .complete ↔ fulfilled check_dd076b7da067_28 e :=
  complete_iff check_dd076b7da067_28 e
example : tests check_dd076b7da067_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第四十条（节选）　供水单位、二次供水设施管理单位应当按照国家有关规定对供水设施进行定期清洗、消毒。
依指定依据办理
-/
def check_dd076b7da067_40 : Rule := ⟨.basis, "供水单位、二次供水设施管理单位", "按照国家有关规定", "对供水设施进行定期清洗、消毒"⟩
theorem rule_dd076b7da067_40 (e : Evidence) :
    review check_dd076b7da067_40 e = .complete ↔ fulfilled check_dd076b7da067_40 e :=
  complete_iff check_dd076b7da067_40 e
example : tests check_dd076b7da067_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第二十五条（节选）　市、旗县区人民政府地名行政主管部门和有关部门应当定期对辖区内各类地名标志进行检查，
周期办理
-/
def check_be39493878b4_25 : Rule := ⟨.period, "市、旗县区人民政府地名行政主管部门和有关部门", "定期", "对辖区内各类地名标志进行检查"⟩
theorem rule_be39493878b4_25 (e : Evidence) :
    review check_be39493878b4_25 e = .complete ↔ fulfilled check_be39493878b4_25 e :=
  complete_iff check_be39493878b4_25 e
example : tests check_be39493878b4_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第二十八条（节选）　经依法批准的城乡规划应当及时向社会公布。
及时办理
-/
def check_4bcc27febdad_28 : Rule := ⟨.time, "经依法批准的城乡规划", "及时", "向社会公布"⟩
theorem rule_4bcc27febdad_28 (e : Evidence) :
    review check_4bcc27febdad_28 e = .complete ↔ fulfilled check_4bcc27febdad_28 e :=
  complete_iff check_4bcc27febdad_28 e
example : tests check_4bcc27febdad_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第十九条（节选）　市人民政府自然资源主管部门应当会同同级城市绿化主管部门根据市国土空间总体规划和城市绿地系统规划，
会同办理
-/
def check_fb6ea4ccd338_19 : Rule := ⟨.joint, "市人民政府自然资源主管部门", "会同同级城市绿化主管部门", "根据市国土空间总体规划和城市绿地系统规划"⟩
theorem rule_fb6ea4ccd338_19 (e : Evidence) :
    review check_fb6ea4ccd338_19 e = .complete ↔ fulfilled check_fb6ea4ccd338_19 e :=
  complete_iff check_fb6ea4ccd338_19 e
example : tests check_fb6ea4ccd338_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第二十九条（节选）　因不可抗力致使树木倾斜或者出现其他情况，危及公用设施安全使用时，设施产权或者管理单位应当及时报告属地城市绿化主管部门和绿地管理单位。
及时办理
-/
def check_fb6ea4ccd338_29 : Rule := ⟨.time, "因不可抗力致使树木倾斜或者出现其他情况，危及公用设施安全使用时，设施产权或者管理单位", "及时", "报告属地城市绿化主管部门和绿地管理单位"⟩
theorem rule_fb6ea4ccd338_29 (e : Evidence) :
    review check_fb6ea4ccd338_29 e = .complete ↔ fulfilled check_fb6ea4ccd338_29 e :=
  complete_iff check_fb6ea4ccd338_29 e
example : tests check_fb6ea4ccd338_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第二十一条（节选）　对其他市政设施和相关设施，应当及时通知相关责任单位，
及时办理
-/
def check_2adbdcce9b70_21 : Rule := ⟨.time, "对其他市政设施和相关设施，", "及时", "通知相关责任单位"⟩
theorem rule_2adbdcce9b70_21 (e : Evidence) :
    review check_2adbdcce9b70_21 e = .complete ↔ fulfilled check_2adbdcce9b70_21 e :=
  complete_iff check_2adbdcce9b70_21 e
example : tests check_2adbdcce9b70_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第二十二条（节选）　市政设施养护、维修责任单位，应当向社会公布服务电话，
社会公开
-/
def check_2adbdcce9b70_22 : Rule := ⟨.publicNotice, "市政设施养护、维修责任单位，", "向社会", "公布服务电话"⟩
theorem rule_2adbdcce9b70_22 (e : Evidence) :
    review check_2adbdcce9b70_22 e = .complete ↔ fulfilled check_2adbdcce9b70_22 e :=
  complete_iff check_2adbdcce9b70_22 e
example : tests check_2adbdcce9b70_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第二十六条（节选）　博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、烈士纪念建筑物、名人故居以及影剧院、体育场馆、公园等场所，应当按照有关规定对未成年人免费或者优惠开放。
依指定依据办理
-/
def check_99d6c6655cee_26 : Rule := ⟨.basis, "博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、烈士纪念建筑物、名人故居以及影剧院、体育场馆、公园等场所，", "按照有关规定", "对未成年人免费或者优惠开放"⟩
theorem rule_99d6c6655cee_26 (e : Evidence) :
    review check_99d6c6655cee_26 e = .complete ↔ fulfilled check_99d6c6655cee_26 e :=
  complete_iff check_99d6c6655cee_26 e
example : tests check_99d6c6655cee_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第四十六条（节选）　有关部门、单位或者其他组织应当按照国家和自治区的有关规定做好未成年人的矫治、帮教和法律援助工作。
依指定依据办理
-/
def check_99d6c6655cee_46 : Rule := ⟨.basis, "有关部门、单位或者其他组织", "按照国家和自治区的有关规定", "做好未成年人的矫治、帮教和法律援助工作"⟩
theorem rule_99d6c6655cee_46 (e : Evidence) :
    review check_99d6c6655cee_46 e = .complete ↔ fulfilled check_99d6c6655cee_46 e :=
  complete_iff check_99d6c6655cee_46 e
example : tests check_99d6c6655cee_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第三十四条（节选）　气象灾害应急预案的启动和解除，应当及时向社会公布，
及时办理
-/
def check_fbcaefad7311_34 : Rule := ⟨.time, "气象灾害应急预案的启动和解除，", "及时", "向社会公布"⟩
theorem rule_fbcaefad7311_34 (e : Evidence) :
    review check_fbcaefad7311_34 e = .complete ↔ fulfilled check_fbcaefad7311_34 e :=
  complete_iff check_fbcaefad7311_34 e
example : tests check_fbcaefad7311_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第十条（节选）　抢险救灾等紧急情况下确需在上述区域抢修铁路、公路、水工程等应急项目，进行取土、挖砂、采石的，建设单位事后应当及时采取水土保持措施，
及时办理
-/
def check_c36a0377ffda_10 : Rule := ⟨.time, "抢险救灾等紧急情况下确需在上述区域抢修铁路、公路、水工程等应急项目，进行取土、挖砂、采石的，建设单位事后", "及时", "采取水土保持措施"⟩
theorem rule_c36a0377ffda_10 (e : Evidence) :
    review check_c36a0377ffda_10 e = .complete ↔ fulfilled check_c36a0377ffda_10 e :=
  complete_iff check_c36a0377ffda_10 e
example : tests check_c36a0377ffda_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第五条（节选）　旗县区和苏木乡镇人民政府、街道办事处应当每年将永久基本农田保护工作情况向上一级人民政府报告。
逐年办理
-/
def check_e86f86c458f6_5 : Rule := ⟨.period, "旗县区和苏木乡镇人民政府、街道办事处", "每年", "将永久基本农田保护工作情况向上一级人民政府报告"⟩
theorem rule_e86f86c458f6_5 (e : Evidence) :
    review check_e86f86c458f6_5 e = .complete ↔ fulfilled check_e86f86c458f6_5 e :=
  complete_iff check_e86f86c458f6_5 e
example : tests check_e86f86c458f6_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十五条（节选）　河道主管部门检查时，被检查者应当如实提供有关的情况和资料。
如实提供
-/
def check_882f73f9d970_25 : Rule := ⟨.truthful, "河道主管部门检查时，被检查者", "如实", "提供有关的情况和资料"⟩
theorem rule_882f73f9d970_25 (e : Evidence) :
    review check_882f73f9d970_25 e = .complete ↔ fulfilled check_882f73f9d970_25 e :=
  complete_iff check_882f73f9d970_25 e
example : tests check_882f73f9d970_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十九条（节选）　山区河道可能发生山体滑坡、崩岸、泥石流等灾害的河段，河道主管部门应当会同自然资源等部门加强监测，
会同办理
-/
def check_882f73f9d970_29 : Rule := ⟨.joint, "山区河道可能发生山体滑坡、崩岸、泥石流等灾害的河段，河道主管部门", "会同自然资源等部门", "加强监测"⟩
theorem rule_882f73f9d970_29 (e : Evidence) :
    review check_882f73f9d970_29 e = .complete ↔ fulfilled check_882f73f9d970_29 e :=
  complete_iff check_882f73f9d970_29 e
example : tests check_882f73f9d970_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第十七条（节选）　对于不属于本部门查处范围的违法行为，应当及时通报相关主管部门。
及时办理
-/
def check_9192bddd54e8_17 : Rule := ⟨.time, "对于不属于本部门查处范围的违法行为，", "及时", "通报相关主管部门"⟩
theorem rule_9192bddd54e8_17 (e : Evidence) :
    review check_9192bddd54e8_17 e = .complete ↔ fulfilled check_9192bddd54e8_17 e :=
  complete_iff check_9192bddd54e8_17 e
example : tests check_9192bddd54e8_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第八条（节选）　市人民政府燃气主管部门应当会同有关部门组织编制市燃气发展专项规划；
会同办理
-/
def check_7ab5320e6888_8 : Rule := ⟨.joint, "市人民政府燃气主管部门", "会同有关部门", "组织编制市燃气发展专项规划"⟩
theorem rule_7ab5320e6888_8 (e : Evidence) :
    review check_7ab5320e6888_8 e = .complete ↔ fulfilled check_7ab5320e6888_8 e :=
  complete_iff check_7ab5320e6888_8 e
example : tests check_7ab5320e6888_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第三十一条（节选）　发生燃气安全事故后，相关燃气企业应当立即启动本单位燃气事故应急预案，
立即办理
-/
def check_7ab5320e6888_31 : Rule := ⟨.time, "发生燃气安全事故后，相关燃气企业", "立即", "启动本单位燃气事故应急预案"⟩
theorem rule_7ab5320e6888_31 (e : Evidence) :
    review check_7ab5320e6888_31 e = .complete ↔ fulfilled check_7ab5320e6888_31 e :=
  complete_iff check_7ab5320e6888_31 e
example : tests check_7ab5320e6888_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第四十一条（节选）　对不符合规定的应当及时予以纠正和查处。
及时办理
-/
def check_7ab5320e6888_41 : Rule := ⟨.time, "对不符合规定的", "及时", "予以纠正和查处"⟩
theorem rule_7ab5320e6888_41 (e : Evidence) :
    review check_7ab5320e6888_41 e = .complete ↔ fulfilled check_7ab5320e6888_41 e :=
  complete_iff check_7ab5320e6888_41 e
example : tests check_7ab5320e6888_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第十九条（节选）　国家、自治区级和市级科普教育基地和科普示范基地应当定期向公民免费开放。
周期办理
-/
def check_db1eac3e8e24_19 : Rule := ⟨.period, "国家、自治区级和市级科普教育基地和科普示范基地", "定期", "向公民免费开放"⟩
theorem rule_db1eac3e8e24_19 (e : Evidence) :
    review check_db1eac3e8e24_19 e = .complete ↔ fulfilled check_db1eac3e8e24_19 e :=
  complete_iff check_db1eac3e8e24_19 e
example : tests check_db1eac3e8e24_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第十一条（节选）　对无经济收入或者收入低的单独居住的老年人，赡养人应当定期给付赡养费。
周期办理
-/
def check_a54a85d9a01c_11 : Rule := ⟨.period, "对无经济收入或者收入低的单独居住的老年人，赡养人", "定期", "给付赡养费"⟩
theorem rule_a54a85d9a01c_11 (e : Evidence) :
    review check_a54a85d9a01c_11 e = .complete ↔ fulfilled check_a54a85d9a01c_11 e :=
  complete_iff check_a54a85d9a01c_11 e
example : tests check_a54a85d9a01c_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第二十三条（节选）　有关机构应当按时足额支付老年人依法享有的养老金，
按时办理
-/
def check_a54a85d9a01c_23 : Rule := ⟨.time, "有关机构", "按时", "足额支付老年人依法享有的养老金"⟩
theorem rule_a54a85d9a01c_23 (e : Evidence) :
    review check_a54a85d9a01c_23 e = .complete ↔ fulfilled check_a54a85d9a01c_23 e :=
  complete_iff check_a54a85d9a01c_23 e
example : tests check_a54a85d9a01c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第七条（节选）　收到投诉、举报后，城中草原行政主管部门应当及时依法处理，
及时办理
-/
def check_36e36358ffd1_7 : Rule := ⟨.time, "收到投诉、举报后，城中草原行政主管部门", "及时", "依法处理"⟩
theorem rule_36e36358ffd1_7 (e : Evidence) :
    review check_36e36358ffd1_7 e = .complete ↔ fulfilled check_36e36358ffd1_7 e :=
  complete_iff check_36e36358ffd1_7 e
example : tests check_36e36358ffd1_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第十五条（节选）　建设活动结束后，应当及时清理场地，
及时办理
-/
def check_36e36358ffd1_15 : Rule := ⟨.time, "建设活动结束后，", "及时", "清理场地"⟩
theorem rule_36e36358ffd1_15 (e : Evidence) :
    review check_36e36358ffd1_15 e = .complete ↔ fulfilled check_36e36358ffd1_15 e :=
  complete_iff check_36e36358ffd1_15 e
example : tests check_36e36358ffd1_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第十九条（节选）　长城执法巡查，应当如实做好工作记录，
如实提供
-/
def check_ba4ec63e8bdc_19 : Rule := ⟨.truthful, "长城执法巡查，", "如实", "做好工作记录"⟩
theorem rule_ba4ec63e8bdc_19 (e : Evidence) :
    review check_ba4ec63e8bdc_19 e = .complete ↔ fulfilled check_ba4ec63e8bdc_19 e :=
  complete_iff check_ba4ec63e8bdc_19 e
example : tests check_ba4ec63e8bdc_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二十三条（节选）　旗县区人民政府生态环境主管部门应当会同水行政主管部门建立饮用水水源保护巡查制度，
会同办理
-/
def check_bf934df222ff_23 : Rule := ⟨.joint, "旗县区人民政府生态环境主管部门", "会同水行政主管部门", "建立饮用水水源保护巡查制度"⟩
theorem rule_bf934df222ff_23 (e : Evidence) :
    review check_bf934df222ff_23 e = .complete ↔ fulfilled check_bf934df222ff_23 e :=
  complete_iff check_bf934df222ff_23 e
example : tests check_bf934df222ff_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二十六条（节选）　饮用水水源发生水污染事故或者发生其他可能影响饮用水安全的突发性事件，饮用水供水单位应当立即采取应急措施，
立即办理
-/
def check_bf934df222ff_26 : Rule := ⟨.time, "饮用水水源发生水污染事故或者发生其他可能影响饮用水安全的突发性事件，饮用水供水单位", "立即", "采取应急措施"⟩
theorem rule_bf934df222ff_26 (e : Evidence) :
    review check_bf934df222ff_26 e = .complete ↔ fulfilled check_bf934df222ff_26 e :=
  complete_iff check_bf934df222ff_26 e
example : tests check_bf934df222ff_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
