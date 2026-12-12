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

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第三十一条（节选）　法制委员会对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_64a97f9c26ef_31 : Clause := .duty "法制委员会对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_64a97f9c26ef_31 (f : Key → Fact) :
    evaluate check_64a97f9c26ef_31 f = .opposed ↔ Opposed check_64a97f9c26ef_31 f :=
  opposed_iff _ _
example : probes check_64a97f9c26ef_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第五十二条（节选）　修改地方性法规的，应当提交修改前后的对照文本。
条件义务
-/
def check_64a97f9c26ef_52 : Clause := .duty "修改地方性法规的" "" "提交修改前后的对照文本"
theorem rule_64a97f9c26ef_52 (f : Key → Fact) :
    evaluate check_64a97f9c26ef_52 f = .opposed ↔ Opposed check_64a97f9c26ef_52 f :=
  opposed_iff _ _
example : probes check_64a97f9c26ef_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第五十九条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_64a97f9c26ef_59 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_64a97f9c26ef_59 (f : Key → Fact) :
    evaluate check_64a97f9c26ef_59 f = .opposed ↔ Opposed check_64a97f9c26ef_59 f :=
  opposed_iff _ _
example : probes check_64a97f9c26ef_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十条（节选）　因地质灾害调查、监测等造成财产损失的，有关部门应当给予补偿。
条件义务
-/
def check_90613f378254_10 : Clause := .duty "因地质灾害调查、监测等造成财产损失的" "有关部门" "给予补偿"
theorem rule_90613f378254_10 (f : Key → Fact) :
    evaluate check_90613f378254_10 f = .opposed ↔ Opposed check_90613f378254_10 f :=
  opposed_iff _ _
example : probes check_90613f378254_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十三条（节选）　因工程建设活动对地质环境造成影响的，有关责任单位应当委托具备资质的地质环境监测机构开展相应的地质环境监测工作。
条件义务
-/
def check_90613f378254_13 : Clause := .duty "因工程建设活动对地质环境造成影响的" "有关责任单位" "委托具备资质的地质环境监测机构开展相应的地质环境监测工作"
theorem rule_90613f378254_13 (f : Key → Fact) :
    evaluate check_90613f378254_13 f = .opposed ↔ Opposed check_90613f378254_13 f :=
  opposed_iff _ _
example : probes check_90613f378254_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十八条（节选）　村（居）民避险搬迁有特殊困难的，政府应当给予帮助。
条件义务
-/
def check_90613f378254_18 : Clause := .duty "村（居）民避险搬迁有特殊困难的" "政府" "给予帮助"
theorem rule_90613f378254_18 (f : Key → Fact) :
    evaluate check_90613f378254_18 f = .opposed ↔ Opposed check_90613f378254_18 f :=
  opposed_iff _ _
example : probes check_90613f378254_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第十九条（节选）　避险搬迁的村（居）民原种植养殖等劳动地点距离现居住地较远的，有关部门应当给予帮助。
条件义务
-/
def check_90613f378254_19 : Clause := .duty "避险搬迁的村（居）民原种植养殖等劳动地点距离现居住地较远的" "有关部门" "给予帮助"
theorem rule_90613f378254_19 (f : Key → Fact) :
    evaluate check_90613f378254_19 f = .opposed ↔ Opposed check_90613f378254_19 f :=
  opposed_iff _ _
example : probes check_90613f378254_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第二十二条（节选）　暂时不具备协商定价条件的，应当依法实行政府定价或者政府指导价。
条件义务
-/
def check_b49acdd4bc7e_22 : Clause := .duty "暂时不具备协商定价条件的" "" "依法实行政府定价或者政府指导价"
theorem rule_b49acdd4bc7e_22 (f : Key → Fact) :
    evaluate check_b49acdd4bc7e_22 f = .opposed ↔ Opposed check_b49acdd4bc7e_22 f :=
  opposed_iff _ _
example : probes check_b49acdd4bc7e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十八条（节选）　对建筑物、构筑物实施新建、改建、扩建的，应当符合建设规划。
条件义务
-/
def check_acc75c4018f7_18 : Clause := .duty "对建筑物、构筑物实施新建、改建、扩建的" "" "符合建设规划"
theorem rule_acc75c4018f7_18 (f : Key → Fact) :
    evaluate check_acc75c4018f7_18 f = .opposed ↔ Opposed check_acc75c4018f7_18 f :=
  opposed_iff _ _
example : probes check_acc75c4018f7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第二十四条（节选）　因工程建设、维护确需占用、挖掘城市道路的，应当经城市管理主管部门和公安交通管理部门批准。
条件义务
-/
def check_acc75c4018f7_24 : Clause := .duty "因工程建设、维护确需占用、挖掘城市道路的" "" "经城市管理主管部门和公安交通管理部门批准"
theorem rule_acc75c4018f7_24 (f : Key → Fact) :
    evaluate check_acc75c4018f7_24 f = .opposed ↔ Opposed check_acc75c4018f7_24 f :=
  opposed_iff _ _
example : probes check_acc75c4018f7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第二十八条（节选）　市、县（区）人民政府应当加强建筑垃圾集中处置设施、场所的规划建设，并按照国家有关规定和环境保护标准要求收集和处置建筑垃圾。
并列义务
-/
def check_acc75c4018f7_28 : Clause := .both "市、县（区）人民政府" "加强建筑垃圾集中处置设施、场所的规划建设" "按照国家有关规定和环境保护标准要求收集和处置建筑垃圾"
theorem rule_acc75c4018f7_28 (f : Key → Fact) :
    evaluate check_acc75c4018f7_28 f = .opposed ↔ Opposed check_acc75c4018f7_28 f :=
  opposed_iff _ _
example : probes check_acc75c4018f7_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第三十六条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户向城市排水设施排放污水的，应当向住房和城乡建设主管部门申请取得城市污水排入排水管网许可证。
条件义务
-/
def check_acc75c4018f7_36 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户向城市排水设施排放污水的" "" "向住房和城乡建设主管部门申请取得城市污水排入排水管网许可证"
theorem rule_acc75c4018f7_36 (f : Key → Fact) :
    evaluate check_acc75c4018f7_36 f = .opposed ↔ Opposed check_acc75c4018f7_36 f :=
  opposed_iff _ _
example : probes check_acc75c4018f7_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第二十九条（节选）　物业服务企业、出租人发现承租人涉嫌违法犯罪的，应当及时向公安机关或者有关部门报告。
条件义务
-/
def check_f044ec505346_29 : Clause := .duty "物业服务企业、出租人发现承租人涉嫌违法犯罪的" "" "及时向公安机关或者有关部门报告"
theorem rule_f044ec505346_29 (f : Key → Fact) :
    evaluate check_f044ec505346_29 f = .opposed ↔ Opposed check_f044ec505346_29 f :=
  opposed_iff _ _
example : probes check_f044ec505346_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十条（节选）　市、县（区）人民政府应当将河湟文化保护所需经费纳入本级财政预算，并建立合理的经费增长机制。
并列义务
-/
def check_1d37096abfea_10 : Clause := .both "市、县（区）人民政府" "将河湟文化保护所需经费纳入本级财政预算" "建立合理的经费增长机制"
theorem rule_1d37096abfea_10 (f : Key → Fact) :
    evaluate check_1d37096abfea_10 f = .opposed ↔ Opposed check_1d37096abfea_10 f :=
  opposed_iff _ _
example : probes check_1d37096abfea_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十八条（节选）　因预先保护对有关单位或者个人造成经济损失的，市、县（区）人民政府应当给予补偿。
条件义务
-/
def check_1d37096abfea_18 : Clause := .duty "因预先保护对有关单位或者个人造成经济损失的" "市、县（区）人民政府" "给予补偿"
theorem rule_1d37096abfea_18 (f : Key → Fact) :
    evaluate check_1d37096abfea_18 f = .opposed ↔ Opposed check_1d37096abfea_18 f :=
  opposed_iff _ _
example : probes check_1d37096abfea_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四十五条（节选）　利用河湟文化申请注册商标以及使用、许可和转让相关商标的，应当与河湟文化有实质关联。
条件义务
-/
def check_1d37096abfea_45 : Clause := .duty "利用河湟文化申请注册商标以及使用、许可和转让相关商标的" "" "与河湟文化有实质关联"
theorem rule_1d37096abfea_45 (f : Key → Fact) :
    evaluate check_1d37096abfea_45 f = .opposed ↔ Opposed check_1d37096abfea_45 f :=
  opposed_iff _ _
example : probes check_1d37096abfea_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第五条（节选）　县（区）人民政府应当制定本辖区移风易俗促进工作的长远规划和年度推进计划，并与全市精神文明建设发展规划相衔接。
并列义务
-/
def check_80f7b6d93112_5 : Clause := .both "县（区）人民政府" "制定本辖区移风易俗促进工作的长远规划和年度推进计划" "与全市精神文明建设发展规划相衔接"
theorem rule_80f7b6d93112_5 (f : Key → Fact) :
    evaluate check_80f7b6d93112_5 f = .opposed ↔ Opposed check_80f7b6d93112_5 f :=
  opposed_iff _ _
example : probes check_80f7b6d93112_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二十六条（节选）　景观灯光设施的产权单位应当保持景观灯光设施的完好，并按照城市管理主管部门规定的时段使用。
并列义务
-/
def check_bb8826a2bb84_26 : Clause := .both "景观灯光设施的产权单位" "保持景观灯光设施的完好" "按照城市管理主管部门规定的时段使用"
theorem rule_bb8826a2bb84_26 (f : Key → Fact) :
    evaluate check_bb8826a2bb84_26 f = .opposed ↔ Opposed check_bb8826a2bb84_26 f :=
  opposed_iff _ _
example : probes check_bb8826a2bb84_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
