import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第十三条（节选）　企业、科研机构、高等院校应当鼓励支持科技人员积极参与职务发明创造、专利应用转化和引进开发等活动。
鼓励职责核对
-/
def check_511dfeb2afa4_13 : Rule := ⟨"企业、科研机构、高等院校", .promotion, "鼓励", "支持科技人员积极参与职务发明创造、专利应用转化和引进开发等活动"⟩
theorem rule_511dfeb2afa4_13 (e : Evidence) :
    review check_511dfeb2afa4_13 e = .met ↔ fulfilled check_511dfeb2afa4_13 e :=
  met_iff check_511dfeb2afa4_13 e
example : tests check_511dfeb2afa4_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第十四条（节选）　各级人民政府应当鼓励和支持专利项目孵化工作，
鼓励支持职责核对
-/
def check_511dfeb2afa4_14 : Rule := ⟨"各级人民政府", .combined, "鼓励和支持", "专利项目孵化工作"⟩
theorem rule_511dfeb2afa4_14 (e : Evidence) :
    review check_511dfeb2afa4_14 e = .met ↔ fulfilled check_511dfeb2afa4_14 e :=
  met_iff check_511dfeb2afa4_14 e
example : tests check_511dfeb2afa4_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3cb1c0258161_23 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3cb1c0258161_23 (e : Evidence) :
    review check_3cb1c0258161_23 e = .met ↔ fulfilled check_3cb1c0258161_23 e :=
  met_iff check_3cb1c0258161_23 e
example : tests check_3cb1c0258161_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_3cb1c0258161_35 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_3cb1c0258161_35 (e : Evidence) :
    review check_3cb1c0258161_35 e = .met ↔ fulfilled check_3cb1c0258161_35 e :=
  met_iff check_3cb1c0258161_35 e
example : tests check_3cb1c0258161_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十条（节选）　市、旗县区人民政府及其有关部门应当支持金融业发展，
支持职责核对
-/
def check_bdab6769688f_10 : Rule := ⟨"市、旗县区人民政府及其有关部门", .assistance, "支持", "金融业发展"⟩
theorem rule_bdab6769688f_10 (e : Evidence) :
    review check_bdab6769688f_10 e = .met ↔ fulfilled check_bdab6769688f_10 e :=
  met_iff check_bdab6769688f_10 e
example : tests check_bdab6769688f_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十二条（节选）　市、旗县区人民政府及其有关部门应当推进公共资源交易目录内品类全部进入统一规范的公共资源交易平台开展交易活动，
推进职责核对
-/
def check_bdab6769688f_12 : Rule := ⟨"市、旗县区人民政府及其有关部门", .promotion, "推进", "公共资源交易目录内品类全部进入统一规范的公共资源交易平台开展交易活动"⟩
theorem rule_bdab6769688f_12 (e : Evidence) :
    review check_bdab6769688f_12 e = .met ↔ fulfilled check_bdab6769688f_12 e :=
  met_iff check_bdab6769688f_12 e
example : tests check_bdab6769688f_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四十条（节选）　市、旗县区人民政府及其有关部门、单位应当统筹推进文化软实力建设，
统筹推进职责核对
-/
def check_bdab6769688f_40 : Rule := ⟨"市、旗县区人民政府及其有关部门、单位", .combined, "统筹推进", "文化软实力建设"⟩
theorem rule_bdab6769688f_40 (e : Evidence) :
    review check_bdab6769688f_40 e = .met ↔ fulfilled check_bdab6769688f_40 e :=
  met_iff check_bdab6769688f_40 e
example : tests check_bdab6769688f_40 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四十一条（节选）　市、旗县区人民政府及其有关部门、单位和新闻媒体应当加强对优秀企业家、优秀劳动者先进事迹的宣传，
加强工作力度核对
-/
def check_bdab6769688f_41 : Rule := ⟨"市、旗县区人民政府及其有关部门、单位和新闻媒体", .strengthen, "加强", "对优秀企业家、优秀劳动者先进事迹的宣传"⟩
theorem rule_bdab6769688f_41 (e : Evidence) :
    review check_bdab6769688f_41 e = .met ↔ fulfilled check_bdab6769688f_41 e :=
  met_iff check_bdab6769688f_41 e
example : tests check_bdab6769688f_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四十三条（节选）　市、旗县区人民政府应当统筹有关部门推进道路精细化治理，
统筹职责核对
-/
def check_bdab6769688f_43 : Rule := ⟨"市、旗县区人民政府", .coordination, "统筹", "有关部门推进道路精细化治理"⟩
theorem rule_bdab6769688f_43 (e : Evidence) :
    review check_bdab6769688f_43 e = .met ↔ fulfilled check_bdab6769688f_43 e :=
  met_iff check_bdab6769688f_43 e
example : tests check_bdab6769688f_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第四十八条（节选）　市、旗县区人民政府应当组织审计机关对供水单位的生产成本和经营情况进行审计。
组织职责核对
-/
def check_dd076b7da067_48 : Rule := ⟨"市、旗县区人民政府", .coordination, "组织", "审计机关对供水单位的生产成本和经营情况进行审计"⟩
theorem rule_dd076b7da067_48 (e : Evidence) :
    review check_dd076b7da067_48 e = .met ↔ fulfilled check_dd076b7da067_48 e :=
  met_iff check_dd076b7da067_48 e
example : tests check_dd076b7da067_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第六条（节选）　编制和实施再生水配置利用规划、再生水利用设施建设规划，应当统筹考虑水资源现状和经济社会发展实际，
统筹职责核对
-/
def check_17accc1d7e15_6 : Rule := ⟨"编制和实施再生水配置利用规划、再生水利用设施建设规划，", .coordination, "统筹", "考虑水资源现状和经济社会发展实际"⟩
theorem rule_17accc1d7e15_6 (e : Evidence) :
    review check_17accc1d7e15_6 e = .met ↔ fulfilled check_17accc1d7e15_6 e :=
  met_iff check_17accc1d7e15_6 e
example : tests check_17accc1d7e15_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第八条（节选）　市、旗县区人民政府城市公共交通主管部门应当统筹考虑城市发展和社会公众基本出行需求，
统筹职责核对
-/
def check_843d252c2bb0_8 : Rule := ⟨"市、旗县区人民政府城市公共交通主管部门", .coordination, "统筹", "考虑城市发展和社会公众基本出行需求"⟩
theorem rule_843d252c2bb0_8 (e : Evidence) :
    review check_843d252c2bb0_8 e = .met ↔ fulfilled check_843d252c2bb0_8 e :=
  met_iff check_843d252c2bb0_8 e
example : tests check_843d252c2bb0_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十八条（节选）　实施城市生态系统修复，应当统筹绿色空间、滨水空间、小微空间、慢行系统。
统筹职责核对
-/
def check_ece0151f5db6_28 : Rule := ⟨"实施城市生态系统修复，", .coordination, "统筹", "绿色空间、滨水空间、小微空间、慢行系统"⟩
theorem rule_ece0151f5db6_28 (e : Evidence) :
    review check_ece0151f5db6_28 e = .met ↔ fulfilled check_ece0151f5db6_28 e :=
  met_iff check_ece0151f5db6_28 e
example : tests check_ece0151f5db6_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第二十三条（节选）　对已建成城市绿地内的违法建筑物、构筑物及其他设施和超过临时占用城市绿地期限的，人民政府应当组织限期拆除，
组织职责核对
-/
def check_fb6ea4ccd338_23 : Rule := ⟨"对已建成城市绿地内的违法建筑物、构筑物及其他设施和超过临时占用城市绿地期限的，人民政府", .coordination, "组织", "限期拆除"⟩
theorem rule_fb6ea4ccd338_23 (e : Evidence) :
    review check_fb6ea4ccd338_23 e = .met ↔ fulfilled check_fb6ea4ccd338_23 e :=
  met_iff check_fb6ea4ccd338_23 e
example : tests check_fb6ea4ccd338_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第三十三条（节选）　市人民政府自然资源主管部门在审批建设项目规划时，涉及临时占用城市绿地的，应当征求市、区人民政府城市绿化主管部门的意见。
征求职责核对
-/
def check_fb6ea4ccd338_33 : Rule := ⟨"市人民政府自然资源主管部门在审批建设项目规划时，涉及临时占用城市绿地的，", .procedure, "征求", "市、区人民政府城市绿化主管部门的意见"⟩
theorem rule_fb6ea4ccd338_33 (e : Evidence) :
    review check_fb6ea4ccd338_33 e = .met ↔ fulfilled check_fb6ea4ccd338_33 e :=
  met_iff check_fb6ea4ccd338_33 e
example : tests check_fb6ea4ccd338_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第六条（节选）　市、旗县区人民政府及有关部门应当推进移风易俗工作，
推进职责核对
-/
def check_c2caa68dc84c_6 : Rule := ⟨"市、旗县区人民政府及有关部门", .promotion, "推进", "移风易俗工作"⟩
theorem rule_c2caa68dc84c_6 (e : Evidence) :
    review check_c2caa68dc84c_6 e = .met ↔ fulfilled check_c2caa68dc84c_6 e :=
  met_iff check_c2caa68dc84c_6 e
example : tests check_c2caa68dc84c_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第十七条（节选）　市和旗县区人民政府应当鼓励教师从事特殊教育工作，
鼓励职责核对
-/
def check_b020486b7c59_17 : Rule := ⟨"市和旗县区人民政府", .promotion, "鼓励", "教师从事特殊教育工作"⟩
theorem rule_b020486b7c59_17 (e : Evidence) :
    review check_b020486b7c59_17 e = .met ↔ fulfilled check_b020486b7c59_17 e :=
  met_iff check_b020486b7c59_17 e
example : tests check_b020486b7c59_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二十九条（节选）　市、旗县区气象主管机构应当会同应急管理、水务、自然资源、生态环境、交通运输、农牧、住房城乡建设、城市管理、文化旅游广电、卫生健康、林业草原等部门和水文、电力、铁路、民航等单位建立健全联合会商工作机制，
会同职责核对
-/
def check_fbcaefad7311_29 : Rule := ⟨"市、旗县区气象主管机构", .coordination, "会同", "应急管理、水务、自然资源、生态环境、交通运输、农牧、住房城乡建设、城市管理、文化旅游广电、卫生健康、林业草原等部门和水文、电力、铁路、民航等单位建立健全联合会商工作机制"⟩
theorem rule_fbcaefad7311_29 (e : Evidence) :
    review check_fbcaefad7311_29 e = .met ↔ fulfilled check_fbcaefad7311_29 e :=
  met_iff check_fbcaefad7311_29 e
example : tests check_fbcaefad7311_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第三十三条（节选）　气象台监测到本行政区域可能发生气象灾害时，气象主管机构应当组织有关部门、单位、专业技术人员、专家进行会商，
组织职责核对
-/
def check_fbcaefad7311_33 : Rule := ⟨"气象台监测到本行政区域可能发生气象灾害时，气象主管机构", .coordination, "组织", "有关部门、单位、专业技术人员、专家进行会商"⟩
theorem rule_fbcaefad7311_33 (e : Evidence) :
    review check_fbcaefad7311_33 e = .met ↔ fulfilled check_fbcaefad7311_33 e :=
  met_iff check_fbcaefad7311_33 e
example : tests check_fbcaefad7311_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第五条（节选）　苏木乡镇人民政府、街道办事处应当组织做好本辖区内水土保持相关工作。
组织职责核对
-/
def check_c36a0377ffda_5 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .coordination, "组织", "做好本辖区内水土保持相关工作"⟩
theorem rule_c36a0377ffda_5 (e : Evidence) :
    review check_c36a0377ffda_5 e = .met ↔ fulfilled check_c36a0377ffda_5 e :=
  met_iff check_c36a0377ffda_5 e
example : tests check_c36a0377ffda_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第十一条（节选）　接到报告的人民政府应当组织有关部门及时进行治理。
组织职责核对
-/
def check_58721e56d333_11 : Rule := ⟨"接到报告的人民政府", .coordination, "组织", "有关部门及时进行治理"⟩
theorem rule_58721e56d333_11 (e : Evidence) :
    review check_58721e56d333_11 e = .met ↔ fulfilled check_58721e56d333_11 e :=
  met_iff check_58721e56d333_11 e
example : tests check_58721e56d333_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第八条（节选）　市、旗县区和苏木乡镇人民政府、街道办事处应当加强永久基本农田保护宣传教育，
加强工作力度核对
-/
def check_e86f86c458f6_8 : Rule := ⟨"市、旗县区和苏木乡镇人民政府、街道办事处", .strengthen, "加强", "永久基本农田保护宣传教育"⟩
theorem rule_e86f86c458f6_8 (e : Evidence) :
    review check_e86f86c458f6_8 e = .met ↔ fulfilled check_e86f86c458f6_8 e :=
  met_iff check_e86f86c458f6_8 e
example : tests check_e86f86c458f6_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第六条（节选）　市和旗县区人民政府及其河道主管部门、苏木乡镇人民政府、街道办事处应当加强河道管理法律法规的宣传教育，
加强工作力度核对
-/
def check_882f73f9d970_6 : Rule := ⟨"市和旗县区人民政府及其河道主管部门、苏木乡镇人民政府、街道办事处", .strengthen, "加强", "河道管理法律法规的宣传教育"⟩
theorem rule_882f73f9d970_6 (e : Evidence) :
    review check_882f73f9d970_6 e = .met ↔ fulfilled check_882f73f9d970_6 e :=
  met_iff check_882f73f9d970_6 e
example : tests check_882f73f9d970_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第十条（节选）　赡养人的配偶应当协助赡养人履行赡养义务。
协助职责核对
-/
def check_a54a85d9a01c_10 : Rule := ⟨"赡养人的配偶", .assistance, "协助", "赡养人履行赡养义务"⟩
theorem rule_a54a85d9a01c_10 (e : Evidence) :
    review check_a54a85d9a01c_10 e = .met ↔ fulfilled check_a54a85d9a01c_10 e :=
  met_iff check_a54a85d9a01c_10 e
example : tests check_a54a85d9a01c_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第三十一条（节选）　苏木乡镇人民政府、街道办事处应当组织居民委员会、嘎查村民委员会及社区开展以居家养老为重点的多种形式的活动，
组织职责核对
-/
def check_a54a85d9a01c_31 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .coordination, "组织", "居民委员会、嘎查村民委员会及社区开展以居家养老为重点的多种形式的活动"⟩
theorem rule_a54a85d9a01c_31 (e : Evidence) :
    review check_a54a85d9a01c_31 e = .met ↔ fulfilled check_a54a85d9a01c_31 e :=
  met_iff check_a54a85d9a01c_31 e
example : tests check_a54a85d9a01c_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第八条（节选）　长城所在地苏木乡镇人民政府、街道办事处应当指导嘎查村民委员会、居民委员会做好本辖区内的长城保护工作。
指导职责核对
-/
def check_ba4ec63e8bdc_8 : Rule := ⟨"长城所在地苏木乡镇人民政府、街道办事处", .assistance, "指导", "嘎查村民委员会、居民委员会做好本辖区内的长城保护工作"⟩
theorem rule_ba4ec63e8bdc_8 (e : Evidence) :
    review check_ba4ec63e8bdc_8 e = .met ↔ fulfilled check_ba4ec63e8bdc_8 e :=
  met_iff check_ba4ec63e8bdc_8 e
example : tests check_ba4ec63e8bdc_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
