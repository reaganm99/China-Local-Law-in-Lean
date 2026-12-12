import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第十七条（节选）　因发生事故或者其他突发事件，造成或者可能造成保护区环境污染、生态破坏的单位和个人，必须立即采取措施处理，
立即办理
-/
def check_812a4f9f750c_17 : Rule := ⟨.time, "因发生事故或者其他突发事件，造成或者可能造成保护区环境污染、生态破坏的单位和个人，", "立即", "采取措施处理"⟩
theorem rule_812a4f9f750c_17 (e : Evidence) :
    review check_812a4f9f750c_17 e = .complete ↔ fulfilled check_812a4f9f750c_17 e :=
  complete_iff check_812a4f9f750c_17 e
example : tests check_812a4f9f750c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第十八条（节选）　乡镇人民政府和街道办事处应当按照国家和省有关规定建立健全行政执法责任制，
依指定依据办理
-/
def check_d04c90d55be5_18 : Rule := ⟨.basis, "乡镇人民政府和街道办事处", "按照国家和省有关规定", "建立健全行政执法责任制"⟩
theorem rule_d04c90d55be5_18 (e : Evidence) :
    review check_d04c90d55be5_18 e = .complete ↔ fulfilled check_d04c90d55be5_18 e :=
  complete_iff check_d04c90d55be5_18 e
example : tests check_d04c90d55be5_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第二十六条（节选）　集体讨论应当如实记录参加人的意见。
如实提供
-/
def check_d04c90d55be5_26 : Rule := ⟨.truthful, "集体讨论", "如实", "记录参加人的意见"⟩
theorem rule_d04c90d55be5_26 (e : Evidence) :
    review check_d04c90d55be5_26 e = .complete ↔ fulfilled check_d04c90d55be5_26 e :=
  complete_iff check_d04c90d55be5_26 e
example : tests check_d04c90d55be5_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第三十条（节选）　个人求职应当如实提供本人基本情况以及与应聘岗位相关的知识技能、工作经历、就业现状等信息，
如实提供
-/
def check_e3d8dc5376ba_30 : Rule := ⟨.truthful, "个人求职", "如实", "提供本人基本情况以及与应聘岗位相关的知识技能、工作经历、就业现状等信息"⟩
theorem rule_e3d8dc5376ba_30 (e : Evidence) :
    review check_e3d8dc5376ba_30 e = .complete ↔ fulfilled check_e3d8dc5376ba_30 e :=
  complete_iff check_e3d8dc5376ba_30 e
example : tests check_e3d8dc5376ba_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第十九条（节选）　省人民政府市场监督管理部门应当按照国家有关规定组织制定人参及其产品地方标准，
依指定依据办理
-/
def check_2e4d9cf7473b_19 : Rule := ⟨.basis, "省人民政府市场监督管理部门", "按照国家有关规定", "组织制定人参及其产品地方标准"⟩
theorem rule_2e4d9cf7473b_19 (e : Evidence) :
    review check_2e4d9cf7473b_19 e = .complete ↔ fulfilled check_2e4d9cf7473b_19 e :=
  complete_iff check_2e4d9cf7473b_19 e
example : tests check_2e4d9cf7473b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第二十二条（节选）　涉及面广、办理难度大的建议、批评和意见，应当书面报告交办单位，
书面方式
-/
def check_94d34cf9a1e6_22 : Rule := ⟨.written, "涉及面广、办理难度大的建议、批评和意见，", "书面", "报告交办单位"⟩
theorem rule_94d34cf9a1e6_22 (e : Evidence) :
    review check_94d34cf9a1e6_22 e = .complete ↔ fulfilled check_94d34cf9a1e6_22 e :=
  complete_iff check_94d34cf9a1e6_22 e
example : tests check_94d34cf9a1e6_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十一条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_f38deb8c9401_11 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_f38deb8c9401_11 (e : Evidence) :
    review check_f38deb8c9401_11 e = .complete ↔ fulfilled check_f38deb8c9401_11 e :=
  complete_iff check_f38deb8c9401_11 e
example : tests check_f38deb8c9401_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第四十四条（节选）　常务委员会通过的地方性法规、决议、决定及其说明、审议结果的报告，发布的公告等，应当及时在常务委员会公报和吉林人大网上刊载。
及时办理
-/
def check_f38deb8c9401_44 : Rule := ⟨.time, "常务委员会通过的地方性法规、决议、决定及其说明、审议结果的报告，发布的公告等，", "及时", "在常务委员会公报和吉林人大网上刊载"⟩
theorem rule_f38deb8c9401_44 (e : Evidence) :
    review check_f38deb8c9401_44 e = .complete ↔ fulfilled check_f38deb8c9401_44 e :=
  complete_iff check_f38deb8c9401_44 e
example : tests check_f38deb8c9401_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第八条（节选）　临时召集的省人民代表大会会议日期和建议会议讨论的主要事项应当及时通知代表。
及时办理
-/
def check_d63fdf5fb53d_8 : Rule := ⟨.time, "临时召集的省人民代表大会会议日期和建议会议讨论的主要事项", "及时", "通知代表"⟩
theorem rule_d63fdf5fb53d_8 (e : Evidence) :
    review check_d63fdf5fb53d_8 e = .complete ↔ fulfilled check_d63fdf5fb53d_8 e :=
  complete_iff check_d63fdf5fb53d_8 e
example : tests check_d63fdf5fb53d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第六条（节选）　制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范等涉及中小企业经济活动的政策措施，应当按照国家有关规定进行公平竞争审查。
依指定依据办理
-/
def check_29f2b5dcb97a_6 : Rule := ⟨.basis, "制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范等涉及中小企业经济活动的政策措施，", "按照国家有关规定", "进行公平竞争审查"⟩
theorem rule_29f2b5dcb97a_6 (e : Evidence) :
    review check_29f2b5dcb97a_6 e = .complete ↔ fulfilled check_29f2b5dcb97a_6 e :=
  complete_iff check_29f2b5dcb97a_6 e
example : tests check_29f2b5dcb97a_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第二十四条（节选）　高等学校毕业生、退役军人、返乡创业人员、失业人员、残疾人员创办小型微型企业的，所在地人民政府应当按照有关规定给予扶持，
依指定依据办理
-/
def check_29f2b5dcb97a_24 : Rule := ⟨.basis, "高等学校毕业生、退役军人、返乡创业人员、失业人员、残疾人员创办小型微型企业的，所在地人民政府", "按照有关规定", "给予扶持"⟩
theorem rule_29f2b5dcb97a_24 (e : Evidence) :
    review check_29f2b5dcb97a_24 e = .complete ↔ fulfilled check_29f2b5dcb97a_24 e :=
  complete_iff check_29f2b5dcb97a_24 e
example : tests check_29f2b5dcb97a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第九条（节选）　省新闻出版广电、教育、科技等部门应当定期推荐面向不同读者群体的优秀出版物，
周期办理
-/
def check_e2c4a707c4fe_9 : Rule := ⟨.period, "省新闻出版广电、教育、科技等部门", "定期", "推荐面向不同读者群体的优秀出版物"⟩
theorem rule_e2c4a707c4fe_9 (e : Evidence) :
    review check_e2c4a707c4fe_9 e = .complete ↔ fulfilled check_e2c4a707c4fe_9 e :=
  complete_iff check_e2c4a707c4fe_9 e
example : tests check_e2c4a707c4fe_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第三十四条（节选）　省内出版单位应当每年向省图书馆无偿提供单品复本量不少于五本（期）的新版出版物。
逐年办理
-/
def check_e2c4a707c4fe_34 : Rule := ⟨.period, "省内出版单位", "每年", "向省图书馆无偿提供单品复本量不少于五本（期）的新版出版物"⟩
theorem rule_e2c4a707c4fe_34 (e : Evidence) :
    review check_e2c4a707c4fe_34 e = .complete ↔ fulfilled check_e2c4a707c4fe_34 e :=
  complete_iff check_e2c4a707c4fe_34 e
example : tests check_e2c4a707c4fe_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第四十四条（节选）　省人民政府有关部门应当及时完善全省公共文化服务体系建设专项资金管理制度，
及时办理
-/
def check_46c110c3a547_44 : Rule := ⟨.time, "省人民政府有关部门", "及时", "完善全省公共文化服务体系建设专项资金管理制度"⟩
theorem rule_46c110c3a547_44 (e : Evidence) :
    review check_46c110c3a547_44 e = .complete ↔ fulfilled check_46c110c3a547_44 e :=
  complete_iff check_46c110c3a547_44 e
example : tests check_46c110c3a547_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第三十八条（节选）　公路管理机构、公路经营企业应当按照国家和省的有关规定对公路实施绿化，
依指定依据办理
-/
def check_7a7bb120f123_38 : Rule := ⟨.basis, "公路管理机构、公路经营企业", "按照国家和省的有关规定", "对公路实施绿化"⟩
theorem rule_7a7bb120f123_38 (e : Evidence) :
    review check_7a7bb120f123_38 e = .complete ↔ fulfilled check_7a7bb120f123_38 e :=
  complete_iff check_7a7bb120f123_38 e
example : tests check_7a7bb120f123_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第三十九条（节选）　公路养护作业单位发现公路桥梁存在安全隐患的，应当及时维修和加固，
及时办理
-/
def check_7a7bb120f123_39 : Rule := ⟨.time, "公路养护作业单位发现公路桥梁存在安全隐患的，", "及时", "维修和加固"⟩
theorem rule_7a7bb120f123_39 (e : Evidence) :
    review check_7a7bb120f123_39 e = .complete ↔ fulfilled check_7a7bb120f123_39 e :=
  complete_iff check_7a7bb120f123_39 e
example : tests check_7a7bb120f123_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第三十七条（节选）　施工单位对桥梁、隧道、高边坡、深基坑、大型临时围堰等具有施工安全风险的工程，应当按照有关规定进行专项施工风险评估，
依指定依据办理
-/
def check_67bb7440d11e_37 : Rule := ⟨.basis, "施工单位对桥梁、隧道、高边坡、深基坑、大型临时围堰等具有施工安全风险的工程，", "按照有关规定", "进行专项施工风险评估"⟩
theorem rule_67bb7440d11e_37 (e : Evidence) :
    review check_67bb7440d11e_37 e = .complete ↔ fulfilled check_67bb7440d11e_37 e :=
  complete_iff check_67bb7440d11e_37 e
example : tests check_67bb7440d11e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第四十四条（节选）　在试验检测过程中，发现有危及公路水运工程结构安全的情况，应当及时书面通知建设单位，
及时办理
-/
def check_67bb7440d11e_44 : Rule := ⟨.time, "在试验检测过程中，发现有危及公路水运工程结构安全的情况，", "及时", "书面通知建设单位"⟩
theorem rule_67bb7440d11e_44 (e : Evidence) :
    review check_67bb7440d11e_44 e = .complete ↔ fulfilled check_67bb7440d11e_44 e :=
  complete_iff check_67bb7440d11e_44 e
example : tests check_67bb7440d11e_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第三十八条（节选）　农业机械安全监理机构接到农业机械安全事故报案后，应当立即派人赶赴现场，
立即办理
-/
def check_5659c0141131_38 : Rule := ⟨.time, "农业机械安全监理机构接到农业机械安全事故报案后，", "立即", "派人赶赴现场"⟩
theorem rule_5659c0141131_38 (e : Evidence) :
    review check_5659c0141131_38 e = .complete ↔ fulfilled check_5659c0141131_38 e :=
  complete_iff check_5659c0141131_38 e
example : tests check_5659c0141131_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第六条（节选）　对储备的种子应当定期检验和更新。
周期办理
-/
def check_77ac511e913e_6 : Rule := ⟨.period, "对储备的种子", "定期", "检验和更新"⟩
theorem rule_77ac511e913e_6 (e : Evidence) :
    review check_77ac511e913e_6 e = .complete ↔ fulfilled check_77ac511e913e_6 e :=
  complete_iff check_77ac511e913e_6 e
example : tests check_77ac511e913e_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第十八条（节选）　实质性派生品种应当按照法律、法规和国家有关规定进行管理。
依指定依据办理
-/
def check_77ac511e913e_18 : Rule := ⟨.basis, "实质性派生品种", "按照法律、法规和国家有关规定", "进行管理"⟩
theorem rule_77ac511e913e_18 (e : Evidence) :
    review check_77ac511e913e_18 e = .complete ↔ fulfilled check_77ac511e913e_18 e :=
  complete_iff check_77ac511e913e_18 e
example : tests check_77ac511e913e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第二十八条（节选）　农村供水工程出现故障，需要进行安全抢修时，应当立即组织应急抢修，
立即办理
-/
def check_14a4fb4679e8_28 : Rule := ⟨.time, "农村供水工程出现故障，需要进行安全抢修时，", "立即", "组织应急抢修"⟩
theorem rule_14a4fb4679e8_28 (e : Evidence) :
    review check_14a4fb4679e8_28 e = .complete ↔ fulfilled check_14a4fb4679e8_28 e :=
  complete_iff check_14a4fb4679e8_28 e
example : tests check_14a4fb4679e8_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第二十三条（节选）　运载不可解体物品的超限车辆确需行驶的，应当按照《公路安全保护条例》的有关规定办理许可手续，
依指定依据办理
-/
def check_2bc483dbde76_23 : Rule := ⟨.basis, "运载不可解体物品的超限车辆确需行驶的，", "按照《公路安全保护条例》的有关规定", "办理许可手续"⟩
theorem rule_2bc483dbde76_23 (e : Evidence) :
    review check_2bc483dbde76_23 e = .complete ↔ fulfilled check_2bc483dbde76_23 e :=
  complete_iff check_2bc483dbde76_23 e
example : tests check_2bc483dbde76_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第三十四条（节选）　农村审计机构在审计过程中，发现有关单位和个人涉嫌职务违法和职务犯罪的，应当及时将有关线索和材料移送监察机关，
及时办理
-/
def check_533c0384460f_34 : Rule := ⟨.time, "农村审计机构在审计过程中，发现有关单位和个人涉嫌职务违法和职务犯罪的，", "及时", "将有关线索和材料移送监察机关"⟩
theorem rule_533c0384460f_34 (e : Evidence) :
    review check_533c0384460f_34 e = .complete ↔ fulfilled check_533c0384460f_34 e :=
  complete_iff check_533c0384460f_34 e
example : tests check_533c0384460f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第四十条（节选）　有关主管部门应当依照有关法律、行政法规的规定予以扣缴或者采取其他处理措施，
依指定依据办理
-/
def check_533c0384460f_40 : Rule := ⟨.basis, "有关主管部门", "依照有关法律、行政法规的规定", "予以扣缴或者采取其他处理措施"⟩
theorem rule_533c0384460f_40 (e : Evidence) :
    review check_533c0384460f_40 e = .complete ↔ fulfilled check_533c0384460f_40 e :=
  complete_iff check_533c0384460f_40 e
example : tests check_533c0384460f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第四十五条（节选）　承包合同管理机关处理承包合同纠纷，应当根据法律、法规和政策的规定进行调解；
依指定依据办理
-/
def check_4d9ebb1a4ac5_45 : Rule := ⟨.basis, "承包合同管理机关处理承包合同纠纷，", "根据法律、法规和政策的规定", "进行调解"⟩
theorem rule_4d9ebb1a4ac5_45 (e : Evidence) :
    review check_4d9ebb1a4ac5_45 e = .complete ↔ fulfilled check_4d9ebb1a4ac5_45 e :=
  complete_iff check_4d9ebb1a4ac5_45 e
example : tests check_4d9ebb1a4ac5_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第十五条（节选）　农民专业合作社应当定期将生产经营、财务状况向本社成员公开，
周期办理
-/
def check_9b3e29d2d188_15 : Rule := ⟨.period, "农民专业合作社", "定期", "将生产经营、财务状况向本社成员公开"⟩
theorem rule_9b3e29d2d188_15 (e : Evidence) :
    review check_9b3e29d2d188_15 e = .complete ↔ fulfilled check_9b3e29d2d188_15 e :=
  complete_iff check_9b3e29d2d188_15 e
example : tests check_9b3e29d2d188_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第十条（节选）　用人单位招用劳动者时，应当如实告知劳动者工作内容、工作条件、工作地点、职业危害、安全生产状况、劳动报酬，
如实提供
-/
def check_3d8c3a79e706_10 : Rule := ⟨.truthful, "用人单位招用劳动者时，", "如实", "告知劳动者工作内容、工作条件、工作地点、职业危害、安全生产状况、劳动报酬"⟩
theorem rule_3d8c3a79e706_10 (e : Evidence) :
    review check_3d8c3a79e706_10 e = .complete ↔ fulfilled check_3d8c3a79e706_10 e :=
  complete_iff check_3d8c3a79e706_10 e
example : tests check_3d8c3a79e706_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三十三条（节选）　博物馆应当按照国家有关规定配备防火、防盗、防自然损坏的设施，
依指定依据办理
-/
def check_c585ace03d55_33 : Rule := ⟨.basis, "博物馆", "按照国家有关规定", "配备防火、防盗、防自然损坏的设施"⟩
theorem rule_c585ace03d55_33 (e : Evidence) :
    review check_c585ace03d55_33 e = .complete ↔ fulfilled check_c585ace03d55_33 e :=
  complete_iff check_c585ace03d55_33 e
example : tests check_c585ace03d55_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三十六条（节选）　博物馆应当按照国家有关规定向公众开放，
依指定依据办理
-/
def check_c585ace03d55_36 : Rule := ⟨.basis, "博物馆", "按照国家有关规定", "向公众开放"⟩
theorem rule_c585ace03d55_36 (e : Evidence) :
    review check_c585ace03d55_36 e = .complete ↔ fulfilled check_c585ace03d55_36 e :=
  complete_iff check_c585ace03d55_36 e
example : tests check_c585ace03d55_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第三十条（节选）　因发生事故或者其他突发环境事件，造成危险废物严重污染环境的单位，应当立即采取有效措施消除或者减轻对环境的污染危害，
立即办理
-/
def check_d09ea93f6dae_30 : Rule := ⟨.time, "因发生事故或者其他突发环境事件，造成危险废物严重污染环境的单位，", "立即", "采取有效措施消除或者减轻对环境的污染危害"⟩
theorem rule_d09ea93f6dae_30 (e : Evidence) :
    review check_d09ea93f6dae_30 e = .complete ↔ fulfilled check_d09ea93f6dae_30 e :=
  complete_iff check_d09ea93f6dae_30 e
example : tests check_d09ea93f6dae_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第三十八条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_d09ea93f6dae_38 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_d09ea93f6dae_38 (e : Evidence) :
    review check_d09ea93f6dae_38 e = .complete ↔ fulfilled check_d09ea93f6dae_38 e :=
  complete_iff check_d09ea93f6dae_38 e
example : tests check_d09ea93f6dae_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第十四条（节选）　经核实具有历史文化保护价值的潜在对象，县（市、区）人民政府保护主管部门应当及时报送本级人民政府确定为预先保护对象，
及时办理
-/
def check_cb72b751a051_14 : Rule := ⟨.time, "经核实具有历史文化保护价值的潜在对象，县（市、区）人民政府保护主管部门", "及时", "报送本级人民政府确定为预先保护对象"⟩
theorem rule_cb72b751a051_14 (e : Evidence) :
    review check_cb72b751a051_14 e = .complete ↔ fulfilled check_cb72b751a051_14 e :=
  complete_iff check_cb72b751a051_14 e
example : tests check_cb72b751a051_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四十六条（节选）　历史文化名城、名镇、名村所在地的城市、县人民政府应当定期对历史文化名城、名镇、名村的保护工作开展自评估，
周期办理
-/
def check_cb72b751a051_46 : Rule := ⟨.period, "历史文化名城、名镇、名村所在地的城市、县人民政府", "定期", "对历史文化名城、名镇、名村的保护工作开展自评估"⟩
theorem rule_cb72b751a051_46 (e : Evidence) :
    review check_cb72b751a051_46 e = .complete ↔ fulfilled check_cb72b751a051_46 e :=
  complete_iff check_cb72b751a051_46 e
example : tests check_cb72b751a051_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第十八条（节选）　发现平台内经营者实施不正当竞争行为的，应当及时依法采取必要的处置措施，
及时办理
-/
def check_308f8be9c30e_18 : Rule := ⟨.time, "发现平台内经营者实施不正当竞争行为的，", "及时", "依法采取必要的处置措施"⟩
theorem rule_308f8be9c30e_18 (e : Evidence) :
    review check_308f8be9c30e_18 e = .complete ↔ fulfilled check_308f8be9c30e_18 e :=
  complete_iff check_308f8be9c30e_18 e
example : tests check_308f8be9c30e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第十三条（节选）　人民调解组织、妇联、公安机关、居（村）民委员会等应当及时疏导和化解家庭纠纷，
及时办理
-/
def check_11c9488d5318_13 : Rule := ⟨.time, "人民调解组织、妇联、公安机关、居（村）民委员会等", "及时", "疏导和化解家庭纠纷"⟩
theorem rule_11c9488d5318_13 (e : Evidence) :
    review check_11c9488d5318_13 e = .complete ↔ fulfilled check_11c9488d5318_13 e :=
  complete_iff check_11c9488d5318_13 e
example : tests check_11c9488d5318_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第三十一条（节选）　被申请人违反人身安全保护令的，公安机关接案后应当及时出警处置，
及时办理
-/
def check_11c9488d5318_31 : Rule := ⟨.time, "被申请人违反人身安全保护令的，公安机关接案后", "及时", "出警处置"⟩
theorem rule_11c9488d5318_31 (e : Evidence) :
    review check_11c9488d5318_31 e = .complete ↔ fulfilled check_11c9488d5318_31 e :=
  complete_iff check_11c9488d5318_31 e
example : tests check_11c9488d5318_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第十三条（节选）　电力行政管理部门对检查发现的和社会举报的窃电行为，以及其他单位移送的窃电案件，应当及时调查处理或者依法移送公安、司法机关处理。
及时办理
-/
def check_43d2f3050348_13 : Rule := ⟨.time, "电力行政管理部门对检查发现的和社会举报的窃电行为，以及其他单位移送的窃电案件，", "及时", "调查处理或者依法移送公安、司法机关处理"⟩
theorem rule_43d2f3050348_13 (e : Evidence) :
    review check_43d2f3050348_13 e = .complete ↔ fulfilled check_43d2f3050348_13 e :=
  complete_iff check_43d2f3050348_13 e
example : tests check_43d2f3050348_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第二十二条（节选）　古树名木遭受损害或者出现生长异常等情形的，日常养护责任人应当及时报告所在地县级人民政府古树名木主管部门，
及时办理
-/
def check_0a1b5ce57a17_22 : Rule := ⟨.time, "古树名木遭受损害或者出现生长异常等情形的，日常养护责任人", "及时", "报告所在地县级人民政府古树名木主管部门"⟩
theorem rule_0a1b5ce57a17_22 (e : Evidence) :
    review check_0a1b5ce57a17_22 e = .complete ↔ fulfilled check_0a1b5ce57a17_22 e :=
  complete_iff check_0a1b5ce57a17_22 e
example : tests check_0a1b5ce57a17_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第二十七条（节选）　保护范围划定后应当及时纳入国土空间规划实施监督信息系统。
及时办理
-/
def check_0a1b5ce57a17_27 : Rule := ⟨.time, "保护范围划定后", "及时", "纳入国土空间规划实施监督信息系统"⟩
theorem rule_0a1b5ce57a17_27 (e : Evidence) :
    review check_0a1b5ce57a17_27 e = .complete ↔ fulfilled check_0a1b5ce57a17_27 e :=
  complete_iff check_0a1b5ce57a17_27 e
example : tests check_0a1b5ce57a17_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四十八条（节选）　制定机关应当及时做好规范性文件的入库、更新等工作。
及时办理
-/
def check_cb0b626188a9_48 : Rule := ⟨.time, "制定机关", "及时", "做好规范性文件的入库、更新等工作"⟩
theorem rule_cb0b626188a9_48 (e : Evidence) :
    review check_cb0b626188a9_48 e = .complete ↔ fulfilled check_cb0b626188a9_48 e :=
  complete_iff check_cb0b626188a9_48 e
example : tests check_cb0b626188a9_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第十四条（节选）　规划编制机关应当及时公布经依法批准的国土空间规划，
及时办理
-/
def check_818527fe48c0_14 : Rule := ⟨.time, "规划编制机关", "及时", "公布经依法批准的国土空间规划"⟩
theorem rule_818527fe48c0_14 (e : Evidence) :
    review check_818527fe48c0_14 e = .complete ↔ fulfilled check_818527fe48c0_14 e :=
  complete_iff check_818527fe48c0_14 e
example : tests check_818527fe48c0_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第十七条（节选）　省、市（州）人民政府应当按照国家规定制定考核办法，
依指定依据办理
-/
def check_818527fe48c0_17 : Rule := ⟨.basis, "省、市（州）人民政府", "按照国家规定", "制定考核办法"⟩
theorem rule_818527fe48c0_17 (e : Evidence) :
    review check_818527fe48c0_17 e = .complete ↔ fulfilled check_818527fe48c0_17 e :=
  complete_iff check_818527fe48c0_17 e
example : tests check_818527fe48c0_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第八十一条（节选）　省人民代表大会及其常务委员会制定的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和中国人大网、吉林省人大常委会网站以及《吉林日报》上刊载。
及时办理
-/
def check_cd18224d19e5_81 : Rule := ⟨.time, "省人民代表大会及其常务委员会制定的地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报和中国人大网、吉林省人大常委会网站以及《吉林日报》上刊载"⟩
theorem rule_cd18224d19e5_81 (e : Evidence) :
    review check_cd18224d19e5_81 e = .complete ↔ fulfilled check_cd18224d19e5_81 e :=
  complete_iff check_cd18224d19e5_81 e
example : tests check_cd18224d19e5_81 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第十三条（节选）　地方金融组织的设立、变更、终止，应当按照国家有关规定办理相关批准、授权或者备案等手续。
依指定依据办理
-/
def check_3654ed5b08b4_13 : Rule := ⟨.basis, "地方金融组织的设立、变更、终止，", "按照国家有关规定", "办理相关批准、授权或者备案等手续"⟩
theorem rule_3654ed5b08b4_13 (e : Evidence) :
    review check_3654ed5b08b4_13 e = .complete ↔ fulfilled check_3654ed5b08b4_13 e :=
  complete_iff check_3654ed5b08b4_13 e
example : tests check_3654ed5b08b4_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第三十六条（节选）　经省人民政府地方金融监督管理部门确认，地方金融组织的重大金融风险已经消除且恢复正常经营能力的，应当及时解除相关处置措施。
及时办理
-/
def check_3654ed5b08b4_36 : Rule := ⟨.time, "经省人民政府地方金融监督管理部门确认，地方金融组织的重大金融风险已经消除且恢复正常经营能力的，", "及时", "解除相关处置措施"⟩
theorem rule_3654ed5b08b4_36 (e : Evidence) :
    review check_3654ed5b08b4_36 e = .complete ↔ fulfilled check_3654ed5b08b4_36 e :=
  complete_iff check_3654ed5b08b4_36 e
example : tests check_3654ed5b08b4_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第二十一条（节选）　投诉处理情况，应当及时反馈投诉人。
及时办理
-/
def check_1e8b5130c80e_21 : Rule := ⟨.time, "投诉处理情况，", "及时", "反馈投诉人"⟩
theorem rule_1e8b5130c80e_21 (e : Evidence) :
    review check_1e8b5130c80e_21 e = .complete ↔ fulfilled check_1e8b5130c80e_21 e :=
  complete_iff check_1e8b5130c80e_21 e
example : tests check_1e8b5130c80e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第二十七条（节选）　热生产企业、热经营企业、房屋产权单位对各自管理的供热设施应当定期进行检查维修，
周期办理
-/
def check_1e8b5130c80e_27 : Rule := ⟨.period, "热生产企业、热经营企业、房屋产权单位对各自管理的供热设施", "定期", "进行检查维修"⟩
theorem rule_1e8b5130c80e_27 (e : Evidence) :
    review check_1e8b5130c80e_27 e = .complete ↔ fulfilled check_1e8b5130c80e_27 e :=
  complete_iff check_1e8b5130c80e_27 e
example : tests check_1e8b5130c80e_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第五十七条（节选）　发现违法行为的，应当当场予以纠正，
当场办理
-/
def check_4f7b9d5e80c3_57 : Rule := ⟨.time, "发现违法行为的，", "当场", "予以纠正"⟩
theorem rule_4f7b9d5e80c3_57 (e : Evidence) :
    review check_4f7b9d5e80c3_57 e = .complete ↔ fulfilled check_4f7b9d5e80c3_57 e :=
  complete_iff check_4f7b9d5e80c3_57 e
example : tests check_4f7b9d5e80c3_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第三十三条（节选）　养护单位应当及时清除绿地内的杂物、枯叶。
及时办理
-/
def check_fc175734a1ee_33 : Rule := ⟨.time, "养护单位", "及时", "清除绿地内的杂物、枯叶"⟩
theorem rule_fc175734a1ee_33 (e : Evidence) :
    review check_fc175734a1ee_33 e = .complete ↔ fulfilled check_fc175734a1ee_33 e :=
  complete_iff check_fc175734a1ee_33 e
example : tests check_fc175734a1ee_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四十九条（节选）　竣工后应当及时清理施工现场，
及时办理
-/
def check_fc175734a1ee_49 : Rule := ⟨.time, "竣工后", "及时", "清理施工现场"⟩
theorem rule_fc175734a1ee_49 (e : Evidence) :
    review check_fc175734a1ee_49 e = .complete ↔ fulfilled check_fc175734a1ee_49 e :=
  complete_iff check_fc175734a1ee_49 e
example : tests check_fc175734a1ee_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十六条（节选）　市（州）、县（市）人民政府以及省、市（州）人民政府城市市容和环境卫生主管部门应当定期组织检查。
周期办理
-/
def check_fc175734a1ee_56 : Rule := ⟨.period, "市（州）、县（市）人民政府以及省、市（州）人民政府城市市容和环境卫生主管部门", "定期", "组织检查"⟩
theorem rule_fc175734a1ee_56 (e : Evidence) :
    review check_fc175734a1ee_56 e = .complete ↔ fulfilled check_fc175734a1ee_56 e :=
  complete_iff check_fc175734a1ee_56 e
example : tests check_fc175734a1ee_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第三十三条（节选）　县级以上人民政府生态环境主管部门或者其他依法行使环境监督管理的部门，对城镇饮用水水源保护区及相关流域、区域的排污单位的排污情况进行现场检查时，被检查单位必须如实反映情况，
如实提供
-/
def check_38d11e89674b_33 : Rule := ⟨.truthful, "县级以上人民政府生态环境主管部门或者其他依法行使环境监督管理的部门，对城镇饮用水水源保护区及相关流域、区域的排污单位的排污情况进行现场检查时，被检查单位", "如实", "反映情况"⟩
theorem rule_38d11e89674b_33 (e : Evidence) :
    review check_38d11e89674b_33 e = .complete ↔ fulfilled check_38d11e89674b_33 e :=
  complete_iff check_38d11e89674b_33 e
example : tests check_38d11e89674b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第四十条（节选）　发生事故或者其他突发性事件，造成或者可能造成城镇饮用水水源水污染事故的单位，应当立即启动本单位的应急预案，
立即办理
-/
def check_38d11e89674b_40 : Rule := ⟨.time, "发生事故或者其他突发性事件，造成或者可能造成城镇饮用水水源水污染事故的单位，", "立即", "启动本单位的应急预案"⟩
theorem rule_38d11e89674b_40 (e : Evidence) :
    review check_38d11e89674b_40 e = .complete ↔ fulfilled check_38d11e89674b_40 e :=
  complete_iff check_38d11e89674b_40 e
example : tests check_38d11e89674b_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第三十五条（节选）　对自然人、法人和其他组织通过省公共数据平台提出的申请，经审查符合开放条件的，应当及时通过省公共数据平台向申请人开放。
及时办理
-/
def check_d64efb7df639_35 : Rule := ⟨.time, "对自然人、法人和其他组织通过省公共数据平台提出的申请，经审查符合开放条件的，", "及时", "通过省公共数据平台向申请人开放"⟩
theorem rule_d64efb7df639_35 (e : Evidence) :
    review check_d64efb7df639_35 e = .complete ↔ fulfilled check_d64efb7df639_35 e :=
  complete_iff check_d64efb7df639_35 e
example : tests check_d64efb7df639_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第四十二条（节选）　发生或者可能发生个人数据泄露、篡改、丢失的，应当及时采取补救措施，
及时办理
-/
def check_d64efb7df639_42 : Rule := ⟨.time, "发生或者可能发生个人数据泄露、篡改、丢失的，", "及时", "采取补救措施"⟩
theorem rule_d64efb7df639_42 (e : Evidence) :
    review check_d64efb7df639_42 e = .complete ↔ fulfilled check_d64efb7df639_42 e :=
  complete_iff check_d64efb7df639_42 e
example : tests check_d64efb7df639_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第八十五条（节选）　发生数据安全事件时，应当立即启动数据安全事件应急预案，
立即办理
-/
def check_d64efb7df639_85 : Rule := ⟨.time, "发生数据安全事件时，", "立即", "启动数据安全事件应急预案"⟩
theorem rule_d64efb7df639_85 (e : Evidence) :
    review check_d64efb7df639_85 e = .complete ↔ fulfilled check_d64efb7df639_85 e :=
  complete_iff check_d64efb7df639_85 e
example : tests check_d64efb7df639_85 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第八十九条（节选）　收到投诉、举报的部门应当及时依法处理。
及时办理
-/
def check_d64efb7df639_89 : Rule := ⟨.time, "收到投诉、举报的部门", "及时", "依法处理"⟩
theorem rule_d64efb7df639_89 (e : Evidence) :
    review check_d64efb7df639_89 e = .complete ↔ fulfilled check_d64efb7df639_89 e :=
  complete_iff check_d64efb7df639_89 e
example : tests check_d64efb7df639_89 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第九条（节选）　宗教团体的成立、变更和注销，应当依照国家社会团体管理的有关规定办理登记。
依指定依据办理
-/
def check_60fdad97aa85_9 : Rule := ⟨.basis, "宗教团体的成立、变更和注销，", "依照国家社会团体管理的有关规定", "办理登记"⟩
theorem rule_60fdad97aa85_9 (e : Evidence) :
    review check_60fdad97aa85_9 e = .complete ↔ fulfilled check_60fdad97aa85_9 e :=
  complete_iff check_60fdad97aa85_9 e
example : tests check_60fdad97aa85_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第二十二条（节选）　需购买门票进入的宗教活动场所和内设有宗教活动场所的景区、游览参观点，应当根据国家规定对该宗教教职人员、持有该宗教活动场所核发的宗教类证件的信教公民及该宗教活动场所所属的工作人员免收门票。
依指定依据办理
-/
def check_60fdad97aa85_22 : Rule := ⟨.basis, "需购买门票进入的宗教活动场所和内设有宗教活动场所的景区、游览参观点，", "根据国家规定", "对该宗教教职人员、持有该宗教活动场所核发的宗教类证件的信教公民及该宗教活动场所所属的工作人员免收门票"⟩
theorem rule_60fdad97aa85_22 (e : Evidence) :
    review check_60fdad97aa85_22 e = .complete ↔ fulfilled check_60fdad97aa85_22 e :=
  complete_iff check_60fdad97aa85_22 e
example : tests check_60fdad97aa85_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三十七条（节选）　宗教团体、宗教院校、宗教活动场所应当按照国家有关规定建立健全财务、资产、会计、人员等管理制度，
依指定依据办理
-/
def check_60fdad97aa85_37 : Rule := ⟨.basis, "宗教团体、宗教院校、宗教活动场所", "按照国家有关规定", "建立健全财务、资产、会计、人员等管理制度"⟩
theorem rule_60fdad97aa85_37 (e : Evidence) :
    review check_60fdad97aa85_37 e = .complete ↔ fulfilled check_60fdad97aa85_37 e :=
  complete_iff check_60fdad97aa85_37 e
example : tests check_60fdad97aa85_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第五十八条（节选）　县级以上地方各级人民代表大会代表任期内迁出或者调离本行政区域，应当书面报告原选举单位和本级人民代表大会常务委员会。
书面方式
-/
def check_1ff4c66268bc_58 : Rule := ⟨.written, "县级以上地方各级人民代表大会代表任期内迁出或者调离本行政区域，", "书面", "报告原选举单位和本级人民代表大会常务委员会"⟩
theorem rule_1ff4c66268bc_58 (e : Evidence) :
    review check_1ff4c66268bc_58 e = .complete ↔ fulfilled check_1ff4c66268bc_58 e :=
  complete_iff check_1ff4c66268bc_58 e
example : tests check_1ff4c66268bc_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文节选
第十三条（节选）　房屋出租人应当如实登记承租人身份信息和通信方式，
如实提供
-/
def check_78b7ebe0ec96_13 : Rule := ⟨.truthful, "房屋出租人", "如实", "登记承租人身份信息和通信方式"⟩
theorem rule_78b7ebe0ec96_13 (e : Evidence) :
    review check_78b7ebe0ec96_13 e = .complete ↔ fulfilled check_78b7ebe0ec96_13 e :=
  complete_iff check_78b7ebe0ec96_13 e
example : tests check_78b7ebe0ec96_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第四十九条（节选）　制定机关应当及时将修改后的规范性文件或者将废止规范性文件的情况向常务委员会备案。
及时办理
-/
def check_8c311be551e7_49 : Rule := ⟨.time, "制定机关", "及时", "将修改后的规范性文件或者将废止规范性文件的情况向常务委员会备案"⟩
theorem rule_8c311be551e7_49 (e : Evidence) :
    review check_8c311be551e7_49 e = .complete ↔ fulfilled check_8c311be551e7_49 e :=
  complete_iff check_8c311be551e7_49 e
example : tests check_8c311be551e7_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二十六条（节选）　各级工会经费收支情况应当定期向会员大会或者会员代表大会报告，
周期办理
-/
def check_bef7a32f49c4_26 : Rule := ⟨.period, "各级工会经费收支情况", "定期", "向会员大会或者会员代表大会报告"⟩
theorem rule_bef7a32f49c4_26 (e : Evidence) :
    review check_bef7a32f49c4_26 e = .complete ↔ fulfilled check_bef7a32f49c4_26 e :=
  complete_iff check_bef7a32f49c4_26 e
example : tests check_bef7a32f49c4_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第七条（节选）　开发区管理机构应当按照国家有关规定确定档案机构或者档案工作人员，
依指定依据办理
-/
def check_beb67fa0e75a_7 : Rule := ⟨.basis, "开发区管理机构", "按照国家有关规定", "确定档案机构或者档案工作人员"⟩
theorem rule_beb67fa0e75a_7 (e : Evidence) :
    review check_beb67fa0e75a_7 e = .complete ↔ fulfilled check_beb67fa0e75a_7 e :=
  complete_iff check_beb67fa0e75a_7 e
example : tests check_beb67fa0e75a_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第十三条（节选）　单位内设机构或者工作职能发生重大变化时，应当及时调整归档范围和档案保管期限，
及时办理
-/
def check_beb67fa0e75a_13 : Rule := ⟨.time, "单位内设机构或者工作职能发生重大变化时，", "及时", "调整归档范围和档案保管期限"⟩
theorem rule_beb67fa0e75a_13 (e : Evidence) :
    review check_beb67fa0e75a_13 e = .complete ↔ fulfilled check_beb67fa0e75a_13 e :=
  complete_iff check_beb67fa0e75a_13 e
example : tests check_beb67fa0e75a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二十九条（节选）　公安机关交通管理部门发现投入使用的城市道路及其配套设施不符合道路交通畅通要求、严重影响通行效率的，应当及时向当地人民政府报告，
及时办理
-/
def check_cf489207f45e_29 : Rule := ⟨.time, "公安机关交通管理部门发现投入使用的城市道路及其配套设施不符合道路交通畅通要求、严重影响通行效率的，", "及时", "向当地人民政府报告"⟩
theorem rule_cf489207f45e_29 (e : Evidence) :
    review check_cf489207f45e_29 e = .complete ↔ fulfilled check_cf489207f45e_29 e :=
  complete_iff check_cf489207f45e_29 e
example : tests check_cf489207f45e_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三十条（节选）　根据通行需要，应当及时增设、调整、更新道路交通信号。
及时办理
-/
def check_cf489207f45e_30 : Rule := ⟨.time, "根据通行需要，", "及时", "增设、调整、更新道路交通信号"⟩
theorem rule_cf489207f45e_30 (e : Evidence) :
    review check_cf489207f45e_30 e = .complete ↔ fulfilled check_cf489207f45e_30 e :=
  complete_iff check_cf489207f45e_30 e
example : tests check_cf489207f45e_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第十五条（节选）　家庭教育指导机构应当及时向有需求的家庭提供有针对性的指导服务。
及时办理
-/
def check_2c2c9f7ed72f_15 : Rule := ⟨.time, "家庭教育指导机构", "及时", "向有需求的家庭提供有针对性的指导服务"⟩
theorem rule_2c2c9f7ed72f_15 (e : Evidence) :
    review check_2c2c9f7ed72f_15 e = .complete ↔ fulfilled check_2c2c9f7ed72f_15 e :=
  complete_iff check_2c2c9f7ed72f_15 e
example : tests check_2c2c9f7ed72f_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第二十七条（节选）　图书馆、博物馆等公共文化服务机构和爱国主义教育基地、中小学生校外实践教育基地等，每年应当定期开展公益性家庭教育宣传、家庭教育指导服务和实践活动，
周期办理
-/
def check_2c2c9f7ed72f_27 : Rule := ⟨.period, "图书馆、博物馆等公共文化服务机构和爱国主义教育基地、中小学生校外实践教育基地等，每年", "定期", "开展公益性家庭教育宣传、家庭教育指导服务和实践活动"⟩
theorem rule_2c2c9f7ed72f_27 (e : Evidence) :
    review check_2c2c9f7ed72f_27 e = .complete ↔ fulfilled check_2c2c9f7ed72f_27 e :=
  complete_iff check_2c2c9f7ed72f_27 e
example : tests check_2c2c9f7ed72f_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第四十二条（节选）　登记失业人员应当定期向公共就业服务机构报告就业失业状况，
周期办理
-/
def check_e90f7417c287_42 : Rule := ⟨.period, "登记失业人员", "定期", "向公共就业服务机构报告就业失业状况"⟩
theorem rule_e90f7417c287_42 (e : Evidence) :
    review check_e90f7417c287_42 e = .complete ↔ fulfilled check_e90f7417c287_42 e :=
  complete_iff check_e90f7417c287_42 e
example : tests check_e90f7417c287_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第二十二条（节选）　对于施工单位项目负责人、专职安全员以及监理单位总监理工程师、安全监理工程师等关键岗位人员每月到岗率低于国家和省有关规定的工程项目，工程项目所在地住房和城乡建设主管部门应当按照有关规定进行重点监管。
依指定依据办理
-/
def check_251b2e9bf458_22 : Rule := ⟨.basis, "对于施工单位项目负责人、专职安全员以及监理单位总监理工程师、安全监理工程师等关键岗位人员每月到岗率低于国家和省有关规定的工程项目，工程项目所在地住房和城乡建设主管部门", "按照有关规定", "进行重点监管"⟩
theorem rule_251b2e9bf458_22 (e : Evidence) :
    review check_251b2e9bf458_22 e = .complete ↔ fulfilled check_251b2e9bf458_22 e :=
  complete_iff check_251b2e9bf458_22 e
example : tests check_251b2e9bf458_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第十五条（节选）　慈善组织通过义演、义赛、义卖、义展、义拍、慈善晚会等方式开展面向社会公众的公开募捐，属于大型群众性活动的，应当按照有关法律、法规的规定办理相关手续。
依指定依据办理
-/
def check_5fa4f7e55716_15 : Rule := ⟨.basis, "慈善组织通过义演、义赛、义卖、义展、义拍、慈善晚会等方式开展面向社会公众的公开募捐，属于大型群众性活动的，", "按照有关法律、法规的规定", "办理相关手续"⟩
theorem rule_5fa4f7e55716_15 (e : Evidence) :
    review check_5fa4f7e55716_15 e = .complete ↔ fulfilled check_5fa4f7e55716_15 e :=
  complete_iff check_5fa4f7e55716_15 e
example : tests check_5fa4f7e55716_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第三十四条（节选）　为应对重大突发事件开展公开募捐的，应当及时分配或者使用募得款物，
及时办理
-/
def check_5fa4f7e55716_34 : Rule := ⟨.time, "为应对重大突发事件开展公开募捐的，", "及时", "分配或者使用募得款物"⟩
theorem rule_5fa4f7e55716_34 (e : Evidence) :
    review check_5fa4f7e55716_34 e = .complete ↔ fulfilled check_5fa4f7e55716_34 e :=
  complete_iff check_5fa4f7e55716_34 e
example : tests check_5fa4f7e55716_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第十八条（节选）　广告主、广告的经营者、发布者所制作和发布广告中的技术信息应当如实反映技术的性能，
如实提供
-/
def check_aa89eb196cb2_18 : Rule := ⟨.truthful, "广告主、广告的经营者、发布者所制作和发布广告中的技术信息", "如实", "反映技术的性能"⟩
theorem rule_aa89eb196cb2_18 (e : Evidence) :
    review check_aa89eb196cb2_18 e = .complete ↔ fulfilled check_aa89eb196cb2_18 e :=
  complete_iff check_aa89eb196cb2_18 e
example : tests check_aa89eb196cb2_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第三十一条（节选）　设区的市、自治州以上人民政府科学技术行政部门应当定期统计本行政区域内的研究开发机构、高等院校、中（省）直单位的技术合同信息，
周期办理
-/
def check_aa89eb196cb2_31 : Rule := ⟨.period, "设区的市、自治州以上人民政府科学技术行政部门", "定期", "统计本行政区域内的研究开发机构、高等院校、中（省）直单位的技术合同信息"⟩
theorem rule_aa89eb196cb2_31 (e : Evidence) :
    review check_aa89eb196cb2_31 e = .complete ↔ fulfilled check_aa89eb196cb2_31 e :=
  complete_iff check_aa89eb196cb2_31 e
example : tests check_aa89eb196cb2_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第十一条（节选）　散居少数民族公民参加本民族的重大节日活动，其所在单位应当按照国家有关规定给予假期和支付工资。
依指定依据办理
-/
def check_510bd08061f5_11 : Rule := ⟨.basis, "散居少数民族公民参加本民族的重大节日活动，其所在单位", "按照国家有关规定", "给予假期和支付工资"⟩
theorem rule_510bd08061f5_11 (e : Evidence) :
    review check_510bd08061f5_11 e = .complete ↔ fulfilled check_510bd08061f5_11 e :=
  complete_iff check_510bd08061f5_11 e
example : tests check_510bd08061f5_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第三十一条（节选）　依法从事旅游资源利用活动的各类市场主体，在取得有关部门的立项和建设许可后，应当及时到当地旅游主管部门备案。
及时办理
-/
def check_919056f00d1e_31 : Rule := ⟨.time, "依法从事旅游资源利用活动的各类市场主体，在取得有关部门的立项和建设许可后，", "及时", "到当地旅游主管部门备案"⟩
theorem rule_919056f00d1e_31 (e : Evidence) :
    review check_919056f00d1e_31 e = .complete ↔ fulfilled check_919056f00d1e_31 e :=
  complete_iff check_919056f00d1e_31 e
example : tests check_919056f00d1e_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四十五条（节选）　旅行社在与旅游者签订合同前，应当如实向旅游者说明有关情况，
如实提供
-/
def check_919056f00d1e_45 : Rule := ⟨.truthful, "旅行社在与旅游者签订合同前，", "如实", "向旅游者说明有关情况"⟩
theorem rule_919056f00d1e_45 (e : Evidence) :
    review check_919056f00d1e_45 e = .complete ↔ fulfilled check_919056f00d1e_45 e :=
  complete_iff check_919056f00d1e_45 e
example : tests check_919056f00d1e_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第六十六条（节选）　旅游者在境外滞留不归的，旅行社委派的领队应当及时向旅行社和中华人民共和国驻该国使领馆、相关驻外机构报告。
及时办理
-/
def check_919056f00d1e_66 : Rule := ⟨.time, "旅游者在境外滞留不归的，旅行社委派的领队", "及时", "向旅行社和中华人民共和国驻该国使领馆、相关驻外机构报告"⟩
theorem rule_919056f00d1e_66 (e : Evidence) :
    review check_919056f00d1e_66 e = .complete ↔ fulfilled check_919056f00d1e_66 e :=
  complete_iff check_919056f00d1e_66 e
example : tests check_919056f00d1e_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第五条（节选）　省人民政府无线电主管部门应当会同有关部门根据无线电发展规划、无线电频谱资源使用规划，
会同办理
-/
def check_f7d5f7ad694b_5 : Rule := ⟨.joint, "省人民政府无线电主管部门", "会同有关部门", "根据无线电发展规划、无线电频谱资源使用规划"⟩
theorem rule_f7d5f7ad694b_5 (e : Evidence) :
    review check_f7d5f7ad694b_5 e = .complete ↔ fulfilled check_f7d5f7ad694b_5 e :=
  complete_iff check_f7d5f7ad694b_5 e
example : tests check_f7d5f7ad694b_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第二十二条（节选）　无线电管理机构应当定期对无线电台（站）核定工作项目进行检查，
周期办理
-/
def check_f7d5f7ad694b_22 : Rule := ⟨.period, "无线电管理机构", "定期", "对无线电台（站）核定工作项目进行检查"⟩
theorem rule_f7d5f7ad694b_22 (e : Evidence) :
    review check_f7d5f7ad694b_22 e = .complete ↔ fulfilled check_f7d5f7ad694b_22 e :=
  complete_iff check_f7d5f7ad694b_22 e
example : tests check_f7d5f7ad694b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十七条（节选）　境外无线电频率与本省无线电频率产生互相干扰的，无线电管理机构应当及时测定其特性和方位，
及时办理
-/
def check_f7d5f7ad694b_37 : Rule := ⟨.time, "境外无线电频率与本省无线电频率产生互相干扰的，无线电管理机构", "及时", "测定其特性和方位"⟩
theorem rule_f7d5f7ad694b_37 (e : Evidence) :
    review check_f7d5f7ad694b_37 e = .complete ↔ fulfilled check_f7d5f7ad694b_37 e :=
  complete_iff check_f7d5f7ad694b_37 e
example : tests check_f7d5f7ad694b_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第十二条（节选）　无规定动物疫病区建设应当按照国务院农业农村主管部门规定的标准组织实施，
依指定依据办理
-/
def check_788e56ce49a4_12 : Rule := ⟨.basis, "无规定动物疫病区建设", "按照国务院农业农村主管部门规定的标准", "组织实施"⟩
theorem rule_788e56ce49a4_12 (e : Evidence) :
    review check_788e56ce49a4_12 e = .complete ↔ fulfilled check_788e56ce49a4_12 e :=
  complete_iff check_788e56ce49a4_12 e
example : tests check_788e56ce49a4_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第十一条（节选）　国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育等有关部门以及妇女儿童工作机构报告。
立即办理
-/
def check_b606c4ec4455_11 : Rule := ⟨.time, "国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育等有关部门以及妇女儿童工作机构报告"⟩
theorem rule_b606c4ec4455_11 (e : Evidence) :
    review check_b606c4ec4455_11 e = .complete ↔ fulfilled check_b606c4ec4455_11 e :=
  complete_iff check_b606c4ec4455_11 e
example : tests check_b606c4ec4455_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第二十七条（节选）　博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、社区公益性互联网上网服务场所以及影剧院、体育场馆、动物园、植物园、公园等场所，应当按照有关规定对未成年人免费或者优惠开放。
依指定依据办理
-/
def check_b606c4ec4455_27 : Rule := ⟨.basis, "博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、社区公益性互联网上网服务场所以及影剧院、体育场馆、动物园、植物园、公园等场所，", "按照有关规定", "对未成年人免费或者优惠开放"⟩
theorem rule_b606c4ec4455_27 (e : Evidence) :
    review check_b606c4ec4455_27 e = .complete ↔ fulfilled check_b606c4ec4455_27 e :=
  complete_iff check_b606c4ec4455_27 e
example : tests check_b606c4ec4455_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第三十三条（节选）　网络服务提供者发现用户发布、传播含有危害未成年人身心健康内容的信息的，应当立即停止传输相关信息，
立即办理
-/
def check_b606c4ec4455_33 : Rule := ⟨.time, "网络服务提供者发现用户发布、传播含有危害未成年人身心健康内容的信息的，", "立即", "停止传输相关信息"⟩
theorem rule_b606c4ec4455_33 (e : Evidence) :
    review check_b606c4ec4455_33 e = .complete ↔ fulfilled check_b606c4ec4455_33 e :=
  complete_iff check_b606c4ec4455_33 e
example : tests check_b606c4ec4455_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第三十四条（节选）　遭受网络欺凌的未成年人及其父母或者其他监护人，应当及时向网信、公安等相关部门投诉、举报，
及时办理
-/
def check_b606c4ec4455_34 : Rule := ⟨.time, "遭受网络欺凌的未成年人及其父母或者其他监护人，", "及时", "向网信、公安等相关部门投诉、举报"⟩
theorem rule_b606c4ec4455_34 (e : Evidence) :
    review check_b606c4ec4455_34 e = .complete ↔ fulfilled check_b606c4ec4455_34 e :=
  complete_iff check_b606c4ec4455_34 e
example : tests check_b606c4ec4455_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第三十七条（节选）　加强维护校园以及周边地区的治安秩序，发现对未成年人实施拦截、强索财物、侮辱殴打、恐吓等行为的，应当及时制止并依法处理，
及时办理
-/
def check_b606c4ec4455_37 : Rule := ⟨.time, "加强维护校园以及周边地区的治安秩序，发现对未成年人实施拦截、强索财物、侮辱殴打、恐吓等行为的，", "及时", "制止并依法处理"⟩
theorem rule_b606c4ec4455_37 (e : Evidence) :
    review check_b606c4ec4455_37 e = .complete ↔ fulfilled check_b606c4ec4455_37 e :=
  complete_iff check_b606c4ec4455_37 e
example : tests check_b606c4ec4455_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第二十六条（节选）　在本省使用的非道路移动机械应当按照国家和省有关规定进行基本信息、污染控制技术信息、排放检验信息等信息编码登记。
依指定依据办理
-/
def check_d42be48565b9_26 : Rule := ⟨.basis, "在本省使用的非道路移动机械", "按照国家和省有关规定", "进行基本信息、污染控制技术信息、排放检验信息等信息编码登记"⟩
theorem rule_d42be48565b9_26 (e : Evidence) :
    review check_d42be48565b9_26 e = .complete ↔ fulfilled check_d42be48565b9_26 e :=
  complete_iff check_d42be48565b9_26 e
example : tests check_d42be48565b9_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第三十条（节选）　建设工程竣工后，建设单位、施工单位、个体建筑工匠应当及时拆除临时建筑物、构筑物和其他设施，
及时办理
-/
def check_19385eb33238_30 : Rule := ⟨.time, "建设工程竣工后，建设单位、施工单位、个体建筑工匠", "及时", "拆除临时建筑物、构筑物和其他设施"⟩
theorem rule_19385eb33238_30 (e : Evidence) :
    review check_19385eb33238_30 e = .complete ↔ fulfilled check_19385eb33238_30 e :=
  complete_iff check_19385eb33238_30 e
example : tests check_19385eb33238_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第十三条（节选）　护林员负责其责任区的林业有害生物踏查工作，协助森保员做好标准地调查工作，在巡护中发现林业有害生物危害和林木异常情况应当及时报告森保员。
及时办理
-/
def check_49e360636412_13 : Rule := ⟨.time, "护林员负责其责任区的林业有害生物踏查工作，协助森保员做好标准地调查工作，在巡护中发现林业有害生物危害和林木异常情况", "及时", "报告森保员"⟩
theorem rule_49e360636412_13 (e : Evidence) :
    review check_49e360636412_13 e = .complete ↔ fulfilled check_49e360636412_13 e :=
  complete_iff check_49e360636412_13 e
example : tests check_49e360636412_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三十二条（节选）　发生暴发性、危险性等重大林业有害生物灾害时，县级以上人民政府应当及时启动应急处置预案，
及时办理
-/
def check_49e360636412_32 : Rule := ⟨.time, "发生暴发性、危险性等重大林业有害生物灾害时，县级以上人民政府", "及时", "启动应急处置预案"⟩
theorem rule_49e360636412_32 (e : Evidence) :
    review check_49e360636412_32 e = .complete ↔ fulfilled check_49e360636412_32 e :=
  complete_iff check_49e360636412_32 e
example : tests check_49e360636412_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三十八条（节选）　林木经营管理者在开展防治作业时，为防止造成人身损害或者财产损失，应当及时向作业区域内及周边的居民、养殖业户等进行风险告知。
及时办理
-/
def check_49e360636412_38 : Rule := ⟨.time, "林木经营管理者在开展防治作业时，为防止造成人身损害或者财产损失，", "及时", "向作业区域内及周边的居民、养殖业户等进行风险告知"⟩
theorem rule_49e360636412_38 (e : Evidence) :
    review check_49e360636412_38 e = .complete ↔ fulfilled check_49e360636412_38 e :=
  complete_iff check_49e360636412_38 e
example : tests check_49e360636412_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第三十四条（节选）　市（州）、县（市、区）人民政府林业和草原主管部门和森林经营单位对辖区内发生的违法破坏林地行为，应当及时查处纠正。
及时办理
-/
def check_ab302f4a14e9_34 : Rule := ⟨.time, "市（州）、县（市、区）人民政府林业和草原主管部门和森林经营单位对辖区内发生的违法破坏林地行为，", "及时", "查处纠正"⟩
theorem rule_ab302f4a14e9_34 (e : Evidence) :
    review check_ab302f4a14e9_34 e = .complete ↔ fulfilled check_ab302f4a14e9_34 e :=
  complete_iff check_ab302f4a14e9_34 e
example : tests check_ab302f4a14e9_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第十六条（节选）　省、市（州）人民政府标准化主管部门应当每年发布地方标准立项指南，
逐年办理
-/
def check_ba6f621dd53e_16 : Rule := ⟨.period, "省、市（州）人民政府标准化主管部门", "每年", "发布地方标准立项指南"⟩
theorem rule_ba6f621dd53e_16 (e : Evidence) :
    review check_ba6f621dd53e_16 e = .complete ↔ fulfilled check_ba6f621dd53e_16 e :=
  complete_iff check_ba6f621dd53e_16 e
example : tests check_ba6f621dd53e_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第三十七条（节选）　接到报告的当地人民政府或者森林防火指挥机构应当立即派人赶赴现场，
立即办理
-/
def check_016e878c4211_37 : Rule := ⟨.time, "接到报告的当地人民政府或者森林防火指挥机构", "立即", "派人赶赴现场"⟩
theorem rule_016e878c4211_37 (e : Evidence) :
    review check_016e878c4211_37 e = .complete ↔ fulfilled check_016e878c4211_37 e :=
  complete_iff check_016e878c4211_37 e
example : tests check_016e878c4211_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第三十八条（节选）　各级人民政府森林防火指挥机构接到森林火情报告后，应当立即启动森林火灾应急预案，
立即办理
-/
def check_016e878c4211_38 : Rule := ⟨.time, "各级人民政府森林防火指挥机构接到森林火情报告后，", "立即", "启动森林火灾应急预案"⟩
theorem rule_016e878c4211_38 (e : Evidence) :
    review check_016e878c4211_38 e = .complete ↔ fulfilled check_016e878c4211_38 e :=
  complete_iff check_016e878c4211_38 e
example : tests check_016e878c4211_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二十一条（节选）　从事婴幼儿保教工作的人员，应当每年到医疗保健机构接受健康检查，
逐年办理
-/
def check_ef929c25537b_21 : Rule := ⟨.period, "从事婴幼儿保教工作的人员，", "每年", "到医疗保健机构接受健康检查"⟩
theorem rule_ef929c25537b_21 (e : Evidence) :
    review check_ef929c25537b_21 e = .complete ↔ fulfilled check_ef929c25537b_21 e :=
  complete_iff check_ef929c25537b_21 e
example : tests check_ef929c25537b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二十九条（节选）　从事接生活动的医疗保健机构和接生人员，应当及时向上级妇幼保健机构或者组织报告孕产妇和婴儿的死亡、新生儿出生缺陷的情况。
及时办理
-/
def check_ef929c25537b_29 : Rule := ⟨.time, "从事接生活动的医疗保健机构和接生人员，", "及时", "向上级妇幼保健机构或者组织报告孕产妇和婴儿的死亡、新生儿出生缺陷的情况"⟩
theorem rule_ef929c25537b_29 (e : Evidence) :
    review check_ef929c25537b_29 e = .complete ↔ fulfilled check_ef929c25537b_29 e :=
  complete_iff check_ef929c25537b_29 e
example : tests check_ef929c25537b_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第五十二条（节选）　企业事业组织、社会团体和其他社会组织对在本单位内发生的破坏民族团结进步的行为，应当及时予以制止；
及时办理
-/
def check_a981f432ac65_52 : Rule := ⟨.time, "企业事业组织、社会团体和其他社会组织对在本单位内发生的破坏民族团结进步的行为，", "及时", "予以制止"⟩
theorem rule_a981f432ac65_52 (e : Evidence) :
    review check_a981f432ac65_52 e = .complete ↔ fulfilled check_a981f432ac65_52 e :=
  complete_iff check_a981f432ac65_52 e
example : tests check_a981f432ac65_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第三十条（节选）　生产、使用新型墙体材料的单位，应当按照国家和省规定如实统计并上报生产、使用情况。
依指定依据办理
-/
def check_c31abd5f85ef_30 : Rule := ⟨.basis, "生产、使用新型墙体材料的单位，", "按照国家和省规定", "如实统计并上报生产、使用情况"⟩
theorem rule_c31abd5f85ef_30 (e : Evidence) :
    review check_c31abd5f85ef_30 e = .complete ↔ fulfilled check_c31abd5f85ef_30 e :=
  complete_iff check_c31abd5f85ef_30 e
example : tests check_c31abd5f85ef_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第二十六条（节选）　政务服务和数字化建设部门应当会同有关部门建立健全企业信用信息归集共享机制。
会同办理
-/
def check_18a634f3a76b_26 : Rule := ⟨.joint, "政务服务和数字化建设部门", "会同有关部门", "建立健全企业信用信息归集共享机制"⟩
theorem rule_18a634f3a76b_26 (e : Evidence) :
    review check_18a634f3a76b_26 e = .complete ↔ fulfilled check_18a634f3a76b_26 e :=
  complete_iff check_18a634f3a76b_26 e
example : tests check_18a634f3a76b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第二十五条（节选）　按照国家有关规定安装的防雷装置，应当每年检测一次。
逐年办理
-/
def check_9f629c603d43_25 : Rule := ⟨.period, "按照国家有关规定安装的防雷装置，", "每年", "检测一次"⟩
theorem rule_9f629c603d43_25 (e : Evidence) :
    review check_9f629c603d43_25 e = .complete ↔ fulfilled check_9f629c603d43_25 e :=
  complete_iff check_9f629c603d43_25 e
example : tests check_9f629c603d43_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第二十一条（节选）　大型群众性活动的承办者应当及时主动获取天气预报和气象灾害预警信息，
及时办理
-/
def check_fa80754e2ce7_21 : Rule := ⟨.time, "大型群众性活动的承办者", "及时", "主动获取天气预报和气象灾害预警信息"⟩
theorem rule_fa80754e2ce7_21 (e : Evidence) :
    review check_fa80754e2ce7_21 e = .complete ↔ fulfilled check_fa80754e2ce7_21 e :=
  complete_iff check_fa80754e2ce7_21 e
example : tests check_fa80754e2ce7_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第四十三条（节选）　广播、电视、报纸、电信、网络等媒体应当及时向社会播发或者刊登当地气象主管机构所属气象台站提供的适时气象灾害预警信息，
及时办理
-/
def check_fa80754e2ce7_43 : Rule := ⟨.time, "广播、电视、报纸、电信、网络等媒体", "及时", "向社会播发或者刊登当地气象主管机构所属气象台站提供的适时气象灾害预警信息"⟩
theorem rule_fa80754e2ce7_43 (e : Evidence) :
    review check_fa80754e2ce7_43 e = .complete ↔ fulfilled check_fa80754e2ce7_43 e :=
  complete_iff check_fa80754e2ce7_43 e
example : tests check_fa80754e2ce7_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十条（节选）　气象探测环境的保护范围、保护标准等发生变化的，县级以上气象主管机构应当及时报告本级政府和上一级气象主管机构，
及时办理
-/
def check_0821c50c221d_10 : Rule := ⟨.time, "气象探测环境的保护范围、保护标准等发生变化的，县级以上气象主管机构", "及时", "报告本级政府和上一级气象主管机构"⟩
theorem rule_0821c50c221d_10 (e : Evidence) :
    review check_0821c50c221d_10 e = .complete ↔ fulfilled check_0821c50c221d_10 e :=
  complete_iff check_0821c50c221d_10 e
example : tests check_0821c50c221d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第三十一条（节选）　生产建设单位和个人应当定期向水土保持方案审批机关报告水土保持方案实施情况。
周期办理
-/
def check_090c60e210c8_31 : Rule := ⟨.period, "生产建设单位和个人", "定期", "向水土保持方案审批机关报告水土保持方案实施情况"⟩
theorem rule_090c60e210c8_31 (e : Evidence) :
    review check_090c60e210c8_31 e = .complete ↔ fulfilled check_090c60e210c8_31 e :=
  complete_iff check_090c60e210c8_31 e
example : tests check_090c60e210c8_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第四十二条（节选）　生产建设活动结束后，应当及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被，
及时办理
-/
def check_090c60e210c8_42 : Rule := ⟨.time, "生产建设活动结束后，", "及时", "在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被"⟩
theorem rule_090c60e210c8_42 (e : Evidence) :
    review check_090c60e210c8_42 e = .complete ↔ fulfilled check_090c60e210c8_42 e :=
  complete_iff check_090c60e210c8_42 e
example : tests check_090c60e210c8_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第二十七条（节选）　水文监测人员在河道、水库、桥梁进行水文监测时，应当按照有关规定设置警示标志，
依指定依据办理
-/
def check_fdf66984b7a3_27 : Rule := ⟨.basis, "水文监测人员在河道、水库、桥梁进行水文监测时，", "按照有关规定", "设置警示标志"⟩
theorem rule_fdf66984b7a3_27 (e : Evidence) :
    review check_fdf66984b7a3_27 e = .complete ↔ fulfilled check_fdf66984b7a3_27 e :=
  complete_iff check_fdf66984b7a3_27 e
example : tests check_fdf66984b7a3_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第三十条（节选）　县级以上河湖长、河长制办公室应当及时将处理、查处结果反馈报告问题的河湖长。
及时办理
-/
def check_9a0e18412545_30 : Rule := ⟨.time, "县级以上河湖长、河长制办公室", "及时", "将处理、查处结果反馈报告问题的河湖长"⟩
theorem rule_9a0e18412545_30 (e : Evidence) :
    review check_9a0e18412545_30 e = .complete ↔ fulfilled check_9a0e18412545_30 e :=
  complete_iff check_9a0e18412545_30 e
example : tests check_9a0e18412545_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第三十五条（节选）　市州、县（市、区）每年应当按照相关规定向上级报告本行政区域上年度实施河湖长制工作情况。
依指定依据办理
-/
def check_9a0e18412545_35 : Rule := ⟨.basis, "市州、县（市、区）每年", "按照相关规定", "向上级报告本行政区域上年度实施河湖长制工作情况"⟩
theorem rule_9a0e18412545_35 (e : Evidence) :
    review check_9a0e18412545_35 e = .complete ↔ fulfilled check_9a0e18412545_35 e :=
  complete_iff check_9a0e18412545_35 e
example : tests check_9a0e18412545_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十九条（节选）　经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，应当立即采取停止销售、警示、召回、无害化处理、销毁、停止生产或者服务等措施，
立即办理
-/
def check_e9cd50e8c94a_19 : Rule := ⟨.time, "经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，", "立即", "采取停止销售、警示、召回、无害化处理、销毁、停止生产或者服务等措施"⟩
theorem rule_e9cd50e8c94a_19 (e : Evidence) :
    review check_e9cd50e8c94a_19 e = .complete ↔ fulfilled check_e9cd50e8c94a_19 e :=
  complete_iff check_e9cd50e8c94a_19 e
example : tests check_e9cd50e8c94a_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第四十四条（节选）　公安消防队、专职消防队接到灭火救援报警或者上级的出动命令后，必须立即赶赴灭火救援现场，
立即办理
-/
def check_25a3e998ed82_44 : Rule := ⟨.time, "公安消防队、专职消防队接到灭火救援报警或者上级的出动命令后，", "立即", "赶赴灭火救援现场"⟩
theorem rule_25a3e998ed82_44 (e : Evidence) :
    review check_25a3e998ed82_44 e = .complete ↔ fulfilled check_25a3e998ed82_44 e :=
  complete_iff check_25a3e998ed82_44 e
example : tests check_25a3e998ed82_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第二十五条（节选）　省人民政府林业草原主管部门应当会同有关部门调查泥炭沼泽湿地资源情况，
会同办理
-/
def check_09d8848d4898_25 : Rule := ⟨.joint, "省人民政府林业草原主管部门", "会同有关部门", "调查泥炭沼泽湿地资源情况"⟩
theorem rule_09d8848d4898_25 (e : Evidence) :
    review check_09d8848d4898_25 e = .complete ↔ fulfilled check_09d8848d4898_25 e :=
  complete_iff check_09d8848d4898_25 e
example : tests check_09d8848d4898_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第二十八条（节选）　重要湿地的修复应当按照国家有关规定编制修复方案。
依指定依据办理
-/
def check_09d8848d4898_28 : Rule := ⟨.basis, "重要湿地的修复", "按照国家有关规定", "编制修复方案"⟩
theorem rule_09d8848d4898_28 (e : Evidence) :
    review check_09d8848d4898_28 e = .complete ↔ fulfilled check_09d8848d4898_28 e :=
  complete_iff check_09d8848d4898_28 e
example : tests check_09d8848d4898_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第三十五条（节选）　建设单位应当按照有关法律法规规定组织编制环境影响评价文件，
依指定依据办理
-/
def check_e8d0998cc9fc_35 : Rule := ⟨.basis, "建设单位", "按照有关法律法规规定", "组织编制环境影响评价文件"⟩
theorem rule_e8d0998cc9fc_35 (e : Evidence) :
    review check_e8d0998cc9fc_35 e = .complete ↔ fulfilled check_e8d0998cc9fc_35 e :=
  complete_iff check_e8d0998cc9fc_35 e
example : tests check_e8d0998cc9fc_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第六十四条（节选）　县级以上人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境质量状况和生态环境保护目标完成情况，
逐年办理
-/
def check_e8d0998cc9fc_64 : Rule := ⟨.period, "县级以上人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告生态环境质量状况和生态环境保护目标完成情况"⟩
theorem rule_e8d0998cc9fc_64 (e : Evidence) :
    review check_e8d0998cc9fc_64 e = .complete ↔ fulfilled check_e8d0998cc9fc_64 e :=
  complete_iff check_e8d0998cc9fc_64 e
example : tests check_e8d0998cc9fc_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第八条（节选）　集中式供水单位应当定期对饮用水水源水进行水质检测，
周期办理
-/
def check_b95ea75c776f_8 : Rule := ⟨.period, "集中式供水单位", "定期", "对饮用水水源水进行水质检测"⟩
theorem rule_b95ea75c776f_8 (e : Evidence) :
    review check_b95ea75c776f_8 e = .complete ↔ fulfilled check_b95ea75c776f_8 e :=
  complete_iff check_b95ea75c776f_8 e
example : tests check_b95ea75c776f_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第十四条（节选）　集中式供水单位应当定期对水质进行检测，
周期办理
-/
def check_b95ea75c776f_14 : Rule := ⟨.period, "集中式供水单位", "定期", "对水质进行检测"⟩
theorem rule_b95ea75c776f_14 (e : Evidence) :
    review check_b95ea75c776f_14 e = .complete ↔ fulfilled check_b95ea75c776f_14 e :=
  complete_iff check_b95ea75c776f_14 e
example : tests check_b95ea75c776f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第三十二条（节选）　饮用水出现污染，可能危及人体健康的，有关单位或者责任人应当立即采取措施，
立即办理
-/
def check_b95ea75c776f_32 : Rule := ⟨.time, "饮用水出现污染，可能危及人体健康的，有关单位或者责任人", "立即", "采取措施"⟩
theorem rule_b95ea75c776f_32 (e : Evidence) :
    review check_b95ea75c776f_32 e = .complete ↔ fulfilled check_b95ea75c776f_32 e :=
  complete_iff check_b95ea75c776f_32 e
example : tests check_b95ea75c776f_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第三十九条（节选）　地质矿产主管部门调查勘查投入、勘查工作进展情况或对本辖区矿产资源开发利用情况进行检查时，探矿权人、采矿权人应当如实报告并提供有关资料。
如实提供
-/
def check_14d6367da2ce_39 : Rule := ⟨.truthful, "地质矿产主管部门调查勘查投入、勘查工作进展情况或对本辖区矿产资源开发利用情况进行检查时，探矿权人、采矿权人", "如实", "报告并提供有关资料"⟩
theorem rule_14d6367da2ce_39 (e : Evidence) :
    review check_14d6367da2ce_39 e = .complete ↔ fulfilled check_14d6367da2ce_39 e :=
  complete_iff check_14d6367da2ce_39 e
example : tests check_14d6367da2ce_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第八条（节选）　各级禁毒委员会建立的禁毒教育基地应当免费向社会开放，
免费办理
-/
def check_d544f69c1a05_8 : Rule := ⟨.free, "各级禁毒委员会建立的禁毒教育基地", "免费", "向社会开放"⟩
theorem rule_d544f69c1a05_8 (e : Evidence) :
    review check_d544f69c1a05_8 e = .complete ↔ fulfilled check_d544f69c1a05_8 e :=
  complete_iff check_d544f69c1a05_8 e
example : tests check_d544f69c1a05_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十六条（节选）　县级以上红十字会应当及时聘请依法设立的独立第三方机构，
及时办理
-/
def check_bdbe34b4f9a2_36 : Rule := ⟨.time, "县级以上红十字会", "及时", "聘请依法设立的独立第三方机构"⟩
theorem rule_bdbe34b4f9a2_36 (e : Evidence) :
    review check_bdbe34b4f9a2_36 e = .complete ↔ fulfilled check_bdbe34b4f9a2_36 e :=
  complete_iff check_bdbe34b4f9a2_36 e
example : tests check_bdbe34b4f9a2_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十八条（节选）　县级以上红十字会应当每年向社会公开经审计的捐赠收支情况报告，
逐年办理
-/
def check_bdbe34b4f9a2_38 : Rule := ⟨.period, "县级以上红十字会", "每年", "向社会公开经审计的捐赠收支情况报告"⟩
theorem rule_bdbe34b4f9a2_38 (e : Evidence) :
    review check_bdbe34b4f9a2_38 e = .complete ↔ fulfilled check_bdbe34b4f9a2_38 e :=
  complete_iff check_bdbe34b4f9a2_38 e
example : tests check_bdbe34b4f9a2_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第四十九条（节选）　收到投诉、举报的部门应当及时依法处理并予以答复。
及时办理
-/
def check_72d025b3457e_49 : Rule := ⟨.time, "收到投诉、举报的部门", "及时", "依法处理并予以答复"⟩
theorem rule_72d025b3457e_49 (e : Evidence) :
    review check_72d025b3457e_49 e = .complete ↔ fulfilled check_72d025b3457e_49 e :=
  complete_iff check_72d025b3457e_49 e
example : tests check_72d025b3457e_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三十一条（节选）　县级以上人民政府统计机构和有关部门应当定期对在岗统计人员进行专业培训和职业道德教育，
周期办理
-/
def check_b0296096f321_31 : Rule := ⟨.period, "县级以上人民政府统计机构和有关部门", "定期", "对在岗统计人员进行专业培训和职业道德教育"⟩
theorem rule_b0296096f321_31 (e : Evidence) :
    review check_b0296096f321_31 e = .complete ↔ fulfilled check_b0296096f321_31 e :=
  complete_iff check_b0296096f321_31 e
example : tests check_b0296096f321_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三十六条（节选）　县级以上人民政府统计机构依法履行监督检查职责时，有关单位和个人应当如实反映情况，
如实提供
-/
def check_b0296096f321_36 : Rule := ⟨.truthful, "县级以上人民政府统计机构依法履行监督检查职责时，有关单位和个人", "如实", "反映情况"⟩
theorem rule_b0296096f321_36 (e : Evidence) :
    review check_b0296096f321_36 e = .complete ↔ fulfilled check_b0296096f321_36 e :=
  complete_iff check_b0296096f321_36 e
example : tests check_b0296096f321_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第九条（节选）　市（州）、县（市）人民政府住房和城乡建设主管部门应当会同有关部门组织编制本行政区域的绿色建筑专项规划，
会同办理
-/
def check_f4c0d6af6ef0_9 : Rule := ⟨.joint, "市（州）、县（市）人民政府住房和城乡建设主管部门", "会同有关部门", "组织编制本行政区域的绿色建筑专项规划"⟩
theorem rule_f4c0d6af6ef0_9 (e : Evidence) :
    review check_f4c0d6af6ef0_9 e = .complete ↔ fulfilled check_f4c0d6af6ef0_9 e :=
  complete_iff check_f4c0d6af6ef0_9 e
example : tests check_f4c0d6af6ef0_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第十九条（节选）　居民委员会、村民委员会、老年人组织和老年人退休前所在工作单位发现对老年人实施家庭暴力的，应当及时报告公安机关，
及时办理
-/
def check_d20e77ef9e0b_19 : Rule := ⟨.time, "居民委员会、村民委员会、老年人组织和老年人退休前所在工作单位发现对老年人实施家庭暴力的，", "及时", "报告公安机关"⟩
theorem rule_d20e77ef9e0b_19 (e : Evidence) :
    review check_d20e77ef9e0b_19 e = .complete ↔ fulfilled check_d20e77ef9e0b_19 e :=
  complete_iff check_d20e77ef9e0b_19 e
example : tests check_d20e77ef9e0b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第十四条（节选）　因事故或者其他突发性事件，造成或者可能造成耕地环境污染的，当事人必须立即采取处理措施，
立即办理
-/
def check_aed8d7f8c4bc_14 : Rule := ⟨.time, "因事故或者其他突发性事件，造成或者可能造成耕地环境污染的，当事人", "立即", "采取处理措施"⟩
theorem rule_aed8d7f8c4bc_14 (e : Evidence) :
    review check_aed8d7f8c4bc_14 e = .complete ↔ fulfilled check_aed8d7f8c4bc_14 e :=
  complete_iff check_aed8d7f8c4bc_14 e
example : tests check_aed8d7f8c4bc_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第十四条（节选）　学校教师应当每年至少一个月到企业或者实训基地实践。
逐年办理
-/
def check_0cf2fb8e93ea_14 : Rule := ⟨.period, "学校教师", "每年", "至少一个月到企业或者实训基地实践"⟩
theorem rule_0cf2fb8e93ea_14 (e : Evidence) :
    review check_0cf2fb8e93ea_14 e = .complete ↔ fulfilled check_0cf2fb8e93ea_14 e :=
  complete_iff check_0cf2fb8e93ea_14 e
example : tests check_0cf2fb8e93ea_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二十九条（节选）　地方高等院校应当按照国家规定承担职业教育教师的培养、培训工作。
依指定依据办理
-/
def check_828c7e744b38_29 : Rule := ⟨.basis, "地方高等院校", "按照国家规定", "承担职业教育教师的培养、培训工作"⟩
theorem rule_828c7e744b38_29 (e : Evidence) :
    review check_828c7e744b38_29 e = .complete ↔ fulfilled check_828c7e744b38_29 e :=
  complete_iff check_828c7e744b38_29 e
example : tests check_828c7e744b38_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第十九条（节选）　县级以上人民政府卫生主管部门指定的艾滋病咨询检测机构应当向社会公开服务地址和联系方式，
社会公开
-/
def check_5bf8b144e547_19 : Rule := ⟨.publicNotice, "县级以上人民政府卫生主管部门指定的艾滋病咨询检测机构", "向社会", "公开服务地址和联系方式"⟩
theorem rule_5bf8b144e547_19 (e : Evidence) :
    review check_5bf8b144e547_19 e = .complete ↔ fulfilled check_5bf8b144e547_19 e :=
  complete_iff check_5bf8b144e547_19 e
example : tests check_5bf8b144e547_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第二十条（节选）　药品上市许可持有人、药品生产企业、药品经营企业和医疗机构在药品购销和使用过程中发现假药、劣药的，应当立即停止生产、销售、使用，
立即办理
-/
def check_2ec210b2fe84_20 : Rule := ⟨.time, "药品上市许可持有人、药品生产企业、药品经营企业和医疗机构在药品购销和使用过程中发现假药、劣药的，", "立即", "停止生产、销售、使用"⟩
theorem rule_2ec210b2fe84_20 (e : Evidence) :
    review check_2ec210b2fe84_20 e = .complete ↔ fulfilled check_2ec210b2fe84_20 e :=
  complete_iff check_2ec210b2fe84_20 e
example : tests check_2ec210b2fe84_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十三条（节选）　任何单位和个人，对正在实施见义勇为行为的人员，应当及时予以援助和保护；
及时办理
-/
def check_3fee857051a3_13 : Rule := ⟨.time, "任何单位和个人，对正在实施见义勇为行为的人员，", "及时", "予以援助和保护"⟩
theorem rule_3fee857051a3_13 (e : Evidence) :
    review check_3fee857051a3_13 e = .complete ↔ fulfilled check_3fee857051a3_13 e :=
  complete_iff check_3fee857051a3_13 e
example : tests check_3fee857051a3_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第十八条（节选）　财政部门、有关部门对财会监督工作中发现的重大问题，应当及时向本级人民政府和上一级主管部门报告。
及时办理
-/
def check_1dc403572e10_18 : Rule := ⟨.time, "财政部门、有关部门对财会监督工作中发现的重大问题，", "及时", "向本级人民政府和上一级主管部门报告"⟩
theorem rule_1dc403572e10_18 (e : Evidence) :
    review check_1dc403572e10_18 e = .complete ↔ fulfilled check_1dc403572e10_18 e :=
  complete_iff check_1dc403572e10_18 e
example : tests check_1dc403572e10_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第十三条（节选）　任何组织或者个人发现非法越界人员，应当及时向移民管理机构或者边防部队报告。
及时办理
-/
def check_002ece5ef011_13 : Rule := ⟨.time, "任何组织或者个人发现非法越界人员，", "及时", "向移民管理机构或者边防部队报告"⟩
theorem rule_002ece5ef011_13 (e : Evidence) :
    review check_002ece5ef011_13 e = .complete ↔ fulfilled check_002ece5ef011_13 e :=
  complete_iff check_002ece5ef011_13 e
example : tests check_002ece5ef011_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第十四条（节选）　界江（湖）上的船舶被盗、毁沉、漂失或漂入邻国内河，应当立即向移民管理机构或者边防部队报告。
立即办理
-/
def check_002ece5ef011_14 : Rule := ⟨.time, "界江（湖）上的船舶被盗、毁沉、漂失或漂入邻国内河，", "立即", "向移民管理机构或者边防部队报告"⟩
theorem rule_002ece5ef011_14 (e : Evidence) :
    review check_002ece5ef011_14 e = .complete ↔ fulfilled check_002ece5ef011_14 e :=
  complete_iff check_002ece5ef011_14 e
example : tests check_002ece5ef011_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
