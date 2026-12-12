import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第十五条（节选）　数据资源主管部门应当会同有关部门建立公共数据质量管控机制，
会同办理
-/
def check_83e7f351f0e9_15 : Rule := ⟨.joint, "数据资源主管部门", "会同有关部门", "建立公共数据质量管控机制"⟩
theorem rule_83e7f351f0e9_15 (e : Evidence) :
    review check_83e7f351f0e9_15 e = .complete ↔ fulfilled check_83e7f351f0e9_15 e :=
  complete_iff check_83e7f351f0e9_15 e
example : tests check_83e7f351f0e9_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第九条（节选）　大走廊管委会应当会同市科学技术主管部门建立重大科技基础设施和大型科学仪器设备开放共享协调机制，
会同办理
-/
def check_22c08332ab1d_9 : Rule := ⟨.joint, "大走廊管委会", "会同市科学技术主管部门", "建立重大科技基础设施和大型科学仪器设备开放共享协调机制"⟩
theorem rule_22c08332ab1d_9 (e : Evidence) :
    review check_22c08332ab1d_9 e = .complete ↔ fulfilled check_22c08332ab1d_9 e :=
  complete_iff check_22c08332ab1d_9 e
example : tests check_22c08332ab1d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第十三条（节选）　大走廊管委会应当会同有关部门建立知识产权快速保护机制，
会同办理
-/
def check_22c08332ab1d_13 : Rule := ⟨.joint, "大走廊管委会", "会同有关部门", "建立知识产权快速保护机制"⟩
theorem rule_22c08332ab1d_13 (e : Evidence) :
    review check_22c08332ab1d_13 e = .complete ↔ fulfilled check_22c08332ab1d_13 e :=
  complete_iff check_22c08332ab1d_13 e
example : tests check_22c08332ab1d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第十八条（节选）　大走廊管委会应当会同有关部门制定和完善人才服务的具体政策措施，
会同办理
-/
def check_22c08332ab1d_18 : Rule := ⟨.joint, "大走廊管委会", "会同有关部门", "制定和完善人才服务的具体政策措施"⟩
theorem rule_22c08332ab1d_18 (e : Evidence) :
    review check_22c08332ab1d_18 e = .complete ↔ fulfilled check_22c08332ab1d_18 e :=
  complete_iff check_22c08332ab1d_18 e
example : tests check_22c08332ab1d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第十九条（节选）　大走廊管委会应当会同市人力资源和社会保障、教育、科学技术、经济和信息化、发展和改革等部门建立健全大走廊内的高等院校、研究开发机构的科学技术人员与企业的沟通交流机制。
会同办理
-/
def check_22c08332ab1d_19 : Rule := ⟨.joint, "大走廊管委会", "会同市人力资源和社会保障、教育、科学技术、经济和信息化、发展和改革等部门", "建立健全大走廊内的高等院校、研究开发机构的科学技术人员与企业的沟通交流机制"⟩
theorem rule_22c08332ab1d_19 (e : Evidence) :
    review check_22c08332ab1d_19 e = .complete ↔ fulfilled check_22c08332ab1d_19 e :=
  complete_iff check_22c08332ab1d_19 e
example : tests check_22c08332ab1d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第十四条（节选）　管线运营单位应当定期对管线进行整理，
周期办理
-/
def check_b5495c42a799_14 : Rule := ⟨.period, "管线运营单位", "定期", "对管线进行整理"⟩
theorem rule_b5495c42a799_14 (e : Evidence) :
    review check_b5495c42a799_14 e = .complete ↔ fulfilled check_b5495c42a799_14 e :=
  complete_iff check_b5495c42a799_14 e
example : tests check_b5495c42a799_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第二十九条（节选）　区、县（市）城乡建设主管部门应当会同乡镇人民政府根据乡村特色和地域特点，
会同办理
-/
def check_b5495c42a799_29 : Rule := ⟨.joint, "区、县（市）城乡建设主管部门", "会同乡镇人民政府", "根据乡村特色和地域特点"⟩
theorem rule_b5495c42a799_29 (e : Evidence) :
    review check_b5495c42a799_29 e = .complete ↔ fulfilled check_b5495c42a799_29 e :=
  complete_iff check_b5495c42a799_29 e
example : tests check_b5495c42a799_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第三十条（节选）　区、县（市）城乡建设主管部门应当免费组织开展乡村建设工匠教育培训，
免费办理
-/
def check_b5495c42a799_30 : Rule := ⟨.free, "区、县（市）城乡建设主管部门", "免费", "组织开展乡村建设工匠教育培训"⟩
theorem rule_b5495c42a799_30 (e : Evidence) :
    review check_b5495c42a799_30 e = .complete ↔ fulfilled check_b5495c42a799_30 e :=
  complete_iff check_b5495c42a799_30 e
example : tests check_b5495c42a799_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第四十二条（节选）　企业或者企业代表组织应当每年向职工代表大会或者职工大会报告工资专项集体合同的履行情况。
逐年办理
-/
def check_e54f0ca5cc62_42 : Rule := ⟨.period, "企业或者企业代表组织", "每年", "向职工代表大会或者职工大会报告工资专项集体合同的履行情况"⟩
theorem rule_e54f0ca5cc62_42 (e : Evidence) :
    review check_e54f0ca5cc62_42 e = .complete ↔ fulfilled check_e54f0ca5cc62_42 e :=
  complete_iff check_e54f0ca5cc62_42 e
example : tests check_e54f0ca5cc62_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第三十五条（节选）　卫生健康主管部门应当会同有关部门建立食品安全风险监测制度。
会同办理
-/
def check_f7979d994ea1_35 : Rule := ⟨.joint, "卫生健康主管部门", "会同有关部门", "建立食品安全风险监测制度"⟩
theorem rule_f7979d994ea1_35 (e : Evidence) :
    review check_f7979d994ea1_35 e = .complete ↔ fulfilled check_f7979d994ea1_35 e :=
  complete_iff check_f7979d994ea1_35 e
example : tests check_f7979d994ea1_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第五十条（节选）　发生影响公共汽车客运安全的自然灾害、事故灾难、公共卫生事件或者社会安全事件的，交通运输主管部门和公共汽车客运经营者应当立即启动相应的应急预案，
立即办理
-/
def check_817154cf3755_50 : Rule := ⟨.time, "发生影响公共汽车客运安全的自然灾害、事故灾难、公共卫生事件或者社会安全事件的，交通运输主管部门和公共汽车客运经营者", "立即", "启动相应的应急预案"⟩
theorem rule_817154cf3755_50 (e : Evidence) :
    review check_817154cf3755_50 e = .complete ↔ fulfilled check_817154cf3755_50 e :=
  complete_iff check_817154cf3755_50 e
example : tests check_817154cf3755_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第十二条（节选）　公园建设项目的设计、施工，应当按照建设工程招投标的有关规定确定设计、施工单位。
依指定依据办理
-/
def check_f8c0ebd8656b_12 : Rule := ⟨.basis, "公园建设项目的设计、施工，", "按照建设工程招投标的有关规定", "确定设计、施工单位"⟩
theorem rule_f8c0ebd8656b_12 (e : Evidence) :
    review check_f8c0ebd8656b_12 e = .complete ↔ fulfilled check_f8c0ebd8656b_12 e :=
  complete_iff check_f8c0ebd8656b_12 e
example : tests check_f8c0ebd8656b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第三十九条（节选）　市和区、县（市）人民政府应当定期组织开展历史文化名城保护专项评估，
周期办理
-/
def check_f480ea87c881_39 : Rule := ⟨.period, "市和区、县（市）人民政府", "定期", "组织开展历史文化名城保护专项评估"⟩
theorem rule_f480ea87c881_39 (e : Evidence) :
    review check_f480ea87c881_39 e = .complete ↔ fulfilled check_f480ea87c881_39 e :=
  complete_iff check_f480ea87c881_39 e
example : tests check_f480ea87c881_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第二十八条（节选）　市、县（市）人民政府应当定期向社会公布基准地价、标定地价、协议出让最低价等地价标准。
周期办理
-/
def check_05bb26118c4f_28 : Rule := ⟨.period, "市、县（市）人民政府", "定期", "向社会公布基准地价、标定地价、协议出让最低价等地价标准"⟩
theorem rule_05bb26118c4f_28 (e : Evidence) :
    review check_05bb26118c4f_28 e = .complete ↔ fulfilled check_05bb26118c4f_28 e :=
  complete_iff check_05bb26118c4f_28 e
example : tests check_05bb26118c4f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第三十五条（节选）　有关机关依法查封土地使用权的，查封期满后应当及时予以解封。
及时办理
-/
def check_05bb26118c4f_35 : Rule := ⟨.time, "有关机关依法查封土地使用权的，查封期满后", "及时", "予以解封"⟩
theorem rule_05bb26118c4f_35 (e : Evidence) :
    review check_05bb26118c4f_35 e = .complete ↔ fulfilled check_05bb26118c4f_35 e :=
  complete_iff check_05bb26118c4f_35 e
example : tests check_05bb26118c4f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第二十条（节选）　地名命名、更名和注销的申报人应当如实填写地名申报表，
如实提供
-/
def check_de0b118bafec_20 : Rule := ⟨.truthful, "地名命名、更名和注销的申报人", "如实", "填写地名申报表"⟩
theorem rule_de0b118bafec_20 (e : Evidence) :
    review check_de0b118bafec_20 e = .complete ↔ fulfilled check_de0b118bafec_20 e :=
  complete_iff check_de0b118bafec_20 e
example : tests check_de0b118bafec_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第二十一条（节选）　城市供水工程竣工后，应当按照国家和省的有关规定组织验收，
依指定依据办理
-/
def check_0d59ff57251f_21 : Rule := ⟨.basis, "城市供水工程竣工后，", "按照国家和省的有关规定", "组织验收"⟩
theorem rule_0d59ff57251f_21 (e : Evidence) :
    review check_0d59ff57251f_21 e = .complete ↔ fulfilled check_0d59ff57251f_21 e :=
  complete_iff check_0d59ff57251f_21 e
example : tests check_0d59ff57251f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四十八条（节选）　市和区、县（市）人民政府应当每年向本级人民代表大会或者其常务委员会报告城市国际化促进工作情况。
逐年办理
-/
def check_b7fbb9fe4361_48 : Rule := ⟨.period, "市和区、县（市）人民政府", "每年", "向本级人民代表大会或者其常务委员会报告城市国际化促进工作情况"⟩
theorem rule_b7fbb9fe4361_48 (e : Evidence) :
    review check_b7fbb9fe4361_48 e = .complete ↔ fulfilled check_b7fbb9fe4361_48 e :=
  complete_iff check_b7fbb9fe4361_48 e
example : tests check_b7fbb9fe4361_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第十三条（节选）　同步实施的管线工程，主体建设工程施工单位应当会同管线工程施工单位编制总体施工组织方案。
会同办理
-/
def check_1173fc86e5ae_13 : Rule := ⟨.joint, "同步实施的管线工程，主体建设工程施工单位", "会同管线工程施工单位", "编制总体施工组织方案"⟩
theorem rule_1173fc86e5ae_13 (e : Evidence) :
    review check_1173fc86e5ae_13 e = .complete ↔ fulfilled check_1173fc86e5ae_13 e :=
  complete_iff check_1173fc86e5ae_13 e
example : tests check_1173fc86e5ae_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第三十三条（节选）　管线产权单位应当及时将管线测量成果报送相关主管部门、城建档案机构。
及时办理
-/
def check_1173fc86e5ae_33 : Rule := ⟨.time, "管线产权单位", "及时", "将管线测量成果报送相关主管部门、城建档案机构"⟩
theorem rule_1173fc86e5ae_33 (e : Evidence) :
    review check_1173fc86e5ae_33 e = .complete ↔ fulfilled check_1173fc86e5ae_33 e :=
  complete_iff check_1173fc86e5ae_33 e
example : tests check_1173fc86e5ae_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第三十四条（节选）　施工中发生城市地下管线损害事故，施工单位应当立即停止施工，
立即办理
-/
def check_1173fc86e5ae_34 : Rule := ⟨.time, "施工中发生城市地下管线损害事故，施工单位", "立即", "停止施工"⟩
theorem rule_1173fc86e5ae_34 (e : Evidence) :
    review check_1173fc86e5ae_34 e = .complete ↔ fulfilled check_1173fc86e5ae_34 e :=
  complete_iff check_1173fc86e5ae_34 e
example : tests check_1173fc86e5ae_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第二十条（节选）　大型群众性活动举办过程中发生公共安全事故或者其他突发事件的，承办者应当立即启动应急救援、救护预案，
立即办理
-/
def check_0c25d030c634_20 : Rule := ⟨.time, "大型群众性活动举办过程中发生公共安全事故或者其他突发事件的，承办者", "立即", "启动应急救援、救护预案"⟩
theorem rule_0c25d030c634_20 (e : Evidence) :
    review check_0c25d030c634_20 e = .complete ↔ fulfilled check_0c25d030c634_20 e :=
  complete_iff check_0c25d030c634_20 e
example : tests check_0c25d030c634_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第七条（节选）　市、县（市）城乡规划主管部门应当会同教育行政部门组织编制学前教育布局专项规划。
会同办理
-/
def check_6414920be96c_7 : Rule := ⟨.joint, "市、县（市）城乡规划主管部门", "会同教育行政部门", "组织编制学前教育布局专项规划"⟩
theorem rule_6414920be96c_7 (e : Evidence) :
    review check_6414920be96c_7 e = .complete ↔ fulfilled check_6414920be96c_7 e :=
  complete_iff check_6414920be96c_7 e
example : tests check_6414920be96c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第十四条（节选）　申请筹设民办学前教育机构的，还应当按照有关法律、法规的规定办理筹设手续。
依指定依据办理
-/
def check_6414920be96c_14 : Rule := ⟨.basis, "申请筹设民办学前教育机构的，还", "按照有关法律、法规的规定", "办理筹设手续"⟩
theorem rule_6414920be96c_14 (e : Evidence) :
    review check_6414920be96c_14 e = .complete ↔ fulfilled check_6414920be96c_14 e :=
  complete_iff check_6414920be96c_14 e
example : tests check_6414920be96c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十九条（节选）　学前教育机构应当每年组织工作人员进行一次健康检查。
逐年办理
-/
def check_6414920be96c_39 : Rule := ⟨.period, "学前教育机构", "每年", "组织工作人员进行一次健康检查"⟩
theorem rule_6414920be96c_39 (e : Evidence) :
    review check_6414920be96c_39 e = .complete ↔ fulfilled check_6414920be96c_39 e :=
  complete_iff check_6414920be96c_39 e
example : tests check_6414920be96c_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第三十三条（节选）　安全生产中介机构在提供安全评价、检验、检测、认证等服务过程中，发现生产经营单位存在事故隐患的，应当立即告知生产经营单位；
立即办理
-/
def check_818fff0eb814_33 : Rule := ⟨.time, "安全生产中介机构在提供安全评价、检验、检测、认证等服务过程中，发现生产经营单位存在事故隐患的，", "立即", "告知生产经营单位"⟩
theorem rule_818fff0eb814_33 (e : Evidence) :
    review check_818fff0eb814_33 e = .complete ↔ fulfilled check_818fff0eb814_33 e :=
  complete_iff check_818fff0eb814_33 e
example : tests check_818fff0eb814_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第三十四条（节选）　生产经营单位主要负责人应当每年至少向职工大会、职工代表大会、股东会或者股东大会报告一次本单位安全生产规章制度落实、安全费用提取和使用、重大危险源监控、事故隐患治理、安全生产教育培训、生产安全事故调查处理等安全生产工作情况，
逐年办理
-/
def check_818fff0eb814_34 : Rule := ⟨.period, "生产经营单位主要负责人", "每年", "至少向职工大会、职工代表大会、股东会或者股东大会报告一次本单位安全生产规章制度落实、安全费用提取和使用、重大危险源监控、事故隐患治理、安全生产教育培训、生产安全事故调查处理等安全生产工作情况"⟩
theorem rule_818fff0eb814_34 (e : Evidence) :
    review check_818fff0eb814_34 e = .complete ↔ fulfilled check_818fff0eb814_34 e :=
  complete_iff check_818fff0eb814_34 e
example : tests check_818fff0eb814_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第十二条（节选）　拆除以古城墙城砖、条石等为建筑材料的建筑物、构筑物，建设单位应当及时通知保护管理机构。
及时办理
-/
def check_310a62bb0129_12 : Rule := ⟨.time, "拆除以古城墙城砖、条石等为建筑材料的建筑物、构筑物，建设单位", "及时", "通知保护管理机构"⟩
theorem rule_310a62bb0129_12 (e : Evidence) :
    review check_310a62bb0129_12 e = .complete ↔ fulfilled check_310a62bb0129_12 e :=
  complete_iff check_310a62bb0129_12 e
example : tests check_310a62bb0129_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第十条（节选）　市、县（市）规划和自然资源主管部门应当会同民政部门编制居家养老服务设施专项规划，
会同办理
-/
def check_c8036594617d_10 : Rule := ⟨.joint, "市、县（市）规划和自然资源主管部门", "会同民政部门", "编制居家养老服务设施专项规划"⟩
theorem rule_c8036594617d_10 (e : Evidence) :
    review check_c8036594617d_10 e = .complete ↔ fulfilled check_c8036594617d_10 e :=
  complete_iff check_c8036594617d_10 e
example : tests check_c8036594617d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第十条（节选）　基层工会设立的工会劳动法律监督委员会或者监督小组对劳动过程中发生的违反劳动法律、法规、规章的问题，应当及时向用人单位提出；
及时办理
-/
def check_b19ab68d1b0c_10 : Rule := ⟨.time, "基层工会设立的工会劳动法律监督委员会或者监督小组对劳动过程中发生的违反劳动法律、法规、规章的问题，", "及时", "向用人单位提出"⟩
theorem rule_b19ab68d1b0c_10 (e : Evidence) :
    review check_b19ab68d1b0c_10 e = .complete ↔ fulfilled check_b19ab68d1b0c_10 e :=
  complete_iff check_b19ab68d1b0c_10 e
example : tests check_b19ab68d1b0c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第二十六条（节选）　特许经营期间，因不可抗力的原因无法正常经营的，特许经营者应当及时报告市市政公用事业行政主管部门，
及时办理
-/
def check_e7856c8760e3_26 : Rule := ⟨.time, "特许经营期间，因不可抗力的原因无法正常经营的，特许经营者", "及时", "报告市市政公用事业行政主管部门"⟩
theorem rule_e7856c8760e3_26 (e : Evidence) :
    review check_e7856c8760e3_26 e = .complete ↔ fulfilled check_e7856c8760e3_26 e :=
  complete_iff check_e7856c8760e3_26 e
example : tests check_e7856c8760e3_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第二十九条（节选）　市价格主管部门应当会同市市政公用事业行政主管部门制定价格方案，
会同办理
-/
def check_e7856c8760e3_29 : Rule := ⟨.joint, "市价格主管部门", "会同市市政公用事业行政主管部门", "制定价格方案"⟩
theorem rule_e7856c8760e3_29 (e : Evidence) :
    review check_e7856c8760e3_29 e = .complete ↔ fulfilled check_e7856c8760e3_29 e :=
  complete_iff check_e7856c8760e3_29 e
example : tests check_e7856c8760e3_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第三十六条（节选）　市政府及其有关部门应当每年听取特许经营社会监督委员会工作报告，
逐年办理
-/
def check_e7856c8760e3_36 : Rule := ⟨.period, "市政府及其有关部门", "每年", "听取特许经营社会监督委员会工作报告"⟩
theorem rule_e7856c8760e3_36 (e : Evidence) :
    review check_e7856c8760e3_36 e = .complete ↔ fulfilled check_e7856c8760e3_36 e :=
  complete_iff check_e7856c8760e3_36 e
example : tests check_e7856c8760e3_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第八条（节选）　市和区、县（市）人民政府应当按照国家和省的有关规定制定建筑垃圾污染环境防治工作规划。
依指定依据办理
-/
def check_e93747391600_8 : Rule := ⟨.basis, "市和区、县（市）人民政府", "按照国家和省的有关规定", "制定建筑垃圾污染环境防治工作规划"⟩
theorem rule_e93747391600_8 (e : Evidence) :
    review check_e93747391600_8 e = .complete ↔ fulfilled check_e93747391600_8 e :=
  complete_iff check_e93747391600_8 e
example : tests check_e93747391600_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第三十九条（节选）　环境卫生主管部门应当定期对取得建筑垃圾处置核准的单位进行监督检查，
周期办理
-/
def check_e93747391600_39 : Rule := ⟨.period, "环境卫生主管部门", "定期", "对取得建筑垃圾处置核准的单位进行监督检查"⟩
theorem rule_e93747391600_39 (e : Evidence) :
    review check_e93747391600_39 e = .complete ↔ fulfilled check_e93747391600_39 e :=
  complete_iff check_e93747391600_39 e
example : tests check_e93747391600_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第十四条（节选）　建设单位申请消防设计审核、消防验收或者报消防设计、竣工验收消防备案，应当按照国家规定提供相关材料。
依指定依据办理
-/
def check_6c3ca6275f7b_14 : Rule := ⟨.basis, "建设单位申请消防设计审核、消防验收或者报消防设计、竣工验收消防备案，", "按照国家规定", "提供相关材料"⟩
theorem rule_6c3ca6275f7b_14 (e : Evidence) :
    review check_6c3ca6275f7b_14 e = .complete ↔ fulfilled check_6c3ca6275f7b_14 e :=
  complete_iff check_6c3ca6275f7b_14 e
example : tests check_6c3ca6275f7b_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第九条（节选）　被补偿人应当如实申报被补偿房屋及其附属物的产权、户籍等有关情况，
如实提供
-/
def check_ba0a3112b7a6_9 : Rule := ⟨.truthful, "被补偿人", "如实", "申报被补偿房屋及其附属物的产权、户籍等有关情况"⟩
theorem rule_ba0a3112b7a6_9 (e : Evidence) :
    review check_ba0a3112b7a6_9 e = .complete ↔ fulfilled check_ba0a3112b7a6_9 e :=
  complete_iff check_ba0a3112b7a6_9 e
example : tests check_ba0a3112b7a6_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第三十三条（节选）　区、县（市）住房城乡建设主管部门、其他相关部门和乡镇人民政府、街道办事处发现房屋存在发生房屋安全事故现实危险的，应当立即督促房屋使用安全责任人组织人员撤离，
立即办理
-/
def check_f55caa1537d5_33 : Rule := ⟨.time, "区、县（市）住房城乡建设主管部门、其他相关部门和乡镇人民政府、街道办事处发现房屋存在发生房屋安全事故现实危险的，", "立即", "督促房屋使用安全责任人组织人员撤离"⟩
theorem rule_f55caa1537d5_33 (e : Evidence) :
    review check_f55caa1537d5_33 e = .complete ↔ fulfilled check_f55caa1537d5_33 e :=
  complete_iff check_f55caa1537d5_33 e
example : tests check_f55caa1537d5_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第三十九条（节选）　市房产主管部门和区、县（市）住房城乡建设主管部门以及其他相关部门接到危害房屋使用安全行为的报告、投诉和举报后，对属于本部门职责范围内的事项，应当及时查处并反馈报告人、投诉人或者举报人；
及时办理
-/
def check_f55caa1537d5_39 : Rule := ⟨.time, "市房产主管部门和区、县（市）住房城乡建设主管部门以及其他相关部门接到危害房屋使用安全行为的报告、投诉和举报后，对属于本部门职责范围内的事项，", "及时", "查处并反馈报告人、投诉人或者举报人"⟩
theorem rule_f55caa1537d5_39 (e : Evidence) :
    review check_f55caa1537d5_39 e = .complete ↔ fulfilled check_f55caa1537d5_39 e :=
  complete_iff check_f55caa1537d5_39 e
example : tests check_f55caa1537d5_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第八条（节选）　市发展和改革部门应当定期组织储备项目申报，
周期办理
-/
def check_97a4c46834ed_8 : Rule := ⟨.period, "市发展和改革部门", "定期", "组织储备项目申报"⟩
theorem rule_97a4c46834ed_8 (e : Evidence) :
    review check_97a4c46834ed_8 e = .complete ↔ fulfilled check_97a4c46834ed_8 e :=
  complete_iff check_97a4c46834ed_8 e
example : tests check_97a4c46834ed_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第三十条（节选）　政府投资项目所需资金应当按照国家和省、市有关规定落实到位，
依指定依据办理
-/
def check_97a4c46834ed_30 : Rule := ⟨.basis, "政府投资项目所需资金", "按照国家和省、市有关规定", "落实到位"⟩
theorem rule_97a4c46834ed_30 (e : Evidence) :
    review check_97a4c46834ed_30 e = .complete ↔ fulfilled check_97a4c46834ed_30 e :=
  complete_iff check_97a4c46834ed_30 e
example : tests check_97a4c46834ed_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第三十六条（节选）　项目单位应当定期如实报送政府投资项目开工情况、建设进度、投资情况、竣工情况等信息；
周期办理
-/
def check_97a4c46834ed_36 : Rule := ⟨.period, "项目单位", "定期", "如实报送政府投资项目开工情况、建设进度、投资情况、竣工情况等信息"⟩
theorem rule_97a4c46834ed_36 (e : Evidence) :
    review check_97a4c46834ed_36 e = .complete ↔ fulfilled check_97a4c46834ed_36 e :=
  complete_iff check_97a4c46834ed_36 e
example : tests check_97a4c46834ed_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第十九条（节选）　相关区域发生自然灾害和社会突发事件，可能对本地旅游业产生重大影响的，市和区、县（市）人民政府应当及时按有关要求发布旅游预警信息。
及时办理
-/
def check_03816d55ea45_19 : Rule := ⟨.time, "相关区域发生自然灾害和社会突发事件，可能对本地旅游业产生重大影响的，市和区、县（市）人民政府", "及时", "按有关要求发布旅游预警信息"⟩
theorem rule_03816d55ea45_19 (e : Evidence) :
    review check_03816d55ea45_19 e = .complete ↔ fulfilled check_03816d55ea45_19 e :=
  complete_iff check_03816d55ea45_19 e
example : tests check_03816d55ea45_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第二十六条（节选）　车站、码头、机场、宾馆酒店、旅游区（点）等应当根据有关规定建设和维护无障碍设施，
依指定依据办理
-/
def check_03816d55ea45_26 : Rule := ⟨.basis, "车站、码头、机场、宾馆酒店、旅游区（点）等", "根据有关规定", "建设和维护无障碍设施"⟩
theorem rule_03816d55ea45_26 (e : Evidence) :
    review check_03816d55ea45_26 e = .complete ↔ fulfilled check_03816d55ea45_26 e :=
  complete_iff check_03816d55ea45_26 e
example : tests check_03816d55ea45_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第十一条（节选）　开展智能网联汽车道路测试的，测试主体应当按照国家有关规定向市经济和信息化主管部门提交智能网联汽车安全性自我声明和相关证明材料。
依指定依据办理
-/
def check_c16ee67cd9bd_11 : Rule := ⟨.basis, "开展智能网联汽车道路测试的，测试主体", "按照国家有关规定", "向市经济和信息化主管部门提交智能网联汽车安全性自我声明和相关证明材料"⟩
theorem rule_c16ee67cd9bd_11 (e : Evidence) :
    review check_c16ee67cd9bd_11 e = .complete ↔ fulfilled check_c16ee67cd9bd_11 e :=
  complete_iff check_c16ee67cd9bd_11 e
example : tests check_c16ee67cd9bd_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第十二条（节选）　开展智能网联汽车创新应用的，应用主体应当按照国家和省有关规定向市经济和信息化主管部门提交智能网联汽车安全性自我声明和相关证明材料。
依指定依据办理
-/
def check_c16ee67cd9bd_12 : Rule := ⟨.basis, "开展智能网联汽车创新应用的，应用主体", "按照国家和省有关规定", "向市经济和信息化主管部门提交智能网联汽车安全性自我声明和相关证明材料"⟩
theorem rule_c16ee67cd9bd_12 (e : Evidence) :
    review check_c16ee67cd9bd_12 e = .complete ↔ fulfilled check_c16ee67cd9bd_12 e :=
  complete_iff check_c16ee67cd9bd_12 e
example : tests check_c16ee67cd9bd_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第十九条（节选）　市经济和信息化主管部门收到报告后应当及时告知道路测试、创新应用区域所在地的区、县（市）人民政府。
及时办理
-/
def check_c16ee67cd9bd_19 : Rule := ⟨.time, "市经济和信息化主管部门收到报告后", "及时", "告知道路测试、创新应用区域所在地的区、县（市）人民政府"⟩
theorem rule_c16ee67cd9bd_19 (e : Evidence) :
    review check_c16ee67cd9bd_19 e = .complete ↔ fulfilled check_c16ee67cd9bd_19 e :=
  complete_iff check_c16ee67cd9bd_19 e
example : tests check_c16ee67cd9bd_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第二十三条（节选）　智能网联车辆不配备驾驶人或者随行安全员的，在道路测试、创新应用期间发生不适合自动驾驶的状况、车辆故障或者其他影响交通安全的情况时，测试主体、应用主体应当立即采取远程接管、开启危险警示装置、行驶至不妨碍交通的地方停放等措施，
立即办理
-/
def check_c16ee67cd9bd_23 : Rule := ⟨.time, "智能网联车辆不配备驾驶人或者随行安全员的，在道路测试、创新应用期间发生不适合自动驾驶的状况、车辆故障或者其他影响交通安全的情况时，测试主体、应用主体", "立即", "采取远程接管、开启危险警示装置、行驶至不妨碍交通的地方停放等措施"⟩
theorem rule_c16ee67cd9bd_23 (e : Evidence) :
    review check_c16ee67cd9bd_23 e = .complete ↔ fulfilled check_c16ee67cd9bd_23 e :=
  complete_iff check_c16ee67cd9bd_23 e
example : tests check_c16ee67cd9bd_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第二十六条（节选）　发生或者可能发生涉及国家安全、个人信息等数据泄露、损毁、丢失等情况时，智能网联车辆测试主体、应用主体应当立即采取补救措施，
立即办理
-/
def check_c16ee67cd9bd_26 : Rule := ⟨.time, "发生或者可能发生涉及国家安全、个人信息等数据泄露、损毁、丢失等情况时，智能网联车辆测试主体、应用主体", "立即", "采取补救措施"⟩
theorem rule_c16ee67cd9bd_26 (e : Evidence) :
    review check_c16ee67cd9bd_26 e = .complete ↔ fulfilled check_c16ee67cd9bd_26 e :=
  complete_iff check_c16ee67cd9bd_26 e
example : tests check_c16ee67cd9bd_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第八条（节选）　培训机构备案地的市或者区、县（市）交通运输主管部门应当向社会公布已经备案的培训机构名称、法定代表人、经营场所、培训车型、教练场地等信息，
社会公开
-/
def check_fd259e612740_8 : Rule := ⟨.publicNotice, "培训机构备案地的市或者区、县（市）交通运输主管部门", "向社会", "公布已经备案的培训机构名称、法定代表人、经营场所、培训车型、教练场地等信息"⟩
theorem rule_fd259e612740_8 (e : Evidence) :
    review check_fd259e612740_8 e = .complete ↔ fulfilled check_fd259e612740_8 e :=
  complete_iff check_fd259e612740_8 e
example : tests check_fd259e612740_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第二十条（节选）　国家档案馆应当按照国家有关规定向社会开放档案；
依指定依据办理
-/
def check_36b6f5904303_20 : Rule := ⟨.basis, "国家档案馆", "按照国家有关规定", "向社会开放档案"⟩
theorem rule_36b6f5904303_20 (e : Evidence) :
    review check_36b6f5904303_20 e = .complete ↔ fulfilled check_36b6f5904303_20 e :=
  complete_iff check_36b6f5904303_20 e
example : tests check_36b6f5904303_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第三十一条（节选）　既有民用建筑节能改造完成后，节能改造实施主体应当按照既有民用建筑节能改造技术规定组织验收。
依指定依据办理
-/
def check_847d4b1e5572_31 : Rule := ⟨.basis, "既有民用建筑节能改造完成后，节能改造实施主体", "按照既有民用建筑节能改造技术规定", "组织验收"⟩
theorem rule_847d4b1e5572_31 (e : Evidence) :
    review check_847d4b1e5572_31 e = .complete ↔ fulfilled check_847d4b1e5572_31 e :=
  complete_iff check_847d4b1e5572_31 e
example : tests check_847d4b1e5572_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第十四条（节选）　新建、改建、扩建停靠点，应当按照国家和省有关规定履行基本建设程序，
依指定依据办理
-/
def check_c5fc6d525c75_14 : Rule := ⟨.basis, "新建、改建、扩建停靠点，", "按照国家和省有关规定", "履行基本建设程序"⟩
theorem rule_c5fc6d525c75_14 (e : Evidence) :
    review check_c5fc6d525c75_14 e = .complete ↔ fulfilled check_c5fc6d525c75_14 e :=
  complete_iff check_c5fc6d525c75_14 e
example : tests check_c5fc6d525c75_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第三十六条（节选）　水上活动安全事故发生后，水上活动的经营者、管理者或者组织者应当立即采取必要的救助和处置措施，
立即办理
-/
def check_c5fc6d525c75_36 : Rule := ⟨.time, "水上活动安全事故发生后，水上活动的经营者、管理者或者组织者", "立即", "采取必要的救助和处置措施"⟩
theorem rule_c5fc6d525c75_36 (e : Evidence) :
    review check_c5fc6d525c75_36 e = .complete ↔ fulfilled check_c5fc6d525c75_36 e :=
  complete_iff check_c5fc6d525c75_36 e
example : tests check_c5fc6d525c75_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第八条（节选）　省级、市级河道的县级河湖长应当每年将流域内河湖长制工作向市级河湖长述职。
逐年办理
-/
def check_71edcb100373_8 : Rule := ⟨.period, "省级、市级河道的县级河湖长", "每年", "将流域内河湖长制工作向市级河湖长述职"⟩
theorem rule_71edcb100373_8 (e : Evidence) :
    review check_71edcb100373_8 e = .complete ↔ fulfilled check_71edcb100373_8 e :=
  complete_iff check_71edcb100373_8 e
example : tests check_71edcb100373_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第三十一条（节选）　清淤疏浚产生的底泥等疏浚料，应当按照有关规定实行无害化处理处置和资源化利用。
依指定依据办理
-/
def check_71edcb100373_31 : Rule := ⟨.basis, "清淤疏浚产生的底泥等疏浚料，", "按照有关规定", "实行无害化处理处置和资源化利用"⟩
theorem rule_71edcb100373_31 (e : Evidence) :
    review check_71edcb100373_31 e = .complete ↔ fulfilled check_71edcb100373_31 e :=
  complete_iff check_71edcb100373_31 e
example : tests check_71edcb100373_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第五条（节选）　建立健全政府购买法律援助服务机制，购买主体应当按照政府采购的有关规定确定提供法律援助的机构。
依指定依据办理
-/
def check_d8f27f9cc890_5 : Rule := ⟨.basis, "建立健全政府购买法律援助服务机制，购买主体", "按照政府采购的有关规定", "确定提供法律援助的机构"⟩
theorem rule_d8f27f9cc890_5 (e : Evidence) :
    review check_d8f27f9cc890_5 e = .complete ↔ fulfilled check_d8f27f9cc890_5 e :=
  complete_iff check_d8f27f9cc890_5 e
example : tests check_d8f27f9cc890_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第五条（节选）　市生态环境主管部门应当会同有关部门建立健全淳安特别生态功能区水生态系统保护体系，
会同办理
-/
def check_a1529ebaba4b_5 : Rule := ⟨.joint, "市生态环境主管部门", "会同有关部门", "建立健全淳安特别生态功能区水生态系统保护体系"⟩
theorem rule_a1529ebaba4b_5 (e : Evidence) :
    review check_a1529ebaba4b_5 e = .complete ↔ fulfilled check_a1529ebaba4b_5 e :=
  complete_iff check_a1529ebaba4b_5 e
example : tests check_a1529ebaba4b_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第二十九条（节选）　淳安县人民政府应当会同市有关部门建立淳安特别生态功能区公共服务设施建设规范体系，
会同办理
-/
def check_a1529ebaba4b_29 : Rule := ⟨.joint, "淳安县人民政府", "会同市有关部门", "建立淳安特别生态功能区公共服务设施建设规范体系"⟩
theorem rule_a1529ebaba4b_29 (e : Evidence) :
    review check_a1529ebaba4b_29 e = .complete ↔ fulfilled check_a1529ebaba4b_29 e :=
  complete_iff check_a1529ebaba4b_29 e
example : tests check_a1529ebaba4b_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第二十五条（节选）　市和区、县（市）林业主管部门应当会同有关部门组织湿地管护责任单位开展湿地有害生物监测和防治，
会同办理
-/
def check_c2bb5514f5c1_25 : Rule := ⟨.joint, "市和区、县（市）林业主管部门", "会同有关部门", "组织湿地管护责任单位开展湿地有害生物监测和防治"⟩
theorem rule_c2bb5514f5c1_25 (e : Evidence) :
    review check_c2bb5514f5c1_25 e = .complete ↔ fulfilled check_c2bb5514f5c1_25 e :=
  complete_iff check_c2bb5514f5c1_25 e
example : tests check_c2bb5514f5c1_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第十五条（节选）　管道燃气经营者应当按照有关规定对居民燃气用户的燃气设施以及燃气燃烧器具、用气设备、连接管免费进行安全检查；
依指定依据办理
-/
def check_3538b5e4481e_15 : Rule := ⟨.basis, "管道燃气经营者", "按照有关规定", "对居民燃气用户的燃气设施以及燃气燃烧器具、用气设备、连接管免费进行安全检查"⟩
theorem rule_3538b5e4481e_15 (e : Evidence) :
    review check_3538b5e4481e_15 e = .complete ↔ fulfilled check_3538b5e4481e_15 e :=
  complete_iff check_3538b5e4481e_15 e
example : tests check_3538b5e4481e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第十七条（节选）　燃气燃烧器具、用气设备安装在地下室、半地下室以及通风不良的场所的，燃气用户应当按照有关规定设置通风、燃气泄漏报警等安全设施。
依指定依据办理
-/
def check_3538b5e4481e_17 : Rule := ⟨.basis, "燃气燃烧器具、用气设备安装在地下室、半地下室以及通风不良的场所的，燃气用户", "按照有关规定", "设置通风、燃气泄漏报警等安全设施"⟩
theorem rule_3538b5e4481e_17 (e : Evidence) :
    review check_3538b5e4481e_17 e = .complete ↔ fulfilled check_3538b5e4481e_17 e :=
  complete_iff check_3538b5e4481e_17 e
example : tests check_3538b5e4481e_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第二十七条（节选）　市生态环境主管部门应当会同绿化、公安等部门制定公共场所噪声控制导则，
会同办理
-/
def check_3c3f403e91cb_27 : Rule := ⟨.joint, "市生态环境主管部门", "会同绿化、公安等部门", "制定公共场所噪声控制导则"⟩
theorem rule_3c3f403e91cb_27 (e : Evidence) :
    review check_3c3f403e91cb_27 e = .complete ↔ fulfilled check_3c3f403e91cb_27 e :=
  complete_iff check_3c3f403e91cb_27 e
example : tests check_3c3f403e91cb_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第七条（节选）　生态环境主管部门应当会同有关部门对生态文明志愿服务活动进行指导，
会同办理
-/
def check_f0b4232fc984_7 : Rule := ⟨.joint, "生态环境主管部门", "会同有关部门", "对生态文明志愿服务活动进行指导"⟩
theorem rule_f0b4232fc984_7 (e : Evidence) :
    review check_f0b4232fc984_7 e = .complete ↔ fulfilled check_f0b4232fc984_7 e :=
  complete_iff check_f0b4232fc984_7 e
example : tests check_f0b4232fc984_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第十二条（节选）　规划和自然资源主管部门应当会同生态环境、发展和改革、农业农村、林业、水利等部门建立资源环境承载能力评价和结果应用机制。
会同办理
-/
def check_f0b4232fc984_12 : Rule := ⟨.joint, "规划和自然资源主管部门", "会同生态环境、发展和改革、农业农村、林业、水利等部门", "建立资源环境承载能力评价和结果应用机制"⟩
theorem rule_f0b4232fc984_12 (e : Evidence) :
    review check_f0b4232fc984_12 e = .complete ↔ fulfilled check_f0b4232fc984_12 e :=
  complete_iff check_f0b4232fc984_12 e
example : tests check_f0b4232fc984_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第十四条（节选）　可能导致区域环境质量下降、生态功能退化等对生态环境有重大影响的规划，编制单位应当及时开展环境影响跟踪评价，
及时办理
-/
def check_f0b4232fc984_14 : Rule := ⟨.time, "可能导致区域环境质量下降、生态功能退化等对生态环境有重大影响的规划，编制单位", "及时", "开展环境影响跟踪评价"⟩
theorem rule_f0b4232fc984_14 (e : Evidence) :
    review check_f0b4232fc984_14 e = .complete ↔ fulfilled check_f0b4232fc984_14 e :=
  complete_iff check_f0b4232fc984_14 e
example : tests check_f0b4232fc984_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第三十三条（节选）　市生态环境主管部门应当会同交通运输等部门建立活性炭集中收集再生体系，
会同办理
-/
def check_f0b4232fc984_33 : Rule := ⟨.joint, "市生态环境主管部门", "会同交通运输等部门", "建立活性炭集中收集再生体系"⟩
theorem rule_f0b4232fc984_33 (e : Evidence) :
    review check_f0b4232fc984_33 e = .complete ↔ fulfilled check_f0b4232fc984_33 e :=
  complete_iff check_f0b4232fc984_33 e
example : tests check_f0b4232fc984_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第三十九条（节选）　市生态环境主管部门应当会同有关部门建立新污染物环境调查监测制度，
会同办理
-/
def check_f0b4232fc984_39 : Rule := ⟨.joint, "市生态环境主管部门", "会同有关部门", "建立新污染物环境调查监测制度"⟩
theorem rule_f0b4232fc984_39 (e : Evidence) :
    review check_f0b4232fc984_39 e = .complete ↔ fulfilled check_f0b4232fc984_39 e :=
  complete_iff check_f0b4232fc984_39 e
example : tests check_f0b4232fc984_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第七十七条（节选）　市和区、县（市）人民政府、审判机关、检察机关应当每年向本级人民代表大会或者其常务委员会报告生态文明建设情况。
逐年办理
-/
def check_f0b4232fc984_77 : Rule := ⟨.period, "市和区、县（市）人民政府、审判机关、检察机关", "每年", "向本级人民代表大会或者其常务委员会报告生态文明建设情况"⟩
theorem rule_f0b4232fc984_77 (e : Evidence) :
    review check_f0b4232fc984_77 e = .complete ↔ fulfilled check_f0b4232fc984_77 e :=
  complete_iff check_f0b4232fc984_77 e
example : tests check_f0b4232fc984_77 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第三十六条（节选）　可回收物和有害垃圾应当定期定点收集，
周期办理
-/
def check_29d522835563_36 : Rule := ⟨.period, "可回收物和有害垃圾", "定期", "定点收集"⟩
theorem rule_29d522835563_36 (e : Evidence) :
    review check_29d522835563_36 e = .complete ↔ fulfilled check_29d522835563_36 e :=
  complete_iff check_29d522835563_36 e
example : tests check_29d522835563_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第四十三条（节选）　市司法行政部门应当会同其他有关部门组织开展行政裁决、行政复议、仲裁等业务培训，
会同办理
-/
def check_903ecd00d8eb_43 : Rule := ⟨.joint, "市司法行政部门", "会同其他有关部门", "组织开展行政裁决、行政复议、仲裁等业务培训"⟩
theorem rule_903ecd00d8eb_43 (e : Evidence) :
    review check_903ecd00d8eb_43 e = .complete ↔ fulfilled check_903ecd00d8eb_43 e :=
  complete_iff check_903ecd00d8eb_43 e
example : tests check_903ecd00d8eb_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第十二条（节选）　市和区、县（市）人民政府应当定期组织开展地理标志资源信息普查工作，
周期办理
-/
def check_4b9eec68d12d_12 : Rule := ⟨.period, "市和区、县（市）人民政府", "定期", "组织开展地理标志资源信息普查工作"⟩
theorem rule_4b9eec68d12d_12 (e : Evidence) :
    review check_4b9eec68d12d_12 e = .complete ↔ fulfilled check_4b9eec68d12d_12 e :=
  complete_iff check_4b9eec68d12d_12 e
example : tests check_4b9eec68d12d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第十四条（节选）　知识产权主管部门应当会同有关部门加强协调联动，
会同办理
-/
def check_4b9eec68d12d_14 : Rule := ⟨.joint, "知识产权主管部门", "会同有关部门", "加强协调联动"⟩
theorem rule_4b9eec68d12d_14 (e : Evidence) :
    review check_4b9eec68d12d_14 e = .complete ↔ fulfilled check_4b9eec68d12d_14 e :=
  complete_iff check_4b9eec68d12d_14 e
example : tests check_4b9eec68d12d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第十二条（节选）　市社会信用主管部门会同市行业领域信用管理部门共同编制市公共信用信息补充目录，补充目录草案应当向社会公开征求意见。
社会公开
-/
def check_0c87d3256e78_12 : Rule := ⟨.publicNotice, "市社会信用主管部门会同市行业领域信用管理部门共同编制市公共信用信息补充目录，补充目录草案", "向社会", "公开征求意见"⟩
theorem rule_0c87d3256e78_12 (e : Evidence) :
    review check_0c87d3256e78_12 e = .complete ↔ fulfilled check_0c87d3256e78_12 e :=
  complete_iff check_0c87d3256e78_12 e
example : tests check_0c87d3256e78_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二十一条（节选）　指标体系、评价模型、算法技术和行业信用评价等应当按照有关规定向社会公开。
依指定依据办理
-/
def check_0c87d3256e78_21 : Rule := ⟨.basis, "指标体系、评价模型、算法技术和行业信用评价等", "按照有关规定", "向社会公开"⟩
theorem rule_0c87d3256e78_21 (e : Evidence) :
    review check_0c87d3256e78_21 e = .complete ↔ fulfilled check_0c87d3256e78_21 e :=
  complete_iff check_0c87d3256e78_21 e
example : tests check_0c87d3256e78_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二十三条（节选）　拟列入补充清单的失信惩戒措施，存在较大分歧意见或者可能造成较大社会影响的，市社会信用主管部门应当会同市行业领域信用管理部门组织评估。
会同办理
-/
def check_0c87d3256e78_23 : Rule := ⟨.joint, "拟列入补充清单的失信惩戒措施，存在较大分歧意见或者可能造成较大社会影响的，市社会信用主管部门", "会同市行业领域信用管理部门", "组织评估"⟩
theorem rule_0c87d3256e78_23 (e : Evidence) :
    review check_0c87d3256e78_23 e = .complete ↔ fulfilled check_0c87d3256e78_23 e :=
  complete_iff check_0c87d3256e78_23 e
example : tests check_0c87d3256e78_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第三十二条（节选）　科普场馆、设施的管理者应当及时更新科普内容，
及时办理
-/
def check_beb278225c00_32 : Rule := ⟨.time, "科普场馆、设施的管理者", "及时", "更新科普内容"⟩
theorem rule_beb278225c00_32 (e : Evidence) :
    review check_beb278225c00_32 e = .complete ↔ fulfilled check_beb278225c00_32 e :=
  complete_iff check_beb278225c00_32 e
example : tests check_beb278225c00_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第六条（节选）　科技行政部门应当会同有关部门根据经济建设、社会发展和科学技术发展需要，
会同办理
-/
def check_36a13ff6c870_6 : Rule := ⟨.joint, "科技行政部门", "会同有关部门", "根据经济建设、社会发展和科学技术发展需要"⟩
theorem rule_36a13ff6c870_6 (e : Evidence) :
    review check_36a13ff6c870_6 e = .complete ↔ fulfilled check_36a13ff6c870_6 e :=
  complete_iff check_36a13ff6c870_6 e
example : tests check_36a13ff6c870_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第八条（节选）　科技行政部门应当会同有关部门组织本级高新技术企业的培育和认定。
会同办理
-/
def check_36a13ff6c870_8 : Rule := ⟨.joint, "科技行政部门", "会同有关部门", "组织本级高新技术企业的培育和认定"⟩
theorem rule_36a13ff6c870_8 (e : Evidence) :
    review check_36a13ff6c870_8 e = .complete ↔ fulfilled check_36a13ff6c870_8 e :=
  complete_iff check_36a13ff6c870_8 e
example : tests check_36a13ff6c870_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第三十三条（节选）　有关部门应当如实提供统计数据。
如实提供
-/
def check_36a13ff6c870_33 : Rule := ⟨.truthful, "有关部门", "如实", "提供统计数据"⟩
theorem rule_36a13ff6c870_33 (e : Evidence) :
    review check_36a13ff6c870_33 e = .complete ↔ fulfilled check_36a13ff6c870_33 e :=
  complete_iff check_36a13ff6c870_33 e
example : tests check_36a13ff6c870_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第二十五条（节选）　千岛湖配水工程建设管理单位应当定期检查工程运行状况，
周期办理
-/
def check_85b8c9d86de7_25 : Rule := ⟨.period, "千岛湖配水工程建设管理单位", "定期", "检查工程运行状况"⟩
theorem rule_85b8c9d86de7_25 (e : Evidence) :
    review check_85b8c9d86de7_25 e = .complete ↔ fulfilled check_85b8c9d86de7_25 e :=
  complete_iff check_85b8c9d86de7_25 e
example : tests check_85b8c9d86de7_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第十二条（节选）　康复机构应当按照有关规定进行登记，
依指定依据办理
-/
def check_75bf4d77c42c_12 : Rule := ⟨.basis, "康复机构", "按照有关规定", "进行登记"⟩
theorem rule_75bf4d77c42c_12 (e : Evidence) :
    review check_75bf4d77c42c_12 e = .complete ↔ fulfilled check_75bf4d77c42c_12 e :=
  complete_iff check_75bf4d77c42c_12 e
example : tests check_75bf4d77c42c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第三十一条（节选）　需要精神障碍患者参与医学科研活动或者接受新药、新治疗方法的临床试用时，医疗机构或者科研机构应当按照有关规定办理相关手续，
依指定依据办理
-/
def check_75bf4d77c42c_31 : Rule := ⟨.basis, "需要精神障碍患者参与医学科研活动或者接受新药、新治疗方法的临床试用时，医疗机构或者科研机构", "按照有关规定", "办理相关手续"⟩
theorem rule_75bf4d77c42c_31 (e : Evidence) :
    review check_75bf4d77c42c_31 e = .complete ↔ fulfilled check_75bf4d77c42c_31 e :=
  complete_iff check_75bf4d77c42c_31 e
example : tests check_75bf4d77c42c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第十六条（节选）　湘湖度假区内已有的生产、生活污水未纳入城市污水集中处理排放系统的，度假区管委会应当会同有关部门制定整改计划，
会同办理
-/
def check_88206e577cde_16 : Rule := ⟨.joint, "湘湖度假区内已有的生产、生活污水未纳入城市污水集中处理排放系统的，度假区管委会", "会同有关部门", "制定整改计划"⟩
theorem rule_88206e577cde_16 (e : Evidence) :
    review check_88206e577cde_16 e = .complete ↔ fulfilled check_88206e577cde_16 e :=
  complete_iff check_88206e577cde_16 e
example : tests check_88206e577cde_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第十四条（节选）　街道居民议事会成员应当按时参加街道居民议事会会议，
按时办理
-/
def check_5cd558f4c739_14 : Rule := ⟨.time, "街道居民议事会成员", "按时", "参加街道居民议事会会议"⟩
theorem rule_5cd558f4c739_14 (e : Evidence) :
    review check_5cd558f4c739_14 e = .complete ↔ fulfilled check_5cd558f4c739_14 e :=
  complete_iff check_5cd558f4c739_14 e
example : tests check_5cd558f4c739_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第九条（节选）　具备城市供水条件的单位和个人应当立即封闭、停止使用原使用的深井、集水井。
立即办理
-/
def check_e397102dc86f_9 : Rule := ⟨.time, "具备城市供水条件的单位和个人", "立即", "封闭、停止使用原使用的深井、集水井"⟩
theorem rule_e397102dc86f_9 (e : Evidence) :
    review check_e397102dc86f_9 e = .complete ↔ fulfilled check_e397102dc86f_9 e :=
  complete_iff check_e397102dc86f_9 e
example : tests check_e397102dc86f_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第二十八条（节选）　建设工程竣工后，施工单位应当及时清除施工时所筑的临时设施，
及时办理
-/
def check_e397102dc86f_28 : Rule := ⟨.time, "建设工程竣工后，施工单位", "及时", "清除施工时所筑的临时设施"⟩
theorem rule_e397102dc86f_28 (e : Evidence) :
    review check_e397102dc86f_28 e = .complete ↔ fulfilled check_e397102dc86f_28 e :=
  complete_iff check_e397102dc86f_28 e
example : tests check_e397102dc86f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第二十二条（节选）　道路或者道路设施设置不合理，易导致交通拥堵或者事故的，公安机关交通管理部门应当及时提出建议，
及时办理
-/
def check_77762c64847f_22 : Rule := ⟨.time, "道路或者道路设施设置不合理，易导致交通拥堵或者事故的，公安机关交通管理部门", "及时", "提出建议"⟩
theorem rule_77762c64847f_22 (e : Evidence) :
    review check_77762c64847f_22 e = .complete ↔ fulfilled check_77762c64847f_22 e :=
  complete_iff check_77762c64847f_22 e
example : tests check_77762c64847f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第二十三条（节选）　道路两侧及隔离带上设置的管线、照明设施或者种植的植物出现损坏、照明不足、遮挡交通信号灯、交通标志等影响道路交通安全情形的，交通运输、建设、城市管理、电力、绿化、通讯等部门及道路养护管理单位应当及时进行修复或者排除。
及时办理
-/
def check_77762c64847f_23 : Rule := ⟨.time, "道路两侧及隔离带上设置的管线、照明设施或者种植的植物出现损坏、照明不足、遮挡交通信号灯、交通标志等影响道路交通安全情形的，交通运输、建设、城市管理、电力、绿化、通讯等部门及道路养护管理单位", "及时", "进行修复或者排除"⟩
theorem rule_77762c64847f_23 (e : Evidence) :
    review check_77762c64847f_23 e = .complete ↔ fulfilled check_77762c64847f_23 e :=
  complete_iff check_77762c64847f_23 e
example : tests check_77762c64847f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第四十三条（节选）　遇有突发事件应急预案所规定的情形发生时，各有关部门应当立即启动应急预案，
立即办理
-/
def check_77762c64847f_43 : Rule := ⟨.time, "遇有突发事件应急预案所规定的情形发生时，各有关部门", "立即", "启动应急预案"⟩
theorem rule_77762c64847f_43 (e : Evidence) :
    review check_77762c64847f_43 e = .complete ↔ fulfilled check_77762c64847f_43 e :=
  complete_iff check_77762c64847f_43 e
example : tests check_77762c64847f_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第十一条（节选）　犬在户外排泄粪便的，携犬人应当立即予以清除；
立即办理
-/
def check_f08faaa45063_11 : Rule := ⟨.time, "犬在户外排泄粪便的，携犬人", "立即", "予以清除"⟩
theorem rule_f08faaa45063_11 (e : Evidence) :
    review check_f08faaa45063_11 e = .complete ↔ fulfilled check_f08faaa45063_11 e :=
  complete_iff check_f08faaa45063_11 e
example : tests check_f08faaa45063_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第十七条（节选）　生态环境主管部门应当会同城乡建设、交通运输、规划和自然资源、农业农村、林业、水行政、城市绿化等部门对非道路移动机械大气污染物排放状况、排放控制系统运行情况进行监督检查，
会同办理
-/
def check_3e7d1a287ad5_17 : Rule := ⟨.joint, "生态环境主管部门", "会同城乡建设、交通运输、规划和自然资源、农业农村、林业、水行政、城市绿化等部门", "对非道路移动机械大气污染物排放状况、排放控制系统运行情况进行监督检查"⟩
theorem rule_3e7d1a287ad5_17 (e : Evidence) :
    review check_3e7d1a287ad5_17 e = .complete ↔ fulfilled check_3e7d1a287ad5_17 e :=
  complete_iff check_3e7d1a287ad5_17 e
example : tests check_3e7d1a287ad5_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第十五条（节选）　公安机关接到正在遭受家庭暴力受害人的报警求助，应当及时出警予以制止，
及时办理
-/
def check_2b9df8162897_15 : Rule := ⟨.time, "公安机关接到正在遭受家庭暴力受害人的报警求助，", "及时", "出警予以制止"⟩
theorem rule_2b9df8162897_15 (e : Evidence) :
    review check_2b9df8162897_15 e = .complete ↔ fulfilled check_2b9df8162897_15 e :=
  complete_iff check_2b9df8162897_15 e
example : tests check_2b9df8162897_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第二十一条（节选）　符合条件的杭州老字号技艺、工艺，应当依照《中华人民共和国非物质文化遗产法》《浙江省非物质文化遗产保护条例》等法律、法规的规定予以保护、保存。
依指定依据办理
-/
def check_c161619ed6b6_21 : Rule := ⟨.basis, "符合条件的杭州老字号技艺、工艺，", "依照《中华人民共和国非物质文化遗产法》《浙江省非物质文化遗产保护条例》等法律、法规的规定", "予以保护、保存"⟩
theorem rule_c161619ed6b6_21 (e : Evidence) :
    review check_c161619ed6b6_21 e = .complete ↔ fulfilled check_c161619ed6b6_21 e :=
  complete_iff check_c161619ed6b6_21 e
example : tests check_c161619ed6b6_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第三十八条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_c7039608f55f_38 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_c7039608f55f_38 (e : Evidence) :
    review check_c7039608f55f_38 e = .complete ↔ fulfilled check_c7039608f55f_38 e :=
  complete_iff check_c7039608f55f_38 e
example : tests check_c7039608f55f_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第十七条（节选）　建设活动结束后，应当及时清理场地，
及时办理
-/
def check_4a4ad3f009f2_17 : Rule := ⟨.time, "建设活动结束后，", "及时", "清理场地"⟩
theorem rule_4a4ad3f009f2_17 (e : Evidence) :
    review check_4a4ad3f009f2_17 e = .complete ↔ fulfilled check_4a4ad3f009f2_17 e :=
  complete_iff check_4a4ad3f009f2_17 e
example : tests check_4a4ad3f009f2_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第七条（节选）　制定机关应当及时答复或者作出相关决定。
及时办理
-/
def check_00a0a3d1088b_7 : Rule := ⟨.time, "制定机关", "及时", "答复或者作出相关决定"⟩
theorem rule_00a0a3d1088b_7 (e : Evidence) :
    review check_00a0a3d1088b_7 e = .complete ↔ fulfilled check_00a0a3d1088b_7 e :=
  complete_iff check_00a0a3d1088b_7 e
example : tests check_00a0a3d1088b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第十一条（节选）　制定机关应当及时答复或者依法作出相关决定。
及时办理
-/
def check_d85438399aa2_11 : Rule := ⟨.time, "制定机关", "及时", "答复或者依法作出相关决定"⟩
theorem rule_d85438399aa2_11 (e : Evidence) :
    review check_d85438399aa2_11 e = .complete ↔ fulfilled check_d85438399aa2_11 e :=
  complete_iff check_d85438399aa2_11 e
example : tests check_d85438399aa2_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第三十条（节选）　高新区管委会应当会同有关部门制定和完善人才服务具体措施，
会同办理
-/
def check_d85438399aa2_30 : Rule := ⟨.joint, "高新区管委会", "会同有关部门", "制定和完善人才服务具体措施"⟩
theorem rule_d85438399aa2_30 (e : Evidence) :
    review check_d85438399aa2_30 e = .complete ↔ fulfilled check_d85438399aa2_30 e :=
  complete_iff check_d85438399aa2_30 e
example : tests check_d85438399aa2_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第二十四条（节选）　天目山保护区的景区经营者应当会同有关单位开展旅游基础设施建设，
会同办理
-/
def check_8ae7a8bb0dd5_24 : Rule := ⟨.joint, "天目山保护区的景区经营者", "会同有关单位", "开展旅游基础设施建设"⟩
theorem rule_8ae7a8bb0dd5_24 (e : Evidence) :
    review check_8ae7a8bb0dd5_24 e = .complete ↔ fulfilled check_8ae7a8bb0dd5_24 e :=
  complete_iff check_8ae7a8bb0dd5_24 e
example : tests check_8ae7a8bb0dd5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
