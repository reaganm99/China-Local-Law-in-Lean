import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第四十二条（节选）　发生水污染事故或者其他突发性事件时，应当立即启动本单位的应急方案，
立即办理
-/
def check_219ff7648ca9_42 : Rule := ⟨.time, "发生水污染事故或者其他突发性事件时，", "立即", "启动本单位的应急方案"⟩
theorem rule_219ff7648ca9_42 (e : Evidence) :
    review check_219ff7648ca9_42 e = .complete ↔ fulfilled check_219ff7648ca9_42 e :=
  complete_iff check_219ff7648ca9_42 e
example : tests check_219ff7648ca9_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第四十九条（节选）　城镇污水集中处理设施的运营单位，应当按照国家或者地方标准以及相关规定加强运营管理，
依指定依据办理
-/
def check_219ff7648ca9_49 : Rule := ⟨.basis, "城镇污水集中处理设施的运营单位，", "按照国家或者地方标准以及相关规定", "加强运营管理"⟩
theorem rule_219ff7648ca9_49 (e : Evidence) :
    review check_219ff7648ca9_49 e = .complete ↔ fulfilled check_219ff7648ca9_49 e :=
  complete_iff check_219ff7648ca9_49 e
example : tests check_219ff7648ca9_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第二十七条（节选）　因新建、改建、扩建通信设施，确需其他设施迁移或者造成其他设施产权人经济损失的，电信业务经营者应当按照国家和本省的有关规定给予补偿；
依指定依据办理
-/
def check_f9868d94c22d_27 : Rule := ⟨.basis, "因新建、改建、扩建通信设施，确需其他设施迁移或者造成其他设施产权人经济损失的，电信业务经营者", "按照国家和本省的有关规定", "给予补偿"⟩
theorem rule_f9868d94c22d_27 (e : Evidence) :
    review check_f9868d94c22d_27 e = .complete ↔ fulfilled check_f9868d94c22d_27 e :=
  complete_iff check_f9868d94c22d_27 e
example : tests check_f9868d94c22d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第四十四条（节选）　发生涉及铁路运输安全的突发事件后，铁路运输企业及其所属的生产经营单位应当立即采取有效措施，
立即办理
-/
def check_72b5d14dd88c_44 : Rule := ⟨.time, "发生涉及铁路运输安全的突发事件后，铁路运输企业及其所属的生产经营单位", "立即", "采取有效措施"⟩
theorem rule_72b5d14dd88c_44 (e : Evidence) :
    review check_72b5d14dd88c_44 e = .complete ↔ fulfilled check_72b5d14dd88c_44 e :=
  complete_iff check_72b5d14dd88c_44 e
example : tests check_72b5d14dd88c_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十一条（节选）　气象部门必须及时向各级防汛指挥机构提供有关天气预报和实时气象信息；
及时办理
-/
def check_b7f3355d82a7_31 : Rule := ⟨.time, "气象部门", "及时", "向各级防汛指挥机构提供有关天气预报和实时气象信息"⟩
theorem rule_b7f3355d82a7_31 (e : Evidence) :
    review check_b7f3355d82a7_31 e = .complete ↔ fulfilled check_b7f3355d82a7_31 e :=
  complete_iff check_b7f3355d82a7_31 e
example : tests check_b7f3355d82a7_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十五条（节选）　其他单位和个人发现水利工程设施出现险情，应当立即向当地防汛指挥机构或者水利工程管理单位报告。
立即办理
-/
def check_b7f3355d82a7_35 : Rule := ⟨.time, "其他单位和个人发现水利工程设施出现险情，", "立即", "向当地防汛指挥机构或者水利工程管理单位报告"⟩
theorem rule_b7f3355d82a7_35 (e : Evidence) :
    review check_b7f3355d82a7_35 e = .complete ↔ fulfilled check_b7f3355d82a7_35 e :=
  complete_iff check_b7f3355d82a7_35 e
example : tests check_b7f3355d82a7_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第二十二条（节选）　在预报期内未发生地震或者火山喷发的，原发布机关应当及时作出解除或者延期的决定，
及时办理
-/
def check_2d817a16367d_22 : Rule := ⟨.time, "在预报期内未发生地震或者火山喷发的，原发布机关", "及时", "作出解除或者延期的决定"⟩
theorem rule_2d817a16367d_22 (e : Evidence) :
    review check_2d817a16367d_22 e = .complete ↔ fulfilled check_2d817a16367d_22 e :=
  complete_iff check_2d817a16367d_22 e
example : tests check_2d817a16367d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第四十四条（节选）　地震、火山灾害发生后，省人民政府应当及时组织开展灾害损失调查评估工作，
及时办理
-/
def check_2d817a16367d_44 : Rule := ⟨.time, "地震、火山灾害发生后，省人民政府", "及时", "组织开展灾害损失调查评估工作"⟩
theorem rule_2d817a16367d_44 (e : Evidence) :
    review check_2d817a16367d_44 e = .complete ↔ fulfilled check_2d817a16367d_44 e :=
  complete_iff check_2d817a16367d_44 e
example : tests check_2d817a16367d_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第九条（节选）　文化主管部门应当按照《中华人民共和国非物质文化遗产法》的相关规定组织专家评审、公示，
依指定依据办理
-/
def check_fbe185460fad_9 : Rule := ⟨.basis, "文化主管部门", "按照《中华人民共和国非物质文化遗产法》的相关规定", "组织专家评审、公示"⟩
theorem rule_fbe185460fad_9 (e : Evidence) :
    review check_fbe185460fad_9 e = .complete ↔ fulfilled check_fbe185460fad_9 e :=
  complete_iff check_fbe185460fad_9 e
example : tests check_fbe185460fad_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第三十一条（节选）　县级人民政府市场监督管理部门及其派出机构应当及时发放备案卡并制作备案档案，
及时办理
-/
def check_3ca79ad0afe8_31 : Rule := ⟨.time, "县级人民政府市场监督管理部门及其派出机构", "及时", "发放备案卡并制作备案档案"⟩
theorem rule_3ca79ad0afe8_31 (e : Evidence) :
    review check_3ca79ad0afe8_31 e = .complete ↔ fulfilled check_3ca79ad0afe8_31 e :=
  complete_iff check_3ca79ad0afe8_31 e
example : tests check_3ca79ad0afe8_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二十二条（节选）　开发矿泉水水源的采矿权人，应当如实报告有关情况并提交年度报告。
如实提供
-/
def check_c29aecaf7aab_22 : Rule := ⟨.truthful, "开发矿泉水水源的采矿权人，", "如实", "报告有关情况并提交年度报告"⟩
theorem rule_c29aecaf7aab_22 (e : Evidence) :
    review check_c29aecaf7aab_22 e = .complete ↔ fulfilled check_c29aecaf7aab_22 e :=
  complete_iff check_c29aecaf7aab_22 e
example : tests check_c29aecaf7aab_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第十二条（节选）　省人民政府文物行政主管部门应当定期组织保护、管理人员进行岗位培训。
周期办理
-/
def check_37f9f0266aea_12 : Rule := ⟨.period, "省人民政府文物行政主管部门", "定期", "组织保护、管理人员进行岗位培训"⟩
theorem rule_37f9f0266aea_12 (e : Evidence) :
    review check_37f9f0266aea_12 e = .complete ↔ fulfilled check_37f9f0266aea_12 e :=
  complete_iff check_37f9f0266aea_12 e
example : tests check_37f9f0266aea_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第二十四条（节选）　馆藏文物的出入库、提取使用、调拨、交换、借用和对外展出应当按照法律、法规和国家有关规定办理审批手续。
依指定依据办理
-/
def check_37f9f0266aea_24 : Rule := ⟨.basis, "馆藏文物的出入库、提取使用、调拨、交换、借用和对外展出", "按照法律、法规和国家有关规定", "办理审批手续"⟩
theorem rule_37f9f0266aea_24 (e : Evidence) :
    review check_37f9f0266aea_24 e = .complete ↔ fulfilled check_37f9f0266aea_24 e :=
  complete_iff check_37f9f0266aea_24 e
example : tests check_37f9f0266aea_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第三十三条（节选）　用于高速公路监督检查的专用车辆，应当按照国家规定设置统一的标志和示警灯。
依指定依据办理
-/
def check_b7611b55c640_33 : Rule := ⟨.basis, "用于高速公路监督检查的专用车辆，", "按照国家规定", "设置统一的标志和示警灯"⟩
theorem rule_b7611b55c640_33 (e : Evidence) :
    review check_b7611b55c640_33 e = .complete ↔ fulfilled check_b7611b55c640_33 e :=
  complete_iff check_b7611b55c640_33 e
example : tests check_b7611b55c640_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第十一条（节选）　对在保护区保护和管理工作中做出突出贡献的单位和个人，应当按照有关规定予以表彰奖励。
依指定依据办理
-/
def check_9c86af92abd7_11 : Rule := ⟨.basis, "对在保护区保护和管理工作中做出突出贡献的单位和个人，", "按照有关规定", "予以表彰奖励"⟩
theorem rule_9c86af92abd7_11 (e : Evidence) :
    review check_9c86af92abd7_11 e = .complete ↔ fulfilled check_9c86af92abd7_11 e :=
  complete_iff check_9c86af92abd7_11 e
example : tests check_9c86af92abd7_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十五条（节选）　合作区内的中外投资企业开展生产经营活动，应当依照法律、行政法规和国家有关规定办理税收、会计、外汇等事宜，
依指定依据办理
-/
def check_5f28983519d0_15 : Rule := ⟨.basis, "合作区内的中外投资企业开展生产经营活动，", "依照法律、行政法规和国家有关规定", "办理税收、会计、外汇等事宜"⟩
theorem rule_5f28983519d0_15 (e : Evidence) :
    review check_5f28983519d0_15 e = .complete ↔ fulfilled check_5f28983519d0_15 e :=
  complete_iff check_5f28983519d0_15 e
example : tests check_5f28983519d0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
