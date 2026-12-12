import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第三十一条（节选）　省人民政府教育行政部门、省教育招生考试机构应当会同有关部门建立健全符合本省职业教育特点的考试招生制度，
会同办理
-/
def check_c0c90a627d25_31 : Rule := ⟨.joint, "省人民政府教育行政部门、省教育招生考试机构", "会同有关部门", "建立健全符合本省职业教育特点的考试招生制度"⟩
theorem rule_c0c90a627d25_31 (e : Evidence) :
    review check_c0c90a627d25_31 e = .complete ↔ fulfilled check_c0c90a627d25_31 e :=
  complete_iff check_c0c90a627d25_31 e
example : tests check_c0c90a627d25_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第五条（节选）　广播、电视、报刊等媒体应当及时宣传报道见义勇为先进事迹，
及时办理
-/
def check_2ddc3bb664dd_5 : Rule := ⟨.time, "广播、电视、报刊等媒体", "及时", "宣传报道见义勇为先进事迹"⟩
theorem rule_2ddc3bb664dd_5 (e : Evidence) :
    review check_2ddc3bb664dd_5 e = .complete ↔ fulfilled check_2ddc3bb664dd_5 e :=
  complete_iff check_2ddc3bb664dd_5 e
example : tests check_2ddc3bb664dd_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第十四条（节选）　任何单位和个人对正在实施见义勇为的人员，应当及时予以援助；
及时办理
-/
def check_2ddc3bb664dd_14 : Rule := ⟨.time, "任何单位和个人对正在实施见义勇为的人员，", "及时", "予以援助"⟩
theorem rule_2ddc3bb664dd_14 (e : Evidence) :
    review check_2ddc3bb664dd_14 e = .complete ↔ fulfilled check_2ddc3bb664dd_14 e :=
  complete_iff check_2ddc3bb664dd_14 e
example : tests check_2ddc3bb664dd_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第四条（节选）　辅警应当按照国务院有关规定履行职责。
依指定依据办理
-/
def check_7a31d4aad759_4 : Rule := ⟨.basis, "辅警", "按照国务院有关规定", "履行职责"⟩
theorem rule_7a31d4aad759_4 (e : Evidence) :
    review check_7a31d4aad759_4 e = .complete ↔ fulfilled check_7a31d4aad759_4 e :=
  complete_iff check_7a31d4aad759_4 e
example : tests check_7a31d4aad759_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十四条（节选）　超越前方车辆时，只准借用相邻的一条机动车道，超越前方车辆后应当立即驶回原车道。
立即办理
-/
def check_3964195a0ce9_24 : Rule := ⟨.time, "超越前方车辆时，只准借用相邻的一条机动车道，超越前方车辆后", "立即", "驶回原车道"⟩
theorem rule_3964195a0ce9_24 (e : Evidence) :
    review check_3964195a0ce9_24 e = .complete ↔ fulfilled check_3964195a0ce9_24 e :=
  complete_iff check_3964195a0ce9_24 e
example : tests check_3964195a0ce9_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第三十七条（节选）　发生重特大交通事故，当地人民政府应当立即组织公安、交通、消防、卫生、安全生产监督管理等部门赶赴现场，
立即办理
-/
def check_3964195a0ce9_37 : Rule := ⟨.time, "发生重特大交通事故，当地人民政府", "立即", "组织公安、交通、消防、卫生、安全生产监督管理等部门赶赴现场"⟩
theorem rule_3964195a0ce9_37 (e : Evidence) :
    review check_3964195a0ce9_37 e = .complete ↔ fulfilled check_3964195a0ce9_37 e :=
  complete_iff check_3964195a0ce9_37 e
example : tests check_3964195a0ce9_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第三十八条（节选）　发现交通事故受伤人员，过往车辆驾乘人员、行人以及其他有关人员应当及时报告急救医疗单位和公安机关交通管理部门。
及时办理
-/
def check_3964195a0ce9_38 : Rule := ⟨.time, "发现交通事故受伤人员，过往车辆驾乘人员、行人以及其他有关人员", "及时", "报告急救医疗单位和公安机关交通管理部门"⟩
theorem rule_3964195a0ce9_38 (e : Evidence) :
    review check_3964195a0ce9_38 e = .complete ↔ fulfilled check_3964195a0ce9_38 e :=
  complete_iff check_3964195a0ce9_38 e
example : tests check_3964195a0ce9_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第十八条（节选）　提供定制客运网络信息服务的电子商务平台应当依照国家规定办理市场主体登记、互联网信息服务许可或者备案等有关手续。
依指定依据办理
-/
def check_aaf8dcfed04b_18 : Rule := ⟨.basis, "提供定制客运网络信息服务的电子商务平台", "依照国家规定", "办理市场主体登记、互联网信息服务许可或者备案等有关手续"⟩
theorem rule_aaf8dcfed04b_18 (e : Evidence) :
    review check_aaf8dcfed04b_18 e = .complete ↔ fulfilled check_aaf8dcfed04b_18 e :=
  complete_iff check_aaf8dcfed04b_18 e
example : tests check_aaf8dcfed04b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第三十九条（节选）　道路旅客运输站（场）的客运车辆未能按时发车的，经营者应当及时发布信息，
及时办理
-/
def check_aaf8dcfed04b_39 : Rule := ⟨.time, "道路旅客运输站（场）的客运车辆未能按时发车的，经营者", "及时", "发布信息"⟩
theorem rule_aaf8dcfed04b_39 (e : Evidence) :
    review check_aaf8dcfed04b_39 e = .complete ↔ fulfilled check_aaf8dcfed04b_39 e :=
  complete_iff check_aaf8dcfed04b_39 e
example : tests check_aaf8dcfed04b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第四十六条（节选）　道路运输车辆应当按照国家有关规定进行检验检测、技术等级评定。
依指定依据办理
-/
def check_aaf8dcfed04b_46 : Rule := ⟨.basis, "道路运输车辆", "按照国家有关规定", "进行检验检测、技术等级评定"⟩
theorem rule_aaf8dcfed04b_46 (e : Evidence) :
    review check_aaf8dcfed04b_46 e = .complete ↔ fulfilled check_aaf8dcfed04b_46 e :=
  complete_iff check_aaf8dcfed04b_46 e
example : tests check_aaf8dcfed04b_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第八条（节选）　在野生植物物种的天然集中分布区域，应当依照有关法律、法规的规定建立自然保护地。
依指定依据办理
-/
def check_172c9066cf00_8 : Rule := ⟨.basis, "在野生植物物种的天然集中分布区域，", "依照有关法律、法规的规定", "建立自然保护地"⟩
theorem rule_172c9066cf00_8 (e : Evidence) :
    review check_172c9066cf00_8 e = .complete ↔ fulfilled check_172c9066cf00_8 e :=
  complete_iff check_172c9066cf00_8 e
example : tests check_172c9066cf00_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第五十一条（节选）　地震灾害发生后，省人民政府应当及时组织开展地震灾害损失调查评估工作，
及时办理
-/
def check_8ce0bf711ffe_51 : Rule := ⟨.time, "地震灾害发生后，省人民政府", "及时", "组织开展地震灾害损失调查评估工作"⟩
theorem rule_8ce0bf711ffe_51 (e : Evidence) :
    review check_8ce0bf711ffe_51 e = .complete ↔ fulfilled check_8ce0bf711ffe_51 e :=
  complete_iff check_8ce0bf711ffe_51 e
example : tests check_8ce0bf711ffe_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第二十七条（节选）　县级以上人民政府文化主管部门应当定期对本级非物质文化遗产代表性项目的保护情况进行监督检查，
周期办理
-/
def check_29e69fa4323d_27 : Rule := ⟨.period, "县级以上人民政府文化主管部门", "定期", "对本级非物质文化遗产代表性项目的保护情况进行监督检查"⟩
theorem rule_29e69fa4323d_27 (e : Evidence) :
    review check_29e69fa4323d_27 e = .complete ↔ fulfilled check_29e69fa4323d_27 e :=
  complete_iff check_29e69fa4323d_27 e
example : tests check_29e69fa4323d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第四十条（节选）　列入非物质文化遗产代表性项目名录的传统工艺、制作技艺和艺术表现方法以及其他技艺，属于国家秘密或者商业秘密的，应当按照国家有关法律、法规的规定采取相应的保密措施。
依指定依据办理
-/
def check_29e69fa4323d_40 : Rule := ⟨.basis, "列入非物质文化遗产代表性项目名录的传统工艺、制作技艺和艺术表现方法以及其他技艺，属于国家秘密或者商业秘密的，", "按照国家有关法律、法规的规定", "采取相应的保密措施"⟩
theorem rule_29e69fa4323d_40 (e : Evidence) :
    review check_29e69fa4323d_40 e = .complete ↔ fulfilled check_29e69fa4323d_40 e :=
  complete_iff check_29e69fa4323d_40 e
example : tests check_29e69fa4323d_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第三十条（节选）　在进行建设工程、农业生产或者其他作业中，任何单位或者个人发现革命文物，应当立即保护现场，
立即办理
-/
def check_79fafb9e3bc0_30 : Rule := ⟨.time, "在进行建设工程、农业生产或者其他作业中，任何单位或者个人发现革命文物，", "立即", "保护现场"⟩
theorem rule_79fafb9e3bc0_30 (e : Evidence) :
    review check_79fafb9e3bc0_30 e = .complete ↔ fulfilled check_79fafb9e3bc0_30 e :=
  complete_iff check_79fafb9e3bc0_30 e
example : tests check_79fafb9e3bc0_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第三十六条（节选）　国有革命博物馆、革命纪念馆应当免费向社会开放。
免费办理
-/
def check_79fafb9e3bc0_36 : Rule := ⟨.free, "国有革命博物馆、革命纪念馆", "免费", "向社会开放"⟩
theorem rule_79fafb9e3bc0_36 (e : Evidence) :
    review check_79fafb9e3bc0_36 e = .complete ↔ fulfilled check_79fafb9e3bc0_36 e :=
  complete_iff check_79fafb9e3bc0_36 e
example : tests check_79fafb9e3bc0_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第五十一条（节选）　革命老区所在地县级以上人民代表大会常务委员会、乡（镇）人民代表大会主席团应当定期听取和审议本级人民政府促进革命老区发展的专项工作报告，
周期办理
-/
def check_55b46a71c163_51 : Rule := ⟨.period, "革命老区所在地县级以上人民代表大会常务委员会、乡（镇）人民代表大会主席团", "定期", "听取和审议本级人民政府促进革命老区发展的专项工作报告"⟩
theorem rule_55b46a71c163_51 (e : Evidence) :
    review check_55b46a71c163_51 e = .complete ↔ fulfilled check_55b46a71c163_51 e :=
  complete_iff check_55b46a71c163_51 e
example : tests check_55b46a71c163_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第二十九条（节选）　县级以上人民政府对审计发现的预算执行和其他财政收支的重大问题，应当及时向本级人民代表大会常务委员会报告。
及时办理
-/
def check_cf2a0aa1c7dd_29 : Rule := ⟨.time, "县级以上人民政府对审计发现的预算执行和其他财政收支的重大问题，", "及时", "向本级人民代表大会常务委员会报告"⟩
theorem rule_cf2a0aa1c7dd_29 (e : Evidence) :
    review check_cf2a0aa1c7dd_29 e = .complete ↔ fulfilled check_cf2a0aa1c7dd_29 e :=
  complete_iff check_cf2a0aa1c7dd_29 e
example : tests check_cf2a0aa1c7dd_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第三十九条（节选）　人民政府财政部门应当及时反馈处理情况。
及时办理
-/
def check_cf2a0aa1c7dd_39 : Rule := ⟨.time, "人民政府财政部门", "及时", "反馈处理情况"⟩
theorem rule_cf2a0aa1c7dd_39 (e : Evidence) :
    review check_cf2a0aa1c7dd_39 e = .complete ↔ fulfilled check_cf2a0aa1c7dd_39 e :=
  complete_iff check_cf2a0aa1c7dd_39 e
example : tests check_cf2a0aa1c7dd_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第二十五条（节选）　小作坊应当如实记录批发食品的名称、规格、数量、生产日期、保质期、购货者名称及联系方式、销售日期等，
如实提供
-/
def check_a3d89c95c867_25 : Rule := ⟨.truthful, "小作坊", "如实", "记录批发食品的名称、规格、数量、生产日期、保质期、购货者名称及联系方式、销售日期等"⟩
theorem rule_a3d89c95c867_25 (e : Evidence) :
    review check_a3d89c95c867_25 e = .complete ↔ fulfilled check_a3d89c95c867_25 e :=
  complete_iff check_a3d89c95c867_25 e
example : tests check_a3d89c95c867_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第三十三条（节选）　在规定经营时间结束后，应当及时清理场地，
及时办理
-/
def check_a3d89c95c867_33 : Rule := ⟨.time, "在规定经营时间结束后，", "及时", "清理场地"⟩
theorem rule_a3d89c95c867_33 (e : Evidence) :
    review check_a3d89c95c867_33 e = .complete ↔ fulfilled check_a3d89c95c867_33 e :=
  complete_iff check_a3d89c95c867_33 e
example : tests check_a3d89c95c867_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第三十五条（节选）　监督检查结果、抽样检验结果应当及时向社会公布。
及时办理
-/
def check_a3d89c95c867_35 : Rule := ⟨.time, "监督检查结果、抽样检验结果", "及时", "向社会公布"⟩
theorem rule_a3d89c95c867_35 (e : Evidence) :
    review check_a3d89c95c867_35 e = .complete ↔ fulfilled check_a3d89c95c867_35 e :=
  complete_iff check_a3d89c95c867_35 e
example : tests check_a3d89c95c867_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第二十六条（节选）　黄河工程发生险情时，当地人民政府和防汛指挥部应当及时组织人力、物力进行抢护，
及时办理
-/
def check_c05832e41427_26 : Rule := ⟨.time, "黄河工程发生险情时，当地人民政府和防汛指挥部", "及时", "组织人力、物力进行抢护"⟩
theorem rule_c05832e41427_26 (e : Evidence) :
    review check_c05832e41427_26 e = .complete ↔ fulfilled check_c05832e41427_26 e :=
  complete_iff check_c05832e41427_26 e
example : tests check_c05832e41427_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第二十六条（节选）　在汛期，气象部门应当及时向防汛指挥机构及其黄河防汛办事机构提供长期、中期、短期天气预报和实时雨量信息。
及时办理
-/
def check_ae42efeacc0d_26 : Rule := ⟨.time, "在汛期，气象部门", "及时", "向防汛指挥机构及其黄河防汛办事机构提供长期、中期、短期天气预报和实时雨量信息"⟩
theorem rule_ae42efeacc0d_26 (e : Evidence) :
    review check_ae42efeacc0d_26 e = .complete ↔ fulfilled check_ae42efeacc0d_26 e :=
  complete_iff check_ae42efeacc0d_26 e
example : tests check_ae42efeacc0d_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
