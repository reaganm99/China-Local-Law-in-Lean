import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第十六条（节选）　建设单位应当按照设计和施工方案进行施工作业，并落实保障农村公路、公路附属设施质量和安全的防护措施。
并列义务
-/
def check_be816bd445be_16 : Clause := .both "建设单位" "按照设计和施工方案进行施工作业" "落实保障农村公路、公路附属设施质量和安全的防护措施"
theorem rule_be816bd445be_16 (f : Key → Fact) :
    evaluate check_be816bd445be_16 f = .opposed ↔ Opposed check_be816bd445be_16 f :=
  opposed_iff _ _
example : probes check_be816bd445be_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第十二条（节选）　依法设定行政许可、行政强制、行政处罚等规定的，起草单位应当通过听证会、论证会等形式广泛听取意见。
条件义务
-/
def check_125278d274f5_12 : Clause := .duty "依法设定行政许可、行政强制、行政处罚等规定的" "起草单位" "通过听证会、论证会等形式广泛听取意见"
theorem rule_125278d274f5_12 (f : Key → Fact) :
    evaluate check_125278d274f5_12 f = .opposed ↔ Opposed check_125278d274f5_12 f :=
  opposed_iff _ _
example : probes check_125278d274f5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第十五条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_125278d274f5_15 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_125278d274f5_15 (f : Key → Fact) :
    evaluate check_125278d274f5_15 f = .opposed ↔ Opposed check_125278d274f5_15 f :=
  opposed_iff _ _
example : probes check_125278d274f5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_125278d274f5_26 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_125278d274f5_26 (f : Key → Fact) :
    evaluate check_125278d274f5_26 f = .opposed ↔ Opposed check_125278d274f5_26 f :=
  opposed_iff _ _
example : probes check_125278d274f5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三十六条（节选）　专门委员会之间对法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_125278d274f5_36 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_125278d274f5_36 (f : Key → Fact) :
    evaluate check_125278d274f5_36 f = .opposed ↔ Opposed check_125278d274f5_36 f :=
  opposed_iff _ _
example : probes check_125278d274f5_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第十条（节选）　市、县级精神文明建设指导工作机构应当设立监督电话和投诉平台，并向社会公布。
并列义务
-/
def check_8df35d46570e_10 : Clause := .both "市、县级精神文明建设指导工作机构" "设立监督电话和投诉平台" "向社会公布"
theorem rule_8df35d46570e_10 (f : Key → Fact) :
    evaluate check_8df35d46570e_10 f = .opposed ↔ Opposed check_8df35d46570e_10 f :=
  opposed_iff _ _
example : probes check_8df35d46570e_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第十一条（节选）　市、县（市）人民政府应当将永久保护绿地向社会公布，并在永久保护绿地的显著位置树立告示牌。
并列义务
-/
def check_1ee5a8e4eebe_11 : Clause := .both "市、县（市）人民政府" "将永久保护绿地向社会公布" "在永久保护绿地的显著位置树立告示牌"
theorem rule_1ee5a8e4eebe_11 (f : Key → Fact) :
    evaluate check_1ee5a8e4eebe_11 f = .opposed ↔ Opposed check_1ee5a8e4eebe_11 f :=
  opposed_iff _ _
example : probes check_1ee5a8e4eebe_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第十六条（节选）　建设单位应当将附属绿化工程的施工总平面图在施工现场显著位置设立公示牌，并向社会公示。
并列义务
-/
def check_1ee5a8e4eebe_16 : Clause := .both "建设单位" "将附属绿化工程的施工总平面图在施工现场显著位置设立公示牌" "向社会公示"
theorem rule_1ee5a8e4eebe_16 (f : Key → Fact) :
    evaluate check_1ee5a8e4eebe_16 f = .opposed ↔ Opposed check_1ee5a8e4eebe_16 f :=
  opposed_iff _ _
example : probes check_1ee5a8e4eebe_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第二十八条（节选）　因建设项目施工造成绿化植物以及绿化设施损害的，建设单位应当承担修复费用。
条件义务
-/
def check_1ee5a8e4eebe_28 : Clause := .duty "因建设项目施工造成绿化植物以及绿化设施损害的" "建设单位" "承担修复费用"
theorem rule_1ee5a8e4eebe_28 (f : Key → Fact) :
    evaluate check_1ee5a8e4eebe_28 f = .opposed ↔ Opposed check_1ee5a8e4eebe_28 f :=
  opposed_iff _ _
example : probes check_1ee5a8e4eebe_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第三十三条（节选）　摄制影视节目或者制作图书、音像制品等出版物需要拍摄海龙屯文物的，应当保证文物安全。
条件义务
-/
def check_8fba0bbacc4f_33 : Clause := .duty "摄制影视节目或者制作图书、音像制品等出版物需要拍摄海龙屯文物的" "" "保证文物安全"
theorem rule_8fba0bbacc4f_33 (f : Key → Fact) :
    evaluate check_8fba0bbacc4f_33 f = .opposed ↔ Opposed check_8fba0bbacc4f_33 f :=
  opposed_iff _ _
example : probes check_8fba0bbacc4f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第四十六条（节选）　未配套建设污染防治设施的，不得投入生产或者使用。
条件禁止
-/
def check_1c72648fcff6_46 : Clause := .ban "未配套建设污染防治设施的" "" "投入生产或者使用"
theorem rule_1c72648fcff6_46 (f : Key → Fact) :
    evaluate check_1c72648fcff6_46 f = .opposed ↔ Opposed check_1c72648fcff6_46 f :=
  opposed_iff _ _
example : probes check_1c72648fcff6_46 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
