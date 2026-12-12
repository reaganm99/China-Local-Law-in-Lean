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

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第三十一条（节选）　砂石料采矿权人在取得砂石料采矿许可证后，应当办理安全生产许可审批手续。
阶段义务
-/
def check_ad216f7c397d_31 : Clause := .duty "砂石料采矿权人在取得砂石料采矿许可证后" "" "办理安全生产许可审批手续"
theorem rule_ad216f7c397d_31 (f : Key → Fact) :
    evaluate check_ad216f7c397d_31 f = .opposed ↔ Opposed check_ad216f7c397d_31 f :=
  opposed_iff _ _
example : probes check_ad216f7c397d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第十条（节选）　法规项目建议列入常务委员会立法规划和年度立法计划前，应当进行论证。
阶段义务
-/
def check_c9885e79679d_10 : Clause := .duty "法规项目建议列入常务委员会立法规划和年度立法计划前" "" "进行论证"
theorem rule_c9885e79679d_10 (f : Key → Fact) :
    evaluate check_c9885e79679d_10 f = .opposed ↔ Opposed check_c9885e79679d_10 f :=
  opposed_iff _ _
example : probes check_c9885e79679d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第三十七条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_c9885e79679d_37 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_c9885e79679d_37 (f : Key → Fact) :
    evaluate check_c9885e79679d_37 f = .opposed ↔ Opposed check_c9885e79679d_37 f :=
  opposed_iff _ _
example : probes check_c9885e79679d_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第五十二条（节选）　地方性法规公布后，应当及时在《山南市人民代表大会常务委员会公报》《山南报》以及山南网上刊载藏汉文版。
阶段义务
-/
def check_c9885e79679d_52 : Clause := .duty "地方性法规公布后" "" "及时在《山南市人民代表大会常务委员会公报》《山南报》以及山南网上刊载藏汉文版"
theorem rule_c9885e79679d_52 (f : Key → Fact) :
    evaluate check_c9885e79679d_52 f = .opposed ↔ Opposed check_c9885e79679d_52 f :=
  opposed_iff _ _
example : probes check_c9885e79679d_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第九条（节选）　市、雅鲁藏布江流域县（区）人民政府每年向本级人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，应当包含雅鲁藏布江生态保护工作情况。
阶段义务
-/
def check_c45053ce1cc2_9 : Clause := .duty "市、雅鲁藏布江流域县（区）人民政府每年向本级人民代表大会常务委员会报告环境状况和环境保护目标完成情况时" "" "包含雅鲁藏布江生态保护工作情况"
theorem rule_c45053ce1cc2_9 (f : Key → Fact) :
    evaluate check_c45053ce1cc2_9 f = .opposed ↔ Opposed check_c45053ce1cc2_9 f :=
  opposed_iff _ _
example : probes check_c45053ce1cc2_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
