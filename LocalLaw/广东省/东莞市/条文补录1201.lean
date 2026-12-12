import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第三十条（节选）　市住房城乡建设、交通运输、水利、能源等行业主管部门应当会同发展改革、自然资源等有关部门加强工程建设项目风险分级分类审批和基于风险等级的质量安全监管，
会同办理
-/
def check_1b25e04c884f_30 : Rule := ⟨.joint, "市住房城乡建设、交通运输、水利、能源等行业主管部门", "会同发展改革、自然资源等有关部门", "加强工程建设项目风险分级分类审批和基于风险等级的质量安全监管"⟩
theorem rule_1b25e04c884f_30 (e : Evidence) :
    review check_1b25e04c884f_30 e = .complete ↔ fulfilled check_1b25e04c884f_30 e :=
  complete_iff check_1b25e04c884f_30 e
example : tests check_1b25e04c884f_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第二十条（节选）　犬只死亡的，养犬人、犬只经营机构、动物诊疗机构、犬只收治处理场所以及无害化处理场所，应当按照国家有关规定进行无害化处理，
依指定依据办理
-/
def check_f7977615917f_20 : Rule := ⟨.basis, "犬只死亡的，养犬人、犬只经营机构、动物诊疗机构、犬只收治处理场所以及无害化处理场所，", "按照国家有关规定", "进行无害化处理"⟩
theorem rule_f7977615917f_20 (e : Evidence) :
    review check_f7977615917f_20 e = .complete ↔ fulfilled check_f7977615917f_20 e :=
  complete_iff check_f7977615917f_20 e
example : tests check_f7977615917f_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第十二条（节选）　市自然资源部门应当会同市住房城乡建设部门依照国土空间总体规划组织编制本市城中村改造专项规划，
会同办理
-/
def check_6f9e7ad19338_12 : Rule := ⟨.joint, "市自然资源部门", "会同市住房城乡建设部门", "依照国土空间总体规划组织编制本市城中村改造专项规划"⟩
theorem rule_6f9e7ad19338_12 (e : Evidence) :
    review check_6f9e7ad19338_12 e = .complete ↔ fulfilled check_6f9e7ad19338_12 e :=
  complete_iff check_6f9e7ad19338_12 e
example : tests check_6f9e7ad19338_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第三十三条（节选）　城中村改造项目范围内的历史文化名村、传统村落、不可移动文物、历史建筑、古树名木等具有保护价值的历史文化资源，应当按照法律、法规的规定实施保护。
依指定依据办理
-/
def check_6f9e7ad19338_33 : Rule := ⟨.basis, "城中村改造项目范围内的历史文化名村、传统村落、不可移动文物、历史建筑、古树名木等具有保护价值的历史文化资源，", "按照法律、法规的规定", "实施保护"⟩
theorem rule_6f9e7ad19338_33 (e : Evidence) :
    review check_6f9e7ad19338_33 e = .complete ↔ fulfilled check_6f9e7ad19338_33 e :=
  complete_iff check_6f9e7ad19338_33 e
example : tests check_6f9e7ad19338_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第十五条（节选）　发现违法行为应当及时予以制止，
及时办理
-/
def check_ddb2befdfc25_15 : Rule := ⟨.time, "发现违法行为", "及时", "予以制止"⟩
theorem rule_ddb2befdfc25_15 (e : Evidence) :
    review check_ddb2befdfc25_15 e = .complete ↔ fulfilled check_ddb2befdfc25_15 e :=
  complete_iff check_ddb2befdfc25_15 e
example : tests check_ddb2befdfc25_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第十条（节选）　市城市管理综合执法、卫生健康、文化广电旅游体育等有关部门，镇人民政府（街道办事处）应当定期开展市容和环境卫生相关法律、法规和科普知识宣传教育，
周期办理
-/
def check_fa0e74f8f417_10 : Rule := ⟨.period, "市城市管理综合执法、卫生健康、文化广电旅游体育等有关部门，镇人民政府（街道办事处）", "定期", "开展市容和环境卫生相关法律、法规和科普知识宣传教育"⟩
theorem rule_fa0e74f8f417_10 (e : Evidence) :
    review check_fa0e74f8f417_10 e = .complete ↔ fulfilled check_fa0e74f8f417_10 e :=
  complete_iff check_fa0e74f8f417_10 e
example : tests check_fa0e74f8f417_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第十八条（节选）　桥下空间的经营者或者管理者在日常管理维护中，应当定期清扫保洁，
周期办理
-/
def check_fa0e74f8f417_18 : Rule := ⟨.period, "桥下空间的经营者或者管理者在日常管理维护中，", "定期", "清扫保洁"⟩
theorem rule_fa0e74f8f417_18 (e : Evidence) :
    review check_fa0e74f8f417_18 e = .complete ↔ fulfilled check_fa0e74f8f417_18 e :=
  complete_iff check_fa0e74f8f417_18 e
example : tests check_fa0e74f8f417_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第五十一条（节选）　利用车身进行广告宣传的，设置人应当依照《中华人民共和国道路交通安全法实施条例》的规定向公安交通管理部门申请办理车身颜色变更登记；
依指定依据办理
-/
def check_4e484efeb2e1_51 : Rule := ⟨.basis, "利用车身进行广告宣传的，设置人", "依照《中华人民共和国道路交通安全法实施条例》的规定", "向公安交通管理部门申请办理车身颜色变更登记"⟩
theorem rule_4e484efeb2e1_51 (e : Evidence) :
    review check_4e484efeb2e1_51 e = .complete ↔ fulfilled check_4e484efeb2e1_51 e :=
  complete_iff check_4e484efeb2e1_51 e
example : tests check_4e484efeb2e1_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第十一条（节选）　住房城乡建设部门应当定期对危险房屋、在建房屋建筑等的防风加固工作开展监督检查。
周期办理
-/
def check_5b537ffb3585_11 : Rule := ⟨.period, "住房城乡建设部门", "定期", "对危险房屋、在建房屋建筑等的防风加固工作开展监督检查"⟩
theorem rule_5b537ffb3585_11 (e : Evidence) :
    review check_5b537ffb3585_11 e = .complete ↔ fulfilled check_5b537ffb3585_11 e :=
  complete_iff check_5b537ffb3585_11 e
example : tests check_5b537ffb3585_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第十六条（节选）　市气象部门应当会同住房城乡建设、交通运输、水务等部门指导各行业内可能遭受雷击的建筑物、构筑物和其他设施的雷电灾害防护装置，
会同办理
-/
def check_5b537ffb3585_16 : Rule := ⟨.joint, "市气象部门", "会同住房城乡建设、交通运输、水务等部门", "指导各行业内可能遭受雷击的建筑物、构筑物和其他设施的雷电灾害防护装置"⟩
theorem rule_5b537ffb3585_16 (e : Evidence) :
    review check_5b537ffb3585_16 e = .complete ↔ fulfilled check_5b537ffb3585_16 e :=
  complete_iff check_5b537ffb3585_16 e
example : tests check_5b537ffb3585_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第十九条（节选）　水土保持方案经批准后，市水行政主管部门应当及时抄送所在地镇人民政府（街道办事处），
及时办理
-/
def check_de37a1221e66_19 : Rule := ⟨.time, "水土保持方案经批准后，市水行政主管部门", "及时", "抄送所在地镇人民政府（街道办事处）"⟩
theorem rule_de37a1221e66_19 (e : Evidence) :
    review check_de37a1221e66_19 e = .complete ↔ fulfilled check_de37a1221e66_19 e :=
  complete_iff check_de37a1221e66_19 e
example : tests check_de37a1221e66_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第四十四条（节选）　发生安全事故或者其他紧急事件时，物业服务人应当及时采取应急措施，
及时办理
-/
def check_0c0536d35958_44 : Rule := ⟨.time, "发生安全事故或者其他紧急事件时，物业服务人", "及时", "采取应急措施"⟩
theorem rule_0c0536d35958_44 (e : Evidence) :
    review check_0c0536d35958_44 e = .complete ↔ fulfilled check_0c0536d35958_44 e :=
  complete_iff check_0c0536d35958_44 e
example : tests check_0c0536d35958_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第二十三条（节选）　对发现的黑臭水体，应当向社会公布黑臭水体的名称、责任人及治理达标期限。
社会公开
-/
def check_01c1ef5b7e52_23 : Rule := ⟨.publicNotice, "对发现的黑臭水体，", "向社会", "公布黑臭水体的名称、责任人及治理达标期限"⟩
theorem rule_01c1ef5b7e52_23 (e : Evidence) :
    review check_01c1ef5b7e52_23 e = .complete ↔ fulfilled check_01c1ef5b7e52_23 e :=
  complete_iff check_01c1ef5b7e52_23 e
example : tests check_01c1ef5b7e52_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第五十三条（节选）　市人民代表大会常务委员会、镇人民代表大会（街道人大工作委员会）应当每年听取同级人民政府（街道办事处）关于生态文明建设的情况报告，
逐年办理
-/
def check_01c1ef5b7e52_53 : Rule := ⟨.period, "市人民代表大会常务委员会、镇人民代表大会（街道人大工作委员会）", "每年", "听取同级人民政府（街道办事处）关于生态文明建设的情况报告"⟩
theorem rule_01c1ef5b7e52_53 (e : Evidence) :
    review check_01c1ef5b7e52_53 e = .complete ↔ fulfilled check_01c1ef5b7e52_53 e :=
  complete_iff check_01c1ef5b7e52_53 e
example : tests check_01c1ef5b7e52_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第五十五条（节选）　市人民政府及其相关主管部门、镇人民政府（街道办事处、园区管理委员会）应当及时准确披露各类环境信息，
及时办理
-/
def check_01c1ef5b7e52_55 : Rule := ⟨.time, "市人民政府及其相关主管部门、镇人民政府（街道办事处、园区管理委员会）", "及时", "准确披露各类环境信息"⟩
theorem rule_01c1ef5b7e52_55 (e : Evidence) :
    review check_01c1ef5b7e52_55 e = .complete ↔ fulfilled check_01c1ef5b7e52_55 e :=
  complete_iff check_01c1ef5b7e52_55 e
example : tests check_01c1ef5b7e52_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第十七条（节选）　公安机关交通管理部门应当向社会公布登记的流程和途径，
社会公开
-/
def check_005da758baf8_17 : Rule := ⟨.publicNotice, "公安机关交通管理部门", "向社会", "公布登记的流程和途径"⟩
theorem rule_005da758baf8_17 (e : Evidence) :
    review check_005da758baf8_17 e = .complete ↔ fulfilled check_005da758baf8_17 e :=
  complete_iff check_005da758baf8_17 e
example : tests check_005da758baf8_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第四条（节选）　市人民政府对本市行政区域内的环境质量负责，应当及时采取措施防治零散工业废水污染环境。
及时办理
-/
def check_5075cc15ef91_4 : Rule := ⟨.time, "市人民政府对本市行政区域内的环境质量负责，", "及时", "采取措施防治零散工业废水污染环境"⟩
theorem rule_5075cc15ef91_4 (e : Evidence) :
    review check_5075cc15ef91_4 e = .complete ↔ fulfilled check_5075cc15ef91_4 e :=
  complete_iff check_5075cc15ef91_4 e
example : tests check_5075cc15ef91_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第六条（节选）　生态环境部门应当会同发展改革部门建立零散工业废水污染防治的信用监管体系，
会同办理
-/
def check_5075cc15ef91_6 : Rule := ⟨.joint, "生态环境部门", "会同发展改革部门", "建立零散工业废水污染防治的信用监管体系"⟩
theorem rule_5075cc15ef91_6 (e : Evidence) :
    review check_5075cc15ef91_6 e = .complete ↔ fulfilled check_5075cc15ef91_6 e :=
  complete_iff check_5075cc15ef91_6 e
example : tests check_5075cc15ef91_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第二十三条（节选）　市文化主管部门、镇人民政府（街道办事处）应当定期组织对本级非物质文化遗产代表性项目的代表性传承人、保护单位、传承基地、非物质文化遗产工作站进行评估。
周期办理
-/
def check_3dc571c50201_23 : Rule := ⟨.period, "市文化主管部门、镇人民政府（街道办事处）", "定期", "组织对本级非物质文化遗产代表性项目的代表性传承人、保护单位、传承基地、非物质文化遗产工作站进行评估"⟩
theorem rule_3dc571c50201_23 (e : Evidence) :
    review check_3dc571c50201_23 e = .complete ↔ fulfilled check_3dc571c50201_23 e :=
  complete_iff check_3dc571c50201_23 e
example : tests check_3dc571c50201_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第二十七条（节选）　生态环境部门接到报告后应当及时依法处理。
及时办理
-/
def check_9e981f3d65a4_27 : Rule := ⟨.time, "生态环境部门接到报告后", "及时", "依法处理"⟩
theorem rule_9e981f3d65a4_27 (e : Evidence) :
    review check_9e981f3d65a4_27 e = .complete ↔ fulfilled check_9e981f3d65a4_27 e :=
  complete_iff check_9e981f3d65a4_27 e
example : tests check_9e981f3d65a4_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
