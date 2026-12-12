import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第十条（节选）　各片区管委会应当定期向省人民政府有关部门、片区所在地省辖市人民政府有关部门通报有关经济社会管理权限的履行情况。
周期办理
-/
def check_47349151b751_10 : Rule := ⟨.period, "各片区管委会", "定期", "向省人民政府有关部门、片区所在地省辖市人民政府有关部门通报有关经济社会管理权限的履行情况"⟩
theorem rule_47349151b751_10 (e : Evidence) :
    review check_47349151b751_10 e = .complete ↔ fulfilled check_47349151b751_10 e :=
  complete_iff check_47349151b751_10 e
example : tests check_47349151b751_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十八条（节选）　各片区管委会、驻片区机构和有关部门应当及时将监管信息纳入全国一体化监管平台，
及时办理
-/
def check_47349151b751_48 : Rule := ⟨.time, "各片区管委会、驻片区机构和有关部门", "及时", "将监管信息纳入全国一体化监管平台"⟩
theorem rule_47349151b751_48 (e : Evidence) :
    review check_47349151b751_48 e = .complete ↔ fulfilled check_47349151b751_48 e :=
  complete_iff check_47349151b751_48 e
example : tests check_47349151b751_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十八条（节选）　自贸试验区改革创新需要调整或者暂时停止适用有关地方性法规、地方政府规章的，有关部门应当及时提出意见，
及时办理
-/
def check_47349151b751_58 : Rule := ⟨.time, "自贸试验区改革创新需要调整或者暂时停止适用有关地方性法规、地方政府规章的，有关部门", "及时", "提出意见"⟩
theorem rule_47349151b751_58 (e : Evidence) :
    review check_47349151b751_58 e = .complete ↔ fulfilled check_47349151b751_58 e :=
  complete_iff check_47349151b751_58 e
example : tests check_47349151b751_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第八条（节选）　设区的市、县（市、区）人民政府对在发明创造、促进专利技术产业化以及其他专利促进与保护工作中取得显著成绩的单位和个人，应当按照国家和本省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_7c9c807c1a6a_8 : Rule := ⟨.basis, "设区的市、县（市、区）人民政府对在发明创造、促进专利技术产业化以及其他专利促进与保护工作中取得显著成绩的单位和个人，", "按照国家和本省有关规定", "给予表彰和奖励"⟩
theorem rule_7c9c807c1a6a_8 (e : Evidence) :
    review check_7c9c807c1a6a_8 e = .complete ↔ fulfilled check_7c9c807c1a6a_8 e :=
  complete_iff check_7c9c807c1a6a_8 e
example : tests check_7c9c807c1a6a_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第三十二条（节选）　省中医药主管部门应当会同药品监督管理部门制定中药代煎服务规范，
会同办理
-/
def check_43f39eac41b4_32 : Rule := ⟨.joint, "省中医药主管部门", "会同药品监督管理部门", "制定中药代煎服务规范"⟩
theorem rule_43f39eac41b4_32 (e : Evidence) :
    review check_43f39eac41b4_32 e = .complete ↔ fulfilled check_43f39eac41b4_32 e :=
  complete_iff check_43f39eac41b4_32 e
example : tests check_43f39eac41b4_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第四十四条（节选）　省人民政府工业和信息化主管部门应当定期开展中小微企业发展环境评估，
周期办理
-/
def check_5c94361fb9ef_44 : Rule := ⟨.period, "省人民政府工业和信息化主管部门", "定期", "开展中小微企业发展环境评估"⟩
theorem rule_5c94361fb9ef_44 (e : Evidence) :
    review check_5c94361fb9ef_44 e = .complete ↔ fulfilled check_5c94361fb9ef_44 e :=
  complete_iff check_5c94361fb9ef_44 e
example : tests check_5c94361fb9ef_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第十一条（节选）　建设项目竣工后，应当及时清理场地，
及时办理
-/
def check_9d14d090eaf7_11 : Rule := ⟨.time, "建设项目竣工后，", "及时", "清理场地"⟩
theorem rule_9d14d090eaf7_11 (e : Evidence) :
    review check_9d14d090eaf7_11 e = .complete ↔ fulfilled check_9d14d090eaf7_11 e :=
  complete_iff check_9d14d090eaf7_11 e
example : tests check_9d14d090eaf7_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第二十二条（节选）　年检不合格的，应当立即进行检修，
立即办理
-/
def check_8d38401746cb_22 : Rule := ⟨.time, "年检不合格的，", "立即", "进行检修"⟩
theorem rule_8d38401746cb_22 (e : Evidence) :
    review check_8d38401746cb_22 e = .complete ↔ fulfilled check_8d38401746cb_22 e :=
  complete_iff check_8d38401746cb_22 e
example : tests check_8d38401746cb_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第二十条（节选）　承办单位收到代表建议、批评和意见后，应当及时研究办理，
及时办理
-/
def check_399f28a2a29b_20 : Rule := ⟨.time, "承办单位收到代表建议、批评和意见后，", "及时", "研究办理"⟩
theorem rule_399f28a2a29b_20 (e : Evidence) :
    review check_399f28a2a29b_20 e = .complete ↔ fulfilled check_399f28a2a29b_20 e :=
  complete_iff check_399f28a2a29b_20 e
example : tests check_399f28a2a29b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十六条（节选）　省人大常委会任命的地方国家机关工作人员，工作变动和退休、辞职的，应当按照法律程序和有关规定办理任免手续；
依指定依据办理
-/
def check_a3d9d05d8c08_46 : Rule := ⟨.basis, "省人大常委会任命的地方国家机关工作人员，工作变动和退休、辞职的，", "按照法律程序和有关规定", "办理任免手续"⟩
theorem rule_a3d9d05d8c08_46 (e : Evidence) :
    review check_a3d9d05d8c08_46 e = .complete ↔ fulfilled check_a3d9d05d8c08_46 e :=
  complete_iff check_a3d9d05d8c08_46 e
example : tests check_a3d9d05d8c08_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第十条（节选）　有关办理情况应当及时向省人大常委会报告。
及时办理
-/
def check_3f32698cdd79_10 : Rule := ⟨.time, "有关办理情况", "及时", "向省人大常委会报告"⟩
theorem rule_3f32698cdd79_10 (e : Evidence) :
    review check_3f32698cdd79_10 e = .complete ↔ fulfilled check_3f32698cdd79_10 e :=
  complete_iff check_3f32698cdd79_10 e
example : tests check_3f32698cdd79_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十四条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向省人大常委会秘书长报告。
及时办理
-/
def check_eeb93629a5ec_14 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向省人大常委会秘书长报告"⟩
theorem rule_eeb93629a5ec_14 (e : Evidence) :
    review check_eeb93629a5ec_14 e = .complete ↔ fulfilled check_eeb93629a5ec_14 e :=
  complete_iff check_eeb93629a5ec_14 e
example : tests check_eeb93629a5ec_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十六条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向省人大常委会提交研究处理情况报告。
及时办理
-/
def check_eeb93629a5ec_36 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向省人大常委会提交研究处理情况报告"⟩
theorem rule_eeb93629a5ec_36 (e : Evidence) :
    review check_eeb93629a5ec_36 e = .complete ↔ fulfilled check_eeb93629a5ec_36 e :=
  complete_iff check_eeb93629a5ec_36 e
example : tests check_eeb93629a5ec_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十七条（节选）　候选人的提名人应当如实向会议介绍候选人的基本情况，
如实提供
-/
def check_f58f26040028_47 : Rule := ⟨.truthful, "候选人的提名人", "如实", "向会议介绍候选人的基本情况"⟩
theorem rule_f58f26040028_47 (e : Evidence) :
    review check_f58f26040028_47 e = .complete ↔ fulfilled check_f58f26040028_47 e :=
  complete_iff check_f58f26040028_47 e
example : tests check_f58f26040028_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第三十条（节选）　企业各种财务报表应当定期向职工董事、职工监事通报，
周期办理
-/
def check_f0fc8ef0cdff_30 : Rule := ⟨.period, "企业各种财务报表", "定期", "向职工董事、职工监事通报"⟩
theorem rule_f0fc8ef0cdff_30 (e : Evidence) :
    review check_f0fc8ef0cdff_30 e = .complete ↔ fulfilled check_f0fc8ef0cdff_30 e :=
  complete_iff check_f0fc8ef0cdff_30 e
example : tests check_f0fc8ef0cdff_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第十八条（节选）　上一级地方工会对集体合同有异议的，应当及时通知双方首席代表，
及时办理
-/
def check_7badb2e6bccf_18 : Rule := ⟨.time, "上一级地方工会对集体合同有异议的，", "及时", "通知双方首席代表"⟩
theorem rule_7badb2e6bccf_18 (e : Evidence) :
    review check_7badb2e6bccf_18 e = .complete ↔ fulfilled check_7badb2e6bccf_18 e :=
  complete_iff check_7badb2e6bccf_18 e
example : tests check_7badb2e6bccf_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第三十七条（节选）　公共资源交易管理部门应当会同有关部门加强公共资源交易监管，
会同办理
-/
def check_691b26ad3739_37 : Rule := ⟨.joint, "公共资源交易管理部门", "会同有关部门", "加强公共资源交易监管"⟩
theorem rule_691b26ad3739_37 (e : Evidence) :
    review check_691b26ad3739_37 e = .complete ↔ fulfilled check_691b26ad3739_37 e :=
  complete_iff check_691b26ad3739_37 e
example : tests check_691b26ad3739_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第四十条（节选）　住房公积金管理中心应当每年定期向同级财政部门和住房公积金管理委员会报送财务报告，
逐年办理
-/
def check_df76a975640b_40 : Rule := ⟨.period, "住房公积金管理中心", "每年", "定期向同级财政部门和住房公积金管理委员会报送财务报告"⟩
theorem rule_df76a975640b_40 (e : Evidence) :
    review check_df76a975640b_40 e = .complete ↔ fulfilled check_df76a975640b_40 e :=
  complete_iff check_df76a975640b_40 e
example : tests check_df76a975640b_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第二十一条（节选）　重要电力用户和对供电可靠性有特殊要求的用电人，应当根据有关规定配备多路电源、自备应急电源以及采取非电性质的应急措施。
依指定依据办理
-/
def check_257d9f1ff3e6_21 : Rule := ⟨.basis, "重要电力用户和对供电可靠性有特殊要求的用电人，", "根据有关规定", "配备多路电源、自备应急电源以及采取非电性质的应急措施"⟩
theorem rule_257d9f1ff3e6_21 (e : Evidence) :
    review check_257d9f1ff3e6_21 e = .complete ↔ fulfilled check_257d9f1ff3e6_21 e :=
  complete_iff check_257d9f1ff3e6_21 e
example : tests check_257d9f1ff3e6_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第十五条（节选）　人民法院在办理案件时，发现涉及征收税款、税收保全、税收强制执行等事项的，应当及时通知税务机关。
及时办理
-/
def check_79443357d75e_15 : Rule := ⟨.time, "人民法院在办理案件时，发现涉及征收税款、税收保全、税收强制执行等事项的，", "及时", "通知税务机关"⟩
theorem rule_79443357d75e_15 (e : Evidence) :
    review check_79443357d75e_15 e = .complete ↔ fulfilled check_79443357d75e_15 e :=
  complete_iff check_79443357d75e_15 e
example : tests check_79443357d75e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第三十五条（节选）　对涉及国家秘密的信息网络和信息系统应当按照国家有关规定做好保密工作。
依指定依据办理
-/
def check_87e005b3f4a7_35 : Rule := ⟨.basis, "对涉及国家秘密的信息网络和信息系统", "按照国家有关规定", "做好保密工作"⟩
theorem rule_87e005b3f4a7_35 (e : Evidence) :
    review check_87e005b3f4a7_35 e = .complete ↔ fulfilled check_87e005b3f4a7_35 e :=
  complete_iff check_87e005b3f4a7_35 e
example : tests check_87e005b3f4a7_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第十五条（节选）　公路建设项目应当按照法律、法规以及公路工程技术标准和合同的规定进行设计、施工和监理。
依指定依据办理
-/
def check_23b4da955db5_15 : Rule := ⟨.basis, "公路建设项目", "按照法律、法规以及公路工程技术标准和合同的规定", "进行设计、施工和监理"⟩
theorem rule_23b4da955db5_15 (e : Evidence) :
    review check_23b4da955db5_15 e = .complete ↔ fulfilled check_23b4da955db5_15 e :=
  complete_iff check_23b4da955db5_15 e
example : tests check_23b4da955db5_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第六十九条（节选）　省、设区的市人民政府民政部门应当会同同级市场监管部门制定养老服务相关标准，
会同办理
-/
def check_6c7ad6bbc85f_69 : Rule := ⟨.joint, "省、设区的市人民政府民政部门", "会同同级市场监管部门", "制定养老服务相关标准"⟩
theorem rule_6c7ad6bbc85f_69 (e : Evidence) :
    review check_6c7ad6bbc85f_69 e = .complete ↔ fulfilled check_6c7ad6bbc85f_69 e :=
  complete_iff check_6c7ad6bbc85f_69 e
example : tests check_6c7ad6bbc85f_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二十六条（节选）　通航建筑物应当定期保养、维护，
周期办理
-/
def check_35f68b6191dd_26 : Rule := ⟨.period, "通航建筑物", "定期", "保养、维护"⟩
theorem rule_35f68b6191dd_26 (e : Evidence) :
    review check_35f68b6191dd_26 e = .complete ↔ fulfilled check_35f68b6191dd_26 e :=
  complete_iff check_35f68b6191dd_26 e
example : tests check_35f68b6191dd_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二十八条（节选）　设区的市、县级人民政府交通运输主管部门发现与航道有关的工程存在影响航道安全畅通隐患时，应当及时通知其权属单位，
及时办理
-/
def check_35f68b6191dd_28 : Rule := ⟨.time, "设区的市、县级人民政府交通运输主管部门发现与航道有关的工程存在影响航道安全畅通隐患时，", "及时", "通知其权属单位"⟩
theorem rule_35f68b6191dd_28 (e : Evidence) :
    review check_35f68b6191dd_28 e = .complete ↔ fulfilled check_35f68b6191dd_28 e :=
  complete_iff check_35f68b6191dd_28 e
example : tests check_35f68b6191dd_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第三十八条（节选）　港口经营人、水路运输经营者应当按照有关规定提供或者报送统计信息。
依指定依据办理
-/
def check_35f68b6191dd_38 : Rule := ⟨.basis, "港口经营人、水路运输经营者", "按照有关规定", "提供或者报送统计信息"⟩
theorem rule_35f68b6191dd_38 (e : Evidence) :
    review check_35f68b6191dd_38 e = .complete ↔ fulfilled check_35f68b6191dd_38 e :=
  complete_iff check_35f68b6191dd_38 e
example : tests check_35f68b6191dd_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第四十五条（节选）　县级以上人民政府自然资源部门应当按照国家有关规定给予农民专业合作社粮食烘干、仓储、农机具存放、冷藏保鲜等生产性配套辅助设施用地支持；
依指定依据办理
-/
def check_7d6005b5c16f_45 : Rule := ⟨.basis, "县级以上人民政府自然资源部门", "按照国家有关规定", "给予农民专业合作社粮食烘干、仓储、农机具存放、冷藏保鲜等生产性配套辅助设施用地支持"⟩
theorem rule_7d6005b5c16f_45 (e : Evidence) :
    review check_7d6005b5c16f_45 e = .complete ↔ fulfilled check_7d6005b5c16f_45 e :=
  complete_iff check_7d6005b5c16f_45 e
example : tests check_7d6005b5c16f_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第四十七条（节选）　风险源档案内的企业事业单位应当定期开展风险排查和应急演练，
周期办理
-/
def check_8c4887704ab6_47 : Rule := ⟨.period, "风险源档案内的企业事业单位", "定期", "开展风险排查和应急演练"⟩
theorem rule_8c4887704ab6_47 (e : Evidence) :
    review check_8c4887704ab6_47 e = .complete ↔ fulfilled check_8c4887704ab6_47 e :=
  complete_iff check_8c4887704ab6_47 e
example : tests check_8c4887704ab6_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十五条（节选）　经批准的历史文化名城保护规划、重点保护区和传统风貌协调区的详细规划，所在地的人民政府应当及时予以公布。
及时办理
-/
def check_053fc9e6f8cb_15 : Rule := ⟨.time, "经批准的历史文化名城保护规划、重点保护区和传统风貌协调区的详细规划，所在地的人民政府", "及时", "予以公布"⟩
theorem rule_053fc9e6f8cb_15 (e : Evidence) :
    review check_053fc9e6f8cb_15 e = .complete ↔ fulfilled check_053fc9e6f8cb_15 e :=
  complete_iff check_053fc9e6f8cb_15 e
example : tests check_053fc9e6f8cb_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第二十三条（节选）　历史文化名城所在地的城市规划行政主管部门应当会同文物行政主管部门对历史文化名城保护工作进行监督检查，
会同办理
-/
def check_053fc9e6f8cb_23 : Rule := ⟨.joint, "历史文化名城所在地的城市规划行政主管部门", "会同文物行政主管部门", "对历史文化名城保护工作进行监督检查"⟩
theorem rule_053fc9e6f8cb_23 (e : Evidence) :
    review check_053fc9e6f8cb_23 e = .complete ↔ fulfilled check_053fc9e6f8cb_23 e :=
  complete_iff check_053fc9e6f8cb_23 e
example : tests check_053fc9e6f8cb_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二十七条（节选）　村（居）民委员会、妇女联合会发现加害人违反告诫书再次实施家庭暴力的，应当及时向公安机关反映，
及时办理
-/
def check_88c8522c2377_27 : Rule := ⟨.time, "村（居）民委员会、妇女联合会发现加害人违反告诫书再次实施家庭暴力的，", "及时", "向公安机关反映"⟩
theorem rule_88c8522c2377_27 (e : Evidence) :
    review check_88c8522c2377_27 e = .complete ↔ fulfilled check_88c8522c2377_27 e :=
  complete_iff check_88c8522c2377_27 e
example : tests check_88c8522c2377_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十二条（节选）　临时庇护场所应当及时接收家庭暴力受害人，
及时办理
-/
def check_88c8522c2377_32 : Rule := ⟨.time, "临时庇护场所", "及时", "接收家庭暴力受害人"⟩
theorem rule_88c8522c2377_32 (e : Evidence) :
    review check_88c8522c2377_32 e = .complete ↔ fulfilled check_88c8522c2377_32 e :=
  complete_iff check_88c8522c2377_32 e
example : tests check_88c8522c2377_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第十八条（节选）　民营科技企业的科技人员出境进行学术交流、科技考察、科技合作、科技展览、商务洽谈等活动，有关部门应当及时办理审批手续。
及时办理
-/
def check_dbcb42a5546b_18 : Rule := ⟨.time, "民营科技企业的科技人员出境进行学术交流、科技考察、科技合作、科技展览、商务洽谈等活动，有关部门", "及时", "办理审批手续"⟩
theorem rule_dbcb42a5546b_18 (e : Evidence) :
    review check_dbcb42a5546b_18 e = .complete ↔ fulfilled check_dbcb42a5546b_18 e :=
  complete_iff check_dbcb42a5546b_18 e
example : tests check_dbcb42a5546b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第二十三条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当及时向代表反馈。
及时办理
-/
def check_79487aff9e8d_23 : Rule := ⟨.time, "有关机关、组织对报告中提出的意见和建议的研究处理情况", "及时", "向代表反馈"⟩
theorem rule_79487aff9e8d_23 (e : Evidence) :
    review check_79487aff9e8d_23 e = .complete ↔ fulfilled check_79487aff9e8d_23 e :=
  complete_iff check_79487aff9e8d_23 e
example : tests check_79487aff9e8d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第十条（节选）　省、设区的市人民政府生态环境主管部门应当会同有关部门制定固体废物污染环境防治专项规划，
会同办理
-/
def check_044d9136fc0b_10 : Rule := ⟨.joint, "省、设区的市人民政府生态环境主管部门", "会同有关部门", "制定固体废物污染环境防治专项规划"⟩
theorem rule_044d9136fc0b_10 (e : Evidence) :
    review check_044d9136fc0b_10 e = .complete ↔ fulfilled check_044d9136fc0b_10 e :=
  complete_iff check_044d9136fc0b_10 e
example : tests check_044d9136fc0b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第十八条（节选）　发现固体废物的名称、数量、特性、形态等与审批内容或者报送信息不符的，接受单位应当及时告知省外移出单位，
及时办理
-/
def check_044d9136fc0b_18 : Rule := ⟨.time, "发现固体废物的名称、数量、特性、形态等与审批内容或者报送信息不符的，接受单位", "及时", "告知省外移出单位"⟩
theorem rule_044d9136fc0b_18 (e : Evidence) :
    review check_044d9136fc0b_18 e = .complete ↔ fulfilled check_044d9136fc0b_18 e :=
  complete_iff check_044d9136fc0b_18 e
example : tests check_044d9136fc0b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第三十三条（节选）　转移危险废物的，应当按照国家有关规定如实填写、运行危险废物电子或者纸质转移联单，
依指定依据办理
-/
def check_044d9136fc0b_33 : Rule := ⟨.basis, "转移危险废物的，", "按照国家有关规定", "如实填写、运行危险废物电子或者纸质转移联单"⟩
theorem rule_044d9136fc0b_33 (e : Evidence) :
    review check_044d9136fc0b_33 e = .complete ↔ fulfilled check_044d9136fc0b_33 e :=
  complete_iff check_044d9136fc0b_33 e
example : tests check_044d9136fc0b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第三十五条（节选）　危险废物产生、收集、贮存、运输、利用和处置单位应当每年对本单位从事相关工作的人员进行法律法规、专业技术、应急处置等知识和技能培训。
逐年办理
-/
def check_044d9136fc0b_35 : Rule := ⟨.period, "危险废物产生、收集、贮存、运输、利用和处置单位", "每年", "对本单位从事相关工作的人员进行法律法规、专业技术、应急处置等知识和技能培训"⟩
theorem rule_044d9136fc0b_35 (e : Evidence) :
    review check_044d9136fc0b_35 e = .complete ↔ fulfilled check_044d9136fc0b_35 e :=
  complete_iff check_044d9136fc0b_35 e
example : tests check_044d9136fc0b_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第五十七条（节选）　生活垃圾焚烧处理设施产生的飞灰，应当按照国家和省有关规定进行无害化处理，
依指定依据办理
-/
def check_044d9136fc0b_57 : Rule := ⟨.basis, "生活垃圾焚烧处理设施产生的飞灰，", "按照国家和省有关规定", "进行无害化处理"⟩
theorem rule_044d9136fc0b_57 (e : Evidence) :
    review check_044d9136fc0b_57 e = .complete ↔ fulfilled check_044d9136fc0b_57 e :=
  complete_iff check_044d9136fc0b_57 e
example : tests check_044d9136fc0b_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第二十条（节选）　土地管理部门对土地违法案件进行调查时，有关单位和个人应当如实回答询问，
如实提供
-/
def check_da4667a964d0_20 : Rule := ⟨.truthful, "土地管理部门对土地违法案件进行调查时，有关单位和个人", "如实", "回答询问"⟩
theorem rule_da4667a964d0_20 (e : Evidence) :
    review check_da4667a964d0_20 e = .complete ↔ fulfilled check_da4667a964d0_20 e :=
  complete_iff check_da4667a964d0_20 e
example : tests check_da4667a964d0_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第二十七条（节选）　上级土地管理部门对下级人民政府的土地违法行政行为，应当及时报告同级人民政府予以撤销、纠正。
及时办理
-/
def check_da4667a964d0_27 : Rule := ⟨.time, "上级土地管理部门对下级人民政府的土地违法行政行为，", "及时", "报告同级人民政府予以撤销、纠正"⟩
theorem rule_da4667a964d0_27 (e : Evidence) :
    review check_da4667a964d0_27 e = .complete ↔ fulfilled check_da4667a964d0_27 e :=
  complete_iff check_da4667a964d0_27 e
example : tests check_da4667a964d0_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第十七条（节选）　省、设区的市人民政府生态环境主管部门应当定期对名录内单位周边土壤污染状况进行监测，
周期办理
-/
def check_e299141fd178_17 : Rule := ⟨.period, "省、设区的市人民政府生态环境主管部门", "定期", "对名录内单位周边土壤污染状况进行监测"⟩
theorem rule_e299141fd178_17 (e : Evidence) :
    review check_e299141fd178_17 e = .complete ↔ fulfilled check_e299141fd178_17 e :=
  complete_iff check_e299141fd178_17 e
example : tests check_e299141fd178_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第十八条（节选）　生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人，应当按照有关规定采取有效措施，
依指定依据办理
-/
def check_e299141fd178_18 : Rule := ⟨.basis, "生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人，", "按照有关规定", "采取有效措施"⟩
theorem rule_e299141fd178_18 (e : Evidence) :
    review check_e299141fd178_18 e = .complete ↔ fulfilled check_e299141fd178_18 e :=
  complete_iff check_e299141fd178_18 e
example : tests check_e299141fd178_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第三十九条（节选）　未利用地、复垦土地等拟开垦为耕地的，县级以上人民政府农业农村主管部门应当会同生态环境、自然资源主管部门开展土壤污染状况调查，
会同办理
-/
def check_e299141fd178_39 : Rule := ⟨.joint, "未利用地、复垦土地等拟开垦为耕地的，县级以上人民政府农业农村主管部门", "会同生态环境、自然资源主管部门", "开展土壤污染状况调查"⟩
theorem rule_e299141fd178_39 (e : Evidence) :
    review check_e299141fd178_39 e = .complete ↔ fulfilled check_e299141fd178_39 e :=
  complete_iff check_e299141fd178_39 e
example : tests check_e299141fd178_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第四十条（节选）　对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的农用地地块，县级以上人民政府农业农村、林业主管部门应当会同生态环境、自然资源主管部门组织进行土壤污染风险评估，
会同办理
-/
def check_e299141fd178_40 : Rule := ⟨.joint, "对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的农用地地块，县级以上人民政府农业农村、林业主管部门", "会同生态环境、自然资源主管部门", "组织进行土壤污染风险评估"⟩
theorem rule_e299141fd178_40 (e : Evidence) :
    review check_e299141fd178_40 e = .complete ↔ fulfilled check_e299141fd178_40 e :=
  complete_iff check_e299141fd178_40 e
example : tests check_e299141fd178_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第四十八条（节选）　对土壤污染状况调查报告评审表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人应当按照国务院生态环境主管部门的规定进行土壤污染风险评估，
依指定依据办理
-/
def check_e299141fd178_48 : Rule := ⟨.basis, "对土壤污染状况调查报告评审表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人", "按照国务院生态环境主管部门的规定", "进行土壤污染风险评估"⟩
theorem rule_e299141fd178_48 (e : Evidence) :
    review check_e299141fd178_48 e = .complete ↔ fulfilled check_e299141fd178_48 e :=
  complete_iff check_e299141fd178_48 e
example : tests check_e299141fd178_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第五十七条（节选）　地方性法规在省人民代表大会及其常务委员会会议通过后，其文本以及草案的说明、审议结果报告等，应当及时在省人民代表大会常务委员会公报、河南人大网上刊载，
及时办理
-/
def check_8f72b9c1c125_57 : Rule := ⟨.time, "地方性法规在省人民代表大会及其常务委员会会议通过后，其文本以及草案的说明、审议结果报告等，", "及时", "在省人民代表大会常务委员会公报、河南人大网上刊载"⟩
theorem rule_8f72b9c1c125_57 (e : Evidence) :
    review check_8f72b9c1c125_57 e = .complete ↔ fulfilled check_8f72b9c1c125_57 e :=
  complete_iff check_8f72b9c1c125_57 e
example : tests check_8f72b9c1c125_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第三十四条（节选）　因科学研究、教学、科学普及或者对古生物化石进行抢救性保护等需要，发掘古生物化石的，应当按照国家规定报有批准权的自然资源主管部门批准。
依指定依据办理
-/
def check_c9dd69faef50_34 : Rule := ⟨.basis, "因科学研究、教学、科学普及或者对古生物化石进行抢救性保护等需要，发掘古生物化石的，", "按照国家规定", "报有批准权的自然资源主管部门批准"⟩
theorem rule_c9dd69faef50_34 (e : Evidence) :
    review check_c9dd69faef50_34 e = .complete ↔ fulfilled check_c9dd69faef50_34 e :=
  complete_iff check_c9dd69faef50_34 e
example : tests check_c9dd69faef50_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四十三条（节选）　无偿收回划拨土地使用权的，对地上建筑物、其他附着物，县级以上人民政府应当根据实际情况并按有关规定给予补偿。
依指定依据办理
-/
def check_169e13b00238_43 : Rule := ⟨.basis, "无偿收回划拨土地使用权的，对地上建筑物、其他附着物，县级以上人民政府", "根据实际情况并按有关规定", "给予补偿"⟩
theorem rule_169e13b00238_43 (e : Evidence) :
    review check_169e13b00238_43 e = .complete ↔ fulfilled check_169e13b00238_43 e :=
  complete_iff check_169e13b00238_43 e
example : tests check_169e13b00238_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第二十一条（节选）　城镇排水与污水处理安全事故或者突发事件发生后，设施维护运营单位应当立即启动本单位应急预案，
立即办理
-/
def check_3cca5c803ff5_21 : Rule := ⟨.time, "城镇排水与污水处理安全事故或者突发事件发生后，设施维护运营单位", "立即", "启动本单位应急预案"⟩
theorem rule_3cca5c803ff5_21 (e : Evidence) :
    review check_3cca5c803ff5_21 e = .complete ↔ fulfilled check_3cca5c803ff5_21 e :=
  complete_iff check_3cca5c803ff5_21 e
example : tests check_3cca5c803ff5_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第三十八条（节选）　向城镇排水与污水处理设施排放污水的单位和个人，应当按照国家和本省有关规定缴纳污水处理费。
依指定依据办理
-/
def check_3cca5c803ff5_38 : Rule := ⟨.basis, "向城镇排水与污水处理设施排放污水的单位和个人，", "按照国家和本省有关规定", "缴纳污水处理费"⟩
theorem rule_3cca5c803ff5_38 (e : Evidence) :
    review check_3cca5c803ff5_38 e = .complete ↔ fulfilled check_3cca5c803ff5_38 e :=
  complete_iff check_3cca5c803ff5_38 e
example : tests check_3cca5c803ff5_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第二十六条（节选）　省人民政府发展改革主管部门应当会同工业和信息化、生态环境等主管部门组织实施煤炭消费减量替代，
会同办理
-/
def check_770015c23e98_26 : Rule := ⟨.joint, "省人民政府发展改革主管部门", "会同工业和信息化、生态环境等主管部门", "组织实施煤炭消费减量替代"⟩
theorem rule_770015c23e98_26 (e : Evidence) :
    review check_770015c23e98_26 e = .complete ↔ fulfilled check_770015c23e98_26 e :=
  complete_iff check_770015c23e98_26 e
example : tests check_770015c23e98_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第五十四条（节选）　从事畜禽养殖、屠宰生产经营活动的单位和个人，应当及时对污水、畜禽粪便尸体进行收集、贮存、清运和无害化处理，
及时办理
-/
def check_770015c23e98_54 : Rule := ⟨.time, "从事畜禽养殖、屠宰生产经营活动的单位和个人，", "及时", "对污水、畜禽粪便尸体进行收集、贮存、清运和无害化处理"⟩
theorem rule_770015c23e98_54 (e : Evidence) :
    review check_770015c23e98_54 e = .complete ↔ fulfilled check_770015c23e98_54 e :=
  complete_iff check_770015c23e98_54 e
example : tests check_770015c23e98_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第十一条（节选）　省人民政府财政部门应当定期商省人民政府人力资源社会保障部门、社会保险经办机构制定财政专户资金购买国债和转存定期存款计划。
周期办理
-/
def check_7cb307de9bd4_11 : Rule := ⟨.period, "省人民政府财政部门", "定期", "商省人民政府人力资源社会保障部门、社会保险经办机构制定财政专户资金购买国债和转存定期存款计划"⟩
theorem rule_7cb307de9bd4_11 (e : Evidence) :
    review check_7cb307de9bd4_11 e = .complete ↔ fulfilled check_7cb307de9bd4_11 e :=
  complete_iff check_7cb307de9bd4_11 e
example : tests check_7cb307de9bd4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第三十五条（节选）　个人出现停止享受失业保险待遇情形的，用人单位、待遇享受人员或者其亲属应当及时告知社会保险经办机构。
及时办理
-/
def check_7cb307de9bd4_35 : Rule := ⟨.time, "个人出现停止享受失业保险待遇情形的，用人单位、待遇享受人员或者其亲属", "及时", "告知社会保险经办机构"⟩
theorem rule_7cb307de9bd4_35 (e : Evidence) :
    review check_7cb307de9bd4_35 e = .complete ↔ fulfilled check_7cb307de9bd4_35 e :=
  complete_iff check_7cb307de9bd4_35 e
example : tests check_7cb307de9bd4_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三十二条（节选）　矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目，应当按照国家有关规定进行安全评价，
依指定依据办理
-/
def check_7112b0c8b543_32 : Rule := ⟨.basis, "矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目，", "按照国家有关规定", "进行安全评价"⟩
theorem rule_7112b0c8b543_32 (e : Evidence) :
    review check_7112b0c8b543_32 e = .complete ↔ fulfilled check_7112b0c8b543_32 e :=
  complete_iff check_7112b0c8b543_32 e
example : tests check_7112b0c8b543_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第五十一条（节选）　生产经营单位发生生产安全事故后，应当立即启动应急救援预案，
立即办理
-/
def check_7112b0c8b543_51 : Rule := ⟨.time, "生产经营单位发生生产安全事故后，", "立即", "启动应急救援预案"⟩
theorem rule_7112b0c8b543_51 (e : Evidence) :
    review check_7112b0c8b543_51 e = .complete ↔ fulfilled check_7112b0c8b543_51 e :=
  complete_iff check_7112b0c8b543_51 e
example : tests check_7112b0c8b543_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第二十条（节选）　考古发掘单位完成安阳殷墟考古发掘后，应当及时向省、安阳市文物主管部门及安阳殷墟保护管理机构报送出土文物清单和保护意见，
及时办理
-/
def check_76fb7f13717f_20 : Rule := ⟨.time, "考古发掘单位完成安阳殷墟考古发掘后，", "及时", "向省、安阳市文物主管部门及安阳殷墟保护管理机构报送出土文物清单和保护意见"⟩
theorem rule_76fb7f13717f_20 (e : Evidence) :
    review check_76fb7f13717f_20 e = .complete ↔ fulfilled check_76fb7f13717f_20 e :=
  complete_iff check_76fb7f13717f_20 e
example : tests check_76fb7f13717f_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第二十五条（节选）　县级以上人民政府应当定期对学校校舍及教育场地、设施、设备进行安全检查，
周期办理
-/
def check_4f5560a58513_25 : Rule := ⟨.period, "县级以上人民政府", "定期", "对学校校舍及教育场地、设施、设备进行安全检查"⟩
theorem rule_4f5560a58513_25 (e : Evidence) :
    review check_4f5560a58513_25 e = .complete ↔ fulfilled check_4f5560a58513_25 e :=
  complete_iff check_4f5560a58513_25 e
example : tests check_4f5560a58513_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第十七条（节选）　平时使用公用人民防空工程的单位或个人，应当按照国家、主管大军区和本省有关规定缴纳人民防空工程使用费。
依指定依据办理
-/
def check_d12e171e09d9_17 : Rule := ⟨.basis, "平时使用公用人民防空工程的单位或个人，", "按照国家、主管大军区和本省有关规定", "缴纳人民防空工程使用费"⟩
theorem rule_d12e171e09d9_17 (e : Evidence) :
    review check_d12e171e09d9_17 e = .complete ↔ fulfilled check_d12e171e09d9_17 e :=
  complete_iff check_d12e171e09d9_17 e
example : tests check_d12e171e09d9_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第二十八条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当及时向代表反馈。
及时办理
-/
def check_f1c7849e8b92_28 : Rule := ⟨.time, "有关机关、组织对报告中提出的意见和建议的研究处理情况", "及时", "向代表反馈"⟩
theorem rule_f1c7849e8b92_28 (e : Evidence) :
    review check_f1c7849e8b92_28 e = .complete ↔ fulfilled check_f1c7849e8b92_28 e :=
  complete_iff check_f1c7849e8b92_28 e
example : tests check_f1c7849e8b92_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三十二条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_f1c7849e8b92_32 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_f1c7849e8b92_32 (e : Evidence) :
    review check_f1c7849e8b92_32 e = .complete ↔ fulfilled check_f1c7849e8b92_32 e :=
  complete_iff check_f1c7849e8b92_32 e
example : tests check_f1c7849e8b92_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三十九条（节选）　县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_f1c7849e8b92_39 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会和各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_f1c7849e8b92_39 (e : Evidence) :
    review check_f1c7849e8b92_39 e = .complete ↔ fulfilled check_f1c7849e8b92_39 e :=
  complete_iff check_f1c7849e8b92_39 e
example : tests check_f1c7849e8b92_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第五十八条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理或者责成有关机关调查处理；
及时办理
-/
def check_e172c3ca7463_58 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理或者责成有关机关调查处理"⟩
theorem rule_e172c3ca7463_58 (e : Evidence) :
    review check_e172c3ca7463_58 e = .complete ↔ fulfilled check_e172c3ca7463_58 e :=
  complete_iff check_e172c3ca7463_58 e
example : tests check_e172c3ca7463_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第十六条（节选）　农产品生产者应当及时清除、回收农用薄膜和农业投入品包装物；
及时办理
-/
def check_b94ffa642ef2_16 : Rule := ⟨.time, "农产品生产者", "及时", "清除、回收农用薄膜和农业投入品包装物"⟩
theorem rule_b94ffa642ef2_16 (e : Evidence) :
    review check_b94ffa642ef2_16 e = .complete ↔ fulfilled check_b94ffa642ef2_16 e :=
  complete_iff check_b94ffa642ef2_16 e
example : tests check_b94ffa642ef2_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第二十六条（节选）　发现涉嫌违法犯罪人员，应当立即向公安机关报告。
立即办理
-/
def check_0534e4eb8b9b_26 : Rule := ⟨.time, "发现涉嫌违法犯罪人员，", "立即", "向公安机关报告"⟩
theorem rule_0534e4eb8b9b_26 (e : Evidence) :
    review check_0534e4eb8b9b_26 e = .complete ↔ fulfilled check_0534e4eb8b9b_26 e :=
  complete_iff check_0534e4eb8b9b_26 e
example : tests check_0534e4eb8b9b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第三十六条（节选）　审计工作报告应当如实反映预算执行和其他财政收支的审计工作情况、审计评价、审计查出的问题和处理情况以及加强财政财务管理的意见建议。
如实提供
-/
def check_139da42093eb_36 : Rule := ⟨.truthful, "审计工作报告", "如实", "反映预算执行和其他财政收支的审计工作情况、审计评价、审计查出的问题和处理情况以及加强财政财务管理的意见建议"⟩
theorem rule_139da42093eb_36 (e : Evidence) :
    review check_139da42093eb_36 e = .complete ↔ fulfilled check_139da42093eb_36 e :=
  complete_iff check_139da42093eb_36 e
example : tests check_139da42093eb_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_139da42093eb_50 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_139da42093eb_50 (e : Evidence) :
    review check_139da42093eb_50 e = .complete ↔ fulfilled check_139da42093eb_50 e :=
  complete_iff check_139da42093eb_50 e
example : tests check_139da42093eb_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五十七条（节选）　常务委员会办事机构应当及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员。
及时办理
-/
def check_139da42093eb_57 : Rule := ⟨.time, "常务委员会办事机构", "及时", "将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员"⟩
theorem rule_139da42093eb_57 (e : Evidence) :
    review check_139da42093eb_57 e = .complete ↔ fulfilled check_139da42093eb_57 e :=
  complete_iff check_139da42093eb_57 e
example : tests check_139da42093eb_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第十三条（节选）　居民委员会每届任期五年，届满时应当及时举行换届选举，
及时办理
-/
def check_d2dd28b37cc8_13 : Rule := ⟨.time, "居民委员会每届任期五年，届满时", "及时", "举行换届选举"⟩
theorem rule_d2dd28b37cc8_13 (e : Evidence) :
    review check_d2dd28b37cc8_13 e = .complete ↔ fulfilled check_d2dd28b37cc8_13 e :=
  complete_iff check_d2dd28b37cc8_13 e
example : tests check_d2dd28b37cc8_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第十三条（节选）　体育彩票的公益金，应当按照国家有关规定对开展妇女体育活动给予支持。
依指定依据办理
-/
def check_cdbfca7e26ee_13 : Rule := ⟨.basis, "体育彩票的公益金，", "按照国家有关规定", "对开展妇女体育活动给予支持"⟩
theorem rule_cdbfca7e26ee_13 (e : Evidence) :
    review check_cdbfca7e26ee_13 e = .complete ↔ fulfilled check_cdbfca7e26ee_13 e :=
  complete_iff check_cdbfca7e26ee_13 e
example : tests check_cdbfca7e26ee_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第十七条（节选）　归侨、侨眷继承、接受境外亲友的遗产、遗赠或者赠与以及处分境外财产的，有关部门应当及时办理手续，
及时办理
-/
def check_89606e9ec8ea_17 : Rule := ⟨.time, "归侨、侨眷继承、接受境外亲友的遗产、遗赠或者赠与以及处分境外财产的，有关部门", "及时", "办理手续"⟩
theorem rule_89606e9ec8ea_17 (e : Evidence) :
    review check_89606e9ec8ea_17 e = .complete ↔ fulfilled check_89606e9ec8ea_17 e :=
  complete_iff check_89606e9ec8ea_17 e
example : tests check_89606e9ec8ea_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第三十二条（节选）　考古发掘单位完成考古发掘后，应当及时向省文物行政部门报送出土文物清单，
及时办理
-/
def check_25ba3f7da0ea_32 : Rule := ⟨.time, "考古发掘单位完成考古发掘后，", "及时", "向省文物行政部门报送出土文物清单"⟩
theorem rule_25ba3f7da0ea_32 (e : Evidence) :
    review check_25ba3f7da0ea_32 e = .complete ↔ fulfilled check_25ba3f7da0ea_32 e :=
  complete_iff check_25ba3f7da0ea_32 e
example : tests check_25ba3f7da0ea_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第十六条（节选）　选举日确定后应当及时向村民公告。
及时办理
-/
def check_d0c5150030bb_16 : Rule := ⟨.time, "选举日确定后", "及时", "向村民公告"⟩
theorem rule_d0c5150030bb_16 (e : Evidence) :
    review check_d0c5150030bb_16 e = .complete ↔ fulfilled check_d0c5150030bb_16 e :=
  complete_iff check_d0c5150030bb_16 e
example : tests check_d0c5150030bb_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十条（节选）　发现森林火情，县级以上人民政府应当立即组织应急管理、林业、公安等有关部门密切配合，
立即办理
-/
def check_e22dfacb51db_20 : Rule := ⟨.time, "发现森林火情，县级以上人民政府", "立即", "组织应急管理、林业、公安等有关部门密切配合"⟩
theorem rule_e22dfacb51db_20 (e : Evidence) :
    review check_e22dfacb51db_20 e = .complete ↔ fulfilled check_e22dfacb51db_20 e :=
  complete_iff check_e22dfacb51db_20 e
example : tests check_e22dfacb51db_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第二十一条（节选）　矿长应当定期向职工代表大会报告企业安全生产重大决策、安全措施计划及其执行情况。
周期办理
-/
def check_6ecc53321c72_21 : Rule := ⟨.period, "矿长", "定期", "向职工代表大会报告企业安全生产重大决策、安全措施计划及其执行情况"⟩
theorem rule_6ecc53321c72_21 (e : Evidence) :
    review check_6ecc53321c72_21 e = .complete ↔ fulfilled check_6ecc53321c72_21 e :=
  complete_iff check_6ecc53321c72_21 e
example : tests check_6ecc53321c72_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第二十七条（节选）　省农业、林业行政主管部门应当向社会公布主要农作物和主要林木名录。
社会公开
-/
def check_58f859f8a158_27 : Rule := ⟨.publicNotice, "省农业、林业行政主管部门", "向社会", "公布主要农作物和主要林木名录"⟩
theorem rule_58f859f8a158_27 (e : Evidence) :
    review check_58f859f8a158_27 e = .complete ↔ fulfilled check_58f859f8a158_27 e :=
  complete_iff check_58f859f8a158_27 e
example : tests check_58f859f8a158_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第七条（节选）　发生自然灾害和突发事件，当地红十字会应当及时组织救助，
及时办理
-/
def check_43d84fba478b_7 : Rule := ⟨.time, "发生自然灾害和突发事件，当地红十字会", "及时", "组织救助"⟩
theorem rule_43d84fba478b_7 (e : Evidence) :
    review check_43d84fba478b_7 e = .complete ↔ fulfilled check_43d84fba478b_7 e :=
  complete_iff check_43d84fba478b_7 e
example : tests check_43d84fba478b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第八十四条（节选）　省人民政府发展改革、文化和旅游部门应当会同黄河流域设区的市、县（市、区）人民政府组织开展黄河国家文化公园建设，
会同办理
-/
def check_4cc19201a494_84 : Rule := ⟨.joint, "省人民政府发展改革、文化和旅游部门", "会同黄河流域设区的市、县（市、区）人民政府", "组织开展黄河国家文化公园建设"⟩
theorem rule_4cc19201a494_84 (e : Evidence) :
    review check_4cc19201a494_84 e = .complete ↔ fulfilled check_4cc19201a494_84 e :=
  complete_iff check_4cc19201a494_84 e
example : tests check_4cc19201a494_84 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第六条（节选）　开采矿产资源，必须按照国家和本省有关规定缴纳资源税和资源补偿费。
依指定依据办理
-/
def check_82a48a07c49f_6 : Rule := ⟨.basis, "开采矿产资源，", "按照国家和本省有关规定", "缴纳资源税和资源补偿费"⟩
theorem rule_82a48a07c49f_6 (e : Evidence) :
    review check_82a48a07c49f_6 e = .complete ↔ fulfilled check_82a48a07c49f_6 e :=
  complete_iff check_82a48a07c49f_6 e
example : tests check_82a48a07c49f_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第四十一条（节选）　地质矿产管理部门调查了解勘查投入、勘查工作进展情况或对本辖区内矿山企业和个体采矿开采矿产资源的情况进行监督检查时，探矿权人或采矿权人应当如实报告并按规定提供有关资料，
如实提供
-/
def check_82a48a07c49f_41 : Rule := ⟨.truthful, "地质矿产管理部门调查了解勘查投入、勘查工作进展情况或对本辖区内矿山企业和个体采矿开采矿产资源的情况进行监督检查时，探矿权人或采矿权人", "如实", "报告并按规定提供有关资料"⟩
theorem rule_82a48a07c49f_41 (e : Evidence) :
    review check_82a48a07c49f_41 e = .complete ↔ fulfilled check_82a48a07c49f_41 e :=
  complete_iff check_82a48a07c49f_41 e
example : tests check_82a48a07c49f_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第三十九条（节选）　少数民族应当依照《河南省人口与计划生育条例》的规定实行计划生育，
依指定依据办理
-/
def check_07f843d22685_39 : Rule := ⟨.basis, "少数民族", "依照《河南省人口与计划生育条例》的规定", "实行计划生育"⟩
theorem rule_07f843d22685_39 (e : Evidence) :
    review check_07f843d22685_39 e = .complete ↔ fulfilled check_07f843d22685_39 e :=
  complete_iff check_07f843d22685_39 e
example : tests check_07f843d22685_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第二十五条（节选）　对监督过程中发现的在公平就业、职业伤害、休息休假、报酬获取、劳动保护等方面严重侵害职工劳动权益的问题和案件线索，应当及时提请政府有关部门或者司法机关依法处理。
及时办理
-/
def check_7ed7c9915be5_25 : Rule := ⟨.time, "对监督过程中发现的在公平就业、职业伤害、休息休假、报酬获取、劳动保护等方面严重侵害职工劳动权益的问题和案件线索，", "及时", "提请政府有关部门或者司法机关依法处理"⟩
theorem rule_7ed7c9915be5_25 (e : Evidence) :
    review check_7ed7c9915be5_25 e = .complete ↔ fulfilled check_7ed7c9915be5_25 e :=
  complete_iff check_7ed7c9915be5_25 e
example : tests check_7ed7c9915be5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第二十八条（节选）　职工发生工伤，经治疗伤情相对稳定后存在残疾、影响劳动能力或者停工留薪期满（含劳动能力鉴定委员会确认的延长期限）的，用人单位、职工或者其近亲属应当及时向设区的市劳动能力鉴定委员会提出劳动能力鉴定申请。
及时办理
-/
def check_8c347c7af640_28 : Rule := ⟨.time, "职工发生工伤，经治疗伤情相对稳定后存在残疾、影响劳动能力或者停工留薪期满（含劳动能力鉴定委员会确认的延长期限）的，用人单位、职工或者其近亲属", "及时", "向设区的市劳动能力鉴定委员会提出劳动能力鉴定申请"⟩
theorem rule_8c347c7af640_28 (e : Evidence) :
    review check_8c347c7af640_28 e = .complete ↔ fulfilled check_8c347c7af640_28 e :=
  complete_iff check_8c347c7af640_28 e
example : tests check_8c347c7af640_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第三十四条（节选）　政府投资项目所需资金，应当按照国家有关规定落实到位，
依指定依据办理
-/
def check_7e283fb819b8_34 : Rule := ⟨.basis, "政府投资项目所需资金，", "按照国家有关规定", "落实到位"⟩
theorem rule_7e283fb819b8_34 (e : Evidence) :
    review check_7e283fb819b8_34 e = .complete ↔ fulfilled check_7e283fb819b8_34 e :=
  complete_iff check_7e283fb819b8_34 e
example : tests check_7e283fb819b8_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第十五条（节选）　接受举报的部门应当及时予以处理，
及时办理
-/
def check_904001405ac8_15 : Rule := ⟨.time, "接受举报的部门", "及时", "予以处理"⟩
theorem rule_904001405ac8_15 (e : Evidence) :
    review check_904001405ac8_15 e = .complete ↔ fulfilled check_904001405ac8_15 e :=
  complete_iff check_904001405ac8_15 e
example : tests check_904001405ac8_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第十三条（节选）　发现安全隐患，应当立即采取控制措施，
立即办理
-/
def check_56719b7be624_13 : Rule := ⟨.time, "发现安全隐患，", "立即", "采取控制措施"⟩
theorem rule_56719b7be624_13 (e : Evidence) :
    review check_56719b7be624_13 e = .complete ↔ fulfilled check_56719b7be624_13 e :=
  complete_iff check_56719b7be624_13 e
example : tests check_56719b7be624_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第十九条（节选）　志愿服务组织安排志愿者参与志愿服务活动，应当如实记录志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等信息，
如实提供
-/
def check_e57ef731a3a7_19 : Rule := ⟨.truthful, "志愿服务组织安排志愿者参与志愿服务活动，", "如实", "记录志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等信息"⟩
theorem rule_e57ef731a3a7_19 (e : Evidence) :
    review check_e57ef731a3a7_19 e = .complete ↔ fulfilled check_e57ef731a3a7_19 e :=
  complete_iff check_e57ef731a3a7_19 e
example : tests check_e57ef731a3a7_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第三十条（节选）　教育督导机构对教育督导中发现的重大问题，应当及时向本级人民政府和上一级教育督导机构报告，
及时办理
-/
def check_7fe741706a5f_30 : Rule := ⟨.time, "教育督导机构对教育督导中发现的重大问题，", "及时", "向本级人民政府和上一级教育督导机构报告"⟩
theorem rule_7fe741706a5f_30 (e : Evidence) :
    review check_7fe741706a5f_30 e = .complete ↔ fulfilled check_7fe741706a5f_30 e :=
  complete_iff check_7fe741706a5f_30 e
example : tests check_7fe741706a5f_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第三十三条（节选）　教育督导机构发现被督导单位存在贯彻落实党和国家教育方针和决策部署不坚决不彻底、履行教育职责不到位、教育攻坚任务完成严重滞后、办学不规范、教育教学质量下降、校园安全问题较多，或者拒不接受教育督导等情况的，应当会同相关部门对其相关负责人进行约谈，
会同办理
-/
def check_7fe741706a5f_33 : Rule := ⟨.joint, "教育督导机构发现被督导单位存在贯彻落实党和国家教育方针和决策部署不坚决不彻底、履行教育职责不到位、教育攻坚任务完成严重滞后、办学不规范、教育教学质量下降、校园安全问题较多，或者拒不接受教育督导等情况的，", "会同相关部门", "对其相关负责人进行约谈"⟩
theorem rule_7fe741706a5f_33 (e : Evidence) :
    review check_7fe741706a5f_33 e = .complete ↔ fulfilled check_7fe741706a5f_33 e :=
  complete_iff check_7fe741706a5f_33 e
example : tests check_7fe741706a5f_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十条（节选）　省人民政府应当按照国家规定制定数据资源开发利用管理办法，
依指定依据办理
-/
def check_377cd21f679c_20 : Rule := ⟨.basis, "省人民政府", "按照国家规定", "制定数据资源开发利用管理办法"⟩
theorem rule_377cd21f679c_20 (e : Evidence) :
    review check_377cd21f679c_20 e = .complete ↔ fulfilled check_377cd21f679c_20 e :=
  complete_iff check_377cd21f679c_20 e
example : tests check_377cd21f679c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第七十条（节选）　发生或者可能发生数据泄露、篡改、丢失的，应当及时采取补救措施，
及时办理
-/
def check_377cd21f679c_70 : Rule := ⟨.time, "发生或者可能发生数据泄露、篡改、丢失的，", "及时", "采取补救措施"⟩
theorem rule_377cd21f679c_70 (e : Evidence) :
    review check_377cd21f679c_70 e = .complete ↔ fulfilled check_377cd21f679c_70 e :=
  complete_iff check_377cd21f679c_70 e
example : tests check_377cd21f679c_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第四十四条（节选）　受理投诉、举报的有关部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限，
社会公开
-/
def check_ac54bbdeaf28_44 : Rule := ⟨.publicNotice, "受理投诉、举报的有关部门", "向社会", "公开不文明行为投诉举报方式、受理程序和办结时限"⟩
theorem rule_ac54bbdeaf28_44 (e : Evidence) :
    review check_ac54bbdeaf28_44 e = .complete ↔ fulfilled check_ac54bbdeaf28_44 e :=
  complete_iff check_ac54bbdeaf28_44 e
example : tests check_ac54bbdeaf28_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第五十一条（节选）　县级以上人民政府文化和旅游主管部门，应当会同有关部门开展乡村旅游从业人员培训，
会同办理
-/
def check_3a12a0ee0679_51 : Rule := ⟨.joint, "县级以上人民政府文化和旅游主管部门，", "会同有关部门", "开展乡村旅游从业人员培训"⟩
theorem rule_3a12a0ee0679_51 (e : Evidence) :
    review check_3a12a0ee0679_51 e = .complete ↔ fulfilled check_3a12a0ee0679_51 e :=
  complete_iff check_3a12a0ee0679_51 e
example : tests check_3a12a0ee0679_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第七十六条（节选）　景区对游客流量实时监控，游客数量达到核定最大承载量的百分之八十时，景区主管部门或者景区经营管理机构应当及时向社会发布公告，
及时办理
-/
def check_3a12a0ee0679_76 : Rule := ⟨.time, "景区对游客流量实时监控，游客数量达到核定最大承载量的百分之八十时，景区主管部门或者景区经营管理机构", "及时", "向社会发布公告"⟩
theorem rule_3a12a0ee0679_76 (e : Evidence) :
    review check_3a12a0ee0679_76 e = .complete ↔ fulfilled check_3a12a0ee0679_76 e :=
  complete_iff check_3a12a0ee0679_76 e
example : tests check_3a12a0ee0679_76 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第八十二条（节选）　红色旅游景区应当免费向公众开放。
免费办理
-/
def check_3a12a0ee0679_82 : Rule := ⟨.free, "红色旅游景区", "免费", "向公众开放"⟩
theorem rule_3a12a0ee0679_82 (e : Evidence) :
    review check_3a12a0ee0679_82 e = .complete ↔ fulfilled check_3a12a0ee0679_82 e :=
  complete_iff check_3a12a0ee0679_82 e
example : tests check_3a12a0ee0679_82 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十条（节选）　学校、幼儿园发现未成年人遭受性侵害、性骚扰的，应当立即制止并采取相关保护措施，
立即办理
-/
def check_fdb00678f43a_20 : Rule := ⟨.time, "学校、幼儿园发现未成年人遭受性侵害、性骚扰的，", "立即", "制止并采取相关保护措施"⟩
theorem rule_fdb00678f43a_20 (e : Evidence) :
    review check_fdb00678f43a_20 e = .complete ↔ fulfilled check_fdb00678f43a_20 e :=
  complete_iff check_fdb00678f43a_20 e
example : tests check_fdb00678f43a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第十四条（节选）　县级以上机关事务管理部门应当会同有关部门建立健全协同配合机制和信息共享机制，
会同办理
-/
def check_adac27b83a11_14 : Rule := ⟨.joint, "县级以上机关事务管理部门", "会同有关部门", "建立健全协同配合机制和信息共享机制"⟩
theorem rule_adac27b83a11_14 (e : Evidence) :
    review check_adac27b83a11_14 e = .complete ↔ fulfilled check_adac27b83a11_14 e :=
  complete_iff check_adac27b83a11_14 e
example : tests check_adac27b83a11_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第十六条（节选）　单位内设机构或者工作职能发生重大变化的，应当及时修订档案分类方案、文件材料归档范围和档案保管期限表，
及时办理
-/
def check_072672fd3846_16 : Rule := ⟨.time, "单位内设机构或者工作职能发生重大变化的，", "及时", "修订档案分类方案、文件材料归档范围和档案保管期限表"⟩
theorem rule_072672fd3846_16 (e : Evidence) :
    review check_072672fd3846_16 e = .complete ↔ fulfilled check_072672fd3846_16 e :=
  complete_iff check_072672fd3846_16 e
example : tests check_072672fd3846_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第十七条（节选）　地方国家档案馆应当按照国家有关规定制定本馆收集档案范围细则和工作方案，
依指定依据办理
-/
def check_072672fd3846_17 : Rule := ⟨.basis, "地方国家档案馆", "按照国家有关规定", "制定本馆收集档案范围细则和工作方案"⟩
theorem rule_072672fd3846_17 (e : Evidence) :
    review check_072672fd3846_17 e = .complete ↔ fulfilled check_072672fd3846_17 e :=
  complete_iff check_072672fd3846_17 e
example : tests check_072672fd3846_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第五十七条（节选）　接到举报的档案主管部门或者有关机关应当及时依法处理。
及时办理
-/
def check_072672fd3846_57 : Rule := ⟨.time, "接到举报的档案主管部门或者有关机关", "及时", "依法处理"⟩
theorem rule_072672fd3846_57 (e : Evidence) :
    review check_072672fd3846_57 e = .complete ↔ fulfilled check_072672fd3846_57 e :=
  complete_iff check_072672fd3846_57 e
example : tests check_072672fd3846_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第三十四条（节选）　当地人民政府和森林防灭火指挥机构负责人应当及时赶赴森林火灾现场组织指挥火灾的处置和扑救工作。
及时办理
-/
def check_af5eaa2da33e_34 : Rule := ⟨.time, "当地人民政府和森林防灭火指挥机构负责人", "及时", "赶赴森林火灾现场组织指挥火灾的处置和扑救工作"⟩
theorem rule_af5eaa2da33e_34 (e : Evidence) :
    review check_af5eaa2da33e_34 e = .complete ↔ fulfilled check_af5eaa2da33e_34 e :=
  complete_iff check_af5eaa2da33e_34 e
example : tests check_af5eaa2da33e_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第三十七条（节选）　森林火灾发生在相邻两个以上行政区的，所在地人民政府应当立即启动森林火灾应急预案，
立即办理
-/
def check_af5eaa2da33e_37 : Rule := ⟨.time, "森林火灾发生在相邻两个以上行政区的，所在地人民政府", "立即", "启动森林火灾应急预案"⟩
theorem rule_af5eaa2da33e_37 (e : Evidence) :
    review check_af5eaa2da33e_37 e = .complete ↔ fulfilled check_af5eaa2da33e_37 e :=
  complete_iff check_af5eaa2da33e_37 e
example : tests check_af5eaa2da33e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第十七条（节选）　在火葬区医院死亡的人，医院应当及时通知殡仪馆。
及时办理
-/
def check_64bafba1d763_17 : Rule := ⟨.time, "在火葬区医院死亡的人，医院", "及时", "通知殡仪馆"⟩
theorem rule_64bafba1d763_17 (e : Evidence) :
    review check_64bafba1d763_17 e = .complete ↔ fulfilled check_64bafba1d763_17 e :=
  complete_iff check_64bafba1d763_17 e
example : tests check_64bafba1d763_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第二十四条（节选）　依法设立并从事气象信息服务的组织，应当按照相关规定开展气象信息服务，
依指定依据办理
-/
def check_f6cfb5b52b2d_24 : Rule := ⟨.basis, "依法设立并从事气象信息服务的组织，", "按照相关规定", "开展气象信息服务"⟩
theorem rule_f6cfb5b52b2d_24 (e : Evidence) :
    review check_f6cfb5b52b2d_24 e = .complete ↔ fulfilled check_f6cfb5b52b2d_24 e :=
  complete_iff check_f6cfb5b52b2d_24 e
example : tests check_f6cfb5b52b2d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第二十三条（节选）　气象主管机构所属的气象台站作出的灾害性天气预报、警报应当立即报告当地人民政府和上级气象主管机构，
立即办理
-/
def check_c040931188e8_23 : Rule := ⟨.time, "气象主管机构所属的气象台站作出的灾害性天气预报、警报", "立即", "报告当地人民政府和上级气象主管机构"⟩
theorem rule_c040931188e8_23 (e : Evidence) :
    review check_c040931188e8_23 e = .complete ↔ fulfilled check_c040931188e8_23 e :=
  complete_iff check_c040931188e8_23 e
example : tests check_c040931188e8_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第二十八条（节选）　气象灾害预报、警报发布后，对可能造成人员伤亡或者重大财产损失的区域，当地人民政府应当及时划定气象灾害危险区，
及时办理
-/
def check_c040931188e8_28 : Rule := ⟨.time, "气象灾害预报、警报发布后，对可能造成人员伤亡或者重大财产损失的区域，当地人民政府", "及时", "划定气象灾害危险区"⟩
theorem rule_c040931188e8_28 (e : Evidence) :
    review check_c040931188e8_28 e = .complete ↔ fulfilled check_c040931188e8_28 e :=
  complete_iff check_c040931188e8_28 e
example : tests check_c040931188e8_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第二十九条（节选）　情况紧急时，基层群众自治组织和企业、学校等应当及时动员并组织受到灾害威胁的人员转移、疏散。
及时办理
-/
def check_c040931188e8_29 : Rule := ⟨.time, "情况紧急时，基层群众自治组织和企业、学校等", "及时", "动员并组织受到灾害威胁的人员转移、疏散"⟩
theorem rule_c040931188e8_29 (e : Evidence) :
    review check_c040931188e8_29 e = .complete ↔ fulfilled check_c040931188e8_29 e :=
  complete_iff check_c040931188e8_29 e
example : tests check_c040931188e8_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第二十二条（节选）　水库（水电站）大坝、水闸主管部门应当按照有关规定定期组织对水库（水电站）大坝、水闸进行安全鉴定。
依指定依据办理
-/
def check_f39e607db339_22 : Rule := ⟨.basis, "水库（水电站）大坝、水闸主管部门", "按照有关规定", "定期组织对水库（水电站）大坝、水闸进行安全鉴定"⟩
theorem rule_f39e607db339_22 (e : Evidence) :
    review check_f39e607db339_22 e = .complete ↔ fulfilled check_f39e607db339_22 e :=
  complete_iff check_f39e607db339_22 e
example : tests check_f39e607db339_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第六十六条（节选）　省、设区的市生态环境主管部门应当及时掌握本行政区域的水环境质量状况、水污染物排放情况及变化趋势，
及时办理
-/
def check_59572cad7cb7_66 : Rule := ⟨.time, "省、设区的市生态环境主管部门", "及时", "掌握本行政区域的水环境质量状况、水污染物排放情况及变化趋势"⟩
theorem rule_59572cad7cb7_66 (e : Evidence) :
    review check_59572cad7cb7_66 e = .complete ↔ fulfilled check_59572cad7cb7_66 e :=
  complete_iff check_59572cad7cb7_66 e
example : tests check_59572cad7cb7_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第七十条（节选）　发生水污染事故或者其他突发性事件，造成或者可能造成水污染事故的，当事人应当立即采取隔离等应急措施控制，
立即办理
-/
def check_59572cad7cb7_70 : Rule := ⟨.time, "发生水污染事故或者其他突发性事件，造成或者可能造成水污染事故的，当事人", "立即", "采取隔离等应急措施控制"⟩
theorem rule_59572cad7cb7_70 (e : Evidence) :
    review check_59572cad7cb7_70 e = .complete ↔ fulfilled check_59572cad7cb7_70 e :=
  complete_iff check_59572cad7cb7_70 e
example : tests check_59572cad7cb7_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第二十二条（节选）　因经济困难申请法律援助的，申请人应当如实说明经济困难状况，
如实提供
-/
def check_72ee10df47e5_22 : Rule := ⟨.truthful, "因经济困难申请法律援助的，申请人", "如实", "说明经济困难状况"⟩
theorem rule_72ee10df47e5_22 (e : Evidence) :
    review check_72ee10df47e5_22 e = .complete ↔ fulfilled check_72ee10df47e5_22 e :=
  complete_iff check_72ee10df47e5_22 e
example : tests check_72ee10df47e5_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第十七条（节选）　保管测量标志的单位和个人应当及时查验测量标志使用后的完好状况，
及时办理
-/
def check_8d56befcd458_17 : Rule := ⟨.time, "保管测量标志的单位和个人", "及时", "查验测量标志使用后的完好状况"⟩
theorem rule_8d56befcd458_17 (e : Evidence) :
    review check_8d56befcd458_17 e = .complete ↔ fulfilled check_8d56befcd458_17 e :=
  complete_iff check_8d56befcd458_17 e
example : tests check_8d56befcd458_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第三十条（节选）　工程建设项目涉及多项测绘服务的，应当按照国家和省有关规定实行多测合一，
依指定依据办理
-/
def check_8d56befcd458_30 : Rule := ⟨.basis, "工程建设项目涉及多项测绘服务的，", "按照国家和省有关规定", "实行多测合一"⟩
theorem rule_8d56befcd458_30 (e : Evidence) :
    review check_8d56befcd458_30 e = .complete ↔ fulfilled check_8d56befcd458_30 e :=
  complete_iff check_8d56befcd458_30 e
example : tests check_8d56befcd458_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第五十四条（节选）　接到举报的测绘地理信息主管部门应当及时依法处理。
及时办理
-/
def check_8d56befcd458_54 : Rule := ⟨.time, "接到举报的测绘地理信息主管部门", "及时", "依法处理"⟩
theorem rule_8d56befcd458_54 (e : Evidence) :
    review check_8d56befcd458_54 e = .complete ↔ fulfilled check_8d56befcd458_54 e :=
  complete_iff check_8d56befcd458_54 e
example : tests check_8d56befcd458_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第十四条（节选）　经营者提供的商品或者服务存在严重缺陷，可能对人身、财产安全造成危害的，应当立即停止销售商品或者提供服务，
立即办理
-/
def check_c45a9b0f604d_14 : Rule := ⟨.time, "经营者提供的商品或者服务存在严重缺陷，可能对人身、财产安全造成危害的，", "立即", "停止销售商品或者提供服务"⟩
theorem rule_c45a9b0f604d_14 (e : Evidence) :
    review check_c45a9b0f604d_14 e = .complete ↔ fulfilled check_c45a9b0f604d_14 e :=
  complete_iff check_c45a9b0f604d_14 e
example : tests check_c45a9b0f604d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第三十九条（节选）　公共交通工具应当按照国家和本省有关规定配备必要的消防器材和逃生救助设施。
依指定依据办理
-/
def check_c61207ddad50_39 : Rule := ⟨.basis, "公共交通工具", "按照国家和本省有关规定", "配备必要的消防器材和逃生救助设施"⟩
theorem rule_c61207ddad50_39 (e : Evidence) :
    review check_c61207ddad50_39 e = .complete ↔ fulfilled check_c61207ddad50_39 e :=
  complete_iff check_c61207ddad50_39 e
example : tests check_c61207ddad50_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第五十三条（节选）　人员密集场所发生火灾，该场所的现场工作人员应当立即组织、引导在场人员疏散。
立即办理
-/
def check_c61207ddad50_53 : Rule := ⟨.time, "人员密集场所发生火灾，该场所的现场工作人员", "立即", "组织、引导在场人员疏散"⟩
theorem rule_c61207ddad50_53 (e : Evidence) :
    review check_c61207ddad50_53 e = .complete ↔ fulfilled check_c61207ddad50_53 e :=
  complete_iff check_c61207ddad50_53 e
example : tests check_c61207ddad50_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第二十九条（节选）　在煤矿井下作业中，出现危及职工生命安全并无法排除的紧急情况时，作业现场负责人或者安全管理人员应当立即组织职工撤离危险现场，
立即办理
-/
def check_8ea8d7d183af_29 : Rule := ⟨.time, "在煤矿井下作业中，出现危及职工生命安全并无法排除的紧急情况时，作业现场负责人或者安全管理人员", "立即", "组织职工撤离危险现场"⟩
theorem rule_8ea8d7d183af_29 (e : Evidence) :
    review check_8ea8d7d183af_29 e = .complete ↔ fulfilled check_8ea8d7d183af_29 e :=
  complete_iff check_8ea8d7d183af_29 e
example : tests check_8ea8d7d183af_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第四十九条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动本单位燃气安全事故应急救援预案，
立即办理
-/
def check_1132a22bf4fd_49 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营企业", "立即", "启动本单位燃气安全事故应急救援预案"⟩
theorem rule_1132a22bf4fd_49 (e : Evidence) :
    review check_1132a22bf4fd_49 e = .complete ↔ fulfilled check_1132a22bf4fd_49 e :=
  complete_iff check_1132a22bf4fd_49 e
example : tests check_1132a22bf4fd_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处和居民委员会、村民委员会应当定期组织所属辖区内的单位和居民进行消灭老鼠、苍蝇、蚊子、蟑螂等病媒生物及其孳生地的活动，
周期办理
-/
def check_7c426a115fcb_18 : Rule := ⟨.period, "乡（镇）人民政府、街道办事处和居民委员会、村民委员会", "定期", "组织所属辖区内的单位和居民进行消灭老鼠、苍蝇、蚊子、蟑螂等病媒生物及其孳生地的活动"⟩
theorem rule_7c426a115fcb_18 (e : Evidence) :
    review check_7c426a115fcb_18 e = .complete ↔ fulfilled check_7c426a115fcb_18 e :=
  complete_iff check_7c426a115fcb_18 e
example : tests check_7c426a115fcb_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第十三条（节选）　国家机关、事业单位、国有企业应当每年至少组织二次献血活动。
逐年办理
-/
def check_0b11df94ac09_13 : Rule := ⟨.period, "国家机关、事业单位、国有企业", "每年", "至少组织二次献血活动"⟩
theorem rule_0b11df94ac09_13 (e : Evidence) :
    review check_0b11df94ac09_13 e = .complete ↔ fulfilled check_0b11df94ac09_13 e :=
  complete_iff check_0b11df94ac09_13 e
example : tests check_0b11df94ac09_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第二十三条（节选）　血站应当按照国家有关规定对采集的血液进行检测，
依指定依据办理
-/
def check_0b11df94ac09_23 : Rule := ⟨.basis, "血站", "按照国家有关规定", "对采集的血液进行检测"⟩
theorem rule_0b11df94ac09_23 (e : Evidence) :
    review check_0b11df94ac09_23 e = .complete ↔ fulfilled check_0b11df94ac09_23 e :=
  complete_iff check_0b11df94ac09_23 e
example : tests check_0b11df94ac09_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第二十三条（节选）　电信业务经营者应当免费向用户提供便捷的消费查询。
免费办理
-/
def check_c2668f00ea28_23 : Rule := ⟨.free, "电信业务经营者", "免费", "向用户提供便捷的消费查询"⟩
theorem rule_c2668f00ea28_23 (e : Evidence) :
    review check_c2668f00ea28_23 e = .complete ↔ fulfilled check_c2668f00ea28_23 e :=
  complete_iff check_c2668f00ea28_23 e
example : tests check_c2668f00ea28_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第四十一条（节选）　电信用户出现超过此前三个月平均电信费用三倍以上的异常电信费用时，电信业务经营者应当及时告知电信用户，
及时办理
-/
def check_c2668f00ea28_41 : Rule := ⟨.time, "电信用户出现超过此前三个月平均电信费用三倍以上的异常电信费用时，电信业务经营者", "及时", "告知电信用户"⟩
theorem rule_c2668f00ea28_41 (e : Evidence) :
    review check_c2668f00ea28_41 e = .complete ↔ fulfilled check_c2668f00ea28_41 e :=
  complete_iff check_c2668f00ea28_41 e
example : tests check_c2668f00ea28_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第四十六条（节选）　在发生或者可能发生信息泄露、毁损、丢失的情况时，应当立即采取补救措施，
立即办理
-/
def check_c2668f00ea28_46 : Rule := ⟨.time, "在发生或者可能发生信息泄露、毁损、丢失的情况时，", "立即", "采取补救措施"⟩
theorem rule_c2668f00ea28_46 (e : Evidence) :
    review check_c2668f00ea28_46 e = .complete ↔ fulfilled check_c2668f00ea28_46 e :=
  complete_iff check_c2668f00ea28_46 e
example : tests check_c2668f00ea28_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第三十条（节选）　规模养殖场应当及时准确记录畜禽粪污资源化利用有关信息，
及时办理
-/
def check_f4d2cdaac189_30 : Rule := ⟨.time, "规模养殖场", "及时", "准确记录畜禽粪污资源化利用有关信息"⟩
theorem rule_f4d2cdaac189_30 (e : Evidence) :
    review check_f4d2cdaac189_30 e = .complete ↔ fulfilled check_f4d2cdaac189_30 e :=
  complete_iff check_f4d2cdaac189_30 e
example : tests check_f4d2cdaac189_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第二十一条（节选）　当事人不愿和解、调解或者调解不成，或者纠纷不宜调解的，应当及时告知当事人选择其他途径。
及时办理
-/
def check_2b4ffb3c0643_21 : Rule := ⟨.time, "当事人不愿和解、调解或者调解不成，或者纠纷不宜调解的，", "及时", "告知当事人选择其他途径"⟩
theorem rule_2b4ffb3c0643_21 (e : Evidence) :
    review check_2b4ffb3c0643_21 e = .complete ↔ fulfilled check_2b4ffb3c0643_21 e :=
  complete_iff check_2b4ffb3c0643_21 e
example : tests check_2b4ffb3c0643_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第四十条（节选）　矛盾纠纷化解责任主体在调解纠纷过程中，发现纠纷有可能激化的，应当及时采取有针对性的预防措施；
及时办理
-/
def check_2b4ffb3c0643_40 : Rule := ⟨.time, "矛盾纠纷化解责任主体在调解纠纷过程中，发现纠纷有可能激化的，", "及时", "采取有针对性的预防措施"⟩
theorem rule_2b4ffb3c0643_40 (e : Evidence) :
    review check_2b4ffb3c0643_40 e = .complete ↔ fulfilled check_2b4ffb3c0643_40 e :=
  complete_iff check_2b4ffb3c0643_40 e
example : tests check_2b4ffb3c0643_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三十六条（节选）　省、省辖市信用信息共享平台应当向社会公开守信联合激励和失信联合惩戒对象信息。
社会公开
-/
def check_d26d6050f7b1_36 : Rule := ⟨.publicNotice, "省、省辖市信用信息共享平台", "向社会", "公开守信联合激励和失信联合惩戒对象信息"⟩
theorem rule_d26d6050f7b1_36 (e : Evidence) :
    review check_d26d6050f7b1_36 e = .complete ↔ fulfilled check_d26d6050f7b1_36 e :=
  complete_iff check_d26d6050f7b1_36 e
example : tests check_d26d6050f7b1_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三十七条（节选）　信用主体退出失信联合惩戒对象名单后，认定机关或者组织应当及时通过原发布渠道发布名单退出公告，
及时办理
-/
def check_d26d6050f7b1_37 : Rule := ⟨.time, "信用主体退出失信联合惩戒对象名单后，认定机关或者组织", "及时", "通过原发布渠道发布名单退出公告"⟩
theorem rule_d26d6050f7b1_37 (e : Evidence) :
    review check_d26d6050f7b1_37 e = .complete ↔ fulfilled check_d26d6050f7b1_37 e :=
  complete_iff check_d26d6050f7b1_37 e
example : tests check_d26d6050f7b1_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第四十六条（节选）　教育、公安、民政、交通运输、住房城乡建设、市场监管、商务、文化和旅游、卫生健康、应急管理、消防救援等部门和机构应当定期排查整治社会治安突出问题，
周期办理
-/
def check_414b8e932f98_46 : Rule := ⟨.period, "教育、公安、民政、交通运输、住房城乡建设、市场监管、商务、文化和旅游、卫生健康、应急管理、消防救援等部门和机构", "定期", "排查整治社会治安突出问题"⟩
theorem rule_414b8e932f98_46 (e : Evidence) :
    review check_414b8e932f98_46 e = .complete ↔ fulfilled check_414b8e932f98_46 e :=
  complete_iff check_414b8e932f98_46 e
example : tests check_414b8e932f98_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第七十条（节选）　发展改革部门应当会同相关部门建立健全统一规范、协同共享、科学高效的信用修复制度，
会同办理
-/
def check_414b8e932f98_70 : Rule := ⟨.joint, "发展改革部门", "会同相关部门", "建立健全统一规范、协同共享、科学高效的信用修复制度"⟩
theorem rule_414b8e932f98_70 (e : Evidence) :
    review check_414b8e932f98_70 e = .complete ↔ fulfilled check_414b8e932f98_70 e :=
  complete_iff check_414b8e932f98_70 e
example : tests check_414b8e932f98_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第二十一条（节选）　政府投资或者财政支持的博物馆、图书馆、文化馆、展览馆、纪念馆、综合性文化服务中心等公共文化场馆以及政府购买服务的公共设施，应当定期面向社会举办讲座、报告会、展览会等，
周期办理
-/
def check_6dc7fcfb8e83_21 : Rule := ⟨.period, "政府投资或者财政支持的博物馆、图书馆、文化馆、展览馆、纪念馆、综合性文化服务中心等公共文化场馆以及政府购买服务的公共设施，", "定期", "面向社会举办讲座、报告会、展览会等"⟩
theorem rule_6dc7fcfb8e83_21 (e : Evidence) :
    review check_6dc7fcfb8e83_21 e = .complete ↔ fulfilled check_6dc7fcfb8e83_21 e :=
  complete_iff check_6dc7fcfb8e83_21 e
example : tests check_6dc7fcfb8e83_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处收到通知后，应当立即对未成年人或者生活不能自理人员进行妥善安置，
立即办理
-/
def check_cfdbd5f9f651_33 : Rule := ⟨.time, "乡镇人民政府、街道办事处收到通知后，", "立即", "对未成年人或者生活不能自理人员进行妥善安置"⟩
theorem rule_cfdbd5f9f651_33 (e : Evidence) :
    review check_cfdbd5f9f651_33 e = .complete ↔ fulfilled check_cfdbd5f9f651_33 e :=
  complete_iff check_cfdbd5f9f651_33 e
example : tests check_cfdbd5f9f651_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第八条（节选）　县级以上人民政府、科学技术协会和有关单位对在人才凝聚、科技创新、科学普及、科技智库等工作，以及在科学技术协会工作中做出突出贡献的单位、个人应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_4fce27b38f0f_8 : Rule := ⟨.basis, "县级以上人民政府、科学技术协会和有关单位对在人才凝聚、科技创新、科学普及、科技智库等工作，以及在科学技术协会工作中做出突出贡献的单位、个人", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_4fce27b38f0f_8 (e : Evidence) :
    review check_4fce27b38f0f_8 e = .complete ↔ fulfilled check_4fce27b38f0f_8 e :=
  complete_iff check_4fce27b38f0f_8 e
example : tests check_4fce27b38f0f_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第四十三条（节选）　各级人民政府的审计、财政部门应当定期对科学技术经费的使用和管理进行审计和监督。
周期办理
-/
def check_5f8c0b41b568_43 : Rule := ⟨.period, "各级人民政府的审计、财政部门", "定期", "对科学技术经费的使用和管理进行审计和监督"⟩
theorem rule_5f8c0b41b568_43 (e : Evidence) :
    review check_5f8c0b41b568_43 e = .complete ↔ fulfilled check_5f8c0b41b568_43 e :=
  complete_iff check_5f8c0b41b568_43 e
example : tests check_5f8c0b41b568_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第十八条（节选）　对在统计工作中作出突出贡献，取得显著成绩的单位和个人，应当按照有关规定给予表彰和奖励。
依指定依据办理
-/
def check_13b32714f667_18 : Rule := ⟨.basis, "对在统计工作中作出突出贡献，取得显著成绩的单位和个人，", "按照有关规定", "给予表彰和奖励"⟩
theorem rule_13b32714f667_18 (e : Evidence) :
    review check_13b32714f667_18 e = .complete ↔ fulfilled check_13b32714f667_18 e :=
  complete_iff check_13b32714f667_18 e
example : tests check_13b32714f667_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第三十八条（节选）　被检查单位和个人应当如实反映情况，
如实提供
-/
def check_13b32714f667_38 : Rule := ⟨.truthful, "被检查单位和个人", "如实", "反映情况"⟩
theorem rule_13b32714f667_38 (e : Evidence) :
    review check_13b32714f667_38 e = .complete ↔ fulfilled check_13b32714f667_38 e :=
  complete_iff check_13b32714f667_38 e
example : tests check_13b32714f667_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第二十一条（节选）　村（居）民委员会、老年人组织和老年人所在单位发现老年人遭受家庭暴力的，应当及时报告公安机关，
及时办理
-/
def check_74d5716a033c_21 : Rule := ⟨.time, "村（居）民委员会、老年人组织和老年人所在单位发现老年人遭受家庭暴力的，", "及时", "报告公安机关"⟩
theorem rule_74d5716a033c_21 (e : Evidence) :
    review check_74d5716a033c_21 e = .complete ↔ fulfilled check_74d5716a033c_21 e :=
  complete_iff check_74d5716a033c_21 e
example : tests check_74d5716a033c_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
