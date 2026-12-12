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

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第三十五条（节选）　养犬人放弃饲养的，应当将犬只送至犬只留检所。
条件义务
-/
def check_30107d6f4044_35 : Clause := .duty "养犬人放弃饲养的" "" "将犬只送至犬只留检所"
theorem rule_30107d6f4044_35 (f : Key → Fact) :
    evaluate check_30107d6f4044_35 f = .opposed ↔ Opposed check_30107d6f4044_35 f :=
  opposed_iff _ _
example : probes check_30107d6f4044_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第二十二条（节选）　常务委员会主任会议决定不列入会议议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_3b295c1678ae_22 : Clause := .duty "常务委员会主任会议决定不列入会议议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_3b295c1678ae_22 (f : Key → Fact) :
    evaluate check_3b295c1678ae_22 f = .opposed ↔ Opposed check_3b295c1678ae_22 f :=
  opposed_iff _ _
example : probes check_3b295c1678ae_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第五十条（节选）　法规案起草人不能按时完成起草任务确需调整的，应当书面向常务委员会主任会议说明原因。
条件义务
-/
def check_3b295c1678ae_50 : Clause := .duty "法规案起草人不能按时完成起草任务确需调整的" "" "书面向常务委员会主任会议说明原因"
theorem rule_3b295c1678ae_50 (f : Key → Fact) :
    evaluate check_3b295c1678ae_50 f = .opposed ↔ Opposed check_3b295c1678ae_50 f :=
  opposed_iff _ _
example : probes check_3b295c1678ae_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第六十一条（节选）　市人民政府未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_3b295c1678ae_61 : Clause := .duty "市人民政府未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_3b295c1678ae_61 (f : Key → Fact) :
    evaluate check_3b295c1678ae_61 f = .opposed ↔ Opposed check_3b295c1678ae_61 f :=
  opposed_iff _ _
example : probes check_3b295c1678ae_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第六十七条（节选）　制定机关应当在两个月内研究提出是否修改的意见，并向法制委员会、有关的专门委员会或常务委员会工作机构反馈。
并列义务
-/
def check_3b295c1678ae_67 : Clause := .both "制定机关" "在两个月内研究提出是否修改的意见" "向法制委员会、有关的专门委员会或常务委员会工作机构反馈"
theorem rule_3b295c1678ae_67 (f : Key → Fact) :
    evaluate check_3b295c1678ae_67 f = .opposed ↔ Opposed check_3b295c1678ae_67 f :=
  opposed_iff _ _
example : probes check_3b295c1678ae_67 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第九条（节选）　已经取得施工手续的，建设单位不得擅自变更停车设施的设计方案。
条件禁止
-/
def check_32af51031136_9 : Clause := .ban "已经取得施工手续的" "建设单位" "擅自变更停车设施的设计方案"
theorem rule_32af51031136_9 (f : Key → Fact) :
    evaluate check_32af51031136_9 f = .opposed ↔ Opposed check_32af51031136_9 f :=
  opposed_iff _ _
example : probes check_32af51031136_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第十一条（节选）　建筑物改变功能的，应当按照改变功能后的标准配建停车设施。
条件义务
-/
def check_32af51031136_11 : Clause := .duty "建筑物改变功能的" "" "按照改变功能后的标准配建停车设施"
theorem rule_32af51031136_11 (f : Key → Fact) :
    evaluate check_32af51031136_11 f = .opposed ↔ Opposed check_32af51031136_11 f :=
  opposed_iff _ _
example : probes check_32af51031136_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第十六条（节选）　勘察、设计单位应当按照海绵城市建设技术标准和规范勘察、设计，并对勘察、设计质量负责。
并列义务
-/
def check_472b7fc01d59_16 : Clause := .both "勘察、设计单位" "按照海绵城市建设技术标准和规范勘察、设计" "对勘察、设计质量负责"
theorem rule_472b7fc01d59_16 (f : Key → Fact) :
    evaluate check_472b7fc01d59_16 f = .opposed ↔ Opposed check_472b7fc01d59_16 f :=
  opposed_iff _ _
example : probes check_472b7fc01d59_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第二十一条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_472b7fc01d59_21 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_472b7fc01d59_21 (f : Key → Fact) :
    evaluate check_472b7fc01d59_21 f = .opposed ↔ Opposed check_472b7fc01d59_21 f :=
  opposed_iff _ _
example : probes check_472b7fc01d59_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
原文节选
第六条（节选）　市、县（市、区）人民政府及其相关部门应当定期组织开展烟花爆竹燃放管理相关法律、法规的宣传教育，并在重大节点期间加大宣传力度。
并列义务
-/
def check_aa4beb8c4c6f_6 : Clause := .both "市、县（市、区）人民政府及其相关部门" "定期组织开展烟花爆竹燃放管理相关法律、法规的宣传教育" "在重大节点期间加大宣传力度"
theorem rule_aa4beb8c4c6f_6 (f : Key → Fact) :
    evaluate check_aa4beb8c4c6f_6 f = .opposed ↔ Opposed check_aa4beb8c4c6f_6 f :=
  opposed_iff _ _
example : probes check_aa4beb8c4c6f_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第三十二条（节选）　物业管理区域内规划车位或者利用共有场地用于停放车辆的，应当优先满足本物业管理区域内业主的需要。
条件义务
-/
def check_a9ee6ca36ba4_32 : Clause := .duty "物业管理区域内规划车位或者利用共有场地用于停放车辆的" "" "优先满足本物业管理区域内业主的需要"
theorem rule_a9ee6ca36ba4_32 (f : Key → Fact) :
    evaluate check_a9ee6ca36ba4_32 f = .opposed ↔ Opposed check_a9ee6ca36ba4_32 f :=
  opposed_iff _ _
example : probes check_a9ee6ca36ba4_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第三十三条（节选）　利用物业共有部位、共有设施设备设置广告、车位等进行经营活动的，应当征得相关业主或业主大会同意。
条件义务
-/
def check_a9ee6ca36ba4_33 : Clause := .duty "利用物业共有部位、共有设施设备设置广告、车位等进行经营活动的" "" "征得相关业主或业主大会同意"
theorem rule_a9ee6ca36ba4_33 (f : Key → Fact) :
    evaluate check_a9ee6ca36ba4_33 f = .opposed ↔ Opposed check_a9ee6ca36ba4_33 f :=
  opposed_iff _ _
example : probes check_a9ee6ca36ba4_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第十五条（节选）　市、县（市、区）人民政府应当在饮用水水源保护区边界设立明确的地理界标和明显的警示标志，并在饮用水水源一级保护区边界设置隔离防护设施。
并列义务
-/
def check_a55d12502045_15 : Clause := .both "市、县（市、区）人民政府" "在饮用水水源保护区边界设立明确的地理界标和明显的警示标志" "在饮用水水源一级保护区边界设置隔离防护设施"
theorem rule_a55d12502045_15 (f : Key → Fact) :
    evaluate check_a55d12502045_15 f = .opposed ↔ Opposed check_a55d12502045_15 f :=
  opposed_iff _ _
example : probes check_a55d12502045_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
