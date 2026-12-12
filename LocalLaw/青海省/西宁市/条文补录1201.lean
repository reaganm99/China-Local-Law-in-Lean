import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第二十七条（节选）　因养犬人管理不当，造成犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_b4919a16664c_27 : Rule := ⟨.time, "因养犬人管理不当，造成犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_b4919a16664c_27 (e : Evidence) :
    review check_b4919a16664c_27 e = .complete ↔ fulfilled check_b4919a16664c_27 e :=
  complete_iff check_b4919a16664c_27 e
example : tests check_b4919a16664c_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第六条（节选）　声环境质量标准适用区域范围和噪声敏感建筑物集中区域范围应当及时向社会公布。
及时办理
-/
def check_c2cb99ba4d3c_6 : Rule := ⟨.time, "声环境质量标准适用区域范围和噪声敏感建筑物集中区域范围", "及时", "向社会公布"⟩
theorem rule_c2cb99ba4d3c_6 (e : Evidence) :
    review check_c2cb99ba4d3c_6 e = .complete ↔ fulfilled check_c2cb99ba4d3c_6 e :=
  complete_iff check_c2cb99ba4d3c_6 e
example : tests check_c2cb99ba4d3c_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第七条（节选）　市、县（区）生态环境主管部门应当会同市、县（区）城乡建设、房地产行政、交通运输、城市管理等部门建立健全声环境质量监测网络，
会同办理
-/
def check_c2cb99ba4d3c_7 : Rule := ⟨.joint, "市、县（区）生态环境主管部门", "会同市、县（区）城乡建设、房地产行政、交通运输、城市管理等部门", "建立健全声环境质量监测网络"⟩
theorem rule_c2cb99ba4d3c_7 (e : Evidence) :
    review check_c2cb99ba4d3c_7 e = .complete ↔ fulfilled check_c2cb99ba4d3c_7 e :=
  complete_iff check_c2cb99ba4d3c_7 e
example : tests check_c2cb99ba4d3c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第十八条（节选）　对噪声敏感建筑物集中区域的社会生活噪声扰民行为，村民委员会、居民委员会、业主委员会、物业服务人应当及时劝阻、调解；
及时办理
-/
def check_c2cb99ba4d3c_18 : Rule := ⟨.time, "对噪声敏感建筑物集中区域的社会生活噪声扰民行为，村民委员会、居民委员会、业主委员会、物业服务人", "及时", "劝阻、调解"⟩
theorem rule_c2cb99ba4d3c_18 (e : Evidence) :
    review check_c2cb99ba4d3c_18 e = .complete ↔ fulfilled check_c2cb99ba4d3c_18 e :=
  complete_iff check_c2cb99ba4d3c_18 e
example : tests check_c2cb99ba4d3c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第三十五条（节选）　建设单位或个人应当根据国家相关规定实施建设。
依指定依据办理
-/
def check_162beafa22b5_35 : Rule := ⟨.basis, "建设单位或个人", "根据国家相关规定", "实施建设"⟩
theorem rule_162beafa22b5_35 (e : Evidence) :
    review check_162beafa22b5_35 e = .complete ↔ fulfilled check_162beafa22b5_35 e :=
  complete_iff check_162beafa22b5_35 e
example : tests check_162beafa22b5_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第三十九条（节选）　自然资源规划主管部门或者其他有关部门对举报或者控告，应当及时受理并组织核查、处理，
及时办理
-/
def check_162beafa22b5_39 : Rule := ⟨.time, "自然资源规划主管部门或者其他有关部门对举报或者控告，", "及时", "受理并组织核查、处理"⟩
theorem rule_162beafa22b5_39 (e : Evidence) :
    review check_162beafa22b5_39 e = .complete ↔ fulfilled check_162beafa22b5_39 e :=
  complete_iff check_162beafa22b5_39 e
example : tests check_162beafa22b5_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第二十条（节选）　单位或者个人造成供水设施损坏，应当及时通知供水设施维护单位组织抢修，
及时办理
-/
def check_a9b90ffd6e59_20 : Rule := ⟨.time, "单位或者个人造成供水设施损坏，", "及时", "通知供水设施维护单位组织抢修"⟩
theorem rule_a9b90ffd6e59_20 (e : Evidence) :
    review check_a9b90ffd6e59_20 e = .complete ↔ fulfilled check_a9b90ffd6e59_20 e :=
  complete_iff check_a9b90ffd6e59_20 e
example : tests check_a9b90ffd6e59_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第二十四条（节选）　城市供水发生水质污染，可能危及人体健康时，供水企业应当立即关停城市供水设施，
立即办理
-/
def check_a9b90ffd6e59_24 : Rule := ⟨.time, "城市供水发生水质污染，可能危及人体健康时，供水企业", "立即", "关停城市供水设施"⟩
theorem rule_a9b90ffd6e59_24 (e : Evidence) :
    review check_a9b90ffd6e59_24 e = .complete ↔ fulfilled check_a9b90ffd6e59_24 e :=
  complete_iff check_a9b90ffd6e59_24 e
example : tests check_a9b90ffd6e59_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第十九条（节选）　向大气排放污染物的企业事业单位或者其他生产经营者，应当按照有关规定设置大气污染物排放口。
依指定依据办理
-/
def check_28e72d5853b2_19 : Rule := ⟨.basis, "向大气排放污染物的企业事业单位或者其他生产经营者，", "按照有关规定", "设置大气污染物排放口"⟩
theorem rule_28e72d5853b2_19 (e : Evidence) :
    review check_28e72d5853b2_19 e = .complete ↔ fulfilled check_28e72d5853b2_19 e :=
  complete_iff check_28e72d5853b2_19 e
example : tests check_28e72d5853b2_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第二十四条（节选）　市发展改革、工业和信息化主管部门应当会同有关部门推进本市清洁能源建设，
会同办理
-/
def check_28e72d5853b2_24 : Rule := ⟨.joint, "市发展改革、工业和信息化主管部门", "会同有关部门", "推进本市清洁能源建设"⟩
theorem rule_28e72d5853b2_24 (e : Evidence) :
    review check_28e72d5853b2_24 e = .complete ↔ fulfilled check_28e72d5853b2_24 e :=
  complete_iff check_28e72d5853b2_24 e
example : tests check_28e72d5853b2_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第三十二条（节选）　机动车所有者或者使用者在车载排放诊断系统报警后，应当及时对机动车进行维修，
及时办理
-/
def check_28e72d5853b2_32 : Rule := ⟨.time, "机动车所有者或者使用者在车载排放诊断系统报警后，", "及时", "对机动车进行维修"⟩
theorem rule_28e72d5853b2_32 (e : Evidence) :
    review check_28e72d5853b2_32 e = .complete ↔ fulfilled check_28e72d5853b2_32 e :=
  complete_iff check_28e72d5853b2_32 e
example : tests check_28e72d5853b2_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第八条（节选）　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，应当按照有关法律、法规的规定设置安全生产管理机构或者配备专职安全生产管理人员。
依指定依据办理
-/
def check_19e1887cc19d_8 : Rule := ⟨.basis, "矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，", "按照有关法律、法规的规定", "设置安全生产管理机构或者配备专职安全生产管理人员"⟩
theorem rule_19e1887cc19d_8 (e : Evidence) :
    review check_19e1887cc19d_8 e = .complete ↔ fulfilled check_19e1887cc19d_8 e :=
  complete_iff check_19e1887cc19d_8 e
example : tests check_19e1887cc19d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第十四条（节选）　对外部破损或者存在安全隐患、失去使用价值的建筑物、构筑物和设施，应当及时整修或者依法拆除。
及时办理
-/
def check_c1b654bc03ab_14 : Rule := ⟨.time, "对外部破损或者存在安全隐患、失去使用价值的建筑物、构筑物和设施，", "及时", "整修或者依法拆除"⟩
theorem rule_c1b654bc03ab_14 (e : Evidence) :
    review check_c1b654bc03ab_14 e = .complete ↔ fulfilled check_c1b654bc03ab_14 e :=
  complete_iff check_c1b654bc03ab_14 e
example : tests check_c1b654bc03ab_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第三十七条（节选）　垃圾处理场应当按照国家的规定对垃圾进行处理。
依指定依据办理
-/
def check_c1b654bc03ab_37 : Rule := ⟨.basis, "垃圾处理场", "按照国家的规定", "对垃圾进行处理"⟩
theorem rule_c1b654bc03ab_37 (e : Evidence) :
    review check_c1b654bc03ab_37 e = .complete ↔ fulfilled check_c1b654bc03ab_37 e :=
  complete_iff check_c1b654bc03ab_37 e
example : tests check_c1b654bc03ab_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第十二条（节选）　市、县（区）人民政府发展改革部门应当会同工业和信息化、自然资源和规划、生态环境、林业和草原、农业农村等部门组织实施建设示范中心城市专项规划和方案，
会同办理
-/
def check_97d706d20909_12 : Rule := ⟨.joint, "市、县（区）人民政府发展改革部门", "会同工业和信息化、自然资源和规划、生态环境、林业和草原、农业农村等部门", "组织实施建设示范中心城市专项规划和方案"⟩
theorem rule_97d706d20909_12 (e : Evidence) :
    review check_97d706d20909_12 e = .complete ↔ fulfilled check_97d706d20909_12 e :=
  complete_iff check_97d706d20909_12 e
example : tests check_97d706d20909_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第二十九条（节选）　市、县（区）人民政府发展改革部门应当会同交通运输、城乡建设、住房保障、城市管理等部门统筹推进电动汽车充电基础设施的规划、建设、运营和安全，
会同办理
-/
def check_97d706d20909_29 : Rule := ⟨.joint, "市、县（区）人民政府发展改革部门", "会同交通运输、城乡建设、住房保障、城市管理等部门", "统筹推进电动汽车充电基础设施的规划、建设、运营和安全"⟩
theorem rule_97d706d20909_29 (e : Evidence) :
    review check_97d706d20909_29 e = .complete ↔ fulfilled check_97d706d20909_29 e :=
  complete_iff check_97d706d20909_29 e
example : tests check_97d706d20909_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第三十六条（节选）　市、县（区）人民政府应当每年向本级人民代表大会或者常务委员会报告建设绿色发展样板城市工作情况，
逐年办理
-/
def check_1445905ad4fa_36 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向本级人民代表大会或者常务委员会报告建设绿色发展样板城市工作情况"⟩
theorem rule_1445905ad4fa_36 (e : Evidence) :
    review check_1445905ad4fa_36 e = .complete ↔ fulfilled check_1445905ad4fa_36 e :=
  complete_iff check_1445905ad4fa_36 e
example : tests check_1445905ad4fa_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第三十八条（节选）　有关行政主管部门应当向社会公布受理举报、投诉的方式和途径。
社会公开
-/
def check_c36ce0762149_38 : Rule := ⟨.publicNotice, "有关行政主管部门", "向社会", "公布受理举报、投诉的方式和途径"⟩
theorem rule_c36ce0762149_38 (e : Evidence) :
    review check_c36ce0762149_38 e = .complete ↔ fulfilled check_c36ce0762149_38 e :=
  complete_iff check_c36ce0762149_38 e
example : tests check_c36ce0762149_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三十九条（节选）　受理机构接到投诉，应当及时进行处理或者移交有关部门处理，
及时办理
-/
def check_282bce5024c0_39 : Rule := ⟨.time, "受理机构接到投诉，", "及时", "进行处理或者移交有关部门处理"⟩
theorem rule_282bce5024c0_39 (e : Evidence) :
    review check_282bce5024c0_39 e = .complete ↔ fulfilled check_282bce5024c0_39 e :=
  complete_iff check_282bce5024c0_39 e
example : tests check_282bce5024c0_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第十六条（节选）　承办单位认为不属于本单位职责权限范围内的诉求工单，应当及时向12345热线工作机构提出退单申请，
及时办理
-/
def check_2940e00c9d87_16 : Rule := ⟨.time, "承办单位认为不属于本单位职责权限范围内的诉求工单，", "及时", "向12345热线工作机构提出退单申请"⟩
theorem rule_2940e00c9d87_16 (e : Evidence) :
    review check_2940e00c9d87_16 e = .complete ↔ fulfilled check_2940e00c9d87_16 e :=
  complete_iff check_2940e00c9d87_16 e
example : tests check_2940e00c9d87_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第十七条（节选）　接到报请的本级人民政府或者上级行业主管部门应当及时对诉求进行分析研判，
及时办理
-/
def check_2940e00c9d87_17 : Rule := ⟨.time, "接到报请的本级人民政府或者上级行业主管部门", "及时", "对诉求进行分析研判"⟩
theorem rule_2940e00c9d87_17 (e : Evidence) :
    review check_2940e00c9d87_17 e = .complete ↔ fulfilled check_2940e00c9d87_17 e :=
  complete_iff check_2940e00c9d87_17 e
example : tests check_2940e00c9d87_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二十三条（节选）　12345热线工作机构在工作中发现可能发生突发事件的情况或者风险，应当及时向有关部门报告。
及时办理
-/
def check_2940e00c9d87_23 : Rule := ⟨.time, "12345热线工作机构在工作中发现可能发生突发事件的情况或者风险，", "及时", "向有关部门报告"⟩
theorem rule_2940e00c9d87_23 (e : Evidence) :
    review check_2940e00c9d87_23 e = .complete ↔ fulfilled check_2940e00c9d87_23 e :=
  complete_iff check_2940e00c9d87_23 e
example : tests check_2940e00c9d87_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二十九条（节选）　12345热线工作机构应当定期组织开放日活动，
周期办理
-/
def check_2940e00c9d87_29 : Rule := ⟨.period, "12345热线工作机构", "定期", "组织开放日活动"⟩
theorem rule_2940e00c9d87_29 (e : Evidence) :
    review check_2940e00c9d87_29 e = .complete ↔ fulfilled check_2940e00c9d87_29 e :=
  complete_iff check_2940e00c9d87_29 e
example : tests check_2940e00c9d87_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第十条（节选）　有关审批机关应当向社会公开审批程序。
社会公开
-/
def check_61f8618d7f65_10 : Rule := ⟨.publicNotice, "有关审批机关", "向社会", "公开审批程序"⟩
theorem rule_61f8618d7f65_10 (e : Evidence) :
    review check_61f8618d7f65_10 e = .complete ↔ fulfilled check_61f8618d7f65_10 e :=
  complete_iff check_61f8618d7f65_10 e
example : tests check_61f8618d7f65_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第十九条（节选）　直接向环境排放应税污染物的服务项目经营者为环境保护税的纳税人，应当依照《中华人民共和国环境保护税法》相关规定缴纳环境保护税。
依指定依据办理
-/
def check_61f8618d7f65_19 : Rule := ⟨.basis, "直接向环境排放应税污染物的服务项目经营者为环境保护税的纳税人，", "依照《中华人民共和国环境保护税法》相关规定", "缴纳环境保护税"⟩
theorem rule_61f8618d7f65_19 (e : Evidence) :
    review check_61f8618d7f65_19 e = .complete ↔ fulfilled check_61f8618d7f65_19 e :=
  complete_iff check_61f8618d7f65_19 e
example : tests check_61f8618d7f65_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第二十条（节选）　殡仪馆应当及时接运遗体，
及时办理
-/
def check_907ec1880fad_20 : Rule := ⟨.time, "殡仪馆", "及时", "接运遗体"⟩
theorem rule_907ec1880fad_20 (e : Evidence) :
    review check_907ec1880fad_20 e = .complete ↔ fulfilled check_907ec1880fad_20 e :=
  complete_iff check_907ec1880fad_20 e
example : tests check_907ec1880fad_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第九条（节选）　地下商业街、大型集贸市场、大型商业综合体等火灾高危单位应当每年委托具有相应资质的消防安全评估机构，
逐年办理
-/
def check_628a85878e3b_9 : Rule := ⟨.period, "地下商业街、大型集贸市场、大型商业综合体等火灾高危单位", "每年", "委托具有相应资质的消防安全评估机构"⟩
theorem rule_628a85878e3b_9 (e : Evidence) :
    review check_628a85878e3b_9 e = .complete ↔ fulfilled check_628a85878e3b_9 e :=
  complete_iff check_628a85878e3b_9 e
example : tests check_628a85878e3b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五十三条（节选）　建设单位应当及时将出租车位、车库的租赁信息提供给物业服务人，
及时办理
-/
def check_0e50ab69a8e7_53 : Rule := ⟨.time, "建设单位", "及时", "将出租车位、车库的租赁信息提供给物业服务人"⟩
theorem rule_0e50ab69a8e7_53 (e : Evidence) :
    review check_0e50ab69a8e7_53 e = .complete ↔ fulfilled check_0e50ab69a8e7_53 e :=
  complete_iff check_0e50ab69a8e7_53 e
example : tests check_0e50ab69a8e7_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第三十三条（节选）　生活垃圾收集、运输单位发现交付的生活垃圾不符合分类标准的，应当及时告知生活垃圾分类投放管理责任人，
及时办理
-/
def check_31c67b253720_33 : Rule := ⟨.time, "生活垃圾收集、运输单位发现交付的生活垃圾不符合分类标准的，", "及时", "告知生活垃圾分类投放管理责任人"⟩
theorem rule_31c67b253720_33 (e : Evidence) :
    review check_31c67b253720_33 e = .complete ↔ fulfilled check_31c67b253720_33 e :=
  complete_iff check_31c67b253720_33 e
example : tests check_31c67b253720_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第四十五条（节选）　发生突发性事件造成生活垃圾无法正常收集、运输或者处理的，生活垃圾收集、运输或者处理单位应当立即启动应急预案，
立即办理
-/
def check_31c67b253720_45 : Rule := ⟨.time, "发生突发性事件造成生活垃圾无法正常收集、运输或者处理的，生活垃圾收集、运输或者处理单位", "立即", "启动应急预案"⟩
theorem rule_31c67b253720_45 (e : Evidence) :
    review check_31c67b253720_45 e = .complete ↔ fulfilled check_31c67b253720_45 e :=
  complete_iff check_31c67b253720_45 e
example : tests check_31c67b253720_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第四十六条（节选）　城市管理主管部门应当向社会公布举报投诉电话、处理流程和时限，
社会公开
-/
def check_31c67b253720_46 : Rule := ⟨.publicNotice, "城市管理主管部门", "向社会", "公布举报投诉电话、处理流程和时限"⟩
theorem rule_31c67b253720_46 (e : Evidence) :
    review check_31c67b253720_46 e = .complete ↔ fulfilled check_31c67b253720_46 e :=
  complete_iff check_31c67b253720_46 e
example : tests check_31c67b253720_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第三十五条（节选）　负责特种设备安全监督管理的部门应当每年制定安全监督检查计划，
逐年办理
-/
def check_fa6a11f072a8_35 : Rule := ⟨.period, "负责特种设备安全监督管理的部门", "每年", "制定安全监督检查计划"⟩
theorem rule_fa6a11f072a8_35 (e : Evidence) :
    review check_fa6a11f072a8_35 e = .complete ↔ fulfilled check_fa6a11f072a8_35 e :=
  complete_iff check_fa6a11f072a8_35 e
example : tests check_fa6a11f072a8_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第十七条（节选）　遭受雷电灾害的单位和个人，应当及时向市、县气象主管机构或者当地人民政府报告，
及时办理
-/
def check_c9ecac3a64b9_17 : Rule := ⟨.time, "遭受雷电灾害的单位和个人，", "及时", "向市、县气象主管机构或者当地人民政府报告"⟩
theorem rule_c9ecac3a64b9_17 (e : Evidence) :
    review check_c9ecac3a64b9_17 e = .complete ↔ fulfilled check_c9ecac3a64b9_17 e :=
  complete_iff check_c9ecac3a64b9_17 e
example : tests check_c9ecac3a64b9_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第十八条（节选）　市、县气象主管机构应当及时向上一级气象主管机构和当地人民政府报告本行政区域内的雷电灾情，
及时办理
-/
def check_c9ecac3a64b9_18 : Rule := ⟨.time, "市、县气象主管机构", "及时", "向上一级气象主管机构和当地人民政府报告本行政区域内的雷电灾情"⟩
theorem rule_c9ecac3a64b9_18 (e : Evidence) :
    review check_c9ecac3a64b9_18 e = .complete ↔ fulfilled check_c9ecac3a64b9_18 e :=
  complete_iff check_c9ecac3a64b9_18 e
example : tests check_c9ecac3a64b9_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
