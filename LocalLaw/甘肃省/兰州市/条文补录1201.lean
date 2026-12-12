import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第二十三条（节选）　事故发生后，学校应当立即采取措施救护受伤害学生，
立即办理
-/
def check_96a78d067c72_23 : Rule := ⟨.time, "事故发生后，学校", "立即", "采取措施救护受伤害学生"⟩
theorem rule_96a78d067c72_23 (e : Evidence) :
    review check_96a78d067c72_23 e = .complete ↔ fulfilled check_96a78d067c72_23 e :=
  complete_iff check_96a78d067c72_23 e
example : tests check_96a78d067c72_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第十八条（节选）　养护责任主体变更的，应当及时办理变更手续，
及时办理
-/
def check_452a65d7b3fd_18 : Rule := ⟨.time, "养护责任主体变更的，", "及时", "办理变更手续"⟩
theorem rule_452a65d7b3fd_18 (e : Evidence) :
    review check_452a65d7b3fd_18 e = .complete ↔ fulfilled check_452a65d7b3fd_18 e :=
  complete_iff check_452a65d7b3fd_18 e
example : tests check_452a65d7b3fd_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第十九条（节选）　古梨树遭受有害生物危害、自然损伤或者人为损伤，出现明显的生长衰弱、濒危症状的，养护责任主体应当及时组织抢救、复壮；
及时办理
-/
def check_452a65d7b3fd_19 : Rule := ⟨.time, "古梨树遭受有害生物危害、自然损伤或者人为损伤，出现明显的生长衰弱、濒危症状的，养护责任主体", "及时", "组织抢救、复壮"⟩
theorem rule_452a65d7b3fd_19 (e : Evidence) :
    review check_452a65d7b3fd_19 e = .complete ↔ fulfilled check_452a65d7b3fd_19 e :=
  complete_iff check_452a65d7b3fd_19 e
example : tests check_452a65d7b3fd_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第六条（节选）　市、县（区）供水行政主管部门应当会同相关部门制定公共供水突发事件应急预案，
会同办理
-/
def check_e6bc8387b3b0_6 : Rule := ⟨.joint, "市、县（区）供水行政主管部门", "会同相关部门", "制定公共供水突发事件应急预案"⟩
theorem rule_e6bc8387b3b0_6 (e : Evidence) :
    review check_e6bc8387b3b0_6 e = .complete ↔ fulfilled check_e6bc8387b3b0_6 e :=
  complete_iff check_e6bc8387b3b0_6 e
example : tests check_e6bc8387b3b0_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第二十七条（节选）　建设、施工单位在建设施工过程中造成供水设施设备损坏的，应当及时通知供水企业修复，
及时办理
-/
def check_e6bc8387b3b0_27 : Rule := ⟨.time, "建设、施工单位在建设施工过程中造成供水设施设备损坏的，", "及时", "通知供水企业修复"⟩
theorem rule_e6bc8387b3b0_27 (e : Evidence) :
    review check_e6bc8387b3b0_27 e = .complete ↔ fulfilled check_e6bc8387b3b0_27 e :=
  complete_iff check_e6bc8387b3b0_27 e
example : tests check_e6bc8387b3b0_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第四十五条（节选）　供水企业、二次供水单位应当立即组织人员查明情况，
立即办理
-/
def check_e6bc8387b3b0_45 : Rule := ⟨.time, "供水企业、二次供水单位", "立即", "组织人员查明情况"⟩
theorem rule_e6bc8387b3b0_45 (e : Evidence) :
    review check_e6bc8387b3b0_45 e = .complete ↔ fulfilled check_e6bc8387b3b0_45 e :=
  complete_iff check_e6bc8387b3b0_45 e
example : tests check_e6bc8387b3b0_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第八条（节选）　市住建行政主管部门应当会同有关部门编制供热专项规划，
会同办理
-/
def check_196f303b1151_8 : Rule := ⟨.joint, "市住建行政主管部门", "会同有关部门", "编制供热专项规划"⟩
theorem rule_196f303b1151_8 (e : Evidence) :
    review check_196f303b1151_8 e = .complete ↔ fulfilled check_196f303b1151_8 e :=
  complete_iff check_196f303b1151_8 e
example : tests check_196f303b1151_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第十一条（节选）　县（区）供热用热行政主管部门应当及时将审核结果报备市供热用热管理机构。
及时办理
-/
def check_196f303b1151_11 : Rule := ⟨.time, "县（区）供热用热行政主管部门", "及时", "将审核结果报备市供热用热管理机构"⟩
theorem rule_196f303b1151_11 (e : Evidence) :
    review check_196f303b1151_11 e = .complete ↔ fulfilled check_196f303b1151_11 e :=
  complete_iff check_196f303b1151_11 e
example : tests check_196f303b1151_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第三十四条（节选）　热用户应当每年供热前向供热单位缴清本采暖期的热费；
逐年办理
-/
def check_196f303b1151_34 : Rule := ⟨.period, "热用户", "每年", "供热前向供热单位缴清本采暖期的热费"⟩
theorem rule_196f303b1151_34 (e : Evidence) :
    review check_196f303b1151_34 e = .complete ↔ fulfilled check_196f303b1151_34 e :=
  complete_iff check_196f303b1151_34 e
example : tests check_196f303b1151_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第十六条（节选）　调整情况应当及时向社会公布。
及时办理
-/
def check_f2baaa8d7e87_16 : Rule := ⟨.time, "调整情况", "及时", "向社会公布"⟩
theorem rule_f2baaa8d7e87_16 (e : Evidence) :
    review check_f2baaa8d7e87_16 e = .complete ↔ fulfilled check_f2baaa8d7e87_16 e :=
  complete_iff check_f2baaa8d7e87_16 e
example : tests check_f2baaa8d7e87_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第三十三条（节选）　犬只伤害他人的，养犬人应当立即将受害人送到医疗卫生机构进行诊治，
立即办理
-/
def check_f2baaa8d7e87_33 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送到医疗卫生机构进行诊治"⟩
theorem rule_f2baaa8d7e87_33 (e : Evidence) :
    review check_f2baaa8d7e87_33 e = .complete ↔ fulfilled check_f2baaa8d7e87_33 e :=
  complete_iff check_f2baaa8d7e87_33 e
example : tests check_f2baaa8d7e87_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第六十四条（节选）　市、县（区）民政部门应当会同发展改革、财政、商务、市场监管等部门加强养老服务机构预付费监督管理。
会同办理
-/
def check_e0f019f0edb5_64 : Rule := ⟨.joint, "市、县（区）民政部门", "会同发展改革、财政、商务、市场监管等部门", "加强养老服务机构预付费监督管理"⟩
theorem rule_e0f019f0edb5_64 (e : Evidence) :
    review check_e0f019f0edb5_64 e = .complete ↔ fulfilled check_e0f019f0edb5_64 e :=
  complete_iff check_e0f019f0edb5_64 e
example : tests check_e0f019f0edb5_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十六条（节选）　县（区）南北两山绿化主管部门应当定期向同级林业主管部门通报林权证发放情况。
周期办理
-/
def check_c7b9dc5af577_16 : Rule := ⟨.period, "县（区）南北两山绿化主管部门", "定期", "向同级林业主管部门通报林权证发放情况"⟩
theorem rule_c7b9dc5af577_16 (e : Evidence) :
    review check_c7b9dc5af577_16 e = .complete ↔ fulfilled check_c7b9dc5af577_16 e :=
  complete_iff check_c7b9dc5af577_16 e
example : tests check_c7b9dc5af577_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第二十八条（节选）　城乡规划主管部门应当定期对城乡规划实施情况进行动态评估，
周期办理
-/
def check_63e4f5ba690c_28 : Rule := ⟨.period, "城乡规划主管部门", "定期", "对城乡规划实施情况进行动态评估"⟩
theorem rule_63e4f5ba690c_28 (e : Evidence) :
    review check_63e4f5ba690c_28 e = .complete ↔ fulfilled check_63e4f5ba690c_28 e :=
  complete_iff check_63e4f5ba690c_28 e
example : tests check_63e4f5ba690c_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第四十五条（节选）　建设单位或者个人向城乡规划主管部门申请规划许可，应当如实提交有关材料，
如实提供
-/
def check_63e4f5ba690c_45 : Rule := ⟨.truthful, "建设单位或者个人向城乡规划主管部门申请规划许可，", "如实", "提交有关材料"⟩
theorem rule_63e4f5ba690c_45 (e : Evidence) :
    review check_63e4f5ba690c_45 e = .complete ↔ fulfilled check_63e4f5ba690c_45 e :=
  complete_iff check_63e4f5ba690c_45 e
example : tests check_63e4f5ba690c_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第五十一条（节选）　建设单位或者个人应当按照建设工程规划许可证或者乡村建设规划许可证的规定组织放线。
依指定依据办理
-/
def check_63e4f5ba690c_51 : Rule := ⟨.basis, "建设单位或者个人", "按照建设工程规划许可证或者乡村建设规划许可证的规定", "组织放线"⟩
theorem rule_63e4f5ba690c_51 (e : Evidence) :
    review check_63e4f5ba690c_51 e = .complete ↔ fulfilled check_63e4f5ba690c_51 e :=
  complete_iff check_63e4f5ba690c_51 e
example : tests check_63e4f5ba690c_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第六十四条（节选）　居民委员会、村民委员会、物业服务企业发现本区域内违法建设行为的，应当及时向城乡规划主管部门、市人民政府确定的有关执法部门或者机构、乡镇人民政府、街道办事处报告，
及时办理
-/
def check_63e4f5ba690c_64 : Rule := ⟨.time, "居民委员会、村民委员会、物业服务企业发现本区域内违法建设行为的，", "及时", "向城乡规划主管部门、市人民政府确定的有关执法部门或者机构、乡镇人民政府、街道办事处报告"⟩
theorem rule_63e4f5ba690c_64 (e : Evidence) :
    review check_63e4f5ba690c_64 e = .complete ↔ fulfilled check_63e4f5ba690c_64 e :=
  complete_iff check_63e4f5ba690c_64 e
example : tests check_63e4f5ba690c_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第七十三条（节选）　市、县城乡规划执法部门作出限期拆除违法建设的决定后，建设单位和个人在规定期限内拒不拆除的，城乡规划执法部门应当及时报告本级人民政府，
及时办理
-/
def check_63e4f5ba690c_73 : Rule := ⟨.time, "市、县城乡规划执法部门作出限期拆除违法建设的决定后，建设单位和个人在规定期限内拒不拆除的，城乡规划执法部门", "及时", "报告本级人民政府"⟩
theorem rule_63e4f5ba690c_73 (e : Evidence) :
    review check_63e4f5ba690c_73 e = .complete ↔ fulfilled check_63e4f5ba690c_73 e :=
  complete_iff check_63e4f5ba690c_73 e
example : tests check_63e4f5ba690c_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第三十八条（节选）　市、县（区）公安机关应当会同交通运输、规划、建设等部门根据道路条件、交通状况，
会同办理
-/
def check_22902c37acd9_38 : Rule := ⟨.joint, "市、县（区）公安机关", "会同交通运输、规划、建设等部门", "根据道路条件、交通状况"⟩
theorem rule_22902c37acd9_38 (e : Evidence) :
    review check_22902c37acd9_38 e = .complete ↔ fulfilled check_22902c37acd9_38 e :=
  complete_iff check_22902c37acd9_38 e
example : tests check_22902c37acd9_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第三十三条（节选）　应当及时排查治理雨污混接管道、清疏堵塞的排水管网，
及时办理
-/
def check_8329ec8dcfcf_33 : Rule := ⟨.time, "", "及时", "排查治理雨污混接管道、清疏堵塞的排水管网"⟩
theorem rule_8329ec8dcfcf_33 (e : Evidence) :
    review check_8329ec8dcfcf_33 e = .complete ↔ fulfilled check_8329ec8dcfcf_33 e :=
  complete_iff check_8329ec8dcfcf_33 e
example : tests check_8329ec8dcfcf_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第十四条（节选）　出现破旧、污损，或者存在安全隐患、失去使用价值的，设置者或者管理者应当及时维修、更新或者拆除。
及时办理
-/
def check_1fa8fa7fea79_14 : Rule := ⟨.time, "出现破旧、污损，或者存在安全隐患、失去使用价值的，设置者或者管理者", "及时", "维修、更新或者拆除"⟩
theorem rule_1fa8fa7fea79_14 (e : Evidence) :
    review check_1fa8fa7fea79_14 e = .complete ↔ fulfilled check_1fa8fa7fea79_14 e :=
  complete_iff check_1fa8fa7fea79_14 e
example : tests check_1fa8fa7fea79_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第二十条（节选）　产生城市生活垃圾的单位和个人，应当按照市人民政府确定的生活垃圾处理费收费标准和有关规定缴纳城市生活垃圾处理费。
依指定依据办理
-/
def check_1fa8fa7fea79_20 : Rule := ⟨.basis, "产生城市生活垃圾的单位和个人，", "按照市人民政府确定的生活垃圾处理费收费标准和有关规定", "缴纳城市生活垃圾处理费"⟩
theorem rule_1fa8fa7fea79_20 (e : Evidence) :
    review check_1fa8fa7fea79_20 e = .complete ↔ fulfilled check_1fa8fa7fea79_20 e :=
  complete_iff check_1fa8fa7fea79_20 e
example : tests check_1fa8fa7fea79_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十三条（节选）　发现不合理用水和浪费水的问题，应当及时整治改进。
及时办理
-/
def check_56c3efcd5cb8_13 : Rule := ⟨.time, "发现不合理用水和浪费水的问题，", "及时", "整治改进"⟩
theorem rule_56c3efcd5cb8_13 (e : Evidence) :
    review check_56c3efcd5cb8_13 e = .complete ↔ fulfilled check_56c3efcd5cb8_13 e :=
  complete_iff check_56c3efcd5cb8_13 e
example : tests check_56c3efcd5cb8_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十四条（节选）　发生故障和事故，应当及时修复和处理。
及时办理
-/
def check_56c3efcd5cb8_14 : Rule := ⟨.time, "发生故障和事故，", "及时", "修复和处理"⟩
theorem rule_56c3efcd5cb8_14 (e : Evidence) :
    review check_56c3efcd5cb8_14 e = .complete ↔ fulfilled check_56c3efcd5cb8_14 e :=
  complete_iff check_56c3efcd5cb8_14 e
example : tests check_56c3efcd5cb8_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第六条（节选）　市、县（区）人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告大气环境状况和环境保护目标完成情况，
逐年办理
-/
def check_50618bb65177_6 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告大气环境状况和环境保护目标完成情况"⟩
theorem rule_50618bb65177_6 (e : Evidence) :
    review check_50618bb65177_6 e = .complete ↔ fulfilled check_50618bb65177_6 e :=
  complete_iff check_50618bb65177_6 e
example : tests check_50618bb65177_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第十三条（节选）　市、县（区）人民政府应当按照国家规定对保护和改善大气环境有显著成绩的单位和个人给予表彰和奖励。
依指定依据办理
-/
def check_50618bb65177_13 : Rule := ⟨.basis, "市、县（区）人民政府", "按照国家规定", "对保护和改善大气环境有显著成绩的单位和个人给予表彰和奖励"⟩
theorem rule_50618bb65177_13 (e : Evidence) :
    review check_50618bb65177_13 e = .complete ↔ fulfilled check_50618bb65177_13 e :=
  complete_iff check_50618bb65177_13 e
example : tests check_50618bb65177_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第十七条（节选）　实行排污许可管理的企业事业单位和其他生产经营者，应当按照国家规定向市生态环境主管部门申请核发排污许可证，
依指定依据办理
-/
def check_50618bb65177_17 : Rule := ⟨.basis, "实行排污许可管理的企业事业单位和其他生产经营者，", "按照国家规定", "向市生态环境主管部门申请核发排污许可证"⟩
theorem rule_50618bb65177_17 (e : Evidence) :
    review check_50618bb65177_17 e = .complete ↔ fulfilled check_50618bb65177_17 e :=
  complete_iff check_50618bb65177_17 e
example : tests check_50618bb65177_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第二十二条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_50618bb65177_22 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_50618bb65177_22 (e : Evidence) :
    review check_50618bb65177_22 e = .complete ↔ fulfilled check_50618bb65177_22 e :=
  complete_iff check_50618bb65177_22 e
example : tests check_50618bb65177_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四十三条（节选）　从事畜禽养殖和屠宰的单位和个人应当及时对污水、畜禽粪便和动物尸体等进行收集、贮存、清运和无害化处理，
及时办理
-/
def check_50618bb65177_43 : Rule := ⟨.time, "从事畜禽养殖和屠宰的单位和个人", "及时", "对污水、畜禽粪便和动物尸体等进行收集、贮存、清运和无害化处理"⟩
theorem rule_50618bb65177_43 (e : Evidence) :
    review check_50618bb65177_43 e = .complete ↔ fulfilled check_50618bb65177_43 e :=
  complete_iff check_50618bb65177_43 e
example : tests check_50618bb65177_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第五十八条（节选）　市生态环境主管部门应当会同气象等有关部门建立重污染天气预警和会商机制，
会同办理
-/
def check_50618bb65177_58 : Rule := ⟨.joint, "市生态环境主管部门", "会同气象等有关部门", "建立重污染天气预警和会商机制"⟩
theorem rule_50618bb65177_58 (e : Evidence) :
    review check_50618bb65177_58 e = .complete ↔ fulfilled check_50618bb65177_58 e :=
  complete_iff check_50618bb65177_58 e
example : tests check_50618bb65177_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第四十五条（节选）　市、县（区）人民政府应当定期组织交通运输、公安、市场监管、网信等相关主管部门，
周期办理
-/
def check_b5f79c8eeb78_45 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "组织交通运输、公安、市场监管、网信等相关主管部门"⟩
theorem rule_b5f79c8eeb78_45 (e : Evidence) :
    review check_b5f79c8eeb78_45 e = .complete ↔ fulfilled check_b5f79c8eeb78_45 e :=
  complete_iff check_b5f79c8eeb78_45 e
example : tests check_b5f79c8eeb78_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第二十八条（节选）　因管线突发故障需要紧急挖掘城市道路，不能事先办理审批手续的，应当立即告知市政设施行政主管部门和公安机关交通管理部门，
立即办理
-/
def check_2d08586e9de8_28 : Rule := ⟨.time, "因管线突发故障需要紧急挖掘城市道路，不能事先办理审批手续的，", "立即", "告知市政设施行政主管部门和公安机关交通管理部门"⟩
theorem rule_2d08586e9de8_28 (e : Evidence) :
    review check_2d08586e9de8_28 e = .complete ↔ fulfilled check_2d08586e9de8_28 e :=
  complete_iff check_2d08586e9de8_28 e
example : tests check_2d08586e9de8_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十一条（节选）　排水户向城镇排水设施排放污水，应当按照相关规定申请领取排水许可证，
依指定依据办理
-/
def check_2d08586e9de8_41 : Rule := ⟨.basis, "排水户向城镇排水设施排放污水，", "按照相关规定", "申请领取排水许可证"⟩
theorem rule_2d08586e9de8_41 (e : Evidence) :
    review check_2d08586e9de8_41 e = .complete ↔ fulfilled check_2d08586e9de8_41 e :=
  complete_iff check_2d08586e9de8_41 e
example : tests check_2d08586e9de8_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第十三条（节选）　机动车和非道路移动机械所有人或者使用人以及机动车维修单位应当及时对车辆进行维修保养，
及时办理
-/
def check_cb1297de6897_13 : Rule := ⟨.time, "机动车和非道路移动机械所有人或者使用人以及机动车维修单位", "及时", "对车辆进行维修保养"⟩
theorem rule_cb1297de6897_13 (e : Evidence) :
    review check_cb1297de6897_13 e = .complete ↔ fulfilled check_cb1297de6897_13 e :=
  complete_iff check_cb1297de6897_13 e
example : tests check_cb1297de6897_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第二十三条（节选）　市生态环境主管部门、机构应当会同交通运输、市场监管、住建、农业农村等部门加强对非道路移动机械的大气污染防治的监督管理，
会同办理
-/
def check_cb1297de6897_23 : Rule := ⟨.joint, "市生态环境主管部门、机构", "会同交通运输、市场监管、住建、农业农村等部门", "加强对非道路移动机械的大气污染防治的监督管理"⟩
theorem rule_cb1297de6897_23 (e : Evidence) :
    review check_cb1297de6897_23 e = .complete ↔ fulfilled check_cb1297de6897_23 e :=
  complete_iff check_cb1297de6897_23 e
example : tests check_cb1297de6897_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第二十八条（节选）　发生燃气事故，燃气经营者应当及时组织抢修，
及时办理
-/
def check_5e104a6dae02_28 : Rule := ⟨.time, "发生燃气事故，燃气经营者", "及时", "组织抢修"⟩
theorem rule_5e104a6dae02_28 (e : Evidence) :
    review check_5e104a6dae02_28 e = .complete ↔ fulfilled check_5e104a6dae02_28 e :=
  complete_iff check_5e104a6dae02_28 e
example : tests check_5e104a6dae02_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第九条（节选）　爱卫会实行成员单位分工负责制，各成员单位应当按照各自职责分工做好爱国卫生工作。
依指定依据办理
-/
def check_8633607682b5_9 : Rule := ⟨.basis, "爱卫会实行成员单位分工负责制，各成员单位", "按照各自职责分工", "做好爱国卫生工作"⟩
theorem rule_8633607682b5_9 (e : Evidence) :
    review check_8633607682b5_9 e = .complete ↔ fulfilled check_8633607682b5_9 e :=
  complete_iff check_8633607682b5_9 e
example : tests check_8633607682b5_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第三十六条（节选）　市、县（区）疾病预防控制机构应当定期进行病媒生物密度监测，
周期办理
-/
def check_8633607682b5_36 : Rule := ⟨.period, "市、县（区）疾病预防控制机构", "定期", "进行病媒生物密度监测"⟩
theorem rule_8633607682b5_36 (e : Evidence) :
    review check_8633607682b5_36 e = .complete ↔ fulfilled check_8633607682b5_36 e :=
  complete_iff check_8633607682b5_36 e
example : tests check_8633607682b5_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第四十六条（节选）　市、县（区）爱卫办应当定期向社会公布爱国卫生工作监督考核结果，
周期办理
-/
def check_8633607682b5_46 : Rule := ⟨.period, "市、县（区）爱卫办", "定期", "向社会公布爱国卫生工作监督考核结果"⟩
theorem rule_8633607682b5_46 (e : Evidence) :
    review check_8633607682b5_46 e = .complete ↔ fulfilled check_8633607682b5_46 e :=
  complete_iff check_8633607682b5_46 e
example : tests check_8633607682b5_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第二十一条（节选）　业主委员会应当每年向业主大会报告收支情况。
逐年办理
-/
def check_1688784fbd3c_21 : Rule := ⟨.period, "业主委员会", "每年", "向业主大会报告收支情况"⟩
theorem rule_1688784fbd3c_21 (e : Evidence) :
    review check_1688784fbd3c_21 e = .complete ↔ fulfilled check_1688784fbd3c_21 e :=
  complete_iff check_1688784fbd3c_21 e
example : tests check_1688784fbd3c_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第二十九条（节选）　科技类场馆、专业科学技术普及机构应当免费向社会开放。
免费办理
-/
def check_7e245bdd920b_29 : Rule := ⟨.free, "科技类场馆、专业科学技术普及机构", "免费", "向社会开放"⟩
theorem rule_7e245bdd920b_29 (e : Evidence) :
    review check_7e245bdd920b_29 e = .complete ↔ fulfilled check_7e245bdd920b_29 e :=
  complete_iff check_7e245bdd920b_29 e
example : tests check_7e245bdd920b_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第六条（节选）　有关部门接到举报后应当及时进行核实、处理和答复，
及时办理
-/
def check_4f5ac9f18c67_6 : Rule := ⟨.time, "有关部门接到举报后", "及时", "进行核实、处理和答复"⟩
theorem rule_4f5ac9f18c67_6 (e : Evidence) :
    review check_4f5ac9f18c67_6 e = .complete ↔ fulfilled check_4f5ac9f18c67_6 e :=
  complete_iff check_4f5ac9f18c67_6 e
example : tests check_4f5ac9f18c67_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第十八条（节选）　养护疏浚工程结束后，设置的临时码头应当及时予以拆除。
及时办理
-/
def check_4f5ac9f18c67_18 : Rule := ⟨.time, "养护疏浚工程结束后，设置的临时码头", "及时", "予以拆除"⟩
theorem rule_4f5ac9f18c67_18 (e : Evidence) :
    review check_4f5ac9f18c67_18 e = .complete ↔ fulfilled check_4f5ac9f18c67_18 e :=
  complete_iff check_4f5ac9f18c67_18 e
example : tests check_4f5ac9f18c67_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二十四条（节选）　通航水域的沉船和有碍航行安全的沉物，其所有人或者经营人应当及时向市交通运输主管部门报告，
及时办理
-/
def check_4f5ac9f18c67_24 : Rule := ⟨.time, "通航水域的沉船和有碍航行安全的沉物，其所有人或者经营人", "及时", "向市交通运输主管部门报告"⟩
theorem rule_4f5ac9f18c67_24 (e : Evidence) :
    review check_4f5ac9f18c67_24 e = .complete ↔ fulfilled check_4f5ac9f18c67_24 e :=
  complete_iff check_4f5ac9f18c67_24 e
example : tests check_4f5ac9f18c67_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第十五条（节选）　药品经营企业和使用单位应当定期对库存药品进行检查，
周期办理
-/
def check_42fd2c4c8f83_15 : Rule := ⟨.period, "药品经营企业和使用单位", "定期", "对库存药品进行检查"⟩
theorem rule_42fd2c4c8f83_15 (e : Evidence) :
    review check_42fd2c4c8f83_15 e = .complete ↔ fulfilled check_42fd2c4c8f83_15 e :=
  complete_iff check_42fd2c4c8f83_15 e
example : tests check_42fd2c4c8f83_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第三十四条（节选）　市药监部门应当定期在本部门网站公布外埠药品和医疗器械生产、经营企业在本市设立办事机构的基本情况。
周期办理
-/
def check_42fd2c4c8f83_34 : Rule := ⟨.period, "市药监部门", "定期", "在本部门网站公布外埠药品和医疗器械生产、经营企业在本市设立办事机构的基本情况"⟩
theorem rule_42fd2c4c8f83_34 (e : Evidence) :
    review check_42fd2c4c8f83_34 e = .complete ↔ fulfilled check_42fd2c4c8f83_34 e :=
  complete_iff check_42fd2c4c8f83_34 e
example : tests check_42fd2c4c8f83_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第三十九条（节选）　药品和医疗器械经营企业和使用单位发现可能与用药、用械有关的严重不良反应，必须及时向市、县（区）药监部门报告。
及时办理
-/
def check_42fd2c4c8f83_39 : Rule := ⟨.time, "药品和医疗器械经营企业和使用单位发现可能与用药、用械有关的严重不良反应，", "及时", "向市、县（区）药监部门报告"⟩
theorem rule_42fd2c4c8f83_39 (e : Evidence) :
    review check_42fd2c4c8f83_39 e = .complete ↔ fulfilled check_42fd2c4c8f83_39 e :=
  complete_iff check_42fd2c4c8f83_39 e
example : tests check_42fd2c4c8f83_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第四十条（节选）　药品和医疗器械经营企业和使用单位发现其经营、使用的药品和医疗器械存在安全隐患，应当立即停止销售、使用，
立即办理
-/
def check_42fd2c4c8f83_40 : Rule := ⟨.time, "药品和医疗器械经营企业和使用单位发现其经营、使用的药品和医疗器械存在安全隐患，", "立即", "停止销售、使用"⟩
theorem rule_42fd2c4c8f83_40 (e : Evidence) :
    review check_42fd2c4c8f83_40 e = .complete ↔ fulfilled check_42fd2c4c8f83_40 e :=
  complete_iff check_42fd2c4c8f83_40 e
example : tests check_42fd2c4c8f83_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第三十二条（节选）　轨道交通运营单位应当定期向市交通运输主管部门报送运行情况和统计数据。
周期办理
-/
def check_2472ad7ec116_32 : Rule := ⟨.period, "轨道交通运营单位", "定期", "向市交通运输主管部门报送运行情况和统计数据"⟩
theorem rule_2472ad7ec116_32 (e : Evidence) :
    review check_2472ad7ec116_32 e = .complete ↔ fulfilled check_2472ad7ec116_32 e :=
  complete_iff check_2472ad7ec116_32 e
example : tests check_2472ad7ec116_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第五十三条（节选）　因节假日、大型群众活动等原因造成客流量上升的，轨道交通运营单位应当及时增加运力，
及时办理
-/
def check_2472ad7ec116_53 : Rule := ⟨.time, "因节假日、大型群众活动等原因造成客流量上升的，轨道交通运营单位", "及时", "增加运力"⟩
theorem rule_2472ad7ec116_53 (e : Evidence) :
    review check_2472ad7ec116_53 e = .complete ↔ fulfilled check_2472ad7ec116_53 e :=
  complete_iff check_2472ad7ec116_53 e
example : tests check_2472ad7ec116_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第五十四条（节选）　轨道交通建设或者运营发生突发事件，轨道交通建设或者运营单位应当立即启动本单位的应急具体预案，
立即办理
-/
def check_2472ad7ec116_54 : Rule := ⟨.time, "轨道交通建设或者运营发生突发事件，轨道交通建设或者运营单位", "立即", "启动本单位的应急具体预案"⟩
theorem rule_2472ad7ec116_54 (e : Evidence) :
    review check_2472ad7ec116_54 e = .complete ↔ fulfilled check_2472ad7ec116_54 e :=
  complete_iff check_2472ad7ec116_54 e
example : tests check_2472ad7ec116_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第二十一条（节选）　公安机关交通管理部门对交通安全技术监控设备记录的道路交通违法行为，应当及时审核并录入道路交通违法信息管理系统，
及时办理
-/
def check_8e6dd975685d_21 : Rule := ⟨.time, "公安机关交通管理部门对交通安全技术监控设备记录的道路交通违法行为，", "及时", "审核并录入道路交通违法信息管理系统"⟩
theorem rule_8e6dd975685d_21 (e : Evidence) :
    review check_8e6dd975685d_21 e = .complete ↔ fulfilled check_8e6dd975685d_21 e :=
  complete_iff check_8e6dd975685d_21 e
example : tests check_8e6dd975685d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第十条（节选）　市、县（区）人民政府文化和旅游主管部门应当会同有关部门开展黄河文化研究，
会同办理
-/
def check_e5b7f3e671d2_10 : Rule := ⟨.joint, "市、县（区）人民政府文化和旅游主管部门", "会同有关部门", "开展黄河文化研究"⟩
theorem rule_e5b7f3e671d2_10 (e : Evidence) :
    review check_e5b7f3e671d2_10 e = .complete ↔ fulfilled check_e5b7f3e671d2_10 e :=
  complete_iff check_e5b7f3e671d2_10 e
example : tests check_e5b7f3e671d2_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第五十一条（节选）　市、县（区）人民政府文化和旅游主管部门应当会同有关部门依照法律法规和国家规定对本行政区域内黄河文化保护工作实施监督检查，
会同办理
-/
def check_e5b7f3e671d2_51 : Rule := ⟨.joint, "市、县（区）人民政府文化和旅游主管部门", "会同有关部门", "依照法律法规和国家规定对本行政区域内黄河文化保护工作实施监督检查"⟩
theorem rule_e5b7f3e671d2_51 (e : Evidence) :
    review check_e5b7f3e671d2_51 e = .complete ↔ fulfilled check_e5b7f3e671d2_51 e :=
  complete_iff check_e5b7f3e671d2_51 e
example : tests check_e5b7f3e671d2_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第二十一条（节选）　市、县（区）文化和旅游主管部门应当会同大景区管理机构开展黄河文化研究，
会同办理
-/
def check_02bf2fd9aeaf_21 : Rule := ⟨.joint, "市、县（区）文化和旅游主管部门", "会同大景区管理机构", "开展黄河文化研究"⟩
theorem rule_02bf2fd9aeaf_21 (e : Evidence) :
    review check_02bf2fd9aeaf_21 e = .complete ↔ fulfilled check_02bf2fd9aeaf_21 e :=
  complete_iff check_02bf2fd9aeaf_21 e
example : tests check_02bf2fd9aeaf_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第三十八条（节选）　市文化和旅游主管部门应当会同有关部门加强大景区内旅游翻译规范化建设，
会同办理
-/
def check_02bf2fd9aeaf_38 : Rule := ⟨.joint, "市文化和旅游主管部门", "会同有关部门", "加强大景区内旅游翻译规范化建设"⟩
theorem rule_02bf2fd9aeaf_38 (e : Evidence) :
    review check_02bf2fd9aeaf_38 e = .complete ↔ fulfilled check_02bf2fd9aeaf_38 e :=
  complete_iff check_02bf2fd9aeaf_38 e
example : tests check_02bf2fd9aeaf_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十七条（节选）　市、县（区）人民政府人社部门应当会同教育、工信、国资、商务等部门组织开展兰州牛肉拉面产业链人才补贴性职业技能培训，
会同办理
-/
def check_738d7c8bed5c_37 : Rule := ⟨.joint, "市、县（区）人民政府人社部门", "会同教育、工信、国资、商务等部门", "组织开展兰州牛肉拉面产业链人才补贴性职业技能培训"⟩
theorem rule_738d7c8bed5c_37 (e : Evidence) :
    review check_738d7c8bed5c_37 e = .complete ↔ fulfilled check_738d7c8bed5c_37 e :=
  complete_iff check_738d7c8bed5c_37 e
example : tests check_738d7c8bed5c_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第十二条（节选）　开发区扩大管理范围或者调整区位，应当按照国家级经济技术开发区的有关规定报请审批。
依指定依据办理
-/
def check_b0d80e4bd7f5_12 : Rule := ⟨.basis, "开发区扩大管理范围或者调整区位，", "按照国家级经济技术开发区的有关规定", "报请审批"⟩
theorem rule_b0d80e4bd7f5_12 (e : Evidence) :
    review check_b0d80e4bd7f5_12 e = .complete ↔ fulfilled check_b0d80e4bd7f5_12 e :=
  complete_iff check_b0d80e4bd7f5_12 e
example : tests check_b0d80e4bd7f5_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
