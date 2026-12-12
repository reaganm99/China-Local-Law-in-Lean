import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第九条（节选）　市和区、县（市）人民政府教育督导部门应当定期对本行政区域义务教育工作执行法律法规情况、教育教学质量、开展素质教育和义务教育均衡发展状况等进行督导。
周期办理
-/
def check_2f77d31f0e78_9 : Rule := ⟨.period, "市和区、县（市）人民政府教育督导部门", "定期", "对本行政区域义务教育工作执行法律法规情况、教育教学质量、开展素质教育和义务教育均衡发展状况等进行督导"⟩
theorem rule_2f77d31f0e78_9 (e : Evidence) :
    review check_2f77d31f0e78_9 e = .complete ↔ fulfilled check_2f77d31f0e78_9 e :=
  complete_iff check_2f77d31f0e78_9 e
example : tests check_2f77d31f0e78_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第三十八条（节选）　供水、供电、供气、供暖、通信网络等公用企事业单位应当向社会公开服务标准、资费标准等信息，
社会公开
-/
def check_1374f146715e_38 : Rule := ⟨.publicNotice, "供水、供电、供气、供暖、通信网络等公用企事业单位", "向社会", "公开服务标准、资费标准等信息"⟩
theorem rule_1374f146715e_38 (e : Evidence) :
    review check_1374f146715e_38 e = .complete ↔ fulfilled check_1374f146715e_38 e :=
  complete_iff check_1374f146715e_38 e
example : tests check_1374f146715e_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第三十条（节选）　管理中心应当每年定期向市财政部门和管委会报送财务报告，
逐年办理
-/
def check_6ea5e7686920_30 : Rule := ⟨.period, "管理中心", "每年", "定期向市财政部门和管委会报送财务报告"⟩
theorem rule_6ea5e7686920_30 (e : Evidence) :
    review check_6ea5e7686920_30 e = .complete ↔ fulfilled check_6ea5e7686920_30 e :=
  complete_iff check_6ea5e7686920_30 e
example : tests check_6ea5e7686920_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第十六条（节选）　造成公路损坏的，责任者应当及时向交通行政主管部门报告，
及时办理
-/
def check_1dd93ce1ee1b_16 : Rule := ⟨.time, "造成公路损坏的，责任者", "及时", "向交通行政主管部门报告"⟩
theorem rule_1dd93ce1ee1b_16 (e : Evidence) :
    review check_1dd93ce1ee1b_16 e = .complete ↔ fulfilled check_1dd93ce1ee1b_16 e :=
  complete_iff check_1dd93ce1ee1b_16 e
example : tests check_1dd93ce1ee1b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第十七条（节选）　犬伤害他人的，养犬人应当立即将被伤者送医疗机构诊治，
立即办理
-/
def check_c11c48ceb4c5_17 : Rule := ⟨.time, "犬伤害他人的，养犬人", "立即", "将被伤者送医疗机构诊治"⟩
theorem rule_c11c48ceb4c5_17 (e : Evidence) :
    review check_c11c48ceb4c5_17 e = .complete ↔ fulfilled check_c11c48ceb4c5_17 e :=
  complete_iff check_c11c48ceb4c5_17 e
example : tests check_c11c48ceb4c5_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第五十五条（节选）　地方性法规公布后，地方性法规文本应当及时在《沈阳日报》上刊载。
及时办理
-/
def check_cbc36c1f145c_55 : Rule := ⟨.time, "地方性法规公布后，地方性法规文本", "及时", "在《沈阳日报》上刊载"⟩
theorem rule_cbc36c1f145c_55 (e : Evidence) :
    review check_cbc36c1f145c_55 e = .complete ↔ fulfilled check_cbc36c1f145c_55 e :=
  complete_iff check_cbc36c1f145c_55 e
example : tests check_cbc36c1f145c_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第十五条（节选）　市和区、县（市）人力资源和社会保障行政部门、司法行政部门、总工会应当定期对调解员进行业务培训。
周期办理
-/
def check_e4657d5ccd5d_15 : Rule := ⟨.period, "市和区、县（市）人力资源和社会保障行政部门、司法行政部门、总工会", "定期", "对调解员进行业务培训"⟩
theorem rule_e4657d5ccd5d_15 (e : Evidence) :
    review check_e4657d5ccd5d_15 e = .complete ↔ fulfilled check_e4657d5ccd5d_15 e :=
  complete_iff check_e4657d5ccd5d_15 e
example : tests check_e4657d5ccd5d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第十五条（节选）　市人民政府及有关的部门、单位和个人应当如实反映情况和提供必要的材料。
如实提供
-/
def check_aec289d514b4_15 : Rule := ⟨.truthful, "市人民政府及有关的部门、单位和个人", "如实", "反映情况和提供必要的材料"⟩
theorem rule_aec289d514b4_15 (e : Evidence) :
    review check_aec289d514b4_15 e = .complete ↔ fulfilled check_aec289d514b4_15 e :=
  complete_iff check_aec289d514b4_15 e
example : tests check_aec289d514b4_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第四十六条（节选）　有关主管部门接到报告后应当立即派员赶赴现场，
立即办理
-/
def check_7cf88e5d32b3_46 : Rule := ⟨.time, "有关主管部门接到报告后", "立即", "派员赶赴现场"⟩
theorem rule_7cf88e5d32b3_46 (e : Evidence) :
    review check_7cf88e5d32b3_46 e = .complete ↔ fulfilled check_7cf88e5d32b3_46 e :=
  complete_iff check_7cf88e5d32b3_46 e
example : tests check_7cf88e5d32b3_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三十五条（节选）　市和区、县（市）人民政府应当每年向本级人民代表大会常务委员会报告城乡规划的实施情况。
逐年办理
-/
def check_3b41a35a9a30_35 : Rule := ⟨.period, "市和区、县（市）人民政府", "每年", "向本级人民代表大会常务委员会报告城乡规划的实施情况"⟩
theorem rule_3b41a35a9a30_35 (e : Evidence) :
    review check_3b41a35a9a30_35 e = .complete ↔ fulfilled check_3b41a35a9a30_35 e :=
  complete_iff check_3b41a35a9a30_35 e
example : tests check_3b41a35a9a30_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第四十条（节选）　用水单位应当每年12月底前向市城市供水主管部门提出下一年度的用水计划，
逐年办理
-/
def check_f2d8f4d6441a_40 : Rule := ⟨.period, "用水单位", "每年", "12月底前向市城市供水主管部门提出下一年度的用水计划"⟩
theorem rule_f2d8f4d6441a_40 (e : Evidence) :
    review check_f2d8f4d6441a_40 e = .complete ↔ fulfilled check_f2d8f4d6441a_40 e :=
  complete_iff check_f2d8f4d6441a_40 e
example : tests check_f2d8f4d6441a_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第三十一条（节选）　价格主管部门应当会同交通主管部门根据服务质量、运输距离及换乘方式等因素，
会同办理
-/
def check_d2495461dbe2_31 : Rule := ⟨.joint, "价格主管部门", "会同交通主管部门", "根据服务质量、运输距离及换乘方式等因素"⟩
theorem rule_d2495461dbe2_31 (e : Evidence) :
    review check_d2495461dbe2_31 e = .complete ↔ fulfilled check_d2495461dbe2_31 e :=
  complete_iff check_d2495461dbe2_31 e
example : tests check_d2495461dbe2_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第四十一条（节选）　市和区、县（市）交通主管部门应当会同财政、发展和改革、审计、国资等部门建立对公共汽车客运成本审计和评价机制，
会同办理
-/
def check_d2495461dbe2_41 : Rule := ⟨.joint, "市和区、县（市）交通主管部门", "会同财政、发展和改革、审计、国资等部门", "建立对公共汽车客运成本审计和评价机制"⟩
theorem rule_d2495461dbe2_41 (e : Evidence) :
    review check_d2495461dbe2_41 e = .complete ↔ fulfilled check_d2495461dbe2_41 e :=
  complete_iff check_d2495461dbe2_41 e
example : tests check_d2495461dbe2_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第二十八条（节选）　城市地下空间建设项目完工后，建设单位应当及时组织竣工验收，
及时办理
-/
def check_bb6f50f8b131_28 : Rule := ⟨.time, "城市地下空间建设项目完工后，建设单位", "及时", "组织竣工验收"⟩
theorem rule_bb6f50f8b131_28 (e : Evidence) :
    review check_bb6f50f8b131_28 e = .complete ↔ fulfilled check_bb6f50f8b131_28 e :=
  complete_iff check_bb6f50f8b131_28 e
example : tests check_bb6f50f8b131_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第十三条（节选）　施工完毕后应当及时平整现场、恢复路面、拆除防护设施；
及时办理
-/
def check_2f130a0cf90e_13 : Rule := ⟨.time, "施工完毕后", "及时", "平整现场、恢复路面、拆除防护设施"⟩
theorem rule_2f130a0cf90e_13 (e : Evidence) :
    review check_2f130a0cf90e_13 e = .complete ↔ fulfilled check_2f130a0cf90e_13 e :=
  complete_iff check_2f130a0cf90e_13 e
example : tests check_2f130a0cf90e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二十二条（节选）　图案、文字、灯光显示不全或者破损、污浊、腐蚀、陈旧的应当及时维修或者更换。
及时办理
-/
def check_2f130a0cf90e_22 : Rule := ⟨.time, "图案、文字、灯光显示不全或者破损、污浊、腐蚀、陈旧的", "及时", "维修或者更换"⟩
theorem rule_2f130a0cf90e_22 (e : Evidence) :
    review check_2f130a0cf90e_22 e = .complete ↔ fulfilled check_2f130a0cf90e_22 e :=
  complete_iff check_2f130a0cf90e_22 e
example : tests check_2f130a0cf90e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第三十四条（节选）　产生和排放垃圾的单位或者个人应当根据国家的有关规定缴纳垃圾排放费或者处理费。
依指定依据办理
-/
def check_2f130a0cf90e_34 : Rule := ⟨.basis, "产生和排放垃圾的单位或者个人", "根据国家的有关规定", "缴纳垃圾排放费或者处理费"⟩
theorem rule_2f130a0cf90e_34 (e : Evidence) :
    review check_2f130a0cf90e_34 e = .complete ↔ fulfilled check_2f130a0cf90e_34 e :=
  complete_iff check_2f130a0cf90e_34 e
example : tests check_2f130a0cf90e_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第三十五条（节选）　市城建档案馆和区、县（市）城建档案馆（室）应当及时将地下管线普查、竣工测量、补测补绘等成果数据及管线信息更新至地下管线综合管理信息系统，
及时办理
-/
def check_0567c9cbefc0_35 : Rule := ⟨.time, "市城建档案馆和区、县（市）城建档案馆（室）", "及时", "将地下管线普查、竣工测量、补测补绘等成果数据及管线信息更新至地下管线综合管理信息系统"⟩
theorem rule_0567c9cbefc0_35 (e : Evidence) :
    review check_0567c9cbefc0_35 e = .complete ↔ fulfilled check_0567c9cbefc0_35 e :=
  complete_iff check_0567c9cbefc0_35 e
example : tests check_0567c9cbefc0_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第十一条（节选）　新建或者改建的排水管道，在接入城市公共排水设施前，必须按照有关规定设置符合标准的沉淀井、隔油池、化粪池等设施。
依指定依据办理
-/
def check_e391dbe112de_11 : Rule := ⟨.basis, "新建或者改建的排水管道，在接入城市公共排水设施前，", "按照有关规定", "设置符合标准的沉淀井、隔油池、化粪池等设施"⟩
theorem rule_e391dbe112de_11 (e : Evidence) :
    review check_e391dbe112de_11 e = .complete ↔ fulfilled check_e391dbe112de_11 e :=
  complete_iff check_e391dbe112de_11 e
example : tests check_e391dbe112de_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第十六条（节选）　重点排水户还应当按照国家规定提供其他有关材料。
依指定依据办理
-/
def check_e391dbe112de_16 : Rule := ⟨.basis, "重点排水户还", "按照国家规定", "提供其他有关材料"⟩
theorem rule_e391dbe112de_16 (e : Evidence) :
    review check_e391dbe112de_16 e = .complete ↔ fulfilled check_e391dbe112de_16 e :=
  complete_iff check_e391dbe112de_16 e
example : tests check_e391dbe112de_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第二十条（节选）　因特殊情况不能正常运行的，应当立即向市城市建设管理部门和环保部门报告，
立即办理
-/
def check_e391dbe112de_20 : Rule := ⟨.time, "因特殊情况不能正常运行的，", "立即", "向市城市建设管理部门和环保部门报告"⟩
theorem rule_e391dbe112de_20 (e : Evidence) :
    review check_e391dbe112de_20 e = .complete ↔ fulfilled check_e391dbe112de_20 e :=
  complete_iff check_e391dbe112de_20 e
example : tests check_e391dbe112de_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第二十七条（节选）　城市排水设施发生冒溢、管道破裂等情况，维护管理单位接到报告后，应当及时到达现场维修。
及时办理
-/
def check_e391dbe112de_27 : Rule := ⟨.time, "城市排水设施发生冒溢、管道破裂等情况，维护管理单位接到报告后，", "及时", "到达现场维修"⟩
theorem rule_e391dbe112de_27 (e : Evidence) :
    review check_e391dbe112de_27 e = .complete ↔ fulfilled check_e391dbe112de_27 e :=
  complete_iff check_e391dbe112de_27 e
example : tests check_e391dbe112de_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第三十条（节选）　市价格主管部门应当会同有关主管部门制定机动车停放服务收费管理办法，
会同办理
-/
def check_2429ea763ce3_30 : Rule := ⟨.joint, "市价格主管部门", "会同有关主管部门", "制定机动车停放服务收费管理办法"⟩
theorem rule_2429ea763ce3_30 (e : Evidence) :
    review check_2429ea763ce3_30 e = .complete ↔ fulfilled check_2429ea763ce3_30 e :=
  complete_iff check_2429ea763ce3_30 e
example : tests check_2429ea763ce3_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第十五条（节选）　大气污染防治设施因维修、故障等原因不能正常使用的，企业事业单位和其他生产经营者应当立即采取限产或者停产等措施，
立即办理
-/
def check_98dd6e7f29af_15 : Rule := ⟨.time, "大气污染防治设施因维修、故障等原因不能正常使用的，企业事业单位和其他生产经营者", "立即", "采取限产或者停产等措施"⟩
theorem rule_98dd6e7f29af_15 (e : Evidence) :
    review check_98dd6e7f29af_15 e = .complete ↔ fulfilled check_98dd6e7f29af_15 e :=
  complete_iff check_98dd6e7f29af_15 e
example : tests check_98dd6e7f29af_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第四十二条（节选）　从事畜禽养殖生产经营活动的单位和个人，应当按照国家有关规定采取措施对养殖过程中产生的畜禽粪污进行无害化处理和资源化利用，
依指定依据办理
-/
def check_98dd6e7f29af_42 : Rule := ⟨.basis, "从事畜禽养殖生产经营活动的单位和个人，", "按照国家有关规定", "采取措施对养殖过程中产生的畜禽粪污进行无害化处理和资源化利用"⟩
theorem rule_98dd6e7f29af_42 (e : Evidence) :
    review check_98dd6e7f29af_42 e = .complete ↔ fulfilled check_98dd6e7f29af_42 e :=
  complete_iff check_98dd6e7f29af_42 e
example : tests check_98dd6e7f29af_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第十七条（节选）　发生突发公共事件时，幼儿园应当立即采取应急措施，
立即办理
-/
def check_7cc8d1f1f843_17 : Rule := ⟨.time, "发生突发公共事件时，幼儿园", "立即", "采取应急措施"⟩
theorem rule_7cc8d1f1f843_17 (e : Evidence) :
    review check_7cc8d1f1f843_17 e = .complete ↔ fulfilled check_7cc8d1f1f843_17 e :=
  complete_iff check_7cc8d1f1f843_17 e
example : tests check_7cc8d1f1f843_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第三十一条（节选）　安全生产专家组成员应当依照有关法律、法规的规定开展工作。
依指定依据办理
-/
def check_0d54bd2d8dd6_31 : Rule := ⟨.basis, "安全生产专家组成员", "依照有关法律、法规的规定", "开展工作"⟩
theorem rule_0d54bd2d8dd6_31 (e : Evidence) :
    review check_0d54bd2d8dd6_31 e = .complete ↔ fulfilled check_0d54bd2d8dd6_31 e :=
  complete_iff check_0d54bd2d8dd6_31 e
example : tests check_0d54bd2d8dd6_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第四十四条（节选）　市和区、县（市）应急管理部门应当会同有关部门推进应急救援信息化建设，
会同办理
-/
def check_0d54bd2d8dd6_44 : Rule := ⟨.joint, "市和区、县（市）应急管理部门", "会同有关部门", "推进应急救援信息化建设"⟩
theorem rule_0d54bd2d8dd6_44 (e : Evidence) :
    review check_0d54bd2d8dd6_44 e = .complete ↔ fulfilled check_0d54bd2d8dd6_44 e :=
  complete_iff check_0d54bd2d8dd6_44 e
example : tests check_0d54bd2d8dd6_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第四十八条（节选）　市和区、县（市）人民政府应当按照有关规定组织事故调查组开展事故调查。
依指定依据办理
-/
def check_0d54bd2d8dd6_48 : Rule := ⟨.basis, "市和区、县（市）人民政府", "按照有关规定", "组织事故调查组开展事故调查"⟩
theorem rule_0d54bd2d8dd6_48 (e : Evidence) :
    review check_0d54bd2d8dd6_48 e = .complete ↔ fulfilled check_0d54bd2d8dd6_48 e :=
  complete_iff check_0d54bd2d8dd6_48 e
example : tests check_0d54bd2d8dd6_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第五十一条（节选）　事故发生单位应当及时全面落实事故调查报告提出的整改措施，
及时办理
-/
def check_0d54bd2d8dd6_51 : Rule := ⟨.time, "事故发生单位", "及时", "全面落实事故调查报告提出的整改措施"⟩
theorem rule_0d54bd2d8dd6_51 (e : Evidence) :
    review check_0d54bd2d8dd6_51 e = .complete ↔ fulfilled check_0d54bd2d8dd6_51 e :=
  complete_iff check_0d54bd2d8dd6_51 e
example : tests check_0d54bd2d8dd6_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第二十八条（节选）　市和区、县（市）自然资源、民政等部门应当及时对居家养老服务用房的配置及利用状况、政府提供居家养老服务项目的绩效状况、社会满意度等进行全面监督检查，
及时办理
-/
def check_cc39fc899056_28 : Rule := ⟨.time, "市和区、县（市）自然资源、民政等部门", "及时", "对居家养老服务用房的配置及利用状况、政府提供居家养老服务项目的绩效状况、社会满意度等进行全面监督检查"⟩
theorem rule_cc39fc899056_28 (e : Evidence) :
    review check_cc39fc899056_28 e = .complete ↔ fulfilled check_cc39fc899056_28 e :=
  complete_iff check_cc39fc899056_28 e
example : tests check_cc39fc899056_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第十三条（节选）　工业热力设施发生故障或者事故，工业热力设施维修、养护的责任单位应当立即进行抢修。
立即办理
-/
def check_e37fe7aefd50_13 : Rule := ⟨.time, "工业热力设施发生故障或者事故，工业热力设施维修、养护的责任单位", "立即", "进行抢修"⟩
theorem rule_e37fe7aefd50_13 (e : Evidence) :
    review check_e37fe7aefd50_13 e = .complete ↔ fulfilled check_e37fe7aefd50_13 e :=
  complete_iff check_e37fe7aefd50_13 e
example : tests check_e37fe7aefd50_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第十八条（节选）　全部使用国有资金投资或者以国有资金投资为主的建筑工程应当按照国家有关规定实行施工过程结算。
依指定依据办理
-/
def check_8c80b917b285_18 : Rule := ⟨.basis, "全部使用国有资金投资或者以国有资金投资为主的建筑工程", "按照国家有关规定", "实行施工过程结算"⟩
theorem rule_8c80b917b285_18 (e : Evidence) :
    review check_8c80b917b285_18 e = .complete ↔ fulfilled check_8c80b917b285_18 e :=
  complete_iff check_8c80b917b285_18 e
example : tests check_8c80b917b285_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第二十二条（节选）　对违反劳动用工管理或者劳务管理规定的行为，应当当场纠正或者责令限期改正。
当场办理
-/
def check_8c80b917b285_22 : Rule := ⟨.time, "对违反劳动用工管理或者劳务管理规定的行为，", "当场", "纠正或者责令限期改正"⟩
theorem rule_8c80b917b285_22 (e : Evidence) :
    review check_8c80b917b285_22 e = .complete ↔ fulfilled check_8c80b917b285_22 e :=
  complete_iff check_8c80b917b285_22 e
example : tests check_8c80b917b285_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第十四条（节选）　市和区、县（市）民政部门应当及时向社会公告依法登记的志愿服务组织的名称、住所、服务范围以及设立、变更、注销等信息。
及时办理
-/
def check_f4a13763b3db_14 : Rule := ⟨.time, "市和区、县（市）民政部门", "及时", "向社会公告依法登记的志愿服务组织的名称、住所、服务范围以及设立、变更、注销等信息"⟩
theorem rule_f4a13763b3db_14 (e : Evidence) :
    review check_f4a13763b3db_14 e = .complete ↔ fulfilled check_f4a13763b3db_14 e :=
  complete_iff check_f4a13763b3db_14 e
example : tests check_f4a13763b3db_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第二十五条（节选）　应急、卫生健康等主管部门应当会同有关部门加强对志愿服务组织的指导和规范，
会同办理
-/
def check_f4a13763b3db_25 : Rule := ⟨.joint, "应急、卫生健康等主管部门", "会同有关部门", "加强对志愿服务组织的指导和规范"⟩
theorem rule_f4a13763b3db_25 (e : Evidence) :
    review check_f4a13763b3db_25 e = .complete ↔ fulfilled check_f4a13763b3db_25 e :=
  complete_iff check_f4a13763b3db_25 e
example : tests check_f4a13763b3db_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第四十二条（节选）　市精神文明建设指导机构，市和区、县（市）民政部门应当按照国家有关规定建立注册志愿者星级评定制度，
依指定依据办理
-/
def check_f4a13763b3db_42 : Rule := ⟨.basis, "市精神文明建设指导机构，市和区、县（市）民政部门", "按照国家有关规定", "建立注册志愿者星级评定制度"⟩
theorem rule_f4a13763b3db_42 (e : Evidence) :
    review check_f4a13763b3db_42 e = .complete ↔ fulfilled check_f4a13763b3db_42 e :=
  complete_iff check_f4a13763b3db_42 e
example : tests check_f4a13763b3db_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第十六条（节选）　政务部门应当及时维护和更新所提供的政务数据资源，
及时办理
-/
def check_b0fc2a046ba2_16 : Rule := ⟨.time, "政务部门", "及时", "维护和更新所提供的政务数据资源"⟩
theorem rule_b0fc2a046ba2_16 (e : Evidence) :
    review check_b0fc2a046ba2_16 e = .complete ↔ fulfilled check_b0fc2a046ba2_16 e :=
  complete_iff check_b0fc2a046ba2_16 e
example : tests check_b0fc2a046ba2_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第三十条（节选）　市网信、公安等部门应当会同其他具有网络安全管理职能的部门建立政务数据资源共享、开放的安全管理体系，
会同办理
-/
def check_b0fc2a046ba2_30 : Rule := ⟨.joint, "市网信、公安等部门", "会同其他具有网络安全管理职能的部门", "建立政务数据资源共享、开放的安全管理体系"⟩
theorem rule_b0fc2a046ba2_30 (e : Evidence) :
    review check_b0fc2a046ba2_30 e = .complete ↔ fulfilled check_b0fc2a046ba2_30 e :=
  complete_iff check_b0fc2a046ba2_30 e
example : tests check_b0fc2a046ba2_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第十七条（节选）　市网信、公安等主管部门应当会同其他具有网络安全管理职能的部门建立健全网络安全、数据安全保障体系，
会同办理
-/
def check_290cf068bc0e_17 : Rule := ⟨.joint, "市网信、公安等主管部门", "会同其他具有网络安全管理职能的部门", "建立健全网络安全、数据安全保障体系"⟩
theorem rule_290cf068bc0e_17 (e : Evidence) :
    review check_290cf068bc0e_17 e = .complete ↔ fulfilled check_290cf068bc0e_17 e :=
  complete_iff check_290cf068bc0e_17 e
example : tests check_290cf068bc0e_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第三十四条（节选）　市和区、县（市）精神文明建设工作机构应当会同有关主管部门建立健全文明行为表彰、奖励制度，
会同办理
-/
def check_4d4d502c67ce_34 : Rule := ⟨.joint, "市和区、县（市）精神文明建设工作机构", "会同有关主管部门", "建立健全文明行为表彰、奖励制度"⟩
theorem rule_4d4d502c67ce_34 (e : Evidence) :
    review check_4d4d502c67ce_34 e = .complete ↔ fulfilled check_4d4d502c67ce_34 e :=
  complete_iff check_4d4d502c67ce_34 e
example : tests check_4d4d502c67ce_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第八条（节选）　政府及其有关主管部门应当及时依法处理。
及时办理
-/
def check_ea5a2d1917e1_8 : Rule := ⟨.time, "政府及其有关主管部门", "及时", "依法处理"⟩
theorem rule_ea5a2d1917e1_8 (e : Evidence) :
    review check_ea5a2d1917e1_8 e = .complete ↔ fulfilled check_ea5a2d1917e1_8 e :=
  complete_iff check_ea5a2d1917e1_8 e
example : tests check_ea5a2d1917e1_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第十九条（节选）　对破损、褪变、霉变的档案，应当及时采取修复、补救措施。
及时办理
-/
def check_f70145dd7620_19 : Rule := ⟨.time, "对破损、褪变、霉变的档案，", "及时", "采取修复、补救措施"⟩
theorem rule_f70145dd7620_19 (e : Evidence) :
    review check_f70145dd7620_19 e = .complete ↔ fulfilled check_f70145dd7620_19 e :=
  complete_iff check_f70145dd7620_19 e
example : tests check_f70145dd7620_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第二十五条（节选）　专门档案馆、部门档案馆、企业事业单位的档案馆以及其他档案机构，应当定期向市或者县、区综合档案馆报送档案目录。
周期办理
-/
def check_f70145dd7620_25 : Rule := ⟨.period, "专门档案馆、部门档案馆、企业事业单位的档案馆以及其他档案机构，", "定期", "向市或者县、区综合档案馆报送档案目录"⟩
theorem rule_f70145dd7620_25 (e : Evidence) :
    review check_f70145dd7620_25 e = .complete ↔ fulfilled check_f70145dd7620_25 e :=
  complete_iff check_f70145dd7620_25 e
example : tests check_f70145dd7620_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第十条（节选）　残疾人接受基本康复服务，配置和更换辅助器具，市和区、县（市）人民政府应当按照有关规定给予救助或者补贴。
依指定依据办理
-/
def check_b8507bae058c_10 : Rule := ⟨.basis, "残疾人接受基本康复服务，配置和更换辅助器具，市和区、县（市）人民政府", "按照有关规定", "给予救助或者补贴"⟩
theorem rule_b8507bae058c_10 (e : Evidence) :
    review check_b8507bae058c_10 e = .complete ↔ fulfilled check_b8507bae058c_10 e :=
  complete_iff check_b8507bae058c_10 e
example : tests check_b8507bae058c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第四条（节选）　市建设行政主管部门应当会同市发展和改革、经济、财政、规划、房产、环保等有关部门编制本市民用建筑节能专项规划和年度计划。
会同办理
-/
def check_55810b30d087_4 : Rule := ⟨.joint, "市建设行政主管部门", "会同市发展和改革、经济、财政、规划、房产、环保等有关部门", "编制本市民用建筑节能专项规划和年度计划"⟩
theorem rule_55810b30d087_4 (e : Evidence) :
    review check_55810b30d087_4 e = .complete ↔ fulfilled check_55810b30d087_4 e :=
  complete_iff check_55810b30d087_4 e
example : tests check_55810b30d087_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第十六条（节选）　城区发生强降水时，应当及时对易积水路段开展排水作业，
及时办理
-/
def check_2fdd046dfc54_16 : Rule := ⟨.time, "城区发生强降水时，", "及时", "对易积水路段开展排水作业"⟩
theorem rule_2fdd046dfc54_16 (e : Evidence) :
    review check_2fdd046dfc54_16 e = .complete ↔ fulfilled check_2fdd046dfc54_16 e :=
  complete_iff check_2fdd046dfc54_16 e
example : tests check_2fdd046dfc54_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第二十五条（节选）　建筑物、构筑物、户外广告牌、玻璃幕墙、树木的所有人、管理人或者使用人，应当定期开展防风避险巡查，
周期办理
-/
def check_2fdd046dfc54_25 : Rule := ⟨.period, "建筑物、构筑物、户外广告牌、玻璃幕墙、树木的所有人、管理人或者使用人，", "定期", "开展防风避险巡查"⟩
theorem rule_2fdd046dfc54_25 (e : Evidence) :
    review check_2fdd046dfc54_25 e = .complete ↔ fulfilled check_2fdd046dfc54_25 e :=
  complete_iff check_2fdd046dfc54_25 e
example : tests check_2fdd046dfc54_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第三十三条（节选）　市生态环境主管部门会同市农业农村等主管部门在灌溉期应当定期监测灌溉用水的水质，
周期办理
-/
def check_f52b376657da_33 : Rule := ⟨.period, "市生态环境主管部门会同市农业农村等主管部门在灌溉期", "定期", "监测灌溉用水的水质"⟩
theorem rule_f52b376657da_33 (e : Evidence) :
    review check_f52b376657da_33 e = .complete ↔ fulfilled check_f52b376657da_33 e :=
  complete_iff check_f52b376657da_33 e
example : tests check_f52b376657da_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第十五条（节选）　采取雨水调蓄方式实现雨水年径流总量控制率的建设项目，应当按照国家、省有关规定进行雨水综合利用。
依指定依据办理
-/
def check_a94f6905ce35_15 : Rule := ⟨.basis, "采取雨水调蓄方式实现雨水年径流总量控制率的建设项目，", "按照国家、省有关规定", "进行雨水综合利用"⟩
theorem rule_a94f6905ce35_15 (e : Evidence) :
    review check_a94f6905ce35_15 e = .complete ↔ fulfilled check_a94f6905ce35_15 e :=
  complete_iff check_a94f6905ce35_15 e
example : tests check_a94f6905ce35_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第九条（节选）　政府及其有关部门应当及时依法处理。
及时办理
-/
def check_72b2a6ac4a80_9 : Rule := ⟨.time, "政府及其有关部门", "及时", "依法处理"⟩
theorem rule_72b2a6ac4a80_9 (e : Evidence) :
    review check_72b2a6ac4a80_9 e = .complete ↔ fulfilled check_72b2a6ac4a80_9 e :=
  complete_iff check_72b2a6ac4a80_9 e
example : tests check_72b2a6ac4a80_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第二十六条（节选）　市和区、县（市）城乡建设主管部门应当会同有关部门对燃气供求状况实施监测、预测和预警。
会同办理
-/
def check_0c4013472330_26 : Rule := ⟨.joint, "市和区、县（市）城乡建设主管部门", "会同有关部门", "对燃气供求状况实施监测、预测和预警"⟩
theorem rule_0c4013472330_26 (e : Evidence) :
    review check_0c4013472330_26 e = .complete ↔ fulfilled check_0c4013472330_26 e :=
  complete_iff check_0c4013472330_26 e
example : tests check_0c4013472330_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第三十五条（节选）　市和区、县（市）城乡建设主管部门应当会同有关主管部门制定燃气安全事故应急预案，
会同办理
-/
def check_0c4013472330_35 : Rule := ⟨.joint, "市和区、县（市）城乡建设主管部门", "会同有关主管部门", "制定燃气安全事故应急预案"⟩
theorem rule_0c4013472330_35 (e : Evidence) :
    review check_0c4013472330_35 e = .complete ↔ fulfilled check_0c4013472330_35 e :=
  complete_iff check_0c4013472330_35 e
example : tests check_0c4013472330_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第七条（节选）　排放城市生活垃圾的单位和个人应当按照国家规定缴纳生活垃圾处理费。
依指定依据办理
-/
def check_06c0477e609c_7 : Rule := ⟨.basis, "排放城市生活垃圾的单位和个人", "按照国家规定", "缴纳生活垃圾处理费"⟩
theorem rule_06c0477e609c_7 (e : Evidence) :
    review check_06c0477e609c_7 e = .complete ↔ fulfilled check_06c0477e609c_7 e :=
  complete_iff check_06c0477e609c_7 e
example : tests check_06c0477e609c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第二十九条（节选）　市和区、县（市）环境卫生主管部门应当向社会公布举报和投诉电话、信箱和电子邮件地址，
社会公开
-/
def check_06c0477e609c_29 : Rule := ⟨.publicNotice, "市和区、县（市）环境卫生主管部门", "向社会", "公布举报和投诉电话、信箱和电子邮件地址"⟩
theorem rule_06c0477e609c_29 (e : Evidence) :
    review check_06c0477e609c_29 e = .complete ↔ fulfilled check_06c0477e609c_29 e :=
  complete_iff check_06c0477e609c_29 e
example : tests check_06c0477e609c_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第二十四条（节选）　接到电梯困人报告后，电梯维护保养单位应当及时派出维护保养人员实施救援，
及时办理
-/
def check_14b30ad9922a_24 : Rule := ⟨.time, "接到电梯困人报告后，电梯维护保养单位", "及时", "派出维护保养人员实施救援"⟩
theorem rule_14b30ad9922a_24 (e : Evidence) :
    review check_14b30ad9922a_24 e = .complete ↔ fulfilled check_14b30ad9922a_24 e :=
  complete_iff check_14b30ad9922a_24 e
example : tests check_14b30ad9922a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第二十八条（节选）　电梯检验、检测机构及其检验、检测人员在检验、检测过程中发现电梯存在严重事故隐患时，应当及时告知电梯使用单位，
及时办理
-/
def check_14b30ad9922a_28 : Rule := ⟨.time, "电梯检验、检测机构及其检验、检测人员在检验、检测过程中发现电梯存在严重事故隐患时，", "及时", "告知电梯使用单位"⟩
theorem rule_14b30ad9922a_28 (e : Evidence) :
    review check_14b30ad9922a_28 e = .complete ↔ fulfilled check_14b30ad9922a_28 e :=
  complete_iff check_14b30ad9922a_28 e
example : tests check_14b30ad9922a_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第十八条（节选）　市和区、县（市）知识产权主管部门和知识产权管理部门应当会同司法机关加强知识产权行政保护与司法保护衔接，
会同办理
-/
def check_e39de1ad2ede_18 : Rule := ⟨.joint, "市和区、县（市）知识产权主管部门和知识产权管理部门", "会同司法机关", "加强知识产权行政保护与司法保护衔接"⟩
theorem rule_e39de1ad2ede_18 (e : Evidence) :
    review check_e39de1ad2ede_18 e = .complete ↔ fulfilled check_e39de1ad2ede_18 e :=
  complete_iff check_e39de1ad2ede_18 e
example : tests check_e39de1ad2ede_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第二十条（节选）　市和区、县（市）知识产权主管部门应当会同有关部门加强知识产权领域信用体系建设，
会同办理
-/
def check_e39de1ad2ede_20 : Rule := ⟨.joint, "市和区、县（市）知识产权主管部门", "会同有关部门", "加强知识产权领域信用体系建设"⟩
theorem rule_e39de1ad2ede_20 (e : Evidence) :
    review check_e39de1ad2ede_20 e = .complete ↔ fulfilled check_e39de1ad2ede_20 e :=
  complete_iff check_e39de1ad2ede_20 e
example : tests check_e39de1ad2ede_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第二十五条（节选）　市和区、县（市）知识产权主管部门应当会同有关部门建立优质地理标志培育机制，
会同办理
-/
def check_e39de1ad2ede_25 : Rule := ⟨.joint, "市和区、县（市）知识产权主管部门", "会同有关部门", "建立优质地理标志培育机制"⟩
theorem rule_e39de1ad2ede_25 (e : Evidence) :
    review check_e39de1ad2ede_25 e = .complete ↔ fulfilled check_e39de1ad2ede_25 e :=
  complete_iff check_e39de1ad2ede_25 e
example : tests check_e39de1ad2ede_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第三十条（节选）　市和区、县（市）知识产权主管部门应当会同发展改革、科技、工业和信息化、商务等部门建立健全专利导航机制，
会同办理
-/
def check_e39de1ad2ede_30 : Rule := ⟨.joint, "市和区、县（市）知识产权主管部门", "会同发展改革、科技、工业和信息化、商务等部门", "建立健全专利导航机制"⟩
theorem rule_e39de1ad2ede_30 (e : Evidence) :
    review check_e39de1ad2ede_30 e = .complete ↔ fulfilled check_e39de1ad2ede_30 e :=
  complete_iff check_e39de1ad2ede_30 e
example : tests check_e39de1ad2ede_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第二十九条（节选）　本市失信惩戒措施清单应当及时更新和调整。
及时办理
-/
def check_7964b1f8de6f_29 : Rule := ⟨.time, "本市失信惩戒措施清单", "及时", "更新和调整"⟩
theorem rule_7964b1f8de6f_29 (e : Evidence) :
    review check_7964b1f8de6f_29 e = .complete ↔ fulfilled check_7964b1f8de6f_29 e :=
  complete_iff check_7964b1f8de6f_29 e
example : tests check_7964b1f8de6f_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第十四条（节选）　市和区、县（市）生态环境主管部门应当会同市和区、县（市）农业农村、水务主管部门加强对农田灌溉用水水质的管理，
会同办理
-/
def check_cc8bf1ee6755_14 : Rule := ⟨.joint, "市和区、县（市）生态环境主管部门", "会同市和区、县（市）农业农村、水务主管部门", "加强对农田灌溉用水水质的管理"⟩
theorem rule_cc8bf1ee6755_14 (e : Evidence) :
    review check_cc8bf1ee6755_14 e = .complete ↔ fulfilled check_cc8bf1ee6755_14 e :=
  complete_iff check_cc8bf1ee6755_14 e
example : tests check_cc8bf1ee6755_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第十八条（节选）　农药生产者、销售者和使用者应当及时回收农药包装废弃物；
及时办理
-/
def check_cc8bf1ee6755_18 : Rule := ⟨.time, "农药生产者、销售者和使用者", "及时", "回收农药包装废弃物"⟩
theorem rule_cc8bf1ee6755_18 (e : Evidence) :
    review check_cc8bf1ee6755_18 e = .complete ↔ fulfilled check_cc8bf1ee6755_18 e :=
  complete_iff check_cc8bf1ee6755_18 e
example : tests check_cc8bf1ee6755_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第二十一条（节选）　因发生事故或者其他突然性事件，造成或者可能造成耕地环境污染事故的，当事人必须立即采取措施处理，
立即办理
-/
def check_cc8bf1ee6755_21 : Rule := ⟨.time, "因发生事故或者其他突然性事件，造成或者可能造成耕地环境污染事故的，当事人", "立即", "采取措施处理"⟩
theorem rule_cc8bf1ee6755_21 (e : Evidence) :
    review check_cc8bf1ee6755_21 e = .complete ↔ fulfilled check_cc8bf1ee6755_21 e :=
  complete_iff check_cc8bf1ee6755_21 e
example : tests check_cc8bf1ee6755_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第三十四条（节选）　发生职业病危害事故，市和区、县（市）安全生产监督管理部门应当及时组织用人单位主管部门、公安、卫生部门和工会组织等组成职业病危害事故调查组，
及时办理
-/
def check_2510e7210ace_34 : Rule := ⟨.time, "发生职业病危害事故，市和区、县（市）安全生产监督管理部门", "及时", "组织用人单位主管部门、公安、卫生部门和工会组织等组成职业病危害事故调查组"⟩
theorem rule_2510e7210ace_34 (e : Evidence) :
    review check_2510e7210ace_34 e = .complete ↔ fulfilled check_2510e7210ace_34 e :=
  complete_iff check_2510e7210ace_34 e
example : tests check_2510e7210ace_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第十九条（节选）　防雷装置检测应当每年进行一次。
逐年办理
-/
def check_1a042d6476bf_19 : Rule := ⟨.period, "防雷装置检测", "每年", "进行一次"⟩
theorem rule_1a042d6476bf_19 (e : Evidence) :
    review check_1a042d6476bf_19 e = .complete ↔ fulfilled check_1a042d6476bf_19 e :=
  complete_iff check_1a042d6476bf_19 e
example : tests check_1a042d6476bf_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第二十四条（节选）　发现雷电灾害的单位和个人，应当及时向当地人民政府和气象主管机构报告。
及时办理
-/
def check_1a042d6476bf_24 : Rule := ⟨.time, "发现雷电灾害的单位和个人，", "及时", "向当地人民政府和气象主管机构报告"⟩
theorem rule_1a042d6476bf_24 (e : Evidence) :
    review check_1a042d6476bf_24 e = .complete ↔ fulfilled check_1a042d6476bf_24 e :=
  complete_iff check_1a042d6476bf_24 e
example : tests check_1a042d6476bf_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第二十五条（节选）　市和区、县（市）人民政府接到雷电灾害报告后，应当立即采取措施，
立即办理
-/
def check_1a042d6476bf_25 : Rule := ⟨.time, "市和区、县（市）人民政府接到雷电灾害报告后，", "立即", "采取措施"⟩
theorem rule_1a042d6476bf_25 (e : Evidence) :
    review check_1a042d6476bf_25 e = .complete ↔ fulfilled check_1a042d6476bf_25 e :=
  complete_iff check_1a042d6476bf_25 e
example : tests check_1a042d6476bf_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
