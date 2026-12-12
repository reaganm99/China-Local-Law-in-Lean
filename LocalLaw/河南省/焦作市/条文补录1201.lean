import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第三十三条（节选）　学校发现教职工患有精神性疾病、传染性疾病或者其他可能影响学生身心健康的疾病，应当及时采取离岗治疗等必要处置措施。
及时办理
-/
def check_f3cca04da104_33 : Rule := ⟨.time, "学校发现教职工患有精神性疾病、传染性疾病或者其他可能影响学生身心健康的疾病，", "及时", "采取离岗治疗等必要处置措施"⟩
theorem rule_f3cca04da104_33 (e : Evidence) :
    review check_f3cca04da104_33 e = .complete ↔ fulfilled check_f3cca04da104_33 e :=
  complete_iff check_f3cca04da104_33 e
example : tests check_f3cca04da104_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第二十七条（节选）　配套中小学校、幼儿园的建设方案，开发建设单位应当书面征求教育主管部门意见。
书面方式
-/
def check_ac034c418a84_27 : Rule := ⟨.written, "配套中小学校、幼儿园的建设方案，开发建设单位", "书面", "征求教育主管部门意见"⟩
theorem rule_ac034c418a84_27 (e : Evidence) :
    review check_ac034c418a84_27 e = .complete ↔ fulfilled check_ac034c418a84_27 e :=
  complete_iff check_ac034c418a84_27 e
example : tests check_ac034c418a84_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第七条（节选）　市、县（市、区）文化和旅游主管部门应当会同有关部门建立旅游项目库，
会同办理
-/
def check_0c77b42616b3_7 : Rule := ⟨.joint, "市、县（市、区）文化和旅游主管部门", "会同有关部门", "建立旅游项目库"⟩
theorem rule_0c77b42616b3_7 (e : Evidence) :
    review check_0c77b42616b3_7 e = .complete ↔ fulfilled check_0c77b42616b3_7 e :=
  complete_iff check_0c77b42616b3_7 e
example : tests check_0c77b42616b3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第十九条（节选）　交通运输、公安、自然资源和规划、市场监管、卫生健康、应急、气象、通信等有关部门应当及时向智慧旅游综合服务平台提供共享信息，
及时办理
-/
def check_0c77b42616b3_19 : Rule := ⟨.time, "交通运输、公安、自然资源和规划、市场监管、卫生健康、应急、气象、通信等有关部门", "及时", "向智慧旅游综合服务平台提供共享信息"⟩
theorem rule_0c77b42616b3_19 (e : Evidence) :
    review check_0c77b42616b3_19 e = .complete ↔ fulfilled check_0c77b42616b3_19 e :=
  complete_iff check_0c77b42616b3_19 e
example : tests check_0c77b42616b3_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五十一条（节选）　市、县（市、区）文化和旅游主管部门应当会同城市管理、交通运输、公安、外事等部门按照相关标准完善旅游指示标识。
会同办理
-/
def check_0c77b42616b3_51 : Rule := ⟨.joint, "市、县（市、区）文化和旅游主管部门", "会同城市管理、交通运输、公安、外事等部门", "按照相关标准完善旅游指示标识"⟩
theorem rule_0c77b42616b3_51 (e : Evidence) :
    review check_0c77b42616b3_51 e = .complete ↔ fulfilled check_0c77b42616b3_51 e :=
  complete_iff check_0c77b42616b3_51 e
example : tests check_0c77b42616b3_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五十二条（节选）　火车站、客运站、景区、饭店等应当根据有关规定建设和维护无障碍设施，
依指定依据办理
-/
def check_0c77b42616b3_52 : Rule := ⟨.basis, "火车站、客运站、景区、饭店等", "根据有关规定", "建设和维护无障碍设施"⟩
theorem rule_0c77b42616b3_52 (e : Evidence) :
    review check_0c77b42616b3_52 e = .complete ↔ fulfilled check_0c77b42616b3_52 e :=
  complete_iff check_0c77b42616b3_52 e
example : tests check_0c77b42616b3_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第二十四条（节选）　市、县（市）、区人民政府人力资源社会保障部门应当会同民政、教育部门建立健全养老服务人才培养、使用、评价和激励机制，
会同办理
-/
def check_fcbba564cc12_24 : Rule := ⟨.joint, "市、县（市）、区人民政府人力资源社会保障部门", "会同民政、教育部门", "建立健全养老服务人才培养、使用、评价和激励机制"⟩
theorem rule_fcbba564cc12_24 (e : Evidence) :
    review check_fcbba564cc12_24 e = .complete ↔ fulfilled check_fcbba564cc12_24 e :=
  complete_iff check_fcbba564cc12_24 e
example : tests check_fcbba564cc12_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第十一条（节选）　负责农村公路日常养护的单位或者个人应当定期巡查交通安全设施运行情况，
周期办理
-/
def check_80e786fd73f1_11 : Rule := ⟨.period, "负责农村公路日常养护的单位或者个人", "定期", "巡查交通安全设施运行情况"⟩
theorem rule_80e786fd73f1_11 (e : Evidence) :
    review check_80e786fd73f1_11 e = .complete ↔ fulfilled check_80e786fd73f1_11 e :=
  complete_iff check_80e786fd73f1_11 e
example : tests check_80e786fd73f1_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十八条（节选）　市、相关县（市）、区人民政府应当定期向同级人民代表大会及其常务委员会报告北山生态环境保护工作情况。
周期办理
-/
def check_1083206f7556_38 : Rule := ⟨.period, "市、相关县（市）、区人民政府", "定期", "向同级人民代表大会及其常务委员会报告北山生态环境保护工作情况"⟩
theorem rule_1083206f7556_38 (e : Evidence) :
    review check_1083206f7556_38 e = .complete ↔ fulfilled check_1083206f7556_38 e :=
  complete_iff check_1083206f7556_38 e
example : tests check_1083206f7556_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第九条（节选）　自然资源和规划等有关部门应当及时受理投诉、举报，
及时办理
-/
def check_ad3f4c51018f_9 : Rule := ⟨.time, "自然资源和规划等有关部门", "及时", "受理投诉、举报"⟩
theorem rule_ad3f4c51018f_9 (e : Evidence) :
    review check_ad3f4c51018f_9 e = .complete ↔ fulfilled check_ad3f4c51018f_9 e :=
  complete_iff check_ad3f4c51018f_9 e
example : tests check_ad3f4c51018f_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第四十五条（节选）　常务委员会第一次审议地方性法规案后，常务委员会法制工作机构应当及时将地方性法规草案，
及时办理
-/
def check_2171a2ca3155_45 : Rule := ⟨.time, "常务委员会第一次审议地方性法规案后，常务委员会法制工作机构", "及时", "将地方性法规草案"⟩
theorem rule_2171a2ca3155_45 (e : Evidence) :
    review check_2171a2ca3155_45 e = .complete ↔ fulfilled check_2171a2ca3155_45 e :=
  complete_iff check_2171a2ca3155_45 e
example : tests check_2171a2ca3155_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十一条（节选）　地方性法规应当及时在市人民代表大会常务委员会公报和焦作人大网以及在全市范围内发行的报纸上刊载。
及时办理
-/
def check_2171a2ca3155_51 : Rule := ⟨.time, "地方性法规", "及时", "在市人民代表大会常务委员会公报和焦作人大网以及在全市范围内发行的报纸上刊载"⟩
theorem rule_2171a2ca3155_51 (e : Evidence) :
    review check_2171a2ca3155_51 e = .complete ↔ fulfilled check_2171a2ca3155_51 e :=
  complete_iff check_2171a2ca3155_51 e
example : tests check_2171a2ca3155_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第十五条（节选）　竣工后，应当及时拆除临时设施、清理现场，
及时办理
-/
def check_207f9aafe634_15 : Rule := ⟨.time, "竣工后，", "及时", "拆除临时设施、清理现场"⟩
theorem rule_207f9aafe634_15 (e : Evidence) :
    review check_207f9aafe634_15 e = .complete ↔ fulfilled check_207f9aafe634_15 e :=
  complete_iff check_207f9aafe634_15 e
example : tests check_207f9aafe634_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第十七条（节选）　井盖、沟盖出现缺失、破损或者移位的，产权单位或者管理维护单位在发现或者接报后，应当立即设置警示标志、护栏等安全防护设施，
立即办理
-/
def check_207f9aafe634_17 : Rule := ⟨.time, "井盖、沟盖出现缺失、破损或者移位的，产权单位或者管理维护单位在发现或者接报后，", "立即", "设置警示标志、护栏等安全防护设施"⟩
theorem rule_207f9aafe634_17 (e : Evidence) :
    review check_207f9aafe634_17 e = .complete ↔ fulfilled check_207f9aafe634_17 e :=
  complete_iff check_207f9aafe634_17 e
example : tests check_207f9aafe634_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第二十九条（节选）　无法避让的，相关单位在施工前应当会同城市绿化行政主管部门确定保护措施。
会同办理
-/
def check_49d37d16ddd2_29 : Rule := ⟨.joint, "无法避让的，相关单位在施工前", "会同城市绿化行政主管部门", "确定保护措施"⟩
theorem rule_49d37d16ddd2_29 (e : Evidence) :
    review check_49d37d16ddd2_29 e = .complete ↔ fulfilled check_49d37d16ddd2_29 e :=
  complete_iff check_49d37d16ddd2_29 e
example : tests check_49d37d16ddd2_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第二十八条（节选）　可回收物、有害垃圾应当定期定点分类收集、运输，
周期办理
-/
def check_a155eacb85eb_28 : Rule := ⟨.period, "可回收物、有害垃圾", "定期", "定点分类收集、运输"⟩
theorem rule_a155eacb85eb_28 (e : Evidence) :
    review check_a155eacb85eb_28 e = .complete ↔ fulfilled check_a155eacb85eb_28 e :=
  complete_iff check_a155eacb85eb_28 e
example : tests check_a155eacb85eb_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第四十七条（节选）　因突发性事件等原因，生活垃圾收集、运输、处理单位无法正常作业的，环境卫生主管部门应当立即启动应急预案，
立即办理
-/
def check_a155eacb85eb_47 : Rule := ⟨.time, "因突发性事件等原因，生活垃圾收集、运输、处理单位无法正常作业的，环境卫生主管部门", "立即", "启动应急预案"⟩
theorem rule_a155eacb85eb_47 (e : Evidence) :
    review check_a155eacb85eb_47 e = .complete ↔ fulfilled check_a155eacb85eb_47 e :=
  complete_iff check_a155eacb85eb_47 e
example : tests check_a155eacb85eb_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第四十八条（节选）　环境卫生主管部门应当向社会公开选聘生活垃圾分类管理社会监督员，
社会公开
-/
def check_a155eacb85eb_48 : Rule := ⟨.publicNotice, "环境卫生主管部门", "向社会", "公开选聘生活垃圾分类管理社会监督员"⟩
theorem rule_a155eacb85eb_48 (e : Evidence) :
    review check_a155eacb85eb_48 e = .complete ↔ fulfilled check_a155eacb85eb_48 e :=
  complete_iff check_a155eacb85eb_48 e
example : tests check_a155eacb85eb_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
