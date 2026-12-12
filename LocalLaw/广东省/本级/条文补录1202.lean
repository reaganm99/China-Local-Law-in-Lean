import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第四十七条（节选）　社会保险行政部门应当及时公开社会保险政策文件、规划、办事规则以及违反社会保险基金相关法律、法规典型案件等。
及时办理
-/
def check_1f31acfacfe0_47 : Rule := ⟨.time, "社会保险行政部门", "及时", "公开社会保险政策文件、规划、办事规则以及违反社会保险基金相关法律、法规典型案件等"⟩
theorem rule_1f31acfacfe0_47 (e : Evidence) :
    review check_1f31acfacfe0_47 e = .complete ↔ fulfilled check_1f31acfacfe0_47 e :=
  complete_iff check_1f31acfacfe0_47 e
example : tests check_1f31acfacfe0_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第五十八条（节选）　省人民政府及其有关部门、统筹地区人民政府应当定期对其出台的社会保险基金政策执行情况和实施效果进行评估，
周期办理
-/
def check_1f31acfacfe0_58 : Rule := ⟨.period, "省人民政府及其有关部门、统筹地区人民政府", "定期", "对其出台的社会保险基金政策执行情况和实施效果进行评估"⟩
theorem rule_1f31acfacfe0_58 (e : Evidence) :
    review check_1f31acfacfe0_58 e = .complete ↔ fulfilled check_1f31acfacfe0_58 e :=
  complete_iff check_1f31acfacfe0_58 e
example : tests check_1f31acfacfe0_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十五条（节选）　按月领取养老金的被保险人（含出境定居人员），必须每年提供生存证明。
逐年办理
-/
def check_dbc68c29efae_15 : Rule := ⟨.period, "按月领取养老金的被保险人（含出境定居人员），", "每年", "提供生存证明"⟩
theorem rule_dbc68c29efae_15 (e : Evidence) :
    review check_dbc68c29efae_15 e = .complete ↔ fulfilled check_dbc68c29efae_15 e :=
  complete_iff check_dbc68c29efae_15 e
example : tests check_dbc68c29efae_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第六十八条（节选）　对超过规定期限滞留的流浪、乞讨及其走失人员，救助管理机构应当及时向所属民政部门提出安置申请，
及时办理
-/
def check_8df9b92c80c1_68 : Rule := ⟨.time, "对超过规定期限滞留的流浪、乞讨及其走失人员，救助管理机构", "及时", "向所属民政部门提出安置申请"⟩
theorem rule_8df9b92c80c1_68 (e : Evidence) :
    review check_8df9b92c80c1_68 e = .complete ↔ fulfilled check_8df9b92c80c1_68 e :=
  complete_iff check_8df9b92c80c1_68 e
example : tests check_8df9b92c80c1_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第二十六条（节选）　新闻媒体应当定期发布一定数量和时段的科普公益广告，
周期办理
-/
def check_f0bfc5e30677_26 : Rule := ⟨.period, "新闻媒体", "定期", "发布一定数量和时段的科普公益广告"⟩
theorem rule_f0bfc5e30677_26 (e : Evidence) :
    review check_f0bfc5e30677_26 e = .complete ↔ fulfilled check_f0bfc5e30677_26 e :=
  complete_iff check_f0bfc5e30677_26 e
example : tests check_f0bfc5e30677_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第三十六条（节选）　省人民政府人力资源社会保障部门应当会同科技主管部门完善技术转移人才评价机制，
会同办理
-/
def check_85cd4dd0c58e_36 : Rule := ⟨.joint, "省人民政府人力资源社会保障部门", "会同科技主管部门", "完善技术转移人才评价机制"⟩
theorem rule_85cd4dd0c58e_36 (e : Evidence) :
    review check_85cd4dd0c58e_36 e = .complete ↔ fulfilled check_85cd4dd0c58e_36 e :=
  complete_iff check_85cd4dd0c58e_36 e
example : tests check_85cd4dd0c58e_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第十七条（节选）　其他企业事业单位和社会组织应当每年组织一次应急预案演练。
逐年办理
-/
def check_200647ffa78f_17 : Rule := ⟨.period, "其他企业事业单位和社会组织", "每年", "组织一次应急预案演练"⟩
theorem rule_200647ffa78f_17 (e : Evidence) :
    review check_200647ffa78f_17 e = .complete ↔ fulfilled check_200647ffa78f_17 e :=
  complete_iff check_200647ffa78f_17 e
example : tests check_200647ffa78f_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第三十六条（节选）　突发事件发生后，履行统一领导职责或者组织处置突发事件的人民政府，应当及时公开受赠需求信息，
及时办理
-/
def check_200647ffa78f_36 : Rule := ⟨.time, "突发事件发生后，履行统一领导职责或者组织处置突发事件的人民政府，", "及时", "公开受赠需求信息"⟩
theorem rule_200647ffa78f_36 (e : Evidence) :
    review check_200647ffa78f_36 e = .complete ↔ fulfilled check_200647ffa78f_36 e :=
  complete_iff check_200647ffa78f_36 e
example : tests check_200647ffa78f_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第五十三条（节选）　履行统一领导职责或者组织处置突发事件的人民政府及其应急管理、卫生健康等有关主管部门，应当及时向受到突发事件危害的人员提供食品、饮用水、医疗和住所等基本生活保障，
及时办理
-/
def check_200647ffa78f_53 : Rule := ⟨.time, "履行统一领导职责或者组织处置突发事件的人民政府及其应急管理、卫生健康等有关主管部门，", "及时", "向受到突发事件危害的人员提供食品、饮用水、医疗和住所等基本生活保障"⟩
theorem rule_200647ffa78f_53 (e : Evidence) :
    review check_200647ffa78f_53 e = .complete ↔ fulfilled check_200647ffa78f_53 e :=
  complete_iff check_200647ffa78f_53 e
example : tests check_200647ffa78f_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第十八条（节选）　急需港澳药械需要停用的，指定医疗机构应当立即停止使用，
立即办理
-/
def check_8311c39bb2bf_18 : Rule := ⟨.time, "急需港澳药械需要停用的，指定医疗机构", "立即", "停止使用"⟩
theorem rule_8311c39bb2bf_18 (e : Evidence) :
    review check_8311c39bb2bf_18 e = .complete ↔ fulfilled check_8311c39bb2bf_18 e :=
  complete_iff check_8311c39bb2bf_18 e
example : tests check_8311c39bb2bf_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第二十六条（节选）　省人民政府药品监督管理部门应当及时将有关情况通报海关、省人民政府卫生健康主管部门等单位。
及时办理
-/
def check_8311c39bb2bf_26 : Rule := ⟨.time, "省人民政府药品监督管理部门", "及时", "将有关情况通报海关、省人民政府卫生健康主管部门等单位"⟩
theorem rule_8311c39bb2bf_26 (e : Evidence) :
    review check_8311c39bb2bf_26 e = .complete ↔ fulfilled check_8311c39bb2bf_26 e :=
  complete_iff check_8311c39bb2bf_26 e
example : tests check_8311c39bb2bf_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第三十一条（节选）　从事粮食收购、加工、销售的规模以上经营者，应当按照有关规定执行特定情况下的粮食库存量。
依指定依据办理
-/
def check_456221371312_31 : Rule := ⟨.basis, "从事粮食收购、加工、销售的规模以上经营者，", "按照有关规定", "执行特定情况下的粮食库存量"⟩
theorem rule_456221371312_31 (e : Evidence) :
    review check_456221371312_31 e = .complete ↔ fulfilled check_456221371312_31 e :=
  complete_iff check_456221371312_31 e
example : tests check_456221371312_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第三十七条（节选）　县级以上人民政府按照权限确认出现粮食应急状态的，应当及时启动应急响应，
及时办理
-/
def check_456221371312_37 : Rule := ⟨.time, "县级以上人民政府按照权限确认出现粮食应急状态的，", "及时", "启动应急响应"⟩
theorem rule_456221371312_37 (e : Evidence) :
    review check_456221371312_37 e = .complete ↔ fulfilled check_456221371312_37 e :=
  complete_iff check_456221371312_37 e
example : tests check_456221371312_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第三十三条（节选）　接受投诉、举报的单位应当及时调查处理，
及时办理
-/
def check_fc2036c8f60a_33 : Rule := ⟨.time, "接受投诉、举报的单位", "及时", "调查处理"⟩
theorem rule_fc2036c8f60a_33 (e : Evidence) :
    review check_fc2036c8f60a_33 e = .complete ↔ fulfilled check_fc2036c8f60a_33 e :=
  complete_iff check_fc2036c8f60a_33 e
example : tests check_fc2036c8f60a_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第三十四条（节选）　红十字会应当每年向社会公开经审计的捐赠收支情况报告，
逐年办理
-/
def check_fc2036c8f60a_34 : Rule := ⟨.period, "红十字会", "每年", "向社会公开经审计的捐赠收支情况报告"⟩
theorem rule_fc2036c8f60a_34 (e : Evidence) :
    review check_fc2036c8f60a_34 e = .complete ↔ fulfilled check_fc2036c8f60a_34 e :=
  complete_iff check_fc2036c8f60a_34 e
example : tests check_fc2036c8f60a_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第九条（节选）　对作为出资的实物、工业产权、非专利技术或者土地使用权，必须依照法律、法规的规定进行评估作价，
依指定依据办理
-/
def check_6cddcc966663_9 : Rule := ⟨.basis, "对作为出资的实物、工业产权、非专利技术或者土地使用权，", "依照法律、法规的规定", "进行评估作价"⟩
theorem rule_6cddcc966663_9 (e : Evidence) :
    review check_6cddcc966663_9 e = .complete ↔ fulfilled check_6cddcc966663_9 e :=
  complete_iff check_6cddcc966663_9 e
example : tests check_6cddcc966663_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第十三条（节选）　质量技术监督行政主管部门应当按照国务院的规定对高耗能的特种设备实行节能审查和监管。
依指定依据办理
-/
def check_50409fafc431_13 : Rule := ⟨.basis, "质量技术监督行政主管部门", "按照国务院的规定", "对高耗能的特种设备实行节能审查和监管"⟩
theorem rule_50409fafc431_13 (e : Evidence) :
    review check_50409fafc431_13 e = .complete ↔ fulfilled check_50409fafc431_13 e :=
  complete_iff check_50409fafc431_13 e
example : tests check_50409fafc431_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第三十三条（节选）　各级人民政府应当定期组织行政执法案卷评查，
周期办理
-/
def check_42a641fe546f_33 : Rule := ⟨.period, "各级人民政府", "定期", "组织行政执法案卷评查"⟩
theorem rule_42a641fe546f_33 (e : Evidence) :
    review check_42a641fe546f_33 e = .complete ↔ fulfilled check_42a641fe546f_33 e :=
  complete_iff check_42a641fe546f_33 e
example : tests check_42a641fe546f_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第四十六条（节选）　对社会影响较大的事项，有关行政机关应当及时将处理结果向社会公布。
及时办理
-/
def check_42a641fe546f_46 : Rule := ⟨.time, "对社会影响较大的事项，有关行政机关", "及时", "将处理结果向社会公布"⟩
theorem rule_42a641fe546f_46 (e : Evidence) :
    review check_42a641fe546f_46 e = .complete ↔ fulfilled check_42a641fe546f_46 e :=
  complete_iff check_42a641fe546f_46 e
example : tests check_42a641fe546f_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第十条（节选）　报刊、广播、电视、网络等新闻媒体应当及时宣传见义勇为事迹，
及时办理
-/
def check_7bee37c14c0c_10 : Rule := ⟨.time, "报刊、广播、电视、网络等新闻媒体", "及时", "宣传见义勇为事迹"⟩
theorem rule_7bee37c14c0c_10 (e : Evidence) :
    review check_7bee37c14c0c_10 e = .complete ↔ fulfilled check_7bee37c14c0c_10 e :=
  complete_iff check_7bee37c14c0c_10 e
example : tests check_7bee37c14c0c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十六条（节选）　对符合就业困难人员认定条件的见义勇为人员，县级以上人民政府应当及时纳入就业援助范围，
及时办理
-/
def check_7bee37c14c0c_26 : Rule := ⟨.time, "对符合就业困难人员认定条件的见义勇为人员，县级以上人民政府", "及时", "纳入就业援助范围"⟩
theorem rule_7bee37c14c0c_26 (e : Evidence) :
    review check_7bee37c14c0c_26 e = .complete ↔ fulfilled check_7bee37c14c0c_26 e :=
  complete_iff check_7bee37c14c0c_26 e
example : tests check_7bee37c14c0c_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第四十一条（节选）　交通事故发生后，公安机关交通管理部门应当立即派交通警察赶赴现场处理事故，
立即办理
-/
def check_9798e26ad56c_41 : Rule := ⟨.time, "交通事故发生后，公安机关交通管理部门", "立即", "派交通警察赶赴现场处理事故"⟩
theorem rule_9798e26ad56c_41 (e : Evidence) :
    review check_9798e26ad56c_41 e = .complete ↔ fulfilled check_9798e26ad56c_41 e :=
  complete_iff check_9798e26ad56c_41 e
example : tests check_9798e26ad56c_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第二十八条（节选）　道路旅客运输站场对客运车辆未能按时发车的，应当及时发布信息，
及时办理
-/
def check_853061e5b1f4_28 : Rule := ⟨.time, "道路旅客运输站场对客运车辆未能按时发车的，", "及时", "发布信息"⟩
theorem rule_853061e5b1f4_28 (e : Evidence) :
    review check_853061e5b1f4_28 e = .complete ↔ fulfilled check_853061e5b1f4_28 e :=
  complete_iff check_853061e5b1f4_28 e
example : tests check_853061e5b1f4_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第三十六条（节选）　在车站和列车内，铁路工作人员发现旅客及其他人员可能危害人身、财产安全的，应当及时采取措施，
及时办理
-/
def check_e0da50bc38ba_36 : Rule := ⟨.time, "在车站和列车内，铁路工作人员发现旅客及其他人员可能危害人身、财产安全的，", "及时", "采取措施"⟩
theorem rule_e0da50bc38ba_36 (e : Evidence) :
    review check_e0da50bc38ba_36 e = .complete ↔ fulfilled check_e0da50bc38ba_36 e :=
  complete_iff check_e0da50bc38ba_36 e
example : tests check_e0da50bc38ba_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第七条（节选）　报刊、广播、电视和网络等新闻媒体和通信运营单位应当及时向公众发送防汛防旱防风预警信息和防御指引，
及时办理
-/
def check_86217c80e785_7 : Rule := ⟨.time, "报刊、广播、电视和网络等新闻媒体和通信运营单位", "及时", "向公众发送防汛防旱防风预警信息和防御指引"⟩
theorem rule_86217c80e785_7 (e : Evidence) :
    review check_86217c80e785_7 e = .complete ↔ fulfilled check_86217c80e785_7 e :=
  complete_iff check_86217c80e785_7 e
example : tests check_86217c80e785_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第十七条（节选）　县级以上人民政府防汛防旱防风指挥机构应当按照国家规定建立督查制度，
依指定依据办理
-/
def check_86217c80e785_17 : Rule := ⟨.basis, "县级以上人民政府防汛防旱防风指挥机构", "按照国家规定", "建立督查制度"⟩
theorem rule_86217c80e785_17 (e : Evidence) :
    review check_86217c80e785_17 e = .complete ↔ fulfilled check_86217c80e785_17 e :=
  complete_iff check_86217c80e785_17 e
example : tests check_86217c80e785_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第十八条（节选）　各级人民政府及其防汛防旱防风指挥机构应当定期组织有关部门对防灾减灾设施、责任落实、隐患排查整治、风险防控措施等进行检查，
周期办理
-/
def check_86217c80e785_18 : Rule := ⟨.period, "各级人民政府及其防汛防旱防风指挥机构", "定期", "组织有关部门对防灾减灾设施、责任落实、隐患排查整治、风险防控措施等进行检查"⟩
theorem rule_86217c80e785_18 (e : Evidence) :
    review check_86217c80e785_18 e = .complete ↔ fulfilled check_86217c80e785_18 e :=
  complete_iff check_86217c80e785_18 e
example : tests check_86217c80e785_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第二十九条（节选）　根据雨情、水情、汛情、旱情、风情等具体情况和应急预案的规定，县级以上人民政府防汛防旱防风指挥机构应当及时调整应急响应的类别或者级别，
及时办理
-/
def check_86217c80e785_29 : Rule := ⟨.time, "根据雨情、水情、汛情、旱情、风情等具体情况和应急预案的规定，县级以上人民政府防汛防旱防风指挥机构", "及时", "调整应急响应的类别或者级别"⟩
theorem rule_86217c80e785_29 (e : Evidence) :
    review check_86217c80e785_29 e = .complete ↔ fulfilled check_86217c80e785_29 e :=
  complete_iff check_86217c80e785_29 e
example : tests check_86217c80e785_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三十六条（节选）　台风、暴雨、风暴潮、洪水等预警信号生效期间，可能受影响地区的滨海浴场、景区、自然保护区、公园、游乐场等主管部门和经营管理单位应当及时发出警示信息，
及时办理
-/
def check_86217c80e785_36 : Rule := ⟨.time, "台风、暴雨、风暴潮、洪水等预警信号生效期间，可能受影响地区的滨海浴场、景区、自然保护区、公园、游乐场等主管部门和经营管理单位", "及时", "发出警示信息"⟩
theorem rule_86217c80e785_36 (e : Evidence) :
    review check_86217c80e785_36 e = .complete ↔ fulfilled check_86217c80e785_36 e :=
  complete_iff check_86217c80e785_36 e
example : tests check_86217c80e785_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第四十三条（节选）　报刊、广播、电视和网络等新闻媒体应当及时刊登、播放当地防汛防旱防风指挥机构或者有关部门发布的防汛防旱防风预报预警、应急响应、灾害防御要求等信息；
及时办理
-/
def check_86217c80e785_43 : Rule := ⟨.time, "报刊、广播、电视和网络等新闻媒体", "及时", "刊登、播放当地防汛防旱防风指挥机构或者有关部门发布的防汛防旱防风预报预警、应急响应、灾害防御要求等信息"⟩
theorem rule_86217c80e785_43 (e : Evidence) :
    review check_86217c80e785_43 e = .complete ↔ fulfilled check_86217c80e785_43 e :=
  complete_iff check_86217c80e785_43 e
example : tests check_86217c80e785_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第十二条（节选）　一百二十米以上的超高层建（构）筑物或者结构特殊、对经济社会有重要影响的建设工程或者设施，应当按照国家有关规定设置强震动监测设施。
依指定依据办理
-/
def check_eb38f7e91d65_12 : Rule := ⟨.basis, "一百二十米以上的超高层建（构）筑物或者结构特殊、对经济社会有重要影响的建设工程或者设施，", "按照国家有关规定", "设置强震动监测设施"⟩
theorem rule_eb38f7e91d65_12 (e : Evidence) :
    review check_eb38f7e91d65_12 e = .complete ↔ fulfilled check_eb38f7e91d65_12 e :=
  complete_iff check_eb38f7e91d65_12 e
example : tests check_eb38f7e91d65_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第十五条（节选）　对社会上出现的地震传言或者谣言，各级人民政府地震工作主管部门应当及时发布正确信息，
及时办理
-/
def check_eb38f7e91d65_15 : Rule := ⟨.time, "对社会上出现的地震传言或者谣言，各级人民政府地震工作主管部门", "及时", "发布正确信息"⟩
theorem rule_eb38f7e91d65_15 (e : Evidence) :
    review check_eb38f7e91d65_15 e = .complete ↔ fulfilled check_eb38f7e91d65_15 e :=
  complete_iff check_eb38f7e91d65_15 e
example : tests check_eb38f7e91d65_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第二十一条（节选）　文化主管部门应当会同有关部门制定非物质文化遗产濒危项目抢救方案，
会同办理
-/
def check_f545c813c3d9_21 : Rule := ⟨.joint, "文化主管部门", "会同有关部门", "制定非物质文化遗产濒危项目抢救方案"⟩
theorem rule_f545c813c3d9_21 (e : Evidence) :
    review check_f545c813c3d9_21 e = .complete ↔ fulfilled check_f545c813c3d9_21 e :=
  complete_iff check_f545c813c3d9_21 e
example : tests check_f545c813c3d9_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第二十一条（节选）　因突发事件造成或者可能造成革命遗址严重损坏的，革命遗址保护管理人应当立即采取保护措施，
立即办理
-/
def check_7bb08f1a1c01_21 : Rule := ⟨.time, "因突发事件造成或者可能造成革命遗址严重损坏的，革命遗址保护管理人", "立即", "采取保护措施"⟩
theorem rule_7bb08f1a1c01_21 (e : Evidence) :
    review check_7bb08f1a1c01_21 e = .complete ↔ fulfilled check_7bb08f1a1c01_21 e :=
  complete_iff check_7bb08f1a1c01_21 e
example : tests check_7bb08f1a1c01_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第九条（节选）　各级人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构应当及时了解预算草案编制情况和调查了解本级人民代表大会代表和有关部门对预算安排的意见。
及时办理
-/
def check_591612901918_9 : Rule := ⟨.time, "各级人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构", "及时", "了解预算草案编制情况和调查了解本级人民代表大会代表和有关部门对预算安排的意见"⟩
theorem rule_591612901918_9 (e : Evidence) :
    review check_591612901918_9 e = .complete ↔ fulfilled check_591612901918_9 e :=
  complete_iff check_591612901918_9 e
example : tests check_591612901918_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第二十七条（节选）　在预算执行中，各级人民政府接受上级人民政府增加专项转移支付的，应当及时向本级人民代表大会常务委员会报告有关情况。
及时办理
-/
def check_591612901918_27 : Rule := ⟨.time, "在预算执行中，各级人民政府接受上级人民政府增加专项转移支付的，", "及时", "向本级人民代表大会常务委员会报告有关情况"⟩
theorem rule_591612901918_27 (e : Evidence) :
    review check_591612901918_27 e = .complete ↔ fulfilled check_591612901918_27 e :=
  complete_iff check_591612901918_27 e
example : tests check_591612901918_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第四十六条（节选）　人民代表大会常务委员会举行会议时，常务委员会组成人员依照法定程序就决算草案及其报告、审计工作报告中的有关问题提出询问或者质询，人民政府或者人民政府财政、审计等相关部门应当及时给予答复。
及时办理
-/
def check_591612901918_46 : Rule := ⟨.time, "人民代表大会常务委员会举行会议时，常务委员会组成人员依照法定程序就决算草案及其报告、审计工作报告中的有关问题提出询问或者质询，人民政府或者人民政府财政、审计等相关部门", "及时", "给予答复"⟩
theorem rule_591612901918_46 (e : Evidence) :
    review check_591612901918_46 e = .complete ↔ fulfilled check_591612901918_46 e :=
  complete_iff check_591612901918_46 e
example : tests check_591612901918_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第四十七条（节选）　有关的人民政府、部门、单位和个人应当如实反映情况和提供必要的材料。
如实提供
-/
def check_591612901918_47 : Rule := ⟨.truthful, "有关的人民政府、部门、单位和个人", "如实", "反映情况和提供必要的材料"⟩
theorem rule_591612901918_47 (e : Evidence) :
    review check_591612901918_47 e = .complete ↔ fulfilled check_591612901918_47 e :=
  complete_iff check_591612901918_47 e
example : tests check_591612901918_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第三十八条（节选）　食品小作坊的生产场地出租者发现无证生产或者生产行为与食品小作坊登记证不符，以及有涉嫌生产加工假冒伪劣食品、使用非食品原料生产食品的违法活动的，应当及时向有关部门和单位报告。
及时办理
-/
def check_3a2b557dc59b_38 : Rule := ⟨.time, "食品小作坊的生产场地出租者发现无证生产或者生产行为与食品小作坊登记证不符，以及有涉嫌生产加工假冒伪劣食品、使用非食品原料生产食品的违法活动的，", "及时", "向有关部门和单位报告"⟩
theorem rule_3a2b557dc59b_38 (e : Evidence) :
    review check_3a2b557dc59b_38 e = .complete ↔ fulfilled check_3a2b557dc59b_38 e :=
  complete_iff check_3a2b557dc59b_38 e
example : tests check_3a2b557dc59b_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第三十九条（节选）　食品小作坊发现其生产经营的食品不符合食品安全标准，应当立即停止生产经营，
立即办理
-/
def check_3a2b557dc59b_39 : Rule := ⟨.time, "食品小作坊发现其生产经营的食品不符合食品安全标准，", "立即", "停止生产经营"⟩
theorem rule_3a2b557dc59b_39 (e : Evidence) :
    review check_3a2b557dc59b_39 e = .complete ↔ fulfilled check_3a2b557dc59b_39 e :=
  complete_iff check_3a2b557dc59b_39 e
example : tests check_3a2b557dc59b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第十二条（节选）　当事故发生时，经营者应当及时予以救助，
及时办理
-/
def check_85a933f48918_12 : Rule := ⟨.time, "当事故发生时，经营者", "及时", "予以救助"⟩
theorem rule_85a933f48918_12 (e : Evidence) :
    review check_85a933f48918_12 e = .complete ↔ fulfilled check_85a933f48918_12 e :=
  complete_iff check_85a933f48918_12 e
example : tests check_85a933f48918_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第十五条（节选）　经营者应当按照国家有关规定公开服务项目和收费标准。
依指定依据办理
-/
def check_85a933f48918_15 : Rule := ⟨.basis, "经营者", "按照国家有关规定", "公开服务项目和收费标准"⟩
theorem rule_85a933f48918_15 (e : Evidence) :
    review check_85a933f48918_15 e = .complete ↔ fulfilled check_85a933f48918_15 e :=
  complete_iff check_85a933f48918_15 e
example : tests check_85a933f48918_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第六十条（节选）　学校应当及时对有关问题进行协调处理。
及时办理
-/
def check_ba9d2c273243_60 : Rule := ⟨.time, "学校", "及时", "对有关问题进行协调处理"⟩
theorem rule_ba9d2c273243_60 (e : Evidence) :
    review check_ba9d2c273243_60 e = .complete ↔ fulfilled check_ba9d2c273243_60 e :=
  complete_iff check_ba9d2c273243_60 e
example : tests check_ba9d2c273243_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
