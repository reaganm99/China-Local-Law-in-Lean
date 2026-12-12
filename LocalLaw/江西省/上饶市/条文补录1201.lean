import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第二十九条（节选）　对历史建筑散落构件，县级人民政府住房和城乡建设主管部门应当会同文物主管部门组织专家评估其历史、文化、科学和艺术价值。
会同办理
-/
def check_1df13cb0f7ea_29 : Rule := ⟨.joint, "对历史建筑散落构件，县级人民政府住房和城乡建设主管部门", "会同文物主管部门", "组织专家评估其历史、文化、科学和艺术价值"⟩
theorem rule_1df13cb0f7ea_29 (e : Evidence) :
    review check_1df13cb0f7ea_29 e = .complete ↔ fulfilled check_1df13cb0f7ea_29 e :=
  complete_iff check_1df13cb0f7ea_29 e
example : tests check_1df13cb0f7ea_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第二十三条（节选）　对噪声敏感建筑物集中区域的社会生活噪声扰民行为，基层群众性自治组织、业主委员会、物业服务人应当及时劝阻、调解；
及时办理
-/
def check_8a2ee72a6d2a_23 : Rule := ⟨.time, "对噪声敏感建筑物集中区域的社会生活噪声扰民行为，基层群众性自治组织、业主委员会、物业服务人", "及时", "劝阻、调解"⟩
theorem rule_8a2ee72a6d2a_23 (e : Evidence) :
    review check_8a2ee72a6d2a_23 e = .complete ↔ fulfilled check_8a2ee72a6d2a_23 e :=
  complete_iff check_8a2ee72a6d2a_23 e
example : tests check_8a2ee72a6d2a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第二十三条（节选）　供水、供电、供气、通信、有线电视和公共交通等地下管线产权、管理单位应当及时向地下管线综合管理机构提交本单位的地下管线信息。
及时办理
-/
def check_b173d151d448_23 : Rule := ⟨.time, "供水、供电、供气、通信、有线电视和公共交通等地下管线产权、管理单位", "及时", "向地下管线综合管理机构提交本单位的地下管线信息"⟩
theorem rule_b173d151d448_23 (e : Evidence) :
    review check_b173d151d448_23 e = .complete ↔ fulfilled check_b173d151d448_23 e :=
  complete_iff check_b173d151d448_23 e
example : tests check_b173d151d448_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第十二条（节选）　国有弋阳腔院团应当定期组织弋阳腔从业人员参加专业深造、进修或者培训，
周期办理
-/
def check_40f0c8934f18_12 : Rule := ⟨.period, "国有弋阳腔院团", "定期", "组织弋阳腔从业人员参加专业深造、进修或者培训"⟩
theorem rule_40f0c8934f18_12 (e : Evidence) :
    review check_40f0c8934f18_12 e = .complete ↔ fulfilled check_40f0c8934f18_12 e :=
  complete_iff check_40f0c8934f18_12 e
example : tests check_40f0c8934f18_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当定期开展燃气法律、法规宣传教育，
周期办理
-/
def check_b5f1390bb0a3_7 : Rule := ⟨.period, "市、县（市、区）人民政府及其有关部门", "定期", "开展燃气法律、法规宣传教育"⟩
theorem rule_b5f1390bb0a3_7 (e : Evidence) :
    review check_b5f1390bb0a3_7 e = .complete ↔ fulfilled check_b5f1390bb0a3_7 e :=
  complete_iff check_b5f1390bb0a3_7 e
example : tests check_b5f1390bb0a3_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第十七条（节选）　管道燃气经营者对停止运行、报废的燃气管道应当及时进行处置，
及时办理
-/
def check_b5f1390bb0a3_17 : Rule := ⟨.time, "管道燃气经营者对停止运行、报废的燃气管道", "及时", "进行处置"⟩
theorem rule_b5f1390bb0a3_17 (e : Evidence) :
    review check_b5f1390bb0a3_17 e = .complete ↔ fulfilled check_b5f1390bb0a3_17 e :=
  complete_iff check_b5f1390bb0a3_17 e
example : tests check_b5f1390bb0a3_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第二十三条（节选）　市、县（市、区）人民政府城市管理部门应当会同有关部门制定燃气安全事故应急预案，
会同办理
-/
def check_b5f1390bb0a3_23 : Rule := ⟨.joint, "市、县（市、区）人民政府城市管理部门", "会同有关部门", "制定燃气安全事故应急预案"⟩
theorem rule_b5f1390bb0a3_23 (e : Evidence) :
    review check_b5f1390bb0a3_23 e = .complete ↔ fulfilled check_b5f1390bb0a3_23 e :=
  complete_iff check_b5f1390bb0a3_23 e
example : tests check_b5f1390bb0a3_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第二十四条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营者，
立即办理
-/
def check_b5f1390bb0a3_24 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营者"⟩
theorem rule_b5f1390bb0a3_24 (e : Evidence) :
    review check_b5f1390bb0a3_24 e = .complete ↔ fulfilled check_b5f1390bb0a3_24 e :=
  complete_iff check_b5f1390bb0a3_24 e
example : tests check_b5f1390bb0a3_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第六十二条（节选）　在国家、本省制定相应的法律、行政法规或者地方性法规后，本市法规与其相抵触的，应当及时进行修改或者废止。
及时办理
-/
def check_fd807b6b9127_62 : Rule := ⟨.time, "在国家、本省制定相应的法律、行政法规或者地方性法规后，本市法规与其相抵触的，", "及时", "进行修改或者废止"⟩
theorem rule_fd807b6b9127_62 (e : Evidence) :
    review check_fd807b6b9127_62 e = .complete ↔ fulfilled check_fd807b6b9127_62 e :=
  complete_iff check_fd807b6b9127_62 e
example : tests check_fd807b6b9127_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第十条（节选）　消费者购买电动自行车、残疾人机动轮椅车时，销售者应当书面告知消费者其所购买的车辆可否在本市登记。
书面方式
-/
def check_5d7f81370d13_10 : Rule := ⟨.written, "消费者购买电动自行车、残疾人机动轮椅车时，销售者", "书面", "告知消费者其所购买的车辆可否在本市登记"⟩
theorem rule_5d7f81370d13_10 (e : Evidence) :
    review check_5d7f81370d13_10 e = .complete ↔ fulfilled check_5d7f81370d13_10 e :=
  complete_iff check_5d7f81370d13_10 e
example : tests check_5d7f81370d13_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第三十七条（节选）　遇有严重影响道路交通安全的自然灾害、恶劣天气和交通事故等突发事件，公安机关交通管理部门决定实行道路交通管制的，应当及时通过广播、电视、网站、手机短信等渠道发布信息，
及时办理
-/
def check_5d7f81370d13_37 : Rule := ⟨.time, "遇有严重影响道路交通安全的自然灾害、恶劣天气和交通事故等突发事件，公安机关交通管理部门决定实行道路交通管制的，", "及时", "通过广播、电视、网站、手机短信等渠道发布信息"⟩
theorem rule_5d7f81370d13_37 (e : Evidence) :
    review check_5d7f81370d13_37 e = .complete ↔ fulfilled check_5d7f81370d13_37 e :=
  complete_iff check_5d7f81370d13_37 e
example : tests check_5d7f81370d13_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当定期组织交通运输、城市管理、公安机关交通管理、公路等部门和机构对辖区内道路交通安全隐患进行排查，
周期办理
-/
def check_5d7f81370d13_39 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "组织交通运输、城市管理、公安机关交通管理、公路等部门和机构对辖区内道路交通安全隐患进行排查"⟩
theorem rule_5d7f81370d13_39 (e : Evidence) :
    review check_5d7f81370d13_39 e = .complete ↔ fulfilled check_5d7f81370d13_39 e :=
  complete_iff check_5d7f81370d13_39 e
example : tests check_5d7f81370d13_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第四十条（节选）　在道路上发生致人员死亡交通事故的，事故发生地人民政府在接到报告后，应当及时派员到达现场，
及时办理
-/
def check_5d7f81370d13_40 : Rule := ⟨.time, "在道路上发生致人员死亡交通事故的，事故发生地人民政府在接到报告后，", "及时", "派员到达现场"⟩
theorem rule_5d7f81370d13_40 (e : Evidence) :
    review check_5d7f81370d13_40 e = .complete ↔ fulfilled check_5d7f81370d13_40 e :=
  complete_iff check_5d7f81370d13_40 e
example : tests check_5d7f81370d13_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第四十九条（节选）　交通技术监控设备应当定期维护、保养、检测，
周期办理
-/
def check_5d7f81370d13_49 : Rule := ⟨.period, "交通技术监控设备", "定期", "维护、保养、检测"⟩
theorem rule_5d7f81370d13_49 (e : Evidence) :
    review check_5d7f81370d13_49 e = .complete ↔ fulfilled check_5d7f81370d13_49 e :=
  complete_iff check_5d7f81370d13_49 e
example : tests check_5d7f81370d13_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
