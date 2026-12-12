import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十二条（节选）　有特异体质或者特殊疾病的学生，其父母或者其他监护人应当及时告知并向学校提供二级以上医疗机构出具的与疾病有关的书面证明。
及时办理
-/
def check_a34320c337fa_12 : Rule := ⟨.time, "有特异体质或者特殊疾病的学生，其父母或者其他监护人", "及时", "告知并向学校提供二级以上医疗机构出具的与疾病有关的书面证明"⟩
theorem rule_a34320c337fa_12 (e : Evidence) :
    review check_a34320c337fa_12 e = .complete ↔ fulfilled check_a34320c337fa_12 e :=
  complete_iff check_a34320c337fa_12 e
example : tests check_a34320c337fa_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第二十条（节选）　学生伤害事故发生后，学校应当立即采取救助措施，
立即办理
-/
def check_a34320c337fa_20 : Rule := ⟨.time, "学生伤害事故发生后，学校", "立即", "采取救助措施"⟩
theorem rule_a34320c337fa_20 (e : Evidence) :
    review check_a34320c337fa_20 e = .complete ↔ fulfilled check_a34320c337fa_20 e :=
  complete_iff check_a34320c337fa_20 e
example : tests check_a34320c337fa_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第二十一条（节选）　属于重大学生伤害事故的，学校应当立即向教育行政主管部门及有关部门报告，
立即办理
-/
def check_a34320c337fa_21 : Rule := ⟨.time, "属于重大学生伤害事故的，学校", "立即", "向教育行政主管部门及有关部门报告"⟩
theorem rule_a34320c337fa_21 (e : Evidence) :
    review check_a34320c337fa_21 e = .complete ↔ fulfilled check_a34320c337fa_21 e :=
  complete_iff check_a34320c337fa_21 e
example : tests check_a34320c337fa_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十四条（节选）　学生父母或者其他监护人发现学生可能存在严重心理问题的，应当及时带学生到专业机构接受心理咨询或者就诊，
及时办理
-/
def check_fc0418839e1d_34 : Rule := ⟨.time, "学生父母或者其他监护人发现学生可能存在严重心理问题的，", "及时", "带学生到专业机构接受心理咨询或者就诊"⟩
theorem rule_fc0418839e1d_34 (e : Evidence) :
    review check_fc0418839e1d_34 e = .complete ↔ fulfilled check_fc0418839e1d_34 e :=
  complete_iff check_fc0418839e1d_34 e
example : tests check_fc0418839e1d_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第四十条（节选）　新时代文明实践中心（所、站）、爱国主义教育基地和公共文化机构等，应当定期组织开展有益于学生心理健康的活动。
周期办理
-/
def check_fc0418839e1d_40 : Rule := ⟨.period, "新时代文明实践中心（所、站）、爱国主义教育基地和公共文化机构等，", "定期", "组织开展有益于学生心理健康的活动"⟩
theorem rule_fc0418839e1d_40 (e : Evidence) :
    review check_fc0418839e1d_40 e = .complete ↔ fulfilled check_fc0418839e1d_40 e :=
  complete_iff check_fc0418839e1d_40 e
example : tests check_fc0418839e1d_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第二十条（节选）　水务部门、镇人民政府应当按照有关规定组织开展农村生态河道建设，
依指定依据办理
-/
def check_c2dd2bc45fb5_20 : Rule := ⟨.basis, "水务部门、镇人民政府", "按照有关规定", "组织开展农村生态河道建设"⟩
theorem rule_c2dd2bc45fb5_20 (e : Evidence) :
    review check_c2dd2bc45fb5_20 e = .complete ↔ fulfilled check_c2dd2bc45fb5_20 e :=
  complete_iff check_c2dd2bc45fb5_20 e
example : tests check_c2dd2bc45fb5_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第五十条（节选）　人力资源和社会保障部门应当会同有关部门实施人工智能应用就业评估，
会同办理
-/
def check_0bcad175eeac_50 : Rule := ⟨.joint, "人力资源和社会保障部门", "会同有关部门", "实施人工智能应用就业评估"⟩
theorem rule_0bcad175eeac_50 (e : Evidence) :
    review check_0bcad175eeac_50 e = .complete ↔ fulfilled check_0bcad175eeac_50 e :=
  complete_iff check_0bcad175eeac_50 e
example : tests check_0bcad175eeac_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第五十六条（节选）　从事人工智能科技活动的单位，应当按照有关规定开展人工智能科技伦理审查，
依指定依据办理
-/
def check_0bcad175eeac_56 : Rule := ⟨.basis, "从事人工智能科技活动的单位，", "按照有关规定", "开展人工智能科技伦理审查"⟩
theorem rule_0bcad175eeac_56 (e : Evidence) :
    review check_0bcad175eeac_56 e = .complete ↔ fulfilled check_0bcad175eeac_56 e :=
  complete_iff check_0bcad175eeac_56 e
example : tests check_0bcad175eeac_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第十一条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_b3983d5759e7_11 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_b3983d5759e7_11 (e : Evidence) :
    review check_b3983d5759e7_11 e = .complete ↔ fulfilled check_b3983d5759e7_11 e :=
  complete_iff check_b3983d5759e7_11 e
example : tests check_b3983d5759e7_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第四十九条（节选）　有关部门和单位对市场主体提出异议的信用信息，经核查属实的，应当及时采取必要措施。
及时办理
-/
def check_2395f509a9ed_49 : Rule := ⟨.time, "有关部门和单位对市场主体提出异议的信用信息，经核查属实的，", "及时", "采取必要措施"⟩
theorem rule_2395f509a9ed_49 (e : Evidence) :
    review check_2395f509a9ed_49 e = .complete ↔ fulfilled check_2395f509a9ed_49 e :=
  complete_iff check_2395f509a9ed_49 e
example : tests check_2395f509a9ed_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第二十二条（节选）　交通运输部门应当会同发展和改革、工业和信息化、自然资源和规划、住房和城乡建设、气象等部门编制低空基础设施规划，
会同办理
-/
def check_5960372a926a_22 : Rule := ⟨.joint, "交通运输部门", "会同发展和改革、工业和信息化、自然资源和规划、住房和城乡建设、气象等部门", "编制低空基础设施规划"⟩
theorem rule_5960372a926a_22 (e : Evidence) :
    review check_5960372a926a_22 e = .complete ↔ fulfilled check_5960372a926a_22 e :=
  complete_iff check_5960372a926a_22 e
example : tests check_5960372a926a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第五十一条（节选）　在发生或者可能发生国家安全数据以及个人信息相关数据泄露、丢失和损毁的情况时，从事低空飞行相关活动的单位或者个人应当立即采取补救措施，
立即办理
-/
def check_5960372a926a_51 : Rule := ⟨.time, "在发生或者可能发生国家安全数据以及个人信息相关数据泄露、丢失和损毁的情况时，从事低空飞行相关活动的单位或者个人", "立即", "采取补救措施"⟩
theorem rule_5960372a926a_51 (e : Evidence) :
    review check_5960372a926a_51 e = .complete ↔ fulfilled check_5960372a926a_51 e :=
  complete_iff check_5960372a926a_51 e
example : tests check_5960372a926a_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第五十条（节选）　价格行政管理部门应当会同相关部门建立物业服务收费成本调查和物业服务收费纠纷调处机制，
会同办理
-/
def check_fe2ad679a073_50 : Rule := ⟨.joint, "价格行政管理部门", "会同相关部门", "建立物业服务收费成本调查和物业服务收费纠纷调处机制"⟩
theorem rule_fe2ad679a073_50 (e : Evidence) :
    review check_fe2ad679a073_50 e = .complete ↔ fulfilled check_fe2ad679a073_50 e :=
  complete_iff check_fe2ad679a073_50 e
example : tests check_fe2ad679a073_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第二十三条（节选）　交通运输主管部门应当定期开展公共汽车客流调查和线路普查，
周期办理
-/
def check_b348a4d7de94_23 : Rule := ⟨.period, "交通运输主管部门", "定期", "开展公共汽车客流调查和线路普查"⟩
theorem rule_b348a4d7de94_23 (e : Evidence) :
    review check_b348a4d7de94_23 e = .complete ↔ fulfilled check_b348a4d7de94_23 e :=
  complete_iff check_b348a4d7de94_23 e
example : tests check_b348a4d7de94_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第四十一条（节选）　经营者应当定期对公共汽车车辆、客运服务设施和安全设施设备进行检测、维护、更新，
周期办理
-/
def check_b348a4d7de94_41 : Rule := ⟨.period, "经营者", "定期", "对公共汽车车辆、客运服务设施和安全设施设备进行检测、维护、更新"⟩
theorem rule_b348a4d7de94_41 (e : Evidence) :
    review check_b348a4d7de94_41 e = .complete ↔ fulfilled check_b348a4d7de94_41 e :=
  complete_iff check_b348a4d7de94_41 e
example : tests check_b348a4d7de94_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十九条（节选）　因交通事故造成公路路产损害的，公安机关在处理交通事故时，应当及时告知并协助公路管理机构对路产损害赔偿依法进行处理。
及时办理
-/
def check_730129860432_29 : Rule := ⟨.time, "因交通事故造成公路路产损害的，公安机关在处理交通事故时，", "及时", "告知并协助公路管理机构对路产损害赔偿依法进行处理"⟩
theorem rule_730129860432_29 (e : Evidence) :
    review check_730129860432_29 e = .complete ↔ fulfilled check_730129860432_29 e :=
  complete_iff check_730129860432_29 e
example : tests check_730129860432_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第十一条（节选）　公安机关应当向社会公布养犬登记办理场所。
社会公开
-/
def check_62377885dc7e_11 : Rule := ⟨.publicNotice, "公安机关", "向社会", "公布养犬登记办理场所"⟩
theorem rule_62377885dc7e_11 (e : Evidence) :
    review check_62377885dc7e_11 e = .complete ↔ fulfilled check_62377885dc7e_11 e :=
  complete_iff check_62377885dc7e_11 e
example : tests check_62377885dc7e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第十九条（节选）　因犬吠等干扰他人正常生活的，养犬人应当及时采取有效措施予以处理。
及时办理
-/
def check_62377885dc7e_19 : Rule := ⟨.time, "因犬吠等干扰他人正常生活的，养犬人", "及时", "采取有效措施予以处理"⟩
theorem rule_62377885dc7e_19 (e : Evidence) :
    review check_62377885dc7e_19 e = .complete ↔ fulfilled check_62377885dc7e_19 e :=
  complete_iff check_62377885dc7e_19 e
example : tests check_62377885dc7e_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第六条（节选）　船舶、船舶运输应当按照国家有关规定办理保险。
依指定依据办理
-/
def check_633b3e8c3d07_6 : Rule := ⟨.basis, "船舶、船舶运输", "按照国家有关规定", "办理保险"⟩
theorem rule_633b3e8c3d07_6 (e : Evidence) :
    review check_633b3e8c3d07_6 e = .complete ↔ fulfilled check_633b3e8c3d07_6 e :=
  complete_iff check_633b3e8c3d07_6 e
example : tests check_633b3e8c3d07_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第七条（节选）　船舶在航行时，卫星定位系统发生故障的，应当及时向地方海事管理机构报告。
及时办理
-/
def check_633b3e8c3d07_7 : Rule := ⟨.time, "船舶在航行时，卫星定位系统发生故障的，", "及时", "向地方海事管理机构报告"⟩
theorem rule_633b3e8c3d07_7 (e : Evidence) :
    review check_633b3e8c3d07_7 e = .complete ↔ fulfilled check_633b3e8c3d07_7 e :=
  complete_iff check_633b3e8c3d07_7 e
example : tests check_633b3e8c3d07_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第七条（节选）　对拒不改正的，应当及时向镇人民政府、街道办事处或者有关部门报告，
及时办理
-/
def check_04ff206d1311_7 : Rule := ⟨.time, "对拒不改正的，", "及时", "向镇人民政府、街道办事处或者有关部门报告"⟩
theorem rule_04ff206d1311_7 (e : Evidence) :
    review check_04ff206d1311_7 e = .complete ↔ fulfilled check_04ff206d1311_7 e :=
  complete_iff check_04ff206d1311_7 e
example : tests check_04ff206d1311_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第六十七条（节选）　地方性法规施行后，相关法律、行政法规、省地方性法规制定、修改或者废止的，实施地方性法规的主管机关应当及时进行研究，
及时办理
-/
def check_7b2fa61a8f39_67 : Rule := ⟨.time, "地方性法规施行后，相关法律、行政法规、省地方性法规制定、修改或者废止的，实施地方性法规的主管机关", "及时", "进行研究"⟩
theorem rule_7b2fa61a8f39_67 (e : Evidence) :
    review check_7b2fa61a8f39_67 e = .complete ↔ fulfilled check_7b2fa61a8f39_67 e :=
  complete_iff check_7b2fa61a8f39_67 e
example : tests check_7b2fa61a8f39_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第十条（节选）　文物行政主管部门应当会同自然资源和规划部门划定古建筑保护范围，
会同办理
-/
def check_f7da12695197_10 : Rule := ⟨.joint, "文物行政主管部门", "会同自然资源和规划部门", "划定古建筑保护范围"⟩
theorem rule_f7da12695197_10 (e : Evidence) :
    review check_f7da12695197_10 e = .complete ↔ fulfilled check_f7da12695197_10 e :=
  complete_iff check_f7da12695197_10 e
example : tests check_f7da12695197_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第十二条（节选）　在房屋拆除过程中发现疑似古建筑的，拆除实施人应当立即停止施工，
立即办理
-/
def check_f7da12695197_12 : Rule := ⟨.time, "在房屋拆除过程中发现疑似古建筑的，拆除实施人", "立即", "停止施工"⟩
theorem rule_f7da12695197_12 (e : Evidence) :
    review check_f7da12695197_12 e = .complete ↔ fulfilled check_f7da12695197_12 e :=
  complete_iff check_f7da12695197_12 e
example : tests check_f7da12695197_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第十六条（节选）　公安、市场监督管理、海关等部门依法没收的古建筑构件和附属物，应当及时无偿移交当地文物行政主管部门处理。
及时办理
-/
def check_f7da12695197_16 : Rule := ⟨.time, "公安、市场监督管理、海关等部门依法没收的古建筑构件和附属物，", "及时", "无偿移交当地文物行政主管部门处理"⟩
theorem rule_f7da12695197_16 (e : Evidence) :
    review check_f7da12695197_16 e = .complete ↔ fulfilled check_f7da12695197_16 e :=
  complete_iff check_f7da12695197_16 e
example : tests check_f7da12695197_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第三十条（节选）　市、县级市（区）和镇人民政府应当每年对古村落保护工作情况进行检查，
逐年办理
-/
def check_4b4dd3722bfd_30 : Rule := ⟨.period, "市、县级市（区）和镇人民政府", "每年", "对古村落保护工作情况进行检查"⟩
theorem rule_4b4dd3722bfd_30 (e : Evidence) :
    review check_4b4dd3722bfd_30 e = .complete ↔ fulfilled check_4b4dd3722bfd_30 e :=
  complete_iff check_4b4dd3722bfd_30 e
example : tests check_4b4dd3722bfd_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第二十条（节选）　发现井盖等设施丢失、破损或者移位时，应当立即设立警示标志、护栏或者采取其他临时安全防护措施，
立即办理
-/
def check_de15729894bf_20 : Rule := ⟨.time, "发现井盖等设施丢失、破损或者移位时，", "立即", "设立警示标志、护栏或者采取其他临时安全防护措施"⟩
theorem rule_de15729894bf_20 (e : Evidence) :
    review check_de15729894bf_20 e = .complete ↔ fulfilled check_de15729894bf_20 e :=
  complete_iff check_de15729894bf_20 e
example : tests check_de15729894bf_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第二十三条（节选）　车站、医院、商场、学校、展览馆、影剧院、体育场馆、公园等公共建筑、公共场所的建设单位，应当按照有关规定建设机动车、非机动车停车场所（设施）。
依指定依据办理
-/
def check_de15729894bf_23 : Rule := ⟨.basis, "车站、医院、商场、学校、展览馆、影剧院、体育场馆、公园等公共建筑、公共场所的建设单位，", "按照有关规定", "建设机动车、非机动车停车场所（设施）"⟩
theorem rule_de15729894bf_23 (e : Evidence) :
    review check_de15729894bf_23 e = .complete ↔ fulfilled check_de15729894bf_23 e :=
  complete_iff check_de15729894bf_23 e
example : tests check_de15729894bf_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第三十八条（节选）　园林绿化垃圾的收集、运输单位应当及时收集、运输园林绿化垃圾，
及时办理
-/
def check_de15729894bf_38 : Rule := ⟨.time, "园林绿化垃圾的收集、运输单位", "及时", "收集、运输园林绿化垃圾"⟩
theorem rule_de15729894bf_38 (e : Evidence) :
    review check_de15729894bf_38 e = .complete ↔ fulfilled check_de15729894bf_38 e :=
  complete_iff check_de15729894bf_38 e
example : tests check_de15729894bf_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第九条（节选）　城市中的单位和有劳动能力的公民，应当按照国家和省有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_9df9532956e3_9 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "按照国家和省有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_9df9532956e3_9 (e : Evidence) :
    review check_9df9532956e3_9 e = .complete ↔ fulfilled check_9df9532956e3_9 e :=
  complete_iff check_9df9532956e3_9 e
example : tests check_9df9532956e3_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第十二条（节选）　市、县级市（区）人民政府工作部门应当按照有关规定配备女性领导成员。
依指定依据办理
-/
def check_d1d6580b7926_12 : Rule := ⟨.basis, "市、县级市（区）人民政府工作部门", "按照有关规定", "配备女性领导成员"⟩
theorem rule_d1d6580b7926_12 (e : Evidence) :
    review check_d1d6580b7926_12 e = .complete ↔ fulfilled check_d1d6580b7926_12 e :=
  complete_iff check_d1d6580b7926_12 e
example : tests check_d1d6580b7926_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第二十九条（节选）　学校、幼儿园、医疗卫生机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构等单位及其工作人员在工作中发现女性无民事行为能力人、限制民事行为能力人遭受家庭暴力或者疑似遭受家庭暴力的，应当及时向公安机关报案。
及时办理
-/
def check_d1d6580b7926_29 : Rule := ⟨.time, "学校、幼儿园、医疗卫生机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构等单位及其工作人员在工作中发现女性无民事行为能力人、限制民事行为能力人遭受家庭暴力或者疑似遭受家庭暴力的，", "及时", "向公安机关报案"⟩
theorem rule_d1d6580b7926_29 (e : Evidence) :
    review check_d1d6580b7926_29 e = .complete ↔ fulfilled check_d1d6580b7926_29 e :=
  complete_iff check_d1d6580b7926_29 e
example : tests check_d1d6580b7926_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第八条（节选）　工会提出的意见和建议，生产经营单位应当及时研究并答复、处理。
及时办理
-/
def check_a9176b608e05_8 : Rule := ⟨.time, "工会提出的意见和建议，生产经营单位", "及时", "研究并答复、处理"⟩
theorem rule_a9176b608e05_8 (e : Evidence) :
    review check_a9176b608e05_8 e = .complete ↔ fulfilled check_a9176b608e05_8 e :=
  complete_iff check_a9176b608e05_8 e
example : tests check_a9176b608e05_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第十七条（节选）　从业人员一百人以上的矿山、金属冶炼、建筑施工、船舶修造、船舶拆解、道路运输和危险物品的生产、经营、储存、装卸单位，以及涉爆粉尘、涉氨制冷等行业、领域生产经营单位，应当按照相关规定设置安全总监或者其他专职安全生产分管负责人。
依指定依据办理
-/
def check_a9176b608e05_17 : Rule := ⟨.basis, "从业人员一百人以上的矿山、金属冶炼、建筑施工、船舶修造、船舶拆解、道路运输和危险物品的生产、经营、储存、装卸单位，以及涉爆粉尘、涉氨制冷等行业、领域生产经营单位，", "按照相关规定", "设置安全总监或者其他专职安全生产分管负责人"⟩
theorem rule_a9176b608e05_17 (e : Evidence) :
    review check_a9176b608e05_17 e = .complete ↔ fulfilled check_a9176b608e05_17 e :=
  complete_iff check_a9176b608e05_17 e
example : tests check_a9176b608e05_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第二十三条（节选）　销售时，经营单位应当如实提供文物的名称、年代、瑕疵等情况。
如实提供
-/
def check_2e2051e25932_23 : Rule := ⟨.truthful, "销售时，经营单位", "如实", "提供文物的名称、年代、瑕疵等情况"⟩
theorem rule_2e2051e25932_23 (e : Evidence) :
    review check_2e2051e25932_23 e = .complete ↔ fulfilled check_2e2051e25932_23 e :=
  complete_iff check_2e2051e25932_23 e
example : tests check_2e2051e25932_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第十四条（节选）　因交通事故损坏市政设施的，负责处理交通事故的行政主管部门应当及时通知市政设施行政主管部门和其他所有人或者管理人。
及时办理
-/
def check_8cac99031325_14 : Rule := ⟨.time, "因交通事故损坏市政设施的，负责处理交通事故的行政主管部门", "及时", "通知市政设施行政主管部门和其他所有人或者管理人"⟩
theorem rule_8cac99031325_14 (e : Evidence) :
    review check_8cac99031325_14 e = .complete ↔ fulfilled check_8cac99031325_14 e :=
  complete_iff check_8cac99031325_14 e
example : tests check_8cac99031325_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第十四条（节选）　对有条件开放类公共数据定期进行评估，具备无条件开放条件的，应当及时转为无条件开放类公共数据。
及时办理
-/
def check_d4fabcc0b2f3_14 : Rule := ⟨.time, "对有条件开放类公共数据定期进行评估，具备无条件开放条件的，", "及时", "转为无条件开放类公共数据"⟩
theorem rule_d4fabcc0b2f3_14 (e : Evidence) :
    review check_d4fabcc0b2f3_14 e = .complete ↔ fulfilled check_d4fabcc0b2f3_14 e :=
  complete_iff check_d4fabcc0b2f3_14 e
example : tests check_d4fabcc0b2f3_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第三十九条（节选）　精神文明建设指导委员会应当定期组织开展道德模范、时代新人、最美人物等文明行为代表人物的遴选活动。
周期办理
-/
def check_92cac1c3cecb_39 : Rule := ⟨.period, "精神文明建设指导委员会", "定期", "组织开展道德模范、时代新人、最美人物等文明行为代表人物的遴选活动"⟩
theorem rule_92cac1c3cecb_39 (e : Evidence) :
    review check_92cac1c3cecb_39 e = .complete ↔ fulfilled check_92cac1c3cecb_39 e :=
  complete_iff check_92cac1c3cecb_39 e
example : tests check_92cac1c3cecb_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第十六条（节选）　市科技部门应当会同工业和信息化等部门建立智能车联网共性技术研发平台，
会同办理
-/
def check_e722230d3549_16 : Rule := ⟨.joint, "市科技部门", "会同工业和信息化等部门", "建立智能车联网共性技术研发平台"⟩
theorem rule_e722230d3549_16 (e : Evidence) :
    review check_e722230d3549_16 e = .complete ↔ fulfilled check_e722230d3549_16 e :=
  complete_iff check_e722230d3549_16 e
example : tests check_e722230d3549_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十一条（节选）　智能车联网相关主体应当按照有关规定开展智能网联汽车道路测试、示范应用、商业化应用，
依指定依据办理
-/
def check_e722230d3549_31 : Rule := ⟨.basis, "智能车联网相关主体", "按照有关规定", "开展智能网联汽车道路测试、示范应用、商业化应用"⟩
theorem rule_e722230d3549_31 (e : Evidence) :
    review check_e722230d3549_31 e = .complete ↔ fulfilled check_e722230d3549_31 e :=
  complete_iff check_e722230d3549_31 e
example : tests check_e722230d3549_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当向社会公布开展智能网联汽车道路测试、示范应用、商业化应用的路段、区域和时段，
社会公开
-/
def check_e722230d3549_33 : Rule := ⟨.publicNotice, "市、县级市（区）人民政府", "向社会", "公布开展智能网联汽车道路测试、示范应用、商业化应用的路段、区域和时段"⟩
theorem rule_e722230d3549_33 (e : Evidence) :
    review check_e722230d3549_33 e = .complete ↔ fulfilled check_e722230d3549_33 e :=
  complete_iff check_e722230d3549_33 e
example : tests check_e722230d3549_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第四十条（节选）　在发生或者可能发生涉及国家安全、用户个人信息等数据泄露、损毁、丢失等情况时，智能车联网相关主体应当立即采取补救措施，
立即办理
-/
def check_e722230d3549_40 : Rule := ⟨.time, "在发生或者可能发生涉及国家安全、用户个人信息等数据泄露、损毁、丢失等情况时，智能车联网相关主体", "立即", "采取补救措施"⟩
theorem rule_e722230d3549_40 (e : Evidence) :
    review check_e722230d3549_40 e = .complete ↔ fulfilled check_e722230d3549_40 e :=
  complete_iff check_e722230d3549_40 e
example : tests check_e722230d3549_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第二十六条（节选）　对国家、社会和民生有重要保存价值的档案应当定期向综合档案馆报送目录。
周期办理
-/
def check_3bcc3d766935_26 : Rule := ⟨.period, "对国家、社会和民生有重要保存价值的档案", "定期", "向综合档案馆报送目录"⟩
theorem rule_3bcc3d766935_26 (e : Evidence) :
    review check_3bcc3d766935_26 e = .complete ↔ fulfilled check_3bcc3d766935_26 e :=
  complete_iff check_3bcc3d766935_26 e
example : tests check_3bcc3d766935_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第十二条（节选）　公安机关消防机构应当定期对公共消防供水设施进行监督检查，
周期办理
-/
def check_cc9c866624d6_12 : Rule := ⟨.period, "公安机关消防机构", "定期", "对公共消防供水设施进行监督检查"⟩
theorem rule_cc9c866624d6_12 (e : Evidence) :
    review check_cc9c866624d6_12 e = .complete ↔ fulfilled check_cc9c866624d6_12 e :=
  complete_iff check_cc9c866624d6_12 e
example : tests check_cc9c866624d6_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第二十一条（节选）　市公安机关消防机构应当会同文物保护、住房和城乡建设等部门制定具体管理规定和技术规范。
会同办理
-/
def check_cc9c866624d6_21 : Rule := ⟨.joint, "市公安机关消防机构", "会同文物保护、住房和城乡建设等部门", "制定具体管理规定和技术规范"⟩
theorem rule_cc9c866624d6_21 (e : Evidence) :
    review check_cc9c866624d6_21 e = .complete ↔ fulfilled check_cc9c866624d6_21 e :=
  complete_iff check_cc9c866624d6_21 e
example : tests check_cc9c866624d6_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第二十六条（节选）　轨道交通、隧道的经营、管理单位应当定期检查通风、排烟等消防装备，
周期办理
-/
def check_cc9c866624d6_26 : Rule := ⟨.period, "轨道交通、隧道的经营、管理单位", "定期", "检查通风、排烟等消防装备"⟩
theorem rule_cc9c866624d6_26 (e : Evidence) :
    review check_cc9c866624d6_26 e = .complete ↔ fulfilled check_cc9c866624d6_26 e :=
  complete_iff check_cc9c866624d6_26 e
example : tests check_cc9c866624d6_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第三十条（节选）　公安消防队、政府专职消防队应当按照有关规定对消防安全重点单位、重大火灾危险源等单位、场所进行现场查看，
依指定依据办理
-/
def check_cc9c866624d6_30 : Rule := ⟨.basis, "公安消防队、政府专职消防队", "按照有关规定", "对消防安全重点单位、重大火灾危险源等单位、场所进行现场查看"⟩
theorem rule_cc9c866624d6_30 (e : Evidence) :
    review check_cc9c866624d6_30 e = .complete ↔ fulfilled check_cc9c866624d6_30 e :=
  complete_iff check_cc9c866624d6_30 e
example : tests check_cc9c866624d6_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第三十七条（节选）　各级人民政府接到报告后应当及时组织或者责成有关部门、单位采取措施整改；
及时办理
-/
def check_cc9c866624d6_37 : Rule := ⟨.time, "各级人民政府接到报告后", "及时", "组织或者责成有关部门、单位采取措施整改"⟩
theorem rule_cc9c866624d6_37 (e : Evidence) :
    review check_cc9c866624d6_37 e = .complete ↔ fulfilled check_cc9c866624d6_37 e :=
  complete_iff check_cc9c866624d6_37 e
example : tests check_cc9c866624d6_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第三十九条（节选）　公安机关消防机构发现消防技术服务机构和建设工程消防设计、施工、监理等单位的消防安全违法行为，应当及时予以制止、依法查处，
及时办理
-/
def check_cc9c866624d6_39 : Rule := ⟨.time, "公安机关消防机构发现消防技术服务机构和建设工程消防设计、施工、监理等单位的消防安全违法行为，", "及时", "予以制止、依法查处"⟩
theorem rule_cc9c866624d6_39 (e : Evidence) :
    review check_cc9c866624d6_39 e = .complete ↔ fulfilled check_cc9c866624d6_39 e :=
  complete_iff check_cc9c866624d6_39 e
example : tests check_cc9c866624d6_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第八条（节选）　市特种设备安全监督管理部门应当会同保险监督管理部门制定本市推进电梯责任保险的具体实施方案。
会同办理
-/
def check_e4260a4354b5_8 : Rule := ⟨.joint, "市特种设备安全监督管理部门", "会同保险监督管理部门", "制定本市推进电梯责任保险的具体实施方案"⟩
theorem rule_e4260a4354b5_8 (e : Evidence) :
    review check_e4260a4354b5_8 e = .complete ↔ fulfilled check_e4260a4354b5_8 e :=
  complete_iff check_e4260a4354b5_8 e
example : tests check_e4260a4354b5_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第十九条（节选）　负有知识产权管理职责的部门应当会同商务、卫生健康等部门加强昆曲、古琴艺术、苏州端午习俗、香山帮传统建筑营造技艺、缂丝织造技艺、宋锦织造技艺、碧螺春制作技艺、苏州评弹、苏绣、桃花坞木版年画等非物质文化遗产以及吴门医派、老字号的知识产权保护，
会同办理
-/
def check_8b84fdd07b63_19 : Rule := ⟨.joint, "负有知识产权管理职责的部门", "会同商务、卫生健康等部门", "加强昆曲、古琴艺术、苏州端午习俗、香山帮传统建筑营造技艺、缂丝织造技艺、宋锦织造技艺、碧螺春制作技艺、苏州评弹、苏绣、桃花坞木版年画等非物质文化遗产以及吴门医派、老字号的知识产权保护"⟩
theorem rule_8b84fdd07b63_19 (e : Evidence) :
    review check_8b84fdd07b63_19 e = .complete ↔ fulfilled check_8b84fdd07b63_19 e :=
  complete_iff check_8b84fdd07b63_19 e
example : tests check_8b84fdd07b63_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文节选
第六条（节选）　在规划实施期内，市人民政府应当每年向市人民代表大会常务委员会报告规划的实施情况。
逐年办理
-/
def check_c9844a72defe_6 : Rule := ⟨.period, "在规划实施期内，市人民政府", "每年", "向市人民代表大会常务委员会报告规划的实施情况"⟩
theorem rule_c9844a72defe_6 (e : Evidence) :
    review check_c9844a72defe_6 e = .complete ↔ fulfilled check_c9844a72defe_6 e :=
  complete_iff check_c9844a72defe_6 e
example : tests check_c9844a72defe_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
原文节选
第十五条（节选）　公安机关、安全生产监督管理等部门受理举报后应当按照受理处理举报有关规定进行查处，
依指定依据办理
-/
def check_0e1e336e9ed1_15 : Rule := ⟨.basis, "公安机关、安全生产监督管理等部门受理举报后", "按照受理处理举报有关规定", "进行查处"⟩
theorem rule_0e1e336e9ed1_15 (e : Evidence) :
    review check_0e1e336e9ed1_15 e = .complete ↔ fulfilled check_0e1e336e9ed1_15 e :=
  complete_iff check_0e1e336e9ed1_15 e
example : tests check_0e1e336e9ed1_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第二十七条（节选）　发生自然灾害、意外伤害、公共安全事件等可能影响学生、幼儿心理健康的事件，学校、学前教育机构应当及时组织专业人员对学生、幼儿及家长进行心理援助。
及时办理
-/
def check_d5bf01dbb330_27 : Rule := ⟨.time, "发生自然灾害、意外伤害、公共安全事件等可能影响学生、幼儿心理健康的事件，学校、学前教育机构", "及时", "组织专业人员对学生、幼儿及家长进行心理援助"⟩
theorem rule_d5bf01dbb330_27 (e : Evidence) :
    review check_d5bf01dbb330_27 e = .complete ↔ fulfilled check_d5bf01dbb330_27 e :=
  complete_iff check_d5bf01dbb330_27 e
example : tests check_d5bf01dbb330_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第三十五条（节选）　市卫生健康行政部门应当会同公安等部门制定定期门诊治疗和社区随访的工作规范。
会同办理
-/
def check_d5bf01dbb330_35 : Rule := ⟨.joint, "市卫生健康行政部门", "会同公安等部门", "制定定期门诊治疗和社区随访的工作规范"⟩
theorem rule_d5bf01dbb330_35 (e : Evidence) :
    review check_d5bf01dbb330_35 e = .complete ↔ fulfilled check_d5bf01dbb330_35 e :=
  complete_iff check_d5bf01dbb330_35 e
example : tests check_d5bf01dbb330_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第二十七条（节选）　公共汽车驾驶人遇乘客有妨碍行车安全的行为时，应当及时将车停至安全位置，
及时办理
-/
def check_8c99fac24514_27 : Rule := ⟨.time, "公共汽车驾驶人遇乘客有妨碍行车安全的行为时，", "及时", "将车停至安全位置"⟩
theorem rule_8c99fac24514_27 (e : Evidence) :
    review check_8c99fac24514_27 e = .complete ↔ fulfilled check_8c99fac24514_27 e :=
  complete_iff check_8c99fac24514_27 e
example : tests check_8c99fac24514_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第三十九条（节选）　在道路上发生交通事故，当事人应当立即报警并通知保险公司。
立即办理
-/
def check_8c99fac24514_39 : Rule := ⟨.time, "在道路上发生交通事故，当事人", "立即", "报警并通知保险公司"⟩
theorem rule_8c99fac24514_39 (e : Evidence) :
    review check_8c99fac24514_39 e = .complete ↔ fulfilled check_8c99fac24514_39 e :=
  complete_iff check_8c99fac24514_39 e
example : tests check_8c99fac24514_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第三十一条（节选）　道路运输管理机构在作出行政处罚决定前实施暂扣措施的，在当事人履行处罚决定后，应当立即解除暂扣措施。
立即办理
-/
def check_03489d847355_31 : Rule := ⟨.time, "道路运输管理机构在作出行政处罚决定前实施暂扣措施的，在当事人履行处罚决定后，", "立即", "解除暂扣措施"⟩
theorem rule_03489d847355_31 (e : Evidence) :
    review check_03489d847355_31 e = .complete ↔ fulfilled check_03489d847355_31 e :=
  complete_iff check_03489d847355_31 e
example : tests check_03489d847355_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十九条（节选）　文化主管部门应当会同人力资源和社会保障等部门制定符合行业特点的招聘标准和培训大纲，
会同办理
-/
def check_188240b1d970_19 : Rule := ⟨.joint, "文化主管部门", "会同人力资源和社会保障等部门", "制定符合行业特点的招聘标准和培训大纲"⟩
theorem rule_188240b1d970_19 (e : Evidence) :
    review check_188240b1d970_19 e = .complete ↔ fulfilled check_188240b1d970_19 e :=
  complete_iff check_188240b1d970_19 e
example : tests check_188240b1d970_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
