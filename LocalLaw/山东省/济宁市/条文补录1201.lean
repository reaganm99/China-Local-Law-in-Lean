import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十八条（节选）　因自然灾害、事故灾难或者公共卫生事件等突发事件造成各类市场主体普遍性生产经营困难的，市、县（市、区）人民政府应当及时实施保障经济稳定和推动经济发展的扶持政策，
及时办理
-/
def check_51c0390a6eaf_28 : Rule := ⟨.time, "因自然灾害、事故灾难或者公共卫生事件等突发事件造成各类市场主体普遍性生产经营困难的，市、县（市、区）人民政府", "及时", "实施保障经济稳定和推动经济发展的扶持政策"⟩
theorem rule_51c0390a6eaf_28 (e : Evidence) :
    review check_51c0390a6eaf_28 e = .complete ↔ fulfilled check_51c0390a6eaf_28 e :=
  complete_iff check_51c0390a6eaf_28 e
example : tests check_51c0390a6eaf_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第四十二条（节选）　市、县（市、区）人民政府及其有关部门应当及时修改或者废止与法律、法规或者经济社会发展需要不一致的地方政府规章、行政规范性文件，
及时办理
-/
def check_51c0390a6eaf_42 : Rule := ⟨.time, "市、县（市、区）人民政府及其有关部门", "及时", "修改或者废止与法律、法规或者经济社会发展需要不一致的地方政府规章、行政规范性文件"⟩
theorem rule_51c0390a6eaf_42 (e : Evidence) :
    review check_51c0390a6eaf_42 e = .complete ↔ fulfilled check_51c0390a6eaf_42 e :=
  complete_iff check_51c0390a6eaf_42 e
example : tests check_51c0390a6eaf_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第二十二条（节选）　对疑似患有狂犬病的犬只，养犬人应当立即采取隔离等控制措施，
立即办理
-/
def check_1d38b14489e8_22 : Rule := ⟨.time, "对疑似患有狂犬病的犬只，养犬人", "立即", "采取隔离等控制措施"⟩
theorem rule_1d38b14489e8_22 (e : Evidence) :
    review check_1d38b14489e8_22 e = .complete ↔ fulfilled check_1d38b14489e8_22 e :=
  complete_iff check_1d38b14489e8_22 e
example : tests check_1d38b14489e8_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第三十一条（节选）　在一般管理区，公安机关应当定期开展养犬统计工作，
周期办理
-/
def check_1d38b14489e8_31 : Rule := ⟨.period, "在一般管理区，公安机关", "定期", "开展养犬统计工作"⟩
theorem rule_1d38b14489e8_31 (e : Evidence) :
    review check_1d38b14489e8_31 e = .complete ↔ fulfilled check_1d38b14489e8_31 e :=
  complete_iff check_1d38b14489e8_31 e
example : tests check_1d38b14489e8_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第八条（节选）　新闻媒体应当及时对破坏城市绿化的行为进行舆论监督。
及时办理
-/
def check_ff61b9dc1ac9_8 : Rule := ⟨.time, "新闻媒体", "及时", "对破坏城市绿化的行为进行舆论监督"⟩
theorem rule_ff61b9dc1ac9_8 (e : Evidence) :
    review check_ff61b9dc1ac9_8 e = .complete ↔ fulfilled check_ff61b9dc1ac9_8 e :=
  complete_iff check_ff61b9dc1ac9_8 e
example : tests check_ff61b9dc1ac9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第三十条（节选）　建设项目用地范围内有树木的，房屋征收、自然资源行政主管部门在房屋征收和国有建设用地使用权收回、供应前，应当书面告知城市绿化行政主管部门，
书面方式
-/
def check_ff61b9dc1ac9_30 : Rule := ⟨.written, "建设项目用地范围内有树木的，房屋征收、自然资源行政主管部门在房屋征收和国有建设用地使用权收回、供应前，", "书面", "告知城市绿化行政主管部门"⟩
theorem rule_ff61b9dc1ac9_30 (e : Evidence) :
    review check_ff61b9dc1ac9_30 e = .complete ↔ fulfilled check_ff61b9dc1ac9_30 e :=
  complete_iff check_ff61b9dc1ac9_30 e
example : tests check_ff61b9dc1ac9_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第三十五条（节选）　城市绿地内遮挡交通标志、交通信号灯、路灯等影响交通安全的树木，城市绿地养护管理责任人应当及时进行修剪。
及时办理
-/
def check_ff61b9dc1ac9_35 : Rule := ⟨.time, "城市绿地内遮挡交通标志、交通信号灯、路灯等影响交通安全的树木，城市绿地养护管理责任人", "及时", "进行修剪"⟩
theorem rule_ff61b9dc1ac9_35 (e : Evidence) :
    review check_ff61b9dc1ac9_35 e = .complete ↔ fulfilled check_ff61b9dc1ac9_35 e :=
  complete_iff check_ff61b9dc1ac9_35 e
example : tests check_ff61b9dc1ac9_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第十九条（节选）　博物馆、图书馆和其他收藏文物的单位应当按照国家有关规定配备防火、防盗、防自然损坏的设施，
依指定依据办理
-/
def check_7ab21dc29727_19 : Rule := ⟨.basis, "博物馆、图书馆和其他收藏文物的单位", "按照国家有关规定", "配备防火、防盗、防自然损坏的设施"⟩
theorem rule_7ab21dc29727_19 (e : Evidence) :
    review check_7ab21dc29727_19 e = .complete ↔ fulfilled check_7ab21dc29727_19 e :=
  complete_iff check_7ab21dc29727_19 e
example : tests check_7ab21dc29727_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第六条（节选）　市、县（市、区）人民政府应当每年向本级人民代表大会常务委员会报告水环境保护工作、河湖长制落实情况、重大水环境事件处理情况等。
逐年办理
-/
def check_037a28b8c8f0_6 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "向本级人民代表大会常务委员会报告水环境保护工作、河湖长制落实情况、重大水环境事件处理情况等"⟩
theorem rule_037a28b8c8f0_6 (e : Evidence) :
    review check_037a28b8c8f0_6 e = .complete ↔ fulfilled check_037a28b8c8f0_6 e :=
  complete_iff check_037a28b8c8f0_6 e
example : tests check_037a28b8c8f0_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第八条（节选）　生态环境主管部门应当及时向同级河长制办公室报告水质超标情况并排查原因、明确措施，
及时办理
-/
def check_037a28b8c8f0_8 : Rule := ⟨.time, "生态环境主管部门", "及时", "向同级河长制办公室报告水质超标情况并排查原因、明确措施"⟩
theorem rule_037a28b8c8f0_8 (e : Evidence) :
    review check_037a28b8c8f0_8 e = .complete ↔ fulfilled check_037a28b8c8f0_8 e :=
  complete_iff check_037a28b8c8f0_8 e
example : tests check_037a28b8c8f0_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十二条（节选）　建立南四湖水位预警机制，在南四湖水位临近生态水位时，城乡水务主管部门应当及时向本级人民政府和上级主管部门报告，
及时办理
-/
def check_037a28b8c8f0_42 : Rule := ⟨.time, "建立南四湖水位预警机制，在南四湖水位临近生态水位时，城乡水务主管部门", "及时", "向本级人民政府和上级主管部门报告"⟩
theorem rule_037a28b8c8f0_42 (e : Evidence) :
    review check_037a28b8c8f0_42 e = .complete ↔ fulfilled check_037a28b8c8f0_42 e :=
  complete_iff check_037a28b8c8f0_42 e
example : tests check_037a28b8c8f0_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第六条（节选）　对在泗河保护管理工作中做出突出贡献的单位和个人，各级人民政府应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_e4bb4907277a_6 : Rule := ⟨.basis, "对在泗河保护管理工作中做出突出贡献的单位和个人，各级人民政府", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_e4bb4907277a_6 (e : Evidence) :
    review check_e4bb4907277a_6 e = .complete ↔ fulfilled check_e4bb4907277a_6 e :=
  complete_iff check_e4bb4907277a_6 e
example : tests check_e4bb4907277a_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第四十六条（节选）　物业所在地的县（市、区）物业主管部门应当会同街道办事处、乡镇人民政府加强对物业服务交接工作的指导、协助和监督。
会同办理
-/
def check_c8b7975faa86_46 : Rule := ⟨.joint, "物业所在地的县（市、区）物业主管部门", "会同街道办事处、乡镇人民政府", "加强对物业服务交接工作的指导、协助和监督"⟩
theorem rule_c8b7975faa86_46 (e : Evidence) :
    review check_c8b7975faa86_46 e = .complete ↔ fulfilled check_c8b7975faa86_46 e :=
  complete_iff check_c8b7975faa86_46 e
example : tests check_c8b7975faa86_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十八条（节选）　维护保养单位认为存在严重安全隐患，无维修价值或者达到安全技术规范规定的报废条件的，物业服务人应当及时将相关情况向业主公告，
及时办理
-/
def check_c8b7975faa86_58 : Rule := ⟨.time, "维护保养单位认为存在严重安全隐患，无维修价值或者达到安全技术规范规定的报废条件的，物业服务人", "及时", "将相关情况向业主公告"⟩
theorem rule_c8b7975faa86_58 (e : Evidence) :
    review check_c8b7975faa86_58 e = .complete ↔ fulfilled check_c8b7975faa86_58 e :=
  complete_iff check_c8b7975faa86_58 e
example : tests check_c8b7975faa86_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第三十条（节选）　发生电梯事故的，电梯使用单位应当立即启动应急专项预案，
立即办理
-/
def check_a42c22527636_30 : Rule := ⟨.time, "发生电梯事故的，电梯使用单位", "立即", "启动应急专项预案"⟩
theorem rule_a42c22527636_30 (e : Evidence) :
    review check_a42c22527636_30 e = .complete ↔ fulfilled check_a42c22527636_30 e :=
  complete_iff check_a42c22527636_30 e
example : tests check_a42c22527636_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第三十一条（节选）　接到电梯事故报告后，特种设备安全监督管理部门应当立即赶赴现场，
立即办理
-/
def check_a42c22527636_31 : Rule := ⟨.time, "接到电梯事故报告后，特种设备安全监督管理部门", "立即", "赶赴现场"⟩
theorem rule_a42c22527636_31 (e : Evidence) :
    review check_a42c22527636_31 e = .complete ↔ fulfilled check_a42c22527636_31 e :=
  complete_iff check_a42c22527636_31 e
example : tests check_a42c22527636_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第二十三条（节选）　供水单位应当定期将用水计划执行情况报水行政主管部门。
周期办理
-/
def check_3cd031aac6db_23 : Rule := ⟨.period, "供水单位", "定期", "将用水计划执行情况报水行政主管部门"⟩
theorem rule_3cd031aac6db_23 (e : Evidence) :
    review check_3cd031aac6db_23 e = .complete ↔ fulfilled check_3cd031aac6db_23 e :=
  complete_iff check_3cd031aac6db_23 e
example : tests check_3cd031aac6db_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
