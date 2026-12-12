import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照有关规定对在农村人居环境治理中做出显著成绩的单位和个人给予奖励。
依指定依据办理
-/
def check_9ba7285563b9_10 : Rule := ⟨.basis, "市、县（市、区）人民政府", "按照有关规定", "对在农村人居环境治理中做出显著成绩的单位和个人给予奖励"⟩
theorem rule_9ba7285563b9_10 (e : Evidence) :
    review check_9ba7285563b9_10 e = .complete ↔ fulfilled check_9ba7285563b9_10 e :=
  complete_iff check_9ba7285563b9_10 e
example : tests check_9ba7285563b9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十一条（节选）　市、县（市、区）人民政府农业农村主管部门应当会同有关部门编制农村人居环境治理规划，
会同办理
-/
def check_9ba7285563b9_11 : Rule := ⟨.joint, "市、县（市、区）人民政府农业农村主管部门", "会同有关部门", "编制农村人居环境治理规划"⟩
theorem rule_9ba7285563b9_11 (e : Evidence) :
    review check_9ba7285563b9_11 e = .complete ↔ fulfilled check_9ba7285563b9_11 e :=
  complete_iff check_9ba7285563b9_11 e
example : tests check_9ba7285563b9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十七条（节选）　从事畜禽养殖应当及时收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物，
及时办理
-/
def check_9ba7285563b9_37 : Rule := ⟨.time, "从事畜禽养殖", "及时", "收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物"⟩
theorem rule_9ba7285563b9_37 (e : Evidence) :
    review check_9ba7285563b9_37 e = .complete ↔ fulfilled check_9ba7285563b9_37 e :=
  complete_iff check_9ba7285563b9_37 e
example : tests check_9ba7285563b9_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第二十一条（节选）　县（市、区）人民政府交通运输部门及公安交管部门应当定期排查、及时完善农村道路交通安全设施。
周期办理
-/
def check_76077ec60450_21 : Rule := ⟨.period, "县（市、区）人民政府交通运输部门及公安交管部门", "定期", "排查、及时完善农村道路交通安全设施"⟩
theorem rule_76077ec60450_21 (e : Evidence) :
    review check_76077ec60450_21 e = .complete ↔ fulfilled check_76077ec60450_21 e :=
  complete_iff check_76077ec60450_21 e
example : tests check_76077ec60450_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第三十七条（节选）　城市供热设施发生故障需要紧急抢修时，热生产企业或者热经营企业应当立即组织抢险抢修，
立即办理
-/
def check_940757cafb8c_37 : Rule := ⟨.time, "城市供热设施发生故障需要紧急抢修时，热生产企业或者热经营企业", "立即", "组织抢险抢修"⟩
theorem rule_940757cafb8c_37 (e : Evidence) :
    review check_940757cafb8c_37 e = .complete ↔ fulfilled check_940757cafb8c_37 e :=
  complete_iff check_940757cafb8c_37 e
example : tests check_940757cafb8c_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第三十九条（节选）　市人民政府、经济技术开发区、哈达山生态农业旅游示范区、石油化学工业循环经济园区管委会应当按照国家、省有关规定组织有关部门制定供热突发事件应急预案，
依指定依据办理
-/
def check_940757cafb8c_39 : Rule := ⟨.basis, "市人民政府、经济技术开发区、哈达山生态农业旅游示范区、石油化学工业循环经济园区管委会", "按照国家、省有关规定", "组织有关部门制定供热突发事件应急预案"⟩
theorem rule_940757cafb8c_39 (e : Evidence) :
    review check_940757cafb8c_39 e = .complete ↔ fulfilled check_940757cafb8c_39 e :=
  complete_iff check_940757cafb8c_39 e
example : tests check_940757cafb8c_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十八条（节选）　拆除和新建、改建、扩建工程需要临时占用道路的，建设单位在开工前应当按照有关规定办理施工占道手续。
依指定依据办理
-/
def check_aa906319a45d_18 : Rule := ⟨.basis, "拆除和新建、改建、扩建工程需要临时占用道路的，建设单位在开工前", "按照有关规定", "办理施工占道手续"⟩
theorem rule_aa906319a45d_18 (e : Evidence) :
    review check_aa906319a45d_18 e = .complete ↔ fulfilled check_aa906319a45d_18 e :=
  complete_iff check_aa906319a45d_18 e
example : tests check_aa906319a45d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第二十八条（节选）　城市市容和环境卫生行政主管部门接到破坏城市市容和环境卫生行为举报的,应当及时调查处理，
及时办理
-/
def check_aa906319a45d_28 : Rule := ⟨.time, "城市市容和环境卫生行政主管部门接到破坏城市市容和环境卫生行为举报的,", "及时", "调查处理"⟩
theorem rule_aa906319a45d_28 (e : Evidence) :
    review check_aa906319a45d_28 e = .complete ↔ fulfilled check_aa906319a45d_28 e :=
  complete_iff check_aa906319a45d_28 e
example : tests check_aa906319a45d_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第六条（节选）　城市中的单位和个人，应当依照国家有关规定履行城市绿化建设、保护、管理义务。
依指定依据办理
-/
def check_30543a89d603_6 : Rule := ⟨.basis, "城市中的单位和个人，", "依照国家有关规定", "履行城市绿化建设、保护、管理义务"⟩
theorem rule_30543a89d603_6 (e : Evidence) :
    review check_30543a89d603_6 e = .complete ↔ fulfilled check_30543a89d603_6 e :=
  complete_iff check_30543a89d603_6 e
example : tests check_30543a89d603_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第八条（节选）　市、县（市）人民政府城市绿化主管部门应当定期组织城市绿化专业技术人员参加各类专业培训，
周期办理
-/
def check_30543a89d603_8 : Rule := ⟨.period, "市、县（市）人民政府城市绿化主管部门", "定期", "组织城市绿化专业技术人员参加各类专业培训"⟩
theorem rule_30543a89d603_8 (e : Evidence) :
    review check_30543a89d603_8 e = .complete ↔ fulfilled check_30543a89d603_8 e :=
  complete_iff check_30543a89d603_8 e
example : tests check_30543a89d603_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第十八条（节选）　对现场紧急救护中做出突出贡献的公民，应当按照国家和省有关规定予以表彰、奖励。
依指定依据办理
-/
def check_6158e2e1cca6_18 : Rule := ⟨.basis, "对现场紧急救护中做出突出贡献的公民，", "按照国家和省有关规定", "予以表彰、奖励"⟩
theorem rule_6158e2e1cca6_18 (e : Evidence) :
    review check_6158e2e1cca6_18 e = .complete ↔ fulfilled check_6158e2e1cca6_18 e :=
  complete_iff check_6158e2e1cca6_18 e
example : tests check_6158e2e1cca6_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第二十五条（节选）　市、县（市、区）精神文明建设指导委员会办公室应当会同有关部门制定实行不文明行为记录制度办法，
会同办理
-/
def check_6158e2e1cca6_25 : Rule := ⟨.joint, "市、县（市、区）精神文明建设指导委员会办公室", "会同有关部门", "制定实行不文明行为记录制度办法"⟩
theorem rule_6158e2e1cca6_25 (e : Evidence) :
    review check_6158e2e1cca6_25 e = .complete ↔ fulfilled check_6158e2e1cca6_25 e :=
  complete_iff check_6158e2e1cca6_25 e
example : tests check_6158e2e1cca6_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第三十条（节选）　各单位应当定期将爱国卫生目标管理责任制落实情况向辖区爱卫会报告。
周期办理
-/
def check_a3af22f897c6_30 : Rule := ⟨.period, "各单位", "定期", "将爱国卫生目标管理责任制落实情况向辖区爱卫会报告"⟩
theorem rule_a3af22f897c6_30 (e : Evidence) :
    review check_a3af22f897c6_30 e = .complete ↔ fulfilled check_a3af22f897c6_30 e :=
  complete_iff check_a3af22f897c6_30 e
example : tests check_a3af22f897c6_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第三十二条（节选）　市、县（市、区）爱卫会应当及时向社会公布爱国卫生工作监督考核结果，
及时办理
-/
def check_a3af22f897c6_32 : Rule := ⟨.time, "市、县（市、区）爱卫会", "及时", "向社会公布爱国卫生工作监督考核结果"⟩
theorem rule_a3af22f897c6_32 (e : Evidence) :
    review check_a3af22f897c6_32 e = .complete ↔ fulfilled check_a3af22f897c6_32 e :=
  complete_iff check_a3af22f897c6_32 e
example : tests check_a3af22f897c6_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第十一条（节选）　市、县（市、区）城市管理主管部门应当会同有关部门根据生活垃圾分类专项规划，
会同办理
-/
def check_ce6447a3e0bb_11 : Rule := ⟨.joint, "市、县（市、区）城市管理主管部门", "会同有关部门", "根据生活垃圾分类专项规划"⟩
theorem rule_ce6447a3e0bb_11 (e : Evidence) :
    review check_ce6447a3e0bb_11 e = .complete ↔ fulfilled check_ce6447a3e0bb_11 e :=
  complete_iff check_ce6447a3e0bb_11 e
example : tests check_ce6447a3e0bb_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第二十五条（节选）　市、县（市、区）人民政府城市管理主管部门应当会同有关部门建立生活垃圾分类收集、分类运输、分类处理的监督管理机制，
会同办理
-/
def check_ce6447a3e0bb_25 : Rule := ⟨.joint, "市、县（市、区）人民政府城市管理主管部门", "会同有关部门", "建立生活垃圾分类收集、分类运输、分类处理的监督管理机制"⟩
theorem rule_ce6447a3e0bb_25 (e : Evidence) :
    review check_ce6447a3e0bb_25 e = .complete ↔ fulfilled check_ce6447a3e0bb_25 e :=
  complete_iff check_ce6447a3e0bb_25 e
example : tests check_ce6447a3e0bb_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第二十六条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_ce6447a3e0bb_26 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_ce6447a3e0bb_26 (e : Evidence) :
    review check_ce6447a3e0bb_26 e = .complete ↔ fulfilled check_ce6447a3e0bb_26 e :=
  complete_iff check_ce6447a3e0bb_26 e
example : tests check_ce6447a3e0bb_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第三十条（节选）　市、县（市、区）城市管理主管部门应当向社会公布举报和投诉电话、信箱和电子邮件地址，
社会公开
-/
def check_ce6447a3e0bb_30 : Rule := ⟨.publicNotice, "市、县（市、区）城市管理主管部门", "向社会", "公布举报和投诉电话、信箱和电子邮件地址"⟩
theorem rule_ce6447a3e0bb_30 (e : Evidence) :
    review check_ce6447a3e0bb_30 e = .complete ↔ fulfilled check_ce6447a3e0bb_30 e :=
  complete_iff check_ce6447a3e0bb_30 e
example : tests check_ce6447a3e0bb_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第十九条（节选）　市、县（市、区）人民政府应当及时公布集中式饮用水水源的经营管理单位及保护区范围。
及时办理
-/
def check_b01c60b5529a_19 : Rule := ⟨.time, "市、县（市、区）人民政府", "及时", "公布集中式饮用水水源的经营管理单位及保护区范围"⟩
theorem rule_b01c60b5529a_19 (e : Evidence) :
    review check_b01c60b5529a_19 e = .complete ↔ fulfilled check_b01c60b5529a_19 e :=
  complete_iff check_b01c60b5529a_19 e
example : tests check_b01c60b5529a_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当每年向同级人民代表大会常务委员会报告饮用水水源保护工作情况。
逐年办理
-/
def check_b01c60b5529a_41 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "向同级人民代表大会常务委员会报告饮用水水源保护工作情况"⟩
theorem rule_b01c60b5529a_41 (e : Evidence) :
    review check_b01c60b5529a_41 e = .complete ↔ fulfilled check_b01c60b5529a_41 e :=
  complete_iff check_b01c60b5529a_41 e
example : tests check_b01c60b5529a_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
