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

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第三十条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_c2820e8b8453_30 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_c2820e8b8453_30 (f : Key → Fact) :
    evaluate check_c2820e8b8453_30 f = .opposed ↔ Opposed check_c2820e8b8453_30 f :=
  opposed_iff _ _
example : probes check_c2820e8b8453_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第五十六条（节选）　市地方性法规修改后，应当公布新的法规文本。
阶段义务
-/
def check_c2820e8b8453_56 : Clause := .duty "市地方性法规修改后" "" "公布新的法规文本"
theorem rule_c2820e8b8453_56 (f : Key → Fact) :
    evaluate check_c2820e8b8453_56 f = .opposed ↔ Opposed check_c2820e8b8453_56 f :=
  opposed_iff _ _
example : probes check_c2820e8b8453_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后，主要负责执行的部门应当将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会。
阶段义务
-/
def check_c2820e8b8453_61 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会"
theorem rule_c2820e8b8453_61 (f : Key → Fact) :
    evaluate check_c2820e8b8453_61 f = .opposed ↔ Opposed check_c2820e8b8453_61 f :=
  opposed_iff _ _
example : probes check_c2820e8b8453_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第十二条（节选）　建设单位在实施排水、建筑与小区、道路、公园、绿地、广场、停车场、坑塘、河湖、湿地、工业厂区等新建、改建、扩建项目时，应当同步建设海绵城市设施。
阶段义务
-/
def check_8e637a517c4f_12 : Clause := .duty "建设单位在实施排水、建筑与小区、道路、公园、绿地、广场、停车场、坑塘、河湖、湿地、工业厂区等新建、改建、扩建项目时" "" "同步建设海绵城市设施"
theorem rule_8e637a517c4f_12 (f : Key → Fact) :
    evaluate check_8e637a517c4f_12 f = .opposed ↔ Opposed check_8e637a517c4f_12 f :=
  opposed_iff _ _
example : probes check_8e637a517c4f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第十三条（节选）　自然资源和规划部门供应城市建设用地时，应当在规划条件中明确雨水年径流总量控制率、悬浮物总量削减率、雨水资源化利用率等海绵城市建设相关指标。
阶段义务
-/
def check_8e637a517c4f_13 : Clause := .duty "自然资源和规划部门供应城市建设用地时" "" "在规划条件中明确雨水年径流总量控制率、悬浮物总量削减率、雨水资源化利用率等海绵城市建设相关指标"
theorem rule_8e637a517c4f_13 (f : Key → Fact) :
    evaluate check_8e637a517c4f_13 f = .opposed ↔ Opposed check_8e637a517c4f_13 f :=
  opposed_iff _ _
example : probes check_8e637a517c4f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第十条（节选）　二次供水工程的设计方案提交建设行政主管部门审查时，应当有供水单位的审查意见。
阶段义务
-/
def check_ce0b0a05f96d_10 : Clause := .duty "二次供水工程的设计方案提交建设行政主管部门审查时" "" "有供水单位的审查意见"
theorem rule_ce0b0a05f96d_10 (f : Key → Fact) :
    evaluate check_ce0b0a05f96d_10 f = .opposed ↔ Opposed check_ce0b0a05f96d_10 f :=
  opposed_iff _ _
example : probes check_ce0b0a05f96d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第二十四条（节选）　市林业行政主管部门在批准修复方案前，应当征求同级有关行政主管部门的意见。
阶段义务
-/
def check_fa2fa2b150d9_24 : Clause := .duty "市林业行政主管部门在批准修复方案前" "" "征求同级有关行政主管部门的意见"
theorem rule_fa2fa2b150d9_24 (f : Key → Fact) :
    evaluate check_fa2fa2b150d9_24 f = .opposed ↔ Opposed check_fa2fa2b150d9_24 f :=
  opposed_iff _ _
example : probes check_fa2fa2b150d9_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
