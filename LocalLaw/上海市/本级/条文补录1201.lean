import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第十四条（节选）　市口岸服务部门应当及时牵头办理临时接靠手续，
及时办理
-/
def check_762eb46939fe_14 : Rule := ⟨.time, "市口岸服务部门", "及时", "牵头办理临时接靠手续"⟩
theorem rule_762eb46939fe_14 (e : Evidence) :
    review check_762eb46939fe_14 e = .complete ↔ fulfilled check_762eb46939fe_14 e :=
  complete_iff check_762eb46939fe_14 e
example : tests check_762eb46939fe_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第十八条（节选）　对影响通关效率和涉及通关模式创新的重大问题，市口岸服务部门应当会同相关单位提出解决方案，
会同办理
-/
def check_762eb46939fe_18 : Rule := ⟨.joint, "对影响通关效率和涉及通关模式创新的重大问题，市口岸服务部门", "会同相关单位", "提出解决方案"⟩
theorem rule_762eb46939fe_18 (e : Evidence) :
    review check_762eb46939fe_18 e = .complete ↔ fulfilled check_762eb46939fe_18 e :=
  complete_iff check_762eb46939fe_18 e
example : tests check_762eb46939fe_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第十七条（节选）　举办中医医疗机构，应当按照国家和本市有关规定办理相关审批手续，
依指定依据办理
-/
def check_081afdb5775d_17 : Rule := ⟨.basis, "举办中医医疗机构，", "按照国家和本市有关规定", "办理相关审批手续"⟩
theorem rule_081afdb5775d_17 (e : Evidence) :
    review check_081afdb5775d_17 e = .complete ↔ fulfilled check_081afdb5775d_17 e :=
  complete_iff check_081afdb5775d_17 e
example : tests check_081afdb5775d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第二十五条（节选）　市渔业行政主管部门应当每年制定中华鲟保护管理检查计划，
逐年办理
-/
def check_33c7f98e845e_25 : Rule := ⟨.period, "市渔业行政主管部门", "每年", "制定中华鲟保护管理检查计划"⟩
theorem rule_33c7f98e845e_25 (e : Evidence) :
    review check_33c7f98e845e_25 e = .complete ↔ fulfilled check_33c7f98e845e_25 e :=
  complete_iff check_33c7f98e845e_25 e
example : tests check_33c7f98e845e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第十三条（节选）　校外实践教育场所的行业主管部门应当会同教育、公安、应急管理等部门指导监督校外实践教育场所落实安全管理责任，
会同办理
-/
def check_528fa7c693c3_13 : Rule := ⟨.joint, "校外实践教育场所的行业主管部门", "会同教育、公安、应急管理等部门", "指导监督校外实践教育场所落实安全管理责任"⟩
theorem rule_528fa7c693c3_13 (e : Evidence) :
    review check_528fa7c693c3_13 e = .complete ↔ fulfilled check_528fa7c693c3_13 e :=
  complete_iff check_528fa7c693c3_13 e
example : tests check_528fa7c693c3_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第二十二条（节选）　农业农村部门应当会同规划资源等部门制定和完善扶持种业发展政策措施，
会同办理
-/
def check_94f4eb59eabd_22 : Rule := ⟨.joint, "农业农村部门", "会同规划资源等部门", "制定和完善扶持种业发展政策措施"⟩
theorem rule_94f4eb59eabd_22 (e : Evidence) :
    review check_94f4eb59eabd_22 e = .complete ↔ fulfilled check_94f4eb59eabd_22 e :=
  complete_iff check_94f4eb59eabd_22 e
example : tests check_94f4eb59eabd_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第六条（节选）　对举报属实和协助查处违反产品质量法律、法规行为有功的单位和个人，有关部门应当按照国家和本市有关规定给予奖励。
依指定依据办理
-/
def check_2515c7d45b79_6 : Rule := ⟨.basis, "对举报属实和协助查处违反产品质量法律、法规行为有功的单位和个人，有关部门", "按照国家和本市有关规定", "给予奖励"⟩
theorem rule_2515c7d45b79_6 (e : Evidence) :
    review check_2515c7d45b79_6 e = .complete ↔ fulfilled check_2515c7d45b79_6 e :=
  complete_iff check_2515c7d45b79_6 e
example : tests check_2515c7d45b79_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第十八条（节选）　确认产品存在缺陷的，生产者应当及时采取警示、召回等补救措施，
及时办理
-/
def check_2515c7d45b79_18 : Rule := ⟨.time, "确认产品存在缺陷的，生产者", "及时", "采取警示、召回等补救措施"⟩
theorem rule_2515c7d45b79_18 (e : Evidence) :
    review check_2515c7d45b79_18 e = .complete ↔ fulfilled check_2515c7d45b79_18 e :=
  complete_iff check_2515c7d45b79_18 e
example : tests check_2515c7d45b79_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第三十条（节选）　医疗卫生机构应当定期向所在地的卫生健康部门报告新生儿出生、死亡的个案信息和终止妊娠的统计信息。
周期办理
-/
def check_638d23623fa4_30 : Rule := ⟨.period, "医疗卫生机构", "定期", "向所在地的卫生健康部门报告新生儿出生、死亡的个案信息和终止妊娠的统计信息"⟩
theorem rule_638d23623fa4_30 (e : Evidence) :
    review check_638d23623fa4_30 e = .complete ↔ fulfilled check_638d23623fa4_30 e :=
  complete_iff check_638d23623fa4_30 e
example : tests check_638d23623fa4_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第八条（节选）　专门委员会成员出缺时应当及时进行增补。
及时办理
-/
def check_67e45eb19923_8 : Rule := ⟨.time, "专门委员会成员出缺时", "及时", "进行增补"⟩
theorem rule_67e45eb19923_8 (e : Evidence) :
    review check_67e45eb19923_8 e = .complete ↔ fulfilled check_67e45eb19923_8 e :=
  complete_iff check_67e45eb19923_8 e
example : tests check_67e45eb19923_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第二十条（节选）　区和乡镇行政区域内关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重要工作的推进情况、重要政策的调整情况、重要改革方案以及重大突发事件等有关情况，有关国家机关应当及时向区人民代表大会及其常务委员会或者乡镇人民代表大会及其主席团报告并听取意见，
及时办理
-/
def check_e21a86e8a194_20 : Rule := ⟨.time, "区和乡镇行政区域内关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重要工作的推进情况、重要政策的调整情况、重要改革方案以及重大突发事件等有关情况，有关国家机关", "及时", "向区人民代表大会及其常务委员会或者乡镇人民代表大会及其主席团报告并听取意见"⟩
theorem rule_e21a86e8a194_20 (e : Evidence) :
    review check_e21a86e8a194_20 e = .complete ↔ fulfilled check_e21a86e8a194_20 e :=
  complete_iff check_e21a86e8a194_20 e
example : tests check_e21a86e8a194_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第三十五条（节选）　规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，有关制定机关应当及时修改或者废止。
及时办理
-/
def check_5b5b877011dc_35 : Rule := ⟨.time, "规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，有关制定机关", "及时", "修改或者废止"⟩
theorem rule_5b5b877011dc_35 (e : Evidence) :
    review check_5b5b877011dc_35 e = .complete ↔ fulfilled check_5b5b877011dc_35 e :=
  complete_iff check_5b5b877011dc_35 e
example : tests check_5b5b877011dc_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第三十七条（节选）　规范性文件审查工作结束后，有关审查研究资料应当及时归档保存。
及时办理
-/
def check_5b5b877011dc_37 : Rule := ⟨.time, "规范性文件审查工作结束后，有关审查研究资料", "及时", "归档保存"⟩
theorem rule_5b5b877011dc_37 (e : Evidence) :
    review check_5b5b877011dc_37 e = .complete ↔ fulfilled check_5b5b877011dc_37 e :=
  complete_iff check_5b5b877011dc_37 e
example : tests check_5b5b877011dc_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第三十八条（节选）　法工委应当每年向市人大常委会报告开展规范性文件备案审查工作的情况，
逐年办理
-/
def check_5b5b877011dc_38 : Rule := ⟨.period, "法工委", "每年", "向市人大常委会报告开展规范性文件备案审查工作的情况"⟩
theorem rule_5b5b877011dc_38 (e : Evidence) :
    review check_5b5b877011dc_38 e = .complete ↔ fulfilled check_5b5b877011dc_38 e :=
  complete_iff check_5b5b877011dc_38 e
example : tests check_5b5b877011dc_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十五条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_38835c5162f5_35 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_38835c5162f5_35 (e : Evidence) :
    review check_38835c5162f5_35 e = .complete ↔ fulfilled check_38835c5162f5_35 e :=
  complete_iff check_38835c5162f5_35 e
example : tests check_38835c5162f5_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二十三条（节选）　大会秘书处应当及时了解旁听市民对会议议题及会议组织工作的意见建议，
及时办理
-/
def check_7de648ef3620_23 : Rule := ⟨.time, "大会秘书处", "及时", "了解旁听市民对会议议题及会议组织工作的意见建议"⟩
theorem rule_7de648ef3620_23 (e : Evidence) :
    review check_7de648ef3620_23 e = .complete ↔ fulfilled check_7de648ef3620_23 e :=
  complete_iff check_7de648ef3620_23 e
example : tests check_7de648ef3620_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第四十四条（节选）　各代表团和有关的专门委员会的审查意见应当及时印发代表。
及时办理
-/
def check_7de648ef3620_44 : Rule := ⟨.time, "各代表团和有关的专门委员会的审查意见", "及时", "印发代表"⟩
theorem rule_7de648ef3620_44 (e : Evidence) :
    review check_7de648ef3620_44 e = .complete ↔ fulfilled check_7de648ef3620_44 e :=
  complete_iff check_7de648ef3620_44 e
example : tests check_7de648ef3620_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第四十五条（节选）　本市国民经济和社会发展计划、市本级预算经市人民代表大会批准后，在执行中需要作部分变更的，市人民政府必须及时将变更方案提请市人民代表大会常务委员会审查、批准。
及时办理
-/
def check_7de648ef3620_45 : Rule := ⟨.time, "本市国民经济和社会发展计划、市本级预算经市人民代表大会批准后，在执行中需要作部分变更的，市人民政府", "及时", "将变更方案提请市人民代表大会常务委员会审查、批准"⟩
theorem rule_7de648ef3620_45 (e : Evidence) :
    review check_7de648ef3620_45 e = .complete ↔ fulfilled check_7de648ef3620_45 e :=
  complete_iff check_7de648ef3620_45 e
example : tests check_7de648ef3620_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十六条（节选）　以上行政措施的实施和解除，应当及时向社会公布。
及时办理
-/
def check_af5ba4684db7_16 : Rule := ⟨.time, "以上行政措施的实施和解除，", "及时", "向社会公布"⟩
theorem rule_af5ba4684db7_16 (e : Evidence) :
    review check_af5ba4684db7_16 e = .complete ↔ fulfilled check_af5ba4684db7_16 e :=
  complete_iff check_af5ba4684db7_16 e
example : tests check_af5ba4684db7_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七十二条（节选）　市场监管领域各有关部门应当及时通过国家企业信用信息公示系统等平台向社会公开抽查情况及查处结果。
及时办理
-/
def check_9f983cac7d49_72 : Rule := ⟨.time, "市场监管领域各有关部门", "及时", "通过国家企业信用信息公示系统等平台向社会公开抽查情况及查处结果"⟩
theorem rule_9f983cac7d49_72 (e : Evidence) :
    review check_9f983cac7d49_72 e = .complete ↔ fulfilled check_9f983cac7d49_72 e :=
  complete_iff check_9f983cac7d49_72 e
example : tests check_9f983cac7d49_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第二十一条（节选）　商务部门应当会同公安、消防、绿化市容、规划资源等部门加强业务协同办理，
会同办理
-/
def check_56181f5cf451_21 : Rule := ⟨.joint, "商务部门", "会同公安、消防、绿化市容、规划资源等部门", "加强业务协同办理"⟩
theorem rule_56181f5cf451_21 (e : Evidence) :
    review check_56181f5cf451_21 e = .complete ↔ fulfilled check_56181f5cf451_21 e :=
  complete_iff check_56181f5cf451_21 e
example : tests check_56181f5cf451_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第四十八条（节选）　市房屋行政管理部门应当定期发布住宅小区物业服务标准。
周期办理
-/
def check_8951bc663b8b_48 : Rule := ⟨.period, "市房屋行政管理部门", "定期", "发布住宅小区物业服务标准"⟩
theorem rule_8951bc663b8b_48 (e : Evidence) :
    review check_8951bc663b8b_48 e = .complete ↔ fulfilled check_8951bc663b8b_48 e :=
  complete_iff check_8951bc663b8b_48 e
example : tests check_8951bc663b8b_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七十四条（节选）　物业存在房屋结构安全隐患或者被鉴定为危险房屋，可能危及公共利益或者他人合法权益时，责任人应当及时维修养护，
及时办理
-/
def check_8951bc663b8b_74 : Rule := ⟨.time, "物业存在房屋结构安全隐患或者被鉴定为危险房屋，可能危及公共利益或者他人合法权益时，责任人", "及时", "维修养护"⟩
theorem rule_8951bc663b8b_74 (e : Evidence) :
    review check_8951bc663b8b_74 e = .complete ↔ fulfilled check_8951bc663b8b_74 e :=
  complete_iff check_8951bc663b8b_74 e
example : tests check_8951bc663b8b_74 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第二十八条（节选）　住房租赁企业、房地产经纪机构在订立住房租赁合同或者房地产经纪合同前，应当如实说明房屋状况，
如实提供
-/
def check_c9246deba8e8_28 : Rule := ⟨.truthful, "住房租赁企业、房地产经纪机构在订立住房租赁合同或者房地产经纪合同前，", "如实", "说明房屋状况"⟩
theorem rule_c9246deba8e8_28 (e : Evidence) :
    review check_c9246deba8e8_28 e = .complete ↔ fulfilled check_c9246deba8e8_28 e :=
  complete_iff check_c9246deba8e8_28 e
example : tests check_c9246deba8e8_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第十三条（节选）　市、区环境保护部门应当会同市水务局和同级城市规划、建设、卫生等部门按照国家规定的标准，
会同办理
-/
def check_40a5d7374c2c_13 : Rule := ⟨.joint, "市、区环境保护部门", "会同市水务局和同级城市规划、建设、卫生等部门", "按照国家规定的标准"⟩
theorem rule_40a5d7374c2c_13 (e : Evidence) :
    review check_40a5d7374c2c_13 e = .complete ↔ fulfilled check_40a5d7374c2c_13 e :=
  complete_iff check_40a5d7374c2c_13 e
example : tests check_40a5d7374c2c_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第三十四条（节选）　市水务局应当会同市市场监管部门对供水设备、供水管材和用水器具的开发和使用进行监督。
会同办理
-/
def check_40a5d7374c2c_34 : Rule := ⟨.joint, "市水务局", "会同市市场监管部门", "对供水设备、供水管材和用水器具的开发和使用进行监督"⟩
theorem rule_40a5d7374c2c_34 (e : Evidence) :
    review check_40a5d7374c2c_34 e = .complete ↔ fulfilled check_40a5d7374c2c_34 e :=
  complete_iff check_40a5d7374c2c_34 e
example : tests check_40a5d7374c2c_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第十五条（节选）　市农业农村部门应当会同市人才、人力资源社会保障、科技等部门编制农业重点领域的科技人才开发目录，
会同办理
-/
def check_1c694a87be53_15 : Rule := ⟨.joint, "市农业农村部门", "会同市人才、人力资源社会保障、科技等部门", "编制农业重点领域的科技人才开发目录"⟩
theorem rule_1c694a87be53_15 (e : Evidence) :
    review check_1c694a87be53_15 e = .complete ↔ fulfilled check_1c694a87be53_15 e :=
  complete_iff check_1c694a87be53_15 e
example : tests check_1c694a87be53_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五条（节选）　对可能引发社会安全事件的矛盾纠纷，各级人民政府及其有关部门、街道办事处、居（村）民委员会和有关单位应当及时依法处理，
及时办理
-/
def check_6fc2556db1f8_5 : Rule := ⟨.time, "对可能引发社会安全事件的矛盾纠纷，各级人民政府及其有关部门、街道办事处、居（村）民委员会和有关单位", "及时", "依法处理"⟩
theorem rule_6fc2556db1f8_5 (e : Evidence) :
    review check_6fc2556db1f8_5 e = .complete ↔ fulfilled check_6fc2556db1f8_5 e :=
  complete_iff check_6fc2556db1f8_5 e
example : tests check_6fc2556db1f8_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第七十条（节选）　接到投诉、举报的部门或者行业协会应当及时依法核实处理。
及时办理
-/
def check_6fc2556db1f8_70 : Rule := ⟨.time, "接到投诉、举报的部门或者行业协会", "及时", "依法核实处理"⟩
theorem rule_6fc2556db1f8_70 (e : Evidence) :
    review check_6fc2556db1f8_70 e = .complete ↔ fulfilled check_6fc2556db1f8_70 e :=
  complete_iff check_6fc2556db1f8_70 e
example : tests check_6fc2556db1f8_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第九条（节选）　对申请以本市财政资金出资购置、建设大型科学仪器设施的，科技行政管理部门应当会同有关部门组织专家就其必要性进行评议，
会同办理
-/
def check_3530722c2e52_9 : Rule := ⟨.joint, "对申请以本市财政资金出资购置、建设大型科学仪器设施的，科技行政管理部门", "会同有关部门", "组织专家就其必要性进行评议"⟩
theorem rule_3530722c2e52_9 (e : Evidence) :
    review check_3530722c2e52_9 e = .complete ↔ fulfilled check_3530722c2e52_9 e :=
  complete_iff check_3530722c2e52_9 e
example : tests check_3530722c2e52_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三十条（节选）　市人力资源社会保障部门应当会同市科技、教育等部门建立有利于促进科技成果转化的专业技术职称评审体系，
会同办理
-/
def check_b064a02fb8d5_30 : Rule := ⟨.joint, "市人力资源社会保障部门", "会同市科技、教育等部门", "建立有利于促进科技成果转化的专业技术职称评审体系"⟩
theorem rule_b064a02fb8d5_30 (e : Evidence) :
    review check_b064a02fb8d5_30 e = .complete ↔ fulfilled check_b064a02fb8d5_30 e :=
  complete_iff check_b064a02fb8d5_30 e
example : tests check_b064a02fb8d5_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六条（节选）　相关工作机构应当定期向商务区管委会报送工作推进情况。
周期办理
-/
def check_303415c401bf_6 : Rule := ⟨.period, "相关工作机构", "定期", "向商务区管委会报送工作推进情况"⟩
theorem rule_303415c401bf_6 (e : Evidence) :
    review check_303415c401bf_6 e = .complete ↔ fulfilled check_303415c401bf_6 e :=
  complete_iff check_303415c401bf_6 e
example : tests check_303415c401bf_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十三条（节选）　商务区管委会应当会同四区人民政府统筹编制商务区五年发展规划。
会同办理
-/
def check_303415c401bf_13 : Rule := ⟨.joint, "商务区管委会", "会同四区人民政府", "统筹编制商务区五年发展规划"⟩
theorem rule_303415c401bf_13 (e : Evidence) :
    review check_303415c401bf_13 e = .complete ↔ fulfilled check_303415c401bf_13 e :=
  complete_iff check_303415c401bf_13 e
example : tests check_303415c401bf_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第四十六条（节选）　商务区管委会应当会同市交通部门组织协调虹桥综合交通枢纽内交通设施管理。
会同办理
-/
def check_303415c401bf_46 : Rule := ⟨.joint, "商务区管委会", "会同市交通部门", "组织协调虹桥综合交通枢纽内交通设施管理"⟩
theorem rule_303415c401bf_46 (e : Evidence) :
    review check_303415c401bf_46 e = .complete ↔ fulfilled check_303415c401bf_46 e :=
  complete_iff check_303415c401bf_46 e
example : tests check_303415c401bf_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第十八条（节选）　经济信息化部门应当会同有关部门统筹产业资源和配套政策，
会同办理
-/
def check_233745c2c5d5_18 : Rule := ⟨.joint, "经济信息化部门", "会同有关部门", "统筹产业资源和配套政策"⟩
theorem rule_233745c2c5d5_18 (e : Evidence) :
    review check_233745c2c5d5_18 e = .complete ↔ fulfilled check_233745c2c5d5_18 e :=
  complete_iff check_233745c2c5d5_18 e
example : tests check_233745c2c5d5_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第二十条（节选）　邮轮公司、港口经营人应当按照法律规定报送相关信息。
依指定依据办理
-/
def check_233745c2c5d5_20 : Rule := ⟨.basis, "邮轮公司、港口经营人", "按照法律规定", "报送相关信息"⟩
theorem rule_233745c2c5d5_20 (e : Evidence) :
    review check_233745c2c5d5_20 e = .complete ↔ fulfilled check_233745c2c5d5_20 e :=
  complete_iff check_233745c2c5d5_20 e
example : tests check_233745c2c5d5_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十六条（节选）　获悉公共卫生事件信息的单位和个人，应当立即向所在地人民政府、卫生健康部门或者疾控机构报告，
立即办理
-/
def check_ebc060a6c84f_36 : Rule := ⟨.time, "获悉公共卫生事件信息的单位和个人，", "立即", "向所在地人民政府、卫生健康部门或者疾控机构报告"⟩
theorem rule_ebc060a6c84f_36 (e : Evidence) :
    review check_ebc060a6c84f_36 e = .complete ↔ fulfilled check_ebc060a6c84f_36 e :=
  complete_iff check_ebc060a6c84f_36 e
example : tests check_ebc060a6c84f_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十八条（节选）　有事实证明不可能发生公共卫生事件或者危险已经解除的，应当立即宣布解除警报，
立即办理
-/
def check_ebc060a6c84f_38 : Rule := ⟨.time, "有事实证明不可能发生公共卫生事件或者危险已经解除的，", "立即", "宣布解除警报"⟩
theorem rule_ebc060a6c84f_38 (e : Evidence) :
    review check_ebc060a6c84f_38 e = .complete ↔ fulfilled check_ebc060a6c84f_38 e :=
  complete_iff check_ebc060a6c84f_38 e
example : tests check_ebc060a6c84f_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第五十四条（节选）　医疗废物集中处置单位应当及时收集、运输和处置医疗废物。
及时办理
-/
def check_ebc060a6c84f_54 : Rule := ⟨.time, "医疗废物集中处置单位", "及时", "收集、运输和处置医疗废物"⟩
theorem rule_ebc060a6c84f_54 (e : Evidence) :
    review check_ebc060a6c84f_54 e = .complete ↔ fulfilled check_ebc060a6c84f_54 e :=
  complete_iff check_ebc060a6c84f_54 e
example : tests check_ebc060a6c84f_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第六十八条（节选）　应急储备物资不足时，市人民政府及其有关部门应当及时启用技术方案和生产能力储备，
及时办理
-/
def check_ebc060a6c84f_68 : Rule := ⟨.time, "应急储备物资不足时，市人民政府及其有关部门", "及时", "启用技术方案和生产能力储备"⟩
theorem rule_ebc060a6c84f_68 (e : Evidence) :
    review check_ebc060a6c84f_68 e = .complete ↔ fulfilled check_ebc060a6c84f_68 e :=
  complete_iff check_ebc060a6c84f_68 e
example : tests check_ebc060a6c84f_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第七十五条（节选）　发展改革、国有资产、金融管理、税务、人力资源社会保障、商务、科技、财政等部门应当及时评估各行业受公共卫生事件影响程度和损失情况，
及时办理
-/
def check_ebc060a6c84f_75 : Rule := ⟨.time, "发展改革、国有资产、金融管理、税务、人力资源社会保障、商务、科技、财政等部门", "及时", "评估各行业受公共卫生事件影响程度和损失情况"⟩
theorem rule_ebc060a6c84f_75 (e : Evidence) :
    review check_ebc060a6c84f_75 e = .complete ↔ fulfilled check_ebc060a6c84f_75 e :=
  complete_iff check_ebc060a6c84f_75 e
example : tests check_ebc060a6c84f_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第七十九条（节选）　接到举报的政府或者部门应当及时核实处理。
及时办理
-/
def check_ebc060a6c84f_79 : Rule := ⟨.time, "接到举报的政府或者部门", "及时", "核实处理"⟩
theorem rule_ebc060a6c84f_79 (e : Evidence) :
    review check_ebc060a6c84f_79 e = .complete ↔ fulfilled check_ebc060a6c84f_79 e :=
  complete_iff check_ebc060a6c84f_79 e
example : tests check_ebc060a6c84f_79 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第九条（节选）　公共图书馆的设立、变更、终止应当按照国家有关规定办理登记手续。
依指定依据办理
-/
def check_c502f98652d6_9 : Rule := ⟨.basis, "公共图书馆的设立、变更、终止", "按照国家有关规定", "办理登记手续"⟩
theorem rule_c502f98652d6_9 (e : Evidence) :
    review check_c502f98652d6_9 e = .complete ↔ fulfilled check_c502f98652d6_9 e :=
  complete_iff check_c502f98652d6_9 e
example : tests check_c502f98652d6_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十二条（节选）　公共图书馆应当按照国家和本市有关规定向公众提供平等、开放、共享的服务。
依指定依据办理
-/
def check_c502f98652d6_22 : Rule := ⟨.basis, "公共图书馆", "按照国家和本市有关规定", "向公众提供平等、开放、共享的服务"⟩
theorem rule_c502f98652d6_22 (e : Evidence) :
    review check_c502f98652d6_22 e = .complete ↔ fulfilled check_c502f98652d6_22 e :=
  complete_iff check_c502f98652d6_22 e
example : tests check_c502f98652d6_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文节选
第十一条（节选）　市和区健康促进委员会应当定期开展控烟检查，
周期办理
-/
def check_e3130a318148_11 : Rule := ⟨.period, "市和区健康促进委员会", "定期", "开展控烟检查"⟩
theorem rule_e3130a318148_11 (e : Evidence) :
    review check_e3130a318148_11 e = .complete ↔ fulfilled check_e3130a318148_11 e :=
  complete_iff check_e3130a318148_11 e
example : tests check_e3130a318148_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第十一条（节选）　市、区人民政府应当向社会公布本行政区域内的公共文化设施目录及有关信息。
社会公开
-/
def check_59b5edb871ff_11 : Rule := ⟨.publicNotice, "市、区人民政府", "向社会", "公布本行政区域内的公共文化设施目录及有关信息"⟩
theorem rule_59b5edb871ff_11 (e : Evidence) :
    review check_59b5edb871ff_11 e = .complete ↔ fulfilled check_59b5edb871ff_11 e :=
  complete_iff check_59b5edb871ff_11 e
example : tests check_59b5edb871ff_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第六十三条（节选）　文化、体育等部门应当定期对从事公共文化服务的管理人员、专业技术人员、工勤技能人员等进行培训，
周期办理
-/
def check_59b5edb871ff_63 : Rule := ⟨.period, "文化、体育等部门", "定期", "对从事公共文化服务的管理人员、专业技术人员、工勤技能人员等进行培训"⟩
theorem rule_59b5edb871ff_63 (e : Evidence) :
    review check_59b5edb871ff_63 e = .complete ↔ fulfilled check_59b5edb871ff_63 e :=
  complete_iff check_59b5edb871ff_63 e
example : tests check_59b5edb871ff_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第三十条（节选）　发生安全事故的，经营者应当立即启动应急预案，
立即办理
-/
def check_af824487afce_30 : Rule := ⟨.time, "发生安全事故的，经营者", "立即", "启动应急预案"⟩
theorem rule_af824487afce_30 (e : Evidence) :
    review check_af824487afce_30 e = .complete ↔ fulfilled check_af824487afce_30 e :=
  complete_iff check_af824487afce_30 e
example : tests check_af824487afce_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第十九条（节选）　公路建设使用土地，建设单位应当依照国家和本市有关法律、法规的规定办理用地手续。
依指定依据办理
-/
def check_a738fb39af4d_19 : Rule := ⟨.basis, "公路建设使用土地，建设单位", "依照国家和本市有关法律、法规的规定", "办理用地手续"⟩
theorem rule_a738fb39af4d_19 (e : Evidence) :
    review check_a738fb39af4d_19 e = .complete ↔ fulfilled check_a738fb39af4d_19 e :=
  complete_iff check_a738fb39af4d_19 e
example : tests check_a738fb39af4d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第二十条（节选）　管理服务费的收取和使用情况应当定期向社会公布。
周期办理
-/
def check_bd4abe27c286_20 : Rule := ⟨.period, "管理服务费的收取和使用情况", "定期", "向社会公布"⟩
theorem rule_bd4abe27c286_20 (e : Evidence) :
    review check_bd4abe27c286_20 e = .complete ↔ fulfilled check_bd4abe27c286_20 e :=
  complete_iff check_bd4abe27c286_20 e
example : tests check_bd4abe27c286_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第二十五条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_bd4abe27c286_25 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_bd4abe27c286_25 (e : Evidence) :
    review check_bd4abe27c286_25 e = .complete ↔ fulfilled check_bd4abe27c286_25 e :=
  complete_iff check_bd4abe27c286_25 e
example : tests check_bd4abe27c286_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第二十八条（节选）　养犬人发现饲养的犬只感染或者疑似感染狂犬病的，应当立即采取隔离等控制措施，
立即办理
-/
def check_bd4abe27c286_28 : Rule := ⟨.time, "养犬人发现饲养的犬只感染或者疑似感染狂犬病的，", "立即", "采取隔离等控制措施"⟩
theorem rule_bd4abe27c286_28 (e : Evidence) :
    review check_bd4abe27c286_28 e = .complete ↔ fulfilled check_bd4abe27c286_28 e :=
  complete_iff check_bd4abe27c286_28 e
example : tests check_bd4abe27c286_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第一百零一条（节选）　民政、卫生健康、医疗保障、市场监管等部门应当及时受理与养老服务相关的投诉、举报；
及时办理
-/
def check_47edc0560861_101 : Rule := ⟨.time, "民政、卫生健康、医疗保障、市场监管等部门", "及时", "受理与养老服务相关的投诉、举报"⟩
theorem rule_47edc0560861_101 (e : Evidence) :
    review check_47edc0560861_101 e = .complete ↔ fulfilled check_47edc0560861_101 e :=
  complete_iff check_47edc0560861_101 e
example : tests check_47edc0560861_101 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第二十二条（节选）　农村集体经济组织以及由其设立的企业的财务档案、经济合同等资料，应当按照有关规定予以保存。
依指定依据办理
-/
def check_9bb66f7a66d1_22 : Rule := ⟨.basis, "农村集体经济组织以及由其设立的企业的财务档案、经济合同等资料，", "按照有关规定", "予以保存"⟩
theorem rule_9bb66f7a66d1_22 (e : Evidence) :
    review check_9bb66f7a66d1_22 e = .complete ↔ fulfilled check_9bb66f7a66d1_22 e :=
  complete_iff check_9bb66f7a66d1_22 e
example : tests check_9bb66f7a66d1_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第二十六条（节选）　调整农村集体资产权属和处置农村集体资产时，对纳入经营性集体资产管理范围的土地补偿费等应当按照国家和本市的规定进行份额量化，
依指定依据办理
-/
def check_9bb66f7a66d1_26 : Rule := ⟨.basis, "调整农村集体资产权属和处置农村集体资产时，对纳入经营性集体资产管理范围的土地补偿费等", "按照国家和本市的规定", "进行份额量化"⟩
theorem rule_9bb66f7a66d1_26 (e : Evidence) :
    review check_9bb66f7a66d1_26 e = .complete ↔ fulfilled check_9bb66f7a66d1_26 e :=
  complete_iff check_9bb66f7a66d1_26 e
example : tests check_9bb66f7a66d1_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第十五条（节选）　市交通行政管理部门、区交通行政管理部门应当每年对经营者的资质进行复审。
逐年办理
-/
def check_b73823c17155_15 : Rule := ⟨.period, "市交通行政管理部门、区交通行政管理部门", "每年", "对经营者的资质进行复审"⟩
theorem rule_b73823c17155_15 (e : Evidence) :
    review check_b73823c17155_15 e = .complete ↔ fulfilled check_b73823c17155_15 e :=
  complete_iff check_b73823c17155_15 e
example : tests check_b73823c17155_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第七十九条（节选）　本市地方性法规通过后，其文本以及有关草案的说明、审议结果报告等，应当及时在《上海市人民代表大会常务委员会公报》、中国人大网、上海人大公众网以及《解放日报》《上海法治报》上刊载。
及时办理
-/
def check_46784262d050_79 : Rule := ⟨.time, "本市地方性法规通过后，其文本以及有关草案的说明、审议结果报告等，", "及时", "在《上海市人民代表大会常务委员会公报》、中国人大网、上海人大公众网以及《解放日报》《上海法治报》上刊载"⟩
theorem rule_46784262d050_79 (e : Evidence) :
    review check_46784262d050_79 e = .complete ↔ fulfilled check_46784262d050_79 e :=
  complete_iff check_46784262d050_79 e
example : tests check_46784262d050_79 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第四十七条（节选）　代表资格审查委员会收到对当选代表的举报，应当及时交有关机关依法调查处理；
及时办理
-/
def check_c4eb1675a11e_47 : Rule := ⟨.time, "代表资格审查委员会收到对当选代表的举报，", "及时", "交有关机关依法调查处理"⟩
theorem rule_c4eb1675a11e_47 (e : Evidence) :
    review check_c4eb1675a11e_47 e = .complete ↔ fulfilled check_c4eb1675a11e_47 e :=
  complete_iff check_c4eb1675a11e_47 e
example : tests check_c4eb1675a11e_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第五十一条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_c4eb1675a11e_51 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_c4eb1675a11e_51 (e : Evidence) :
    review check_c4eb1675a11e_51 e = .complete ↔ fulfilled check_c4eb1675a11e_51 e :=
  complete_iff check_c4eb1675a11e_51 e
example : tests check_c4eb1675a11e_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第三十一条（节选）　定点医药机构名单应当及时向社会公布。
及时办理
-/
def check_ce5b2d44e722_31 : Rule := ⟨.time, "定点医药机构名单", "及时", "向社会公布"⟩
theorem rule_ce5b2d44e722_31 (e : Evidence) :
    review check_ce5b2d44e722_31 e = .complete ↔ fulfilled check_ce5b2d44e722_31 e :=
  complete_iff check_ce5b2d44e722_31 e
example : tests check_ce5b2d44e722_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第十四条（节选）　历史建筑应当按照国家规定实施原址保护，
依指定依据办理
-/
def check_7bb476508a3b_14 : Rule := ⟨.basis, "历史建筑", "按照国家规定", "实施原址保护"⟩
theorem rule_7bb476508a3b_14 (e : Evidence) :
    review check_7bb476508a3b_14 e = .complete ↔ fulfilled check_7bb476508a3b_14 e :=
  complete_iff check_7bb476508a3b_14 e
example : tests check_7bb476508a3b_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第三十九条（节选）　对发现的问题，应当及时纠正、处理。
及时办理
-/
def check_7bb476508a3b_39 : Rule := ⟨.time, "对发现的问题，", "及时", "纠正、处理"⟩
theorem rule_7bb476508a3b_39 (e : Evidence) :
    review check_7bb476508a3b_39 e = .complete ↔ fulfilled check_7bb476508a3b_39 e :=
  complete_iff check_7bb476508a3b_39 e
example : tests check_7bb476508a3b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第五条（节选）　规划资源管理部门或者房屋管理部门对危害历史风貌区和优秀历史建筑的行为应当及时调查处理。
及时办理
-/
def check_2fb566997ab1_5 : Rule := ⟨.time, "规划资源管理部门或者房屋管理部门对危害历史风貌区和优秀历史建筑的行为", "及时", "调查处理"⟩
theorem rule_2fb566997ab1_5 (e : Evidence) :
    review check_2fb566997ab1_5 e = .complete ↔ fulfilled check_2fb566997ab1_5 e :=
  complete_iff check_2fb566997ab1_5 e
example : tests check_2fb566997ab1_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二十八条（节选）　市房屋管理部门应当会同市规划资源管理部门对每处优秀历史建筑的本体及其外部空间格局、环境要素提出具体保护要求，
会同办理
-/
def check_2fb566997ab1_28 : Rule := ⟨.joint, "市房屋管理部门", "会同市规划资源管理部门", "对每处优秀历史建筑的本体及其外部空间格局、环境要素提出具体保护要求"⟩
theorem rule_2fb566997ab1_28 (e : Evidence) :
    review check_2fb566997ab1_28 e = .complete ↔ fulfilled check_2fb566997ab1_28 e :=
  complete_iff check_2fb566997ab1_28 e
example : tests check_2fb566997ab1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四十四条（节选）　优秀历史建筑因不可抗力或者受到其他影响发生损毁危险的，建筑的保护责任人应当立即组织抢险保护，
立即办理
-/
def check_2fb566997ab1_44 : Rule := ⟨.time, "优秀历史建筑因不可抗力或者受到其他影响发生损毁危险的，建筑的保护责任人", "立即", "组织抢险保护"⟩
theorem rule_2fb566997ab1_44 (e : Evidence) :
    review check_2fb566997ab1_44 e = .complete ↔ fulfilled check_2fb566997ab1_44 e :=
  complete_iff check_2fb566997ab1_44 e
example : tests check_2fb566997ab1_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二十三条（节选）　监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人应当如实提供有关资料或者情况，
如实提供
-/
def check_e8af45c92c0a_23 : Rule := ⟨.truthful, "监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人", "如实", "提供有关资料或者情况"⟩
theorem rule_e8af45c92c0a_23 (e : Evidence) :
    review check_e8af45c92c0a_23 e = .complete ↔ fulfilled check_e8af45c92c0a_23 e :=
  complete_iff check_e8af45c92c0a_23 e
example : tests check_e8af45c92c0a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第二十条（节选）　发展改革、生态环境部门应当会同相关行业管理部门对其开展上述工作加强监督管理。
会同办理
-/
def check_0805a830aefd_20 : Rule := ⟨.joint, "发展改革、生态环境部门", "会同相关行业管理部门", "对其开展上述工作加强监督管理"⟩
theorem rule_0805a830aefd_20 (e : Evidence) :
    review check_0805a830aefd_20 e = .complete ↔ fulfilled check_0805a830aefd_20 e :=
  complete_iff check_0805a830aefd_20 e
example : tests check_0805a830aefd_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第三十一条（节选）　市住房城乡建设管理部门应当会同相关部门制定措施，
会同办理
-/
def check_0805a830aefd_31 : Rule := ⟨.joint, "市住房城乡建设管理部门", "会同相关部门", "制定措施"⟩
theorem rule_0805a830aefd_31 (e : Evidence) :
    review check_0805a830aefd_31 e = .complete ↔ fulfilled check_0805a830aefd_31 e :=
  complete_iff check_0805a830aefd_31 e
example : tests check_0805a830aefd_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四十二条（节选）　市绿化市容部门应当会同相关部门完善全覆盖的生活垃圾可回收物服务点、中转站、集散场回收体系，
会同办理
-/
def check_0805a830aefd_42 : Rule := ⟨.joint, "市绿化市容部门", "会同相关部门", "完善全覆盖的生活垃圾可回收物服务点、中转站、集散场回收体系"⟩
theorem rule_0805a830aefd_42 (e : Evidence) :
    review check_0805a830aefd_42 e = .complete ↔ fulfilled check_0805a830aefd_42 e :=
  complete_iff check_0805a830aefd_42 e
example : tests check_0805a830aefd_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第五十二条（节选）　市生态环境部门应当会同相关部门完善本市碳排放权交易机制，
会同办理
-/
def check_0805a830aefd_52 : Rule := ⟨.joint, "市生态环境部门", "会同相关部门", "完善本市碳排放权交易机制"⟩
theorem rule_0805a830aefd_52 (e : Evidence) :
    review check_0805a830aefd_52 e = .complete ↔ fulfilled check_0805a830aefd_52 e :=
  complete_iff check_0805a830aefd_52 e
example : tests check_0805a830aefd_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第二十一条（节选）　规划编制部门应当向社会公开征集建议，
社会公开
-/
def check_0cdb7b1f3301_21 : Rule := ⟨.publicNotice, "规划编制部门", "向社会", "公开征集建议"⟩
theorem rule_0cdb7b1f3301_21 (e : Evidence) :
    review check_0cdb7b1f3301_21 e = .complete ↔ fulfilled check_0cdb7b1f3301_21 e :=
  complete_iff check_0cdb7b1f3301_21 e
example : tests check_0cdb7b1f3301_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第十八条（节选）　古树、名木和古树后续资源保护区外的建设项目，养护责任人认为其施工可能影响古树、名木和古树后续资源正常生长的，应当及时向市绿化行政管理部门或者区管理古树名木的部门报告。
及时办理
-/
def check_494cf19965a3_18 : Rule := ⟨.time, "古树、名木和古树后续资源保护区外的建设项目，养护责任人认为其施工可能影响古树、名木和古树后续资源正常生长的，", "及时", "向市绿化行政管理部门或者区管理古树名木的部门报告"⟩
theorem rule_494cf19965a3_18 (e : Evidence) :
    review check_494cf19965a3_18 e = .complete ↔ fulfilled check_494cf19965a3_18 e :=
  complete_iff check_494cf19965a3_18 e
example : tests check_494cf19965a3_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第十四条（节选）　司法鉴定许可证、司法鉴定人执业证的登记事项发生变化的，司法鉴定机构、司法鉴定人应当及时提出变更申请。
及时办理
-/
def check_48d2c42b3aa9_14 : Rule := ⟨.time, "司法鉴定许可证、司法鉴定人执业证的登记事项发生变化的，司法鉴定机构、司法鉴定人", "及时", "提出变更申请"⟩
theorem rule_48d2c42b3aa9_14 (e : Evidence) :
    review check_48d2c42b3aa9_14 e = .complete ↔ fulfilled check_48d2c42b3aa9_14 e :=
  complete_iff check_48d2c42b3aa9_14 e
example : tests check_48d2c42b3aa9_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十五条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告。
及时办理
-/
def check_c63def2813fc_45 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_c63def2813fc_45 (e : Evidence) :
    review check_c63def2813fc_45 e = .complete ↔ fulfilled check_c63def2813fc_45 e :=
  complete_iff check_c63def2813fc_45 e
example : tests check_c63def2813fc_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第十六条（节选）　区农业农村、绿化市容部门应当会同生态环境、规划资源部门根据国家规定的情形，
会同办理
-/
def check_8b94bdea824c_16 : Rule := ⟨.joint, "区农业农村、绿化市容部门", "会同生态环境、规划资源部门", "根据国家规定的情形"⟩
theorem rule_8b94bdea824c_16 (e : Evidence) :
    review check_8b94bdea824c_16 e = .complete ↔ fulfilled check_8b94bdea824c_16 e :=
  complete_iff check_8b94bdea824c_16 e
example : tests check_8b94bdea824c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第三十八条（节选）　市农业农村、绿化市容部门应当会同生态环境、规划资源部门按照土壤污染程度和相关标准，
会同办理
-/
def check_8b94bdea824c_38 : Rule := ⟨.joint, "市农业农村、绿化市容部门", "会同生态环境、规划资源部门", "按照土壤污染程度和相关标准"⟩
theorem rule_8b94bdea824c_38 (e : Evidence) :
    review check_8b94bdea824c_38 e = .complete ↔ fulfilled check_8b94bdea824c_38 e :=
  complete_iff check_8b94bdea824c_38 e
example : tests check_8b94bdea824c_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第四十条（节选）　未利用地、复垦土地等拟开垦为耕地、园地和其他种植食用农产品农用地的，区农业农村、绿化市容部门应当会同生态环境、规划资源部门开展土壤污染状况调查，
会同办理
-/
def check_8b94bdea824c_40 : Rule := ⟨.joint, "未利用地、复垦土地等拟开垦为耕地、园地和其他种植食用农产品农用地的，区农业农村、绿化市容部门", "会同生态环境、规划资源部门", "开展土壤污染状况调查"⟩
theorem rule_8b94bdea824c_40 (e : Evidence) :
    review check_8b94bdea824c_40 e = .complete ↔ fulfilled check_8b94bdea824c_40 e :=
  complete_iff check_8b94bdea824c_40 e
example : tests check_8b94bdea824c_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第二十二条（节选）　地名命名、更名和注销的申报人应当如实填写地名申报表，
如实提供
-/
def check_ca0bdcdcb82c_22 : Rule := ⟨.truthful, "地名命名、更名和注销的申报人", "如实", "填写地名申报表"⟩
theorem rule_ca0bdcdcb82c_22 (e : Evidence) :
    review check_ca0bdcdcb82c_22 e = .complete ↔ fulfilled check_ca0bdcdcb82c_22 e :=
  complete_iff check_ca0bdcdcb82c_22 e
example : tests check_ca0bdcdcb82c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第八条（节选）　市和区人民政府应当每年向本级人民代表大会或者其常务委员会报告城乡规划的制定、修改、实施以及监督检查情况；
逐年办理
-/
def check_f9563f9fdfd6_8 : Rule := ⟨.period, "市和区人民政府", "每年", "向本级人民代表大会或者其常务委员会报告城乡规划的制定、修改、实施以及监督检查情况"⟩
theorem rule_f9563f9fdfd6_8 (e : Evidence) :
    review check_f9563f9fdfd6_8 e = .complete ↔ fulfilled check_f9563f9fdfd6_8 e :=
  complete_iff check_f9563f9fdfd6_8 e
example : tests check_f9563f9fdfd6_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第十四条（节选）　市建设行政管理部门和区、县市政工程管理部门应当定期对城市道路进行检查和检测，
周期办理
-/
def check_228b198d9dc6_14 : Rule := ⟨.period, "市建设行政管理部门和区、县市政工程管理部门", "定期", "对城市道路进行检查和检测"⟩
theorem rule_228b198d9dc6_14 (e : Evidence) :
    review check_228b198d9dc6_14 e = .complete ↔ fulfilled check_228b198d9dc6_14 e :=
  complete_iff check_228b198d9dc6_14 e
example : tests check_228b198d9dc6_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第三十七条（节选）　在城市道路或者地下管线施工中发生管线损坏事故时，施工单位应当立即采取措施，
立即办理
-/
def check_228b198d9dc6_37 : Rule := ⟨.time, "在城市道路或者地下管线施工中发生管线损坏事故时，施工单位", "立即", "采取措施"⟩
theorem rule_228b198d9dc6_37 (e : Evidence) :
    review check_228b198d9dc6_37 e = .complete ↔ fulfilled check_228b198d9dc6_37 e :=
  complete_iff check_228b198d9dc6_37 e
example : tests check_228b198d9dc6_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第六条（节选）　市、区商务部门应当及时将处理结果向外国投资者、外商投资企业反馈。
及时办理
-/
def check_c9d2e14e3855_6 : Rule := ⟨.time, "市、区商务部门", "及时", "将处理结果向外国投资者、外商投资企业反馈"⟩
theorem rule_c9d2e14e3855_6 (e : Evidence) :
    review check_c9d2e14e3855_6 e = .complete ↔ fulfilled check_c9d2e14e3855_6 e :=
  complete_iff check_c9d2e14e3855_6 e
example : tests check_c9d2e14e3855_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第二十三条（节选）　市经济信息化行政管理部门应当会同市发展改革、生态环境等相关行政管理部门根据大气污染物排放标准，
会同办理
-/
def check_8cf39f0bccc5_23 : Rule := ⟨.joint, "市经济信息化行政管理部门", "会同市发展改革、生态环境等相关行政管理部门", "根据大气污染物排放标准"⟩
theorem rule_8cf39f0bccc5_23 (e : Evidence) :
    review check_8cf39f0bccc5_23 e = .complete ↔ fulfilled check_8cf39f0bccc5_23 e :=
  complete_iff check_8cf39f0bccc5_23 e
example : tests check_8cf39f0bccc5_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第二十八条（节选）　市经济信息化行政管理部门应当会同市生态环境部门加强指导。
会同办理
-/
def check_8cf39f0bccc5_28 : Rule := ⟨.joint, "市经济信息化行政管理部门", "会同市生态环境部门", "加强指导"⟩
theorem rule_8cf39f0bccc5_28 (e : Evidence) :
    review check_8cf39f0bccc5_28 e = .complete ↔ fulfilled check_8cf39f0bccc5_28 e :=
  complete_iff check_8cf39f0bccc5_28 e
example : tests check_8cf39f0bccc5_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第四十条（节选）　尾气排放车载诊断系统报警或者尾气处理装置保质期届满的，车主应当及时送修、更换，
及时办理
-/
def check_8cf39f0bccc5_40 : Rule := ⟨.time, "尾气排放车载诊断系统报警或者尾气处理装置保质期届满的，车主", "及时", "送修、更换"⟩
theorem rule_8cf39f0bccc5_40 (e : Evidence) :
    review check_8cf39f0bccc5_40 e = .complete ↔ fulfilled check_8cf39f0bccc5_40 e :=
  complete_iff check_8cf39f0bccc5_40 e
example : tests check_8cf39f0bccc5_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第四十七条（节选）　市交通行政管理部门应当会同有关部门推进建设码头岸基供电设施和低硫油供应设施。
会同办理
-/
def check_8cf39f0bccc5_47 : Rule := ⟨.joint, "市交通行政管理部门", "会同有关部门", "推进建设码头岸基供电设施和低硫油供应设施"⟩
theorem rule_8cf39f0bccc5_47 (e : Evidence) :
    review check_8cf39f0bccc5_47 e = .complete ↔ fulfilled check_8cf39f0bccc5_47 e :=
  complete_iff check_8cf39f0bccc5_47 e
example : tests check_8cf39f0bccc5_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第五十条（节选）　市市场监督管理部门应当会同市生态环境部门指导相关行业协会定期公布低挥发性有机物含量产品和高挥发性有机物含量产品的目录。
会同办理
-/
def check_8cf39f0bccc5_50 : Rule := ⟨.joint, "市市场监督管理部门", "会同市生态环境部门", "指导相关行业协会定期公布低挥发性有机物含量产品和高挥发性有机物含量产品的目录"⟩
theorem rule_8cf39f0bccc5_50 (e : Evidence) :
    review check_8cf39f0bccc5_50 e = .complete ↔ fulfilled check_8cf39f0bccc5_50 e :=
  complete_iff check_8cf39f0bccc5_50 e
example : tests check_8cf39f0bccc5_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第六十二条（节选）　饮食服务业的经营者应当定期对油烟净化和异味处理装置进行清洗维护并保存记录，
周期办理
-/
def check_8cf39f0bccc5_62 : Rule := ⟨.period, "饮食服务业的经营者", "定期", "对油烟净化和异味处理装置进行清洗维护并保存记录"⟩
theorem rule_8cf39f0bccc5_62 (e : Evidence) :
    review check_8cf39f0bccc5_62 e = .complete ↔ fulfilled check_8cf39f0bccc5_62 e :=
  complete_iff check_8cf39f0bccc5_62 e
example : tests check_8cf39f0bccc5_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第十九条（节选）　负有安全生产监督管理职责的部门应当及时跟踪风险变化情况，
及时办理
-/
def check_52431c4bad2c_19 : Rule := ⟨.time, "负有安全生产监督管理职责的部门", "及时", "跟踪风险变化情况"⟩
theorem rule_52431c4bad2c_19 (e : Evidence) :
    review check_52431c4bad2c_19 e = .complete ↔ fulfilled check_52431c4bad2c_19 e :=
  complete_iff check_52431c4bad2c_19 e
example : tests check_52431c4bad2c_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十四条（节选）　国有资产管理部门应当会同应急管理等部门对其负责管理的国有企业的安全生产工作进行年度考核，
会同办理
-/
def check_52431c4bad2c_64 : Rule := ⟨.joint, "国有资产管理部门", "会同应急管理等部门", "对其负责管理的国有企业的安全生产工作进行年度考核"⟩
theorem rule_52431c4bad2c_64 (e : Evidence) :
    review check_52431c4bad2c_64 e = .complete ↔ fulfilled check_52431c4bad2c_64 e :=
  complete_iff check_52431c4bad2c_64 e
example : tests check_52431c4bad2c_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第七十九条（节选）　生产安全事故发生后，生产经营单位应当立即启动相应的应急救援预案，
立即办理
-/
def check_52431c4bad2c_79 : Rule := ⟨.time, "生产安全事故发生后，生产经营单位", "立即", "启动相应的应急救援预案"⟩
theorem rule_52431c4bad2c_79 (e : Evidence) :
    review check_52431c4bad2c_79 e = .complete ↔ fulfilled check_52431c4bad2c_79 e :=
  complete_iff check_52431c4bad2c_79 e
example : tests check_52431c4bad2c_79 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十二条（节选）　本市宗教团体、宗教活动场所应邀出访或者邀请国外宗教组织、宗教界人士来访，应当按照有关规定办理手续。
依指定依据办理
-/
def check_d24e8c610dab_52 : Rule := ⟨.basis, "本市宗教团体、宗教活动场所应邀出访或者邀请国外宗教组织、宗教界人士来访，", "按照有关规定", "办理手续"⟩
theorem rule_d24e8c610dab_52 (e : Evidence) :
    review check_d24e8c610dab_52 e = .complete ↔ fulfilled check_d24e8c610dab_52 e :=
  complete_iff check_d24e8c610dab_52 e
example : tests check_d24e8c610dab_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第二十六条（节选）　市教育行政部门应当会同市财政、统计部门对区人民政府义务教育经费投入和执行情况，
会同办理
-/
def check_3cfef4b3db1f_26 : Rule := ⟨.joint, "市教育行政部门", "会同市财政、统计部门", "对区人民政府义务教育经费投入和执行情况"⟩
theorem rule_3cfef4b3db1f_26 (e : Evidence) :
    review check_3cfef4b3db1f_26 e = .complete ↔ fulfilled check_3cfef4b3db1f_26 e :=
  complete_iff check_3cfef4b3db1f_26 e
example : tests check_3cfef4b3db1f_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四十三条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_862463fa6200_43 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_862463fa6200_43 (e : Evidence) :
    review check_862463fa6200_43 e = .complete ↔ fulfilled check_862463fa6200_43 e :=
  complete_iff check_862463fa6200_43 e
example : tests check_862463fa6200_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第五十条（节选）　市、区人民代表大会常务委员会和本市各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_862463fa6200_50 : Rule := ⟨.time, "市、区人民代表大会常务委员会和本市各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_862463fa6200_50 (e : Evidence) :
    review check_862463fa6200_50 e = .complete ↔ fulfilled check_862463fa6200_50 e :=
  complete_iff check_862463fa6200_50 e
example : tests check_862463fa6200_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第六十一条（节选）　代表的工作单位、职务、通讯方式等发生变化的，市、区人民代表大会代表应当及时告知本级人民代表大会常务委员会的代表工作机构，
及时办理
-/
def check_862463fa6200_61 : Rule := ⟨.time, "代表的工作单位、职务、通讯方式等发生变化的，市、区人民代表大会代表", "及时", "告知本级人民代表大会常务委员会的代表工作机构"⟩
theorem rule_862463fa6200_61 (e : Evidence) :
    review check_862463fa6200_61 e = .complete ↔ fulfilled check_862463fa6200_61 e :=
  complete_iff check_862463fa6200_61 e
example : tests check_862463fa6200_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第十条（节选）　市农业农村部门应当会同市市场监管部门制定农民专业合作社章程示范文本。
会同办理
-/
def check_e04cbaf9dbe2_10 : Rule := ⟨.joint, "市农业农村部门", "会同市市场监管部门", "制定农民专业合作社章程示范文本"⟩
theorem rule_e04cbaf9dbe2_10 (e : Evidence) :
    review check_e04cbaf9dbe2_10 e = .complete ↔ fulfilled check_e04cbaf9dbe2_10 e :=
  complete_iff check_e04cbaf9dbe2_10 e
example : tests check_e04cbaf9dbe2_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文节选
第十九条（节选）　发现涉嫌违法犯罪人员，应当立即向公安机关报告。
立即办理
-/
def check_aad980fae7a9_19 : Rule := ⟨.time, "发现涉嫌违法犯罪人员，", "立即", "向公安机关报告"⟩
theorem rule_aad980fae7a9_19 (e : Evidence) :
    review check_aad980fae7a9_19 e = .complete ↔ fulfilled check_aad980fae7a9_19 e :=
  complete_iff check_aad980fae7a9_19 e
example : tests check_aad980fae7a9_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三十九条（节选）　市规划资源部门应当会同相关部门加强土地交易市场信用监管，
会同办理
-/
def check_0a5e96b40015_39 : Rule := ⟨.joint, "市规划资源部门", "会同相关部门", "加强土地交易市场信用监管"⟩
theorem rule_0a5e96b40015_39 (e : Evidence) :
    review check_0a5e96b40015_39 e = .complete ↔ fulfilled check_0a5e96b40015_39 e :=
  complete_iff check_0a5e96b40015_39 e
example : tests check_0a5e96b40015_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第二十九条（节选）　民主评议每年至少进行一次，由村务监督委员会主持，民主评议结果应当及时向村民公布。
及时办理
-/
def check_0fb7a48fcc14_29 : Rule := ⟨.time, "民主评议每年至少进行一次，由村务监督委员会主持，民主评议结果", "及时", "向村民公布"⟩
theorem rule_0fb7a48fcc14_29 (e : Evidence) :
    review check_0fb7a48fcc14_29 e = .complete ↔ fulfilled check_0fb7a48fcc14_29 e :=
  complete_iff check_0fb7a48fcc14_29 e
example : tests check_0fb7a48fcc14_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第十三条（节选）　区人民政府应当定期将本区域内的危险源、危险区域的风险隐患排查结果报市人民政府备案。
周期办理
-/
def check_65cd11a7a5ee_13 : Rule := ⟨.period, "区人民政府", "定期", "将本区域内的危险源、危险区域的风险隐患排查结果报市人民政府备案"⟩
theorem rule_65cd11a7a5ee_13 (e : Evidence) :
    review check_65cd11a7a5ee_13 e = .complete ↔ fulfilled check_65cd11a7a5ee_13 e :=
  complete_iff check_65cd11a7a5ee_13 e
example : tests check_65cd11a7a5ee_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第三十一条（节选）　邮政企业、快递企业收寄、处理或者投递邮件、快件时，发现有禁寄物品的，应当立即停止该物品的寄递服务，
立即办理
-/
def check_363926a23f66_31 : Rule := ⟨.time, "邮政企业、快递企业收寄、处理或者投递邮件、快件时，发现有禁寄物品的，", "立即", "停止该物品的寄递服务"⟩
theorem rule_363926a23f66_31 (e : Evidence) :
    review check_363926a23f66_31 e = .complete ↔ fulfilled check_363926a23f66_31 e :=
  complete_iff check_363926a23f66_31 e
example : tests check_363926a23f66_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第三十一条（节选）　市和区地震工作管理部门或者机构应当会同教育管理部门对学校开展防震减灾知识教育的工作进行指导和监督。
会同办理
-/
def check_5883591698f6_31 : Rule := ⟨.joint, "市和区地震工作管理部门或者机构", "会同教育管理部门", "对学校开展防震减灾知识教育的工作进行指导和监督"⟩
theorem rule_5883591698f6_31 (e : Evidence) :
    review check_5883591698f6_31 e = .complete ↔ fulfilled check_5883591698f6_31 e :=
  complete_iff check_5883591698f6_31 e
example : tests check_5883591698f6_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第六条（节选）　依法属于审计机关审计监督对象的单位，应当按照国家有关规定建立健全内部审计制度，
依指定依据办理
-/
def check_6bc15019d46f_6 : Rule := ⟨.basis, "依法属于审计机关审计监督对象的单位，", "按照国家有关规定", "建立健全内部审计制度"⟩
theorem rule_6bc15019d46f_6 (e : Evidence) :
    review check_6bc15019d46f_6 e = .complete ↔ fulfilled check_6bc15019d46f_6 e :=
  complete_iff check_6bc15019d46f_6 e
example : tests check_6bc15019d46f_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第二十一条（节选）　在家政服务管理平台备案的家政服务机构应当定期向平台传送家政服务合同、服务评价等家政服务信息，
周期办理
-/
def check_473182527b7b_21 : Rule := ⟨.period, "在家政服务管理平台备案的家政服务机构", "定期", "向平台传送家政服务合同、服务评价等家政服务信息"⟩
theorem rule_473182527b7b_21 (e : Evidence) :
    review check_473182527b7b_21 e = .complete ↔ fulfilled check_473182527b7b_21 e :=
  complete_iff check_473182527b7b_21 e
example : tests check_473182527b7b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第二十七条（节选）　对因婚嫁来到本市的少数民族公民，有关部门应当按照国家和本市有关规定给予妥善安置，
依指定依据办理
-/
def check_6ff44c957235_27 : Rule := ⟨.basis, "对因婚嫁来到本市的少数民族公民，有关部门", "按照国家和本市有关规定", "给予妥善安置"⟩
theorem rule_6ff44c957235_27 (e : Evidence) :
    review check_6ff44c957235_27 e = .complete ↔ fulfilled check_6ff44c957235_27 e :=
  complete_iff check_6ff44c957235_27 e
example : tests check_6ff44c957235_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五十六条（节选）　人力资源社会保障部门应当会同有关部门建立职业培训补贴标准的动态调整机制，
会同办理
-/
def check_cec54cbf2876_56 : Rule := ⟨.joint, "人力资源社会保障部门", "会同有关部门", "建立职业培训补贴标准的动态调整机制"⟩
theorem rule_cec54cbf2876_56 (e : Evidence) :
    review check_cec54cbf2876_56 e = .complete ↔ fulfilled check_cec54cbf2876_56 e :=
  complete_iff check_cec54cbf2876_56 e
example : tests check_cec54cbf2876_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第六十五条（节选）　对于符合条件的刑释解矫人员，应当及时认定为就业困难人员，
及时办理
-/
def check_cec54cbf2876_65 : Rule := ⟨.time, "对于符合条件的刑释解矫人员，", "及时", "认定为就业困难人员"⟩
theorem rule_cec54cbf2876_65 (e : Evidence) :
    review check_cec54cbf2876_65 e = .complete ↔ fulfilled check_cec54cbf2876_65 e :=
  complete_iff check_cec54cbf2876_65 e
example : tests check_cec54cbf2876_65 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第三十二条（节选）　企业、事业单位、社会组织发生停工、怠工事件，本单位工会应当立即向上级工会报告，
立即办理
-/
def check_104aa92e6ec7_32 : Rule := ⟨.time, "企业、事业单位、社会组织发生停工、怠工事件，本单位工会", "立即", "向上级工会报告"⟩
theorem rule_104aa92e6ec7_32 (e : Evidence) :
    review check_104aa92e6ec7_32 e = .complete ↔ fulfilled check_104aa92e6ec7_32 e :=
  complete_iff check_104aa92e6ec7_32 e
example : tests check_104aa92e6ec7_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第六条（节选）　各级人民政府及其体育行政管理部门对开展市民体育健身活动成绩显著的单位和个人，应当按照国家和本市有关规定给予表彰和奖励。
依指定依据办理
-/
def check_35b03af98b37_6 : Rule := ⟨.basis, "各级人民政府及其体育行政管理部门对开展市民体育健身活动成绩显著的单位和个人，", "按照国家和本市有关规定", "给予表彰和奖励"⟩
theorem rule_35b03af98b37_6 (e : Evidence) :
    review check_35b03af98b37_6 e = .complete ↔ fulfilled check_35b03af98b37_6 e :=
  complete_iff check_35b03af98b37_6 e
example : tests check_35b03af98b37_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第八条（节选）　接到举报的部门应当及时调查、处理。
及时办理
-/
def check_d7062fcb715b_8 : Rule := ⟨.time, "接到举报的部门", "及时", "调查、处理"⟩
theorem rule_d7062fcb715b_8 (e : Evidence) :
    review check_d7062fcb715b_8 e = .complete ↔ fulfilled check_d7062fcb715b_8 e :=
  complete_iff check_d7062fcb715b_8 e
example : tests check_d7062fcb715b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第二十八条（节选）　有关单位应当按时向区、县人民政府征兵办公室移交被批准入伍公民的档案材料。
按时办理
-/
def check_881baf7c18cf_28 : Rule := ⟨.time, "有关单位", "按时", "向区、县人民政府征兵办公室移交被批准入伍公民的档案材料"⟩
theorem rule_881baf7c18cf_28 (e : Evidence) :
    review check_881baf7c18cf_28 e = .complete ↔ fulfilled check_881baf7c18cf_28 e :=
  complete_iff check_881baf7c18cf_28 e
example : tests check_881baf7c18cf_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第二十九条（节选）　本市建立健全志愿服务统计和发布制度，市民政部门应当定期向社会发布本市志愿者和志愿服务组织的发展状况、志愿服务活动的开展情况等信息。
周期办理
-/
def check_bfa4b7a34e12_29 : Rule := ⟨.period, "本市建立健全志愿服务统计和发布制度，市民政部门", "定期", "向社会发布本市志愿者和志愿服务组织的发展状况、志愿服务活动的开展情况等信息"⟩
theorem rule_bfa4b7a34e12_29 (e : Evidence) :
    review check_bfa4b7a34e12_29 e = .complete ↔ fulfilled check_bfa4b7a34e12_29 e :=
  complete_iff check_bfa4b7a34e12_29 e
example : tests check_bfa4b7a34e12_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第十九条（节选）　院前急救呼叫受理和指挥调度中心接到急救呼叫信息后，应当立即对急救呼叫信息进行分类、登记，
立即办理
-/
def check_28c4a859cadc_19 : Rule := ⟨.time, "院前急救呼叫受理和指挥调度中心接到急救呼叫信息后，", "立即", "对急救呼叫信息进行分类、登记"⟩
theorem rule_28c4a859cadc_19 (e : Evidence) :
    review check_28c4a859cadc_19 e = .complete ↔ fulfilled check_28c4a859cadc_19 e :=
  complete_iff check_28c4a859cadc_19 e
example : tests check_28c4a859cadc_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第二十一条（节选）　公安、消防等部门应当及时赶赴现场予以协助。
及时办理
-/
def check_28c4a859cadc_21 : Rule := ⟨.time, "公安、消防等部门", "及时", "赶赴现场予以协助"⟩
theorem rule_28c4a859cadc_21 (e : Evidence) :
    review check_28c4a859cadc_21 e = .complete ↔ fulfilled check_28c4a859cadc_21 e :=
  complete_iff check_28c4a859cadc_21 e
example : tests check_28c4a859cadc_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第五十四条（节选）　收费标准及调整情况应当及时向社会公布。
及时办理
-/
def check_28c4a859cadc_54 : Rule := ⟨.time, "收费标准及调整情况", "及时", "向社会公布"⟩
theorem rule_28c4a859cadc_54 (e : Evidence) :
    review check_28c4a859cadc_54 e = .complete ↔ fulfilled check_28c4a859cadc_54 e :=
  complete_iff check_28c4a859cadc_54 e
example : tests check_28c4a859cadc_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第四十八条（节选）　市民政部门应当每年向社会发布本市慈善事业发展状况报告。
逐年办理
-/
def check_c72788648042_48 : Rule := ⟨.period, "市民政部门", "每年", "向社会发布本市慈善事业发展状况报告"⟩
theorem rule_c72788648042_48 (e : Evidence) :
    review check_c72788648042_48 e = .complete ↔ fulfilled check_c72788648042_48 e :=
  complete_iff check_c72788648042_48 e
example : tests check_c72788648042_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第十六条（节选）　设立经营性技术交易服务机构，应当按照国家有关规定向所在地的市场监管行政部门登记注册，
依指定依据办理
-/
def check_2c0142faf49a_16 : Rule := ⟨.basis, "设立经营性技术交易服务机构，", "按照国家有关规定", "向所在地的市场监管行政部门登记注册"⟩
theorem rule_2c0142faf49a_16 (e : Evidence) :
    review check_2c0142faf49a_16 e = .complete ↔ fulfilled check_2c0142faf49a_16 e :=
  complete_iff check_2c0142faf49a_16 e
example : tests check_2c0142faf49a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第七条（节选）　对不属于本部门职责范围内的违法建筑，应当立即移送相关部门进行处理。
立即办理
-/
def check_074fa8033073_7 : Rule := ⟨.time, "对不属于本部门职责范围内的违法建筑，", "立即", "移送相关部门进行处理"⟩
theorem rule_074fa8033073_7 (e : Evidence) :
    review check_074fa8033073_7 e = .complete ↔ fulfilled check_074fa8033073_7 e :=
  complete_iff check_074fa8033073_7 e
example : tests check_074fa8033073_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第十一条（节选）　对正在搭建的违法建筑，拆违实施部门应当当场责令当事人暂停施工，
当场办理
-/
def check_074fa8033073_11 : Rule := ⟨.time, "对正在搭建的违法建筑，拆违实施部门", "当场", "责令当事人暂停施工"⟩
theorem rule_074fa8033073_11 (e : Evidence) :
    review check_074fa8033073_11 e = .complete ↔ fulfilled check_074fa8033073_11 e :=
  complete_iff check_074fa8033073_11 e
example : tests check_074fa8033073_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第二十四条（节选）　排水与污水处理设施覆盖范围内的排水单位和个人，应当按照国家和本市有关规定向排水与污水处理设施排水。
依指定依据办理
-/
def check_efc9d9465cf8_24 : Rule := ⟨.basis, "排水与污水处理设施覆盖范围内的排水单位和个人，", "按照国家和本市有关规定", "向排水与污水处理设施排水"⟩
theorem rule_efc9d9465cf8_24 (e : Evidence) :
    review check_efc9d9465cf8_24 e = .complete ↔ fulfilled check_efc9d9465cf8_24 e :=
  complete_iff check_efc9d9465cf8_24 e
example : tests check_efc9d9465cf8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第二十五条（节选）　市司法行政部门应当按照国家有关规定对仲裁机构违反登记管理规定、违规开展仲裁业务等行为进行督促整改。
依指定依据办理
-/
def check_901fbde0c448_25 : Rule := ⟨.basis, "市司法行政部门", "按照国家有关规定", "对仲裁机构违反登记管理规定、违规开展仲裁业务等行为进行督促整改"⟩
theorem rule_901fbde0c448_25 (e : Evidence) :
    review check_901fbde0c448_25 e = .complete ↔ fulfilled check_901fbde0c448_25 e :=
  complete_iff check_901fbde0c448_25 e
example : tests check_901fbde0c448_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第二十条（节选）　市文化旅游部门应当会同市交通、市场监管等部门制定与国际接轨的邮轮旅游服务规范。
会同办理
-/
def check_508530a13f21_20 : Rule := ⟨.joint, "市文化旅游部门", "会同市交通、市场监管等部门", "制定与国际接轨的邮轮旅游服务规范"⟩
theorem rule_508530a13f21_20 (e : Evidence) :
    review check_508530a13f21_20 e = .complete ↔ fulfilled check_508530a13f21_20 e :=
  complete_iff check_508530a13f21_20 e
example : tests check_508530a13f21_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第五十条（节选）　市商务部门应当会同市有关部门做好国际经贸合规建设工作，
会同办理
-/
def check_3fad0a1087d9_50 : Rule := ⟨.joint, "市商务部门", "会同市有关部门", "做好国际经贸合规建设工作"⟩
theorem rule_3fad0a1087d9_50 (e : Evidence) :
    review check_3fad0a1087d9_50 e = .complete ↔ fulfilled check_3fad0a1087d9_50 e :=
  complete_iff check_3fad0a1087d9_50 e
example : tests check_3fad0a1087d9_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第二十条（节选）　经常性督导结束后，责任督学应当及时向指派其实施督导的教育督导机构提交工作报告；
及时办理
-/
def check_e1c0a8b502c2_20 : Rule := ⟨.time, "经常性督导结束后，责任督学", "及时", "向指派其实施督导的教育督导机构提交工作报告"⟩
theorem rule_e1c0a8b502c2_20 (e : Evidence) :
    review check_e1c0a8b502c2_20 e = .complete ↔ fulfilled check_e1c0a8b502c2_20 e :=
  complete_iff check_e1c0a8b502c2_20 e
example : tests check_e1c0a8b502c2_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第八十四条（节选）　发生数据安全事件，市网信部门应当会同市公安机关依照相关应急预案，
会同办理
-/
def check_73ae098bb7c2_84 : Rule := ⟨.joint, "发生数据安全事件，市网信部门", "会同市公安机关", "依照相关应急预案"⟩
theorem rule_73ae098bb7c2_84 (e : Evidence) :
    review check_73ae098bb7c2_84 e = .complete ↔ fulfilled check_73ae098bb7c2_84 e :=
  complete_iff check_73ae098bb7c2_84 e
example : tests check_73ae098bb7c2_84 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第二十六条（节选）　文物行政管理部门接到报告后，应当立即赶赴现场，
立即办理
-/
def check_016c7267f7f9_26 : Rule := ⟨.time, "文物行政管理部门接到报告后，", "立即", "赶赴现场"⟩
theorem rule_016c7267f7f9_26 (e : Evidence) :
    review check_016c7267f7f9_26 e = .complete ↔ fulfilled check_016c7267f7f9_26 e :=
  complete_iff check_016c7267f7f9_26 e
example : tests check_016c7267f7f9_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三十二条（节选）　从事文物收购、销售、拍卖活动的企业，应当按照国家有关规定履行审批手续，
依指定依据办理
-/
def check_016c7267f7f9_32 : Rule := ⟨.basis, "从事文物收购、销售、拍卖活动的企业，", "按照国家有关规定", "履行审批手续"⟩
theorem rule_016c7267f7f9_32 (e : Evidence) :
    review check_016c7267f7f9_32 e = .complete ↔ fulfilled check_016c7267f7f9_32 e :=
  complete_iff check_016c7267f7f9_32 e
example : tests check_016c7267f7f9_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三十七条（节选）　在每年的中国文化遗产日、上海国家历史文化名城命名日，应当免费向公众开放。
免费办理
-/
def check_016c7267f7f9_37 : Rule := ⟨.free, "在每年的中国文化遗产日、上海国家历史文化名城命名日，", "免费", "向公众开放"⟩
theorem rule_016c7267f7f9_37 (e : Evidence) :
    review check_016c7267f7f9_37 e = .complete ↔ fulfilled check_016c7267f7f9_37 e :=
  complete_iff check_016c7267f7f9_37 e
example : tests check_016c7267f7f9_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第四十条（节选）　利用公共资源建设的景区（点）应当按照本市有关规定对残疾人、老年人、未成年人、军人、全日制学校学生等旅游者实行门票及相关服务费用减免；
依指定依据办理
-/
def check_e522a675232f_40 : Rule := ⟨.basis, "利用公共资源建设的景区（点）", "按照本市有关规定", "对残疾人、老年人、未成年人、军人、全日制学校学生等旅游者实行门票及相关服务费用减免"⟩
theorem rule_e522a675232f_40 (e : Evidence) :
    review check_e522a675232f_40 e = .complete ↔ fulfilled check_e522a675232f_40 e :=
  complete_iff check_e522a675232f_40 e
example : tests check_e522a675232f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第五十一条（节选）　旅游者应当如实填写健康信息登记表。
如实提供
-/
def check_e522a675232f_51 : Rule := ⟨.truthful, "旅游者", "如实", "填写健康信息登记表"⟩
theorem rule_e522a675232f_51 (e : Evidence) :
    review check_e522a675232f_51 e = .complete ↔ fulfilled check_e522a675232f_51 e :=
  complete_iff check_e522a675232f_51 e
example : tests check_e522a675232f_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第十一条（节选）　市、区生态环境部门应当会同有关部门根据国民经济和社会发展规划、生态环境保护规划要求，
会同办理
-/
def check_041a6a6c507b_11 : Rule := ⟨.joint, "市、区生态环境部门", "会同有关部门", "根据国民经济和社会发展规划、生态环境保护规划要求"⟩
theorem rule_041a6a6c507b_11 (e : Evidence) :
    review check_041a6a6c507b_11 e = .complete ↔ fulfilled check_041a6a6c507b_11 e :=
  complete_iff check_041a6a6c507b_11 e
example : tests check_041a6a6c507b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第三十条（节选）　绿化市容、发展改革部门应当会同商务、财政等部门完善低价值可回收物的回收扶持政策，
会同办理
-/
def check_041a6a6c507b_30 : Rule := ⟨.joint, "绿化市容、发展改革部门", "会同商务、财政等部门", "完善低价值可回收物的回收扶持政策"⟩
theorem rule_041a6a6c507b_30 (e : Evidence) :
    review check_041a6a6c507b_30 e = .complete ↔ fulfilled check_041a6a6c507b_30 e :=
  complete_iff check_041a6a6c507b_30 e
example : tests check_041a6a6c507b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第三十二条（节选）　区域性危险废物收集网点应当按照国家和本市有关规定落实环境保护、安全生产等要求，
依指定依据办理
-/
def check_041a6a6c507b_32 : Rule := ⟨.basis, "区域性危险废物收集网点", "按照国家和本市有关规定", "落实环境保护、安全生产等要求"⟩
theorem rule_041a6a6c507b_32 (e : Evidence) :
    review check_041a6a6c507b_32 e = .complete ↔ fulfilled check_041a6a6c507b_32 e :=
  complete_iff check_041a6a6c507b_32 e
example : tests check_041a6a6c507b_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十六条（节选）　残疾人联合会、依法设立的老年人组织等组织应当定期组织开展无障碍设施、信息交流和公共服务的使用或者体验活动，
周期办理
-/
def check_8ffd735b1987_66 : Rule := ⟨.period, "残疾人联合会、依法设立的老年人组织等组织", "定期", "组织开展无障碍设施、信息交流和公共服务的使用或者体验活动"⟩
theorem rule_8ffd735b1987_66 (e : Evidence) :
    review check_8ffd735b1987_66 e = .complete ↔ fulfilled check_8ffd735b1987_66 e :=
  complete_iff check_8ffd735b1987_66 e
example : tests check_8ffd735b1987_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十八条（节选）　本市建立完善无障碍环境建设第三方评估机制，有关主管部门应当定期委托第三方机构开展评估，
周期办理
-/
def check_8ffd735b1987_68 : Rule := ⟨.period, "本市建立完善无障碍环境建设第三方评估机制，有关主管部门", "定期", "委托第三方机构开展评估"⟩
theorem rule_8ffd735b1987_68 (e : Evidence) :
    review check_8ffd735b1987_68 e = .complete ↔ fulfilled check_8ffd735b1987_68 e :=
  complete_iff check_8ffd735b1987_68 e
example : tests check_8ffd735b1987_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第二十九条（节选）　市价格主管部门应当会同文化旅游、交通、公安、市场监管等部门加强对住宿、交通、餐饮等领域的价格指导和监管，
会同办理
-/
def check_ef47906d77e0_29 : Rule := ⟨.joint, "市价格主管部门", "会同文化旅游、交通、公安、市场监管等部门", "加强对住宿、交通、餐饮等领域的价格指导和监管"⟩
theorem rule_ef47906d77e0_29 (e : Evidence) :
    review check_ef47906d77e0_29 e = .complete ↔ fulfilled check_ef47906d77e0_29 e :=
  complete_iff check_ef47906d77e0_29 e
example : tests check_ef47906d77e0_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第九条（节选）　国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育等有关部门报告。
立即办理
-/
def check_c997d5bb5253_9 : Rule := ⟨.time, "国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育等有关部门报告"⟩
theorem rule_c997d5bb5253_9 (e : Evidence) :
    review check_c997d5bb5253_9 e = .complete ↔ fulfilled check_c997d5bb5253_9 e :=
  complete_iff check_c997d5bb5253_9 e
example : tests check_c997d5bb5253_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第三十三条（节选）　对遭受性侵害、性骚扰的未成年人，学校、幼儿园应当及时采取相关的保护措施。
及时办理
-/
def check_c997d5bb5253_33 : Rule := ⟨.time, "对遭受性侵害、性骚扰的未成年人，学校、幼儿园", "及时", "采取相关的保护措施"⟩
theorem rule_c997d5bb5253_33 (e : Evidence) :
    review check_c997d5bb5253_33 e = .complete ↔ fulfilled check_c997d5bb5253_33 e :=
  complete_iff check_c997d5bb5253_33 e
example : tests check_c997d5bb5253_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四十三条（节选）　发现有违法犯罪嫌疑的，应当立即向公安机关报告，
立即办理
-/
def check_c997d5bb5253_43 : Rule := ⟨.time, "发现有违法犯罪嫌疑的，", "立即", "向公安机关报告"⟩
theorem rule_c997d5bb5253_43 (e : Evidence) :
    review check_c997d5bb5253_43 e = .complete ↔ fulfilled check_c997d5bb5253_43 e :=
  complete_iff check_c997d5bb5253_43 e
example : tests check_c997d5bb5253_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
