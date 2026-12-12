import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第十五条（节选）　工程竣工后应当及时清除影响，
及时办理
-/
def check_40258fe1ead0_15 : Rule := ⟨.time, "工程竣工后", "及时", "清除影响"⟩
theorem rule_40258fe1ead0_15 (e : Evidence) :
    review check_40258fe1ead0_15 e = .complete ↔ fulfilled check_40258fe1ead0_15 e :=
  complete_iff check_40258fe1ead0_15 e
example : tests check_40258fe1ead0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第四十一条（节选）　市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院应当及时向市人民代表大会代表通报工作情况，
及时办理
-/
def check_271db2382d6f_41 : Rule := ⟨.time, "市人民代表大会常务委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院", "及时", "向市人民代表大会代表通报工作情况"⟩
theorem rule_271db2382d6f_41 (e : Evidence) :
    review check_271db2382d6f_41 e = .complete ↔ fulfilled check_271db2382d6f_41 e :=
  complete_iff check_271db2382d6f_41 e
example : tests check_271db2382d6f_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三条（节选）　与其后颁布的上位法相抵触的规定无效，应当及时予以修改或者废止。
及时办理
-/
def check_6d9f1df4566d_3 : Rule := ⟨.time, "与其后颁布的上位法相抵触的规定无效，", "及时", "予以修改或者废止"⟩
theorem rule_6d9f1df4566d_3 (e : Evidence) :
    review check_6d9f1df4566d_3 e = .complete ↔ fulfilled check_6d9f1df4566d_3 e :=
  complete_iff check_6d9f1df4566d_3 e
example : tests check_6d9f1df4566d_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第二十一条（节选）　如果因为是现行犯被拘留，执行拘留的公安机关应当立即向常务委员会报告。
立即办理
-/
def check_1e6d29cf4ee6_21 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的公安机关", "立即", "向常务委员会报告"⟩
theorem rule_1e6d29cf4ee6_21 (e : Evidence) :
    review check_1e6d29cf4ee6_21 e = .complete ↔ fulfilled check_1e6d29cf4ee6_21 e :=
  complete_iff check_1e6d29cf4ee6_21 e
example : tests check_1e6d29cf4ee6_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第十条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_225dcff0277c_10 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_225dcff0277c_10 (e : Evidence) :
    review check_225dcff0277c_10 e = .complete ↔ fulfilled check_225dcff0277c_10 e :=
  complete_iff check_225dcff0277c_10 e
example : tests check_225dcff0277c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第十二条（节选）　常务委员会组成人员在常务委员会会议上对各方面工作提出的建议、批评和意见，由常务委员会办公室交有关部门办理，有关部门应当及时报告办理情况。
及时办理
-/
def check_225dcff0277c_12 : Rule := ⟨.time, "常务委员会组成人员在常务委员会会议上对各方面工作提出的建议、批评和意见，由常务委员会办公室交有关部门办理，有关部门", "及时", "报告办理情况"⟩
theorem rule_225dcff0277c_12 (e : Evidence) :
    review check_225dcff0277c_12 e = .complete ↔ fulfilled check_225dcff0277c_12 e :=
  complete_iff check_225dcff0277c_12 e
example : tests check_225dcff0277c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十七条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况的报告。
及时办理
-/
def check_225dcff0277c_27 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况的报告"⟩
theorem rule_225dcff0277c_27 (e : Evidence) :
    review check_225dcff0277c_27 e = .complete ↔ fulfilled check_225dcff0277c_27 e :=
  complete_iff check_225dcff0277c_27 e
example : tests check_225dcff0277c_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第六十六条（节选）　经批准的地方性法规应当及时在《呼和浩特市人民代表大会常务委员会公报》和《呼和浩特日报》以及呼和浩特人大网上刊载。
及时办理
-/
def check_c55ad1cb84af_66 : Rule := ⟨.time, "经批准的地方性法规", "及时", "在《呼和浩特市人民代表大会常务委员会公报》和《呼和浩特日报》以及呼和浩特人大网上刊载"⟩
theorem rule_c55ad1cb84af_66 (e : Evidence) :
    review check_c55ad1cb84af_66 e = .complete ↔ fulfilled check_c55ad1cb84af_66 e :=
  complete_iff check_c55ad1cb84af_66 e
example : tests check_c55ad1cb84af_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第十一条（节选）　建立市、旗县区中医医疗机构对农村中医医疗工作对口帮扶制度，市、旗县区人民政府卫生健康行政主管部门应当会同人力资源和社会保障部门制定中医药从业人员服务基层薪酬补偿机制，
会同办理
-/
def check_12f800b63261_11 : Rule := ⟨.joint, "建立市、旗县区中医医疗机构对农村中医医疗工作对口帮扶制度，市、旗县区人民政府卫生健康行政主管部门", "会同人力资源和社会保障部门", "制定中医药从业人员服务基层薪酬补偿机制"⟩
theorem rule_12f800b63261_11 (e : Evidence) :
    review check_12f800b63261_11 e = .complete ↔ fulfilled check_12f800b63261_11 e :=
  complete_iff check_12f800b63261_11 e
example : tests check_12f800b63261_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第十七条（节选）　各级绿化委员会应当及时查处并将处理结果向社会公布。
及时办理
-/
def check_8b889ea7ac66_17 : Rule := ⟨.time, "各级绿化委员会", "及时", "查处并将处理结果向社会公布"⟩
theorem rule_8b889ea7ac66_17 (e : Evidence) :
    review check_8b889ea7ac66_17 e = .complete ↔ fulfilled check_8b889ea7ac66_17 e :=
  complete_iff check_8b889ea7ac66_17 e
example : tests check_8b889ea7ac66_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第十条（节选）　接到报告的古树名木主管部门应当及时进行调查、认定和建档。
及时办理
-/
def check_0f193815e908_10 : Rule := ⟨.time, "接到报告的古树名木主管部门", "及时", "进行调查、认定和建档"⟩
theorem rule_0f193815e908_10 (e : Evidence) :
    review check_0f193815e908_10 e = .complete ↔ fulfilled check_0f193815e908_10 e :=
  complete_iff check_0f193815e908_10 e
example : tests check_0f193815e908_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第十七条（节选）　在巡查中发现古树名木生长有异常情况或者环境状况影响古树名木生长的，古树名木主管部门应当及时采取保护和救治措施，
及时办理
-/
def check_0f193815e908_17 : Rule := ⟨.time, "在巡查中发现古树名木生长有异常情况或者环境状况影响古树名木生长的，古树名木主管部门", "及时", "采取保护和救治措施"⟩
theorem rule_0f193815e908_17 (e : Evidence) :
    review check_0f193815e908_17 e = .complete ↔ fulfilled check_0f193815e908_17 e :=
  complete_iff check_0f193815e908_17 e
example : tests check_0f193815e908_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第六条（节选）　对于规划查询，城乡规划主管部门应当按照政府信息公开的有关规定提供相关信息。
依指定依据办理
-/
def check_24cb41f81f3e_6 : Rule := ⟨.basis, "对于规划查询，城乡规划主管部门", "按照政府信息公开的有关规定", "提供相关信息"⟩
theorem rule_24cb41f81f3e_6 (e : Evidence) :
    review check_24cb41f81f3e_6 e = .complete ↔ fulfilled check_24cb41f81f3e_6 e :=
  complete_iff check_24cb41f81f3e_6 e
example : tests check_24cb41f81f3e_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第三十一条（节选）　建设单位或者个人向城乡规划主管部门申请规划许可，应当如实提交有关材料、反映真实情况，
如实提供
-/
def check_24cb41f81f3e_31 : Rule := ⟨.truthful, "建设单位或者个人向城乡规划主管部门申请规划许可，", "如实", "提交有关材料、反映真实情况"⟩
theorem rule_24cb41f81f3e_31 (e : Evidence) :
    review check_24cb41f81f3e_31 e = .complete ↔ fulfilled check_24cb41f81f3e_31 e :=
  complete_iff check_24cb41f81f3e_31 e
example : tests check_24cb41f81f3e_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第三十二条（节选）　供水企业应当按照国家有关规定设置供水管网测压点，
依指定依据办理
-/
def check_b3d531296679_32 : Rule := ⟨.basis, "供水企业", "按照国家有关规定", "设置供水管网测压点"⟩
theorem rule_b3d531296679_32 (e : Evidence) :
    review check_b3d531296679_32 e = .complete ↔ fulfilled check_b3d531296679_32 e :=
  complete_iff check_b3d531296679_32 e
example : tests check_b3d531296679_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二十三条（节选）　城市排水主管部门要定期对排入城市排水管网的污水进行监测，如排放污水超过环境保护标准的，应当及时向环境保护部门通报。
及时办理
-/
def check_8b736f9ce5ff_23 : Rule := ⟨.time, "城市排水主管部门要定期对排入城市排水管网的污水进行监测，如排放污水超过环境保护标准的，", "及时", "向环境保护部门通报"⟩
theorem rule_8b736f9ce5ff_23 (e : Evidence) :
    review check_8b736f9ce5ff_23 e = .complete ↔ fulfilled check_8b736f9ce5ff_23 e :=
  complete_iff check_8b736f9ce5ff_23 e
example : tests check_8b736f9ce5ff_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第十二条（节选）　城市主干道的人行道，应当按照国家有关法律法规规定设置无障碍通道。
依指定依据办理
-/
def check_096d2dc21377_12 : Rule := ⟨.basis, "城市主干道的人行道，", "按照国家有关法律法规规定", "设置无障碍通道"⟩
theorem rule_096d2dc21377_12 (e : Evidence) :
    review check_096d2dc21377_12 e = .complete ↔ fulfilled check_096d2dc21377_12 e :=
  complete_iff check_096d2dc21377_12 e
example : tests check_096d2dc21377_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第十条（节选）　按照国家或者自治区大气污染防治要求，需要执行更严格排放要求的企业事业单位和其他生产经营者，应当及时变更排污许可证。
及时办理
-/
def check_27e40f54ab2c_10 : Rule := ⟨.time, "按照国家或者自治区大气污染防治要求，需要执行更严格排放要求的企业事业单位和其他生产经营者，", "及时", "变更排污许可证"⟩
theorem rule_27e40f54ab2c_10 (e : Evidence) :
    review check_27e40f54ab2c_10 e = .complete ↔ fulfilled check_27e40f54ab2c_10 e :=
  complete_iff check_27e40f54ab2c_10 e
example : tests check_27e40f54ab2c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第十三条（节选）　经批准在大黑河郊野公园生态保护区域内建设市政设施、停车场等公益性工程项目的建设单位以及施工单位，应当按照相关法律、法规的规定办理建设审批手续，
依指定依据办理
-/
def check_e2fa5d33bf04_13 : Rule := ⟨.basis, "经批准在大黑河郊野公园生态保护区域内建设市政设施、停车场等公益性工程项目的建设单位以及施工单位，", "按照相关法律、法规的规定", "办理建设审批手续"⟩
theorem rule_e2fa5d33bf04_13 (e : Evidence) :
    review check_e2fa5d33bf04_13 e = .complete ↔ fulfilled check_e2fa5d33bf04_13 e :=
  complete_iff check_e2fa5d33bf04_13 e
example : tests check_e2fa5d33bf04_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十二条（节选）　用人单位和劳动者应当如实提供相关信息。
如实提供
-/
def check_b867e2a67988_32 : Rule := ⟨.truthful, "用人单位和劳动者", "如实", "提供相关信息"⟩
theorem rule_b867e2a67988_32 (e : Evidence) :
    review check_b867e2a67988_32 e = .complete ↔ fulfilled check_b867e2a67988_32 e :=
  complete_iff check_b867e2a67988_32 e
example : tests check_b867e2a67988_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第十三条（节选）　有重大安全隐患的，还应当及时向同级人民政府和市房屋使用安全管理行政主管部门报告。
及时办理
-/
def check_c6254c05db57_13 : Rule := ⟨.time, "有重大安全隐患的，还", "及时", "向同级人民政府和市房屋使用安全管理行政主管部门报告"⟩
theorem rule_c6254c05db57_13 (e : Evidence) :
    review check_c6254c05db57_13 e = .complete ↔ fulfilled check_c6254c05db57_13 e :=
  complete_iff check_c6254c05db57_13 e
example : tests check_c6254c05db57_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二十四条（节选）　经鉴定属于危险房屋的，房屋安全鉴定机构应当及时将鉴定结论告知房屋使用安全责任人，
及时办理
-/
def check_c6254c05db57_24 : Rule := ⟨.time, "经鉴定属于危险房屋的，房屋安全鉴定机构", "及时", "将鉴定结论告知房屋使用安全责任人"⟩
theorem rule_c6254c05db57_24 (e : Evidence) :
    review check_c6254c05db57_24 e = .complete ↔ fulfilled check_c6254c05db57_24 e :=
  complete_iff check_c6254c05db57_24 e
example : tests check_c6254c05db57_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第四十二条（节选）　对职责范围内的事项，受理举报或者投诉的部门应当及时核查、处理；
及时办理
-/
def check_c6254c05db57_42 : Rule := ⟨.time, "对职责范围内的事项，受理举报或者投诉的部门", "及时", "核查、处理"⟩
theorem rule_c6254c05db57_42 (e : Evidence) :
    review check_c6254c05db57_42 e = .complete ↔ fulfilled check_c6254c05db57_42 e :=
  complete_iff check_c6254c05db57_42 e
example : tests check_c6254c05db57_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第二十条（节选）　市、旗县区人民政府或者行业主管部门应当及时对诉求进行分析研判，
及时办理
-/
def check_31938b23826a_20 : Rule := ⟨.time, "市、旗县区人民政府或者行业主管部门", "及时", "对诉求进行分析研判"⟩
theorem rule_31938b23826a_20 (e : Evidence) :
    review check_31938b23826a_20 e = .complete ↔ fulfilled check_31938b23826a_20 e :=
  complete_iff check_31938b23826a_20 e
example : tests check_31938b23826a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第二十五条（节选）　市、旗县区人民政府应当定期就诉求热点区域、热点事项、群诉事项以及高频诉求人等，
周期办理
-/
def check_31938b23826a_25 : Rule := ⟨.period, "市、旗县区人民政府", "定期", "就诉求热点区域、热点事项、群诉事项以及高频诉求人等"⟩
theorem rule_31938b23826a_25 (e : Evidence) :
    review check_31938b23826a_25 e = .complete ↔ fulfilled check_31938b23826a_25 e :=
  complete_iff check_31938b23826a_25 e
example : tests check_31938b23826a_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第三十条（节选）　承办单位在办理诉求过程中发现可能引发突发事件、公共事件等风险隐患，经研判后应当及时向相关职能部门通报，
及时办理
-/
def check_31938b23826a_30 : Rule := ⟨.time, "承办单位在办理诉求过程中发现可能引发突发事件、公共事件等风险隐患，经研判后", "及时", "向相关职能部门通报"⟩
theorem rule_31938b23826a_30 (e : Evidence) :
    review check_31938b23826a_30 e = .complete ↔ fulfilled check_31938b23826a_30 e :=
  complete_iff check_31938b23826a_30 e
example : tests check_31938b23826a_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第三十一条（节选）　承办单位负责知识库内容的报送，应当及时更新、完善涉及本单位、本行业的知识库信息。
及时办理
-/
def check_31938b23826a_31 : Rule := ⟨.time, "承办单位负责知识库内容的报送，", "及时", "更新、完善涉及本单位、本行业的知识库信息"⟩
theorem rule_31938b23826a_31 (e : Evidence) :
    review check_31938b23826a_31 e = .complete ↔ fulfilled check_31938b23826a_31 e :=
  complete_iff check_31938b23826a_31 e
example : tests check_31938b23826a_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二十二条（节选）　在市政公共基础设施、公用事业范围或者由政府投资运营的机场、车站、地铁、码头、医疗机构、体育场馆、风景名胜区等人员密集场所，应当按照有关规定配备独立的母婴室和设置方便残疾人、儿童及行动不便者使用的厕位或者亲子共用厕位。
依指定依据办理
-/
def check_693b3424b1c4_22 : Rule := ⟨.basis, "在市政公共基础设施、公用事业范围或者由政府投资运营的机场、车站、地铁、码头、医疗机构、体育场馆、风景名胜区等人员密集场所，", "按照有关规定", "配备独立的母婴室和设置方便残疾人、儿童及行动不便者使用的厕位或者亲子共用厕位"⟩
theorem rule_693b3424b1c4_22 (e : Evidence) :
    review check_693b3424b1c4_22 e = .complete ↔ fulfilled check_693b3424b1c4_22 e :=
  complete_iff check_693b3424b1c4_22 e
example : tests check_693b3424b1c4_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第十九条（节选）　在检查中发现重大水土流失违法事件，水行政主管部门应当及时向上一级水行政主管部门报告。
及时办理
-/
def check_15edd20c3e19_19 : Rule := ⟨.time, "在检查中发现重大水土流失违法事件，水行政主管部门", "及时", "向上一级水行政主管部门报告"⟩
theorem rule_15edd20c3e19_19 (e : Evidence) :
    review check_15edd20c3e19_19 e = .complete ↔ fulfilled check_15edd20c3e19_19 e :=
  complete_iff check_15edd20c3e19_19 e
example : tests check_15edd20c3e19_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第十三条（节选）　市人民政府水行政主管部门应当会同有关部门根据自治区下达的用水总量控制指标，
会同办理
-/
def check_254c8a2a0995_13 : Rule := ⟨.joint, "市人民政府水行政主管部门", "会同有关部门", "根据自治区下达的用水总量控制指标"⟩
theorem rule_254c8a2a0995_13 (e : Evidence) :
    review check_254c8a2a0995_13 e = .complete ↔ fulfilled check_254c8a2a0995_13 e :=
  complete_iff check_254c8a2a0995_13 e
example : tests check_254c8a2a0995_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第三十八条（节选）　市、旗县区人民政府水行政主管部门应当及时更新用水统计调查基本单位名录库，
及时办理
-/
def check_254c8a2a0995_38 : Rule := ⟨.time, "市、旗县区人民政府水行政主管部门", "及时", "更新用水统计调查基本单位名录库"⟩
theorem rule_254c8a2a0995_38 (e : Evidence) :
    review check_254c8a2a0995_38 e = .complete ↔ fulfilled check_254c8a2a0995_38 e :=
  complete_iff check_254c8a2a0995_38 e
example : tests check_254c8a2a0995_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第十条（节选）　市、旗县区人民政府住房和城乡建设主管部门应当会同自然资源、生态环境、水行政、林业和草原、城市管理等部门编制海绵城市专项规划，
会同办理
-/
def check_ca3361116b48_10 : Rule := ⟨.joint, "市、旗县区人民政府住房和城乡建设主管部门", "会同自然资源、生态环境、水行政、林业和草原、城市管理等部门", "编制海绵城市专项规划"⟩
theorem rule_ca3361116b48_10 (e : Evidence) :
    review check_ca3361116b48_10 e = .complete ↔ fulfilled check_ca3361116b48_10 e :=
  complete_iff check_ca3361116b48_10 e
example : tests check_ca3361116b48_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第六条（节选）　市、旗县区人民政府林业草原主管部门应当会同自然资源等有关部门加强湿地保护数字化、智慧化建设，
会同办理
-/
def check_73999f8dd6fe_6 : Rule := ⟨.joint, "市、旗县区人民政府林业草原主管部门", "会同自然资源等有关部门", "加强湿地保护数字化、智慧化建设"⟩
theorem rule_73999f8dd6fe_6 (e : Evidence) :
    review check_73999f8dd6fe_6 e = .complete ↔ fulfilled check_73999f8dd6fe_6 e :=
  complete_iff check_73999f8dd6fe_6 e
example : tests check_73999f8dd6fe_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第二十一条（节选）　市人民政府生态环境主管部门应当会同气象主管机构建立健全会商机制，
会同办理
-/
def check_f589ed6a6f43_21 : Rule := ⟨.joint, "市人民政府生态环境主管部门", "会同气象主管机构", "建立健全会商机制"⟩
theorem rule_f589ed6a6f43_21 (e : Evidence) :
    review check_f589ed6a6f43_21 e = .complete ↔ fulfilled check_f589ed6a6f43_21 e :=
  complete_iff check_f589ed6a6f43_21 e
example : tests check_f589ed6a6f43_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第四十三条（节选）　燃气运输车辆和车辆安装、携带的压力容器应当定期进行安全技术状况检验。
周期办理
-/
def check_88d370355f8e_43 : Rule := ⟨.period, "燃气运输车辆和车辆安装、携带的压力容器", "定期", "进行安全技术状况检验"⟩
theorem rule_88d370355f8e_43 (e : Evidence) :
    review check_88d370355f8e_43 e = .complete ↔ fulfilled check_88d370355f8e_43 e :=
  complete_iff check_88d370355f8e_43 e
example : tests check_88d370355f8e_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第六条（节选）　市和旗县区爱卫会应当每年至少召开两次会议，
逐年办理
-/
def check_0efe65f382f1_6 : Rule := ⟨.period, "市和旗县区爱卫会", "每年", "至少召开两次会议"⟩
theorem rule_0efe65f382f1_6 (e : Evidence) :
    review check_0efe65f382f1_6 e = .complete ↔ fulfilled check_0efe65f382f1_6 e :=
  complete_iff check_0efe65f382f1_6 e
example : tests check_0efe65f382f1_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第二十四条（节选）　志愿消防队、微型消防站应当定期开展灭火技能训练、防火巡查培训，
周期办理
-/
def check_fd4f3347fa18_24 : Rule := ⟨.period, "志愿消防队、微型消防站", "定期", "开展灭火技能训练、防火巡查培训"⟩
theorem rule_fd4f3347fa18_24 (e : Evidence) :
    review check_fd4f3347fa18_24 e = .complete ↔ fulfilled check_fd4f3347fa18_24 e :=
  complete_iff check_fd4f3347fa18_24 e
example : tests check_fd4f3347fa18_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五十九条（节选）　监察委员会、人民法院、人民检察院依法行使职权时，对存在社会治理隐患的单位，应当及时提出监察建议、司法建议、检察建议，
及时办理
-/
def check_926fa9078f70_59 : Rule := ⟨.time, "监察委员会、人民法院、人民检察院依法行使职权时，对存在社会治理隐患的单位，", "及时", "提出监察建议、司法建议、检察建议"⟩
theorem rule_926fa9078f70_59 (e : Evidence) :
    review check_926fa9078f70_59 e = .complete ↔ fulfilled check_926fa9078f70_59 e :=
  complete_iff check_926fa9078f70_59 e
example : tests check_926fa9078f70_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第二十条（节选）　对有突出贡献的高层次科学技术人员，应当按照有关规定提供便利、给予奖励。
依指定依据办理
-/
def check_adc4bb2b4d44_20 : Rule := ⟨.basis, "对有突出贡献的高层次科学技术人员，", "按照有关规定", "提供便利、给予奖励"⟩
theorem rule_adc4bb2b4d44_20 (e : Evidence) :
    review check_adc4bb2b4d44_20 e = .complete ↔ fulfilled check_adc4bb2b4d44_20 e :=
  complete_iff check_adc4bb2b4d44_20 e
example : tests check_adc4bb2b4d44_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第十四条（节选）　网络信息内容服务平台应当及时受理并优先处理涉及未成年人网络虚假信息的投诉、举报。
及时办理
-/
def check_fd355c1b82ca_14 : Rule := ⟨.time, "网络信息内容服务平台", "及时", "受理并优先处理涉及未成年人网络虚假信息的投诉、举报"⟩
theorem rule_fd355c1b82ca_14 (e : Evidence) :
    review check_fd355c1b82ca_14 e = .complete ↔ fulfilled check_fd355c1b82ca_14 e :=
  complete_iff check_fd355c1b82ca_14 e
example : tests check_fd355c1b82ca_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第十八条（节选）　对收到的举报线索，应当及时依法处理；
及时办理
-/
def check_fd355c1b82ca_18 : Rule := ⟨.time, "对收到的举报线索，", "及时", "依法处理"⟩
theorem rule_fd355c1b82ca_18 (e : Evidence) :
    review check_fd355c1b82ca_18 e = .complete ↔ fulfilled check_fd355c1b82ca_18 e :=
  complete_iff check_fd355c1b82ca_18 e
example : tests check_fd355c1b82ca_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十八条（节选）　市人民政府生态环境主管部门应当会同农业农村、水行政主管部门加强对农田灌溉用水水质的管理，
会同办理
-/
def check_869544b9b7d2_18 : Rule := ⟨.joint, "市人民政府生态环境主管部门", "会同农业农村、水行政主管部门", "加强对农田灌溉用水水质的管理"⟩
theorem rule_869544b9b7d2_18 (e : Evidence) :
    review check_869544b9b7d2_18 e = .complete ↔ fulfilled check_869544b9b7d2_18 e :=
  complete_iff check_869544b9b7d2_18 e
example : tests check_869544b9b7d2_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十三条（节选）　供水企业应当定期检修供水设施，
周期办理
-/
def check_f1a076bad943_23 : Rule := ⟨.period, "供水企业", "定期", "检修供水设施"⟩
theorem rule_f1a076bad943_23 (e : Evidence) :
    review check_f1a076bad943_23 e = .complete ↔ fulfilled check_f1a076bad943_23 e :=
  complete_iff check_f1a076bad943_23 e
example : tests check_f1a076bad943_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第三十三条（节选）　对复杂疑难问题，应当及时上报、逐级解决。
及时办理
-/
def check_f0d140b1bfe4_33 : Rule := ⟨.time, "对复杂疑难问题，", "及时", "上报、逐级解决"⟩
theorem rule_f0d140b1bfe4_33 (e : Evidence) :
    review check_f0d140b1bfe4_33 e = .complete ↔ fulfilled check_f0d140b1bfe4_33 e :=
  complete_iff check_f0d140b1bfe4_33 e
example : tests check_f0d140b1bfe4_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第十七条（节选）　从事院前医疗急救服务的救护车应当按照有关规定配备警报器、标志灯具，
依指定依据办理
-/
def check_46212efc5109_17 : Rule := ⟨.basis, "从事院前医疗急救服务的救护车", "按照有关规定", "配备警报器、标志灯具"⟩
theorem rule_46212efc5109_17 (e : Evidence) :
    review check_46212efc5109_17 e = .complete ↔ fulfilled check_46212efc5109_17 e :=
  complete_iff check_46212efc5109_17 e
example : tests check_46212efc5109_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第六条（节选）　市人民政府对在促进开发区高质量发展工作中做出突出贡献的单位和个人，应当按照国家和自治区有关规定给予表彰奖励。
依指定依据办理
-/
def check_0cf026b22bab_6 : Rule := ⟨.basis, "市人民政府对在促进开发区高质量发展工作中做出突出贡献的单位和个人，", "按照国家和自治区有关规定", "给予表彰奖励"⟩
theorem rule_0cf026b22bab_6 (e : Evidence) :
    review check_0cf026b22bab_6 e = .complete ↔ fulfilled check_0cf026b22bab_6 e :=
  complete_iff check_0cf026b22bab_6 e
example : tests check_0cf026b22bab_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
