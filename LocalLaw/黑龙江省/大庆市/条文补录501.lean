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

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第五十六条（节选）　常务委员会会议审议地方性法规案时，常务委员会组成人员应当围绕地方性法规案提出审议意见。
阶段义务
-/
def check_11d725c005da_56 : Clause := .duty "常务委员会会议审议地方性法规案时" "常务委员会组成人员" "围绕地方性法规案提出审议意见"
theorem rule_11d725c005da_56 (f : Key → Fact) :
    evaluate check_11d725c005da_56 f = .opposed ↔ Opposed check_11d725c005da_56 f :=
  opposed_iff _ _
example : probes check_11d725c005da_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六十九条（节选）　法制委员会、有关的专门委员会对地方性法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_11d725c005da_69 : Clause := .duty "法制委员会、有关的专门委员会对地方性法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_11d725c005da_69 (f : Key → Fact) :
    evaluate check_11d725c005da_69 f = .opposed ↔ Opposed check_11d725c005da_69 f :=
  opposed_iff _ _
example : probes check_11d725c005da_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第七十五条（节选）　报请批准时，应当按照格式和数量要求提交报请批准地方性法规的书面报告、法规文本及其说明、必要的参阅资料。
阶段义务
-/
def check_11d725c005da_75 : Clause := .duty "报请批准时" "" "按照格式和数量要求提交报请批准地方性法规的书面报告、法规文本及其说明、必要的参阅资料"
theorem rule_11d725c005da_75 (f : Key → Fact) :
    evaluate check_11d725c005da_75 f = .opposed ↔ Opposed check_11d725c005da_75 f :=
  opposed_iff _ _
example : probes check_11d725c005da_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第七条（节选）　市、县（区）人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当包含本行政区域内安肇新河流域水环境保护、水污染防治工作情况。
阶段义务
-/
def check_f29a83a2fd30_7 : Clause := .duty "市、县（区）人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时" "" "包含本行政区域内安肇新河流域水环境保护、水污染防治工作情况"
theorem rule_f29a83a2fd30_7 (f : Key → Fact) :
    evaluate check_f29a83a2fd30_7 f = .opposed ↔ Opposed check_f29a83a2fd30_7 f :=
  opposed_iff _ _
example : probes check_f29a83a2fd30_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第十四条（节选）　发生突发水污染事件时，事发地人民政府及其生态环境主管部门应当及时通报相邻行政区域同级人民政府及其生态环境主管部门。
阶段义务
-/
def check_f29a83a2fd30_14 : Clause := .duty "发生突发水污染事件时" "事发地人民政府及其生态环境主管部门" "及时通报相邻行政区域同级人民政府及其生态环境主管部门"
theorem rule_f29a83a2fd30_14 (f : Key → Fact) :
    evaluate check_f29a83a2fd30_14 f = .opposed ↔ Opposed check_f29a83a2fd30_14 f :=
  opposed_iff _ _
example : probes check_f29a83a2fd30_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第四十六条（节选）　物业行政主管部门及其他相关行政主管部门、相关专业经营单位在接到物业服务人的报告或者通知后，应当依法及时采取处理措施。
阶段义务
-/
def check_cbae8a51b995_46 : Clause := .duty "物业行政主管部门及其他相关行政主管部门、相关专业经营单位在接到物业服务人的报告或者通知后" "" "依法及时采取处理措施"
theorem rule_cbae8a51b995_46 (f : Key → Fact) :
    evaluate check_cbae8a51b995_46 f = .opposed ↔ Opposed check_cbae8a51b995_46 f :=
  opposed_iff _ _
example : probes check_cbae8a51b995_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第五十八条（节选）　物业共用部位和共用设施设备以及专业经营设施设备进行维修、更新、改造时，业主、物业使用人、物业服务人应当予以配合。
阶段义务
-/
def check_cbae8a51b995_58 : Clause := .duty "物业共用部位和共用设施设备以及专业经营设施设备进行维修、更新、改造时" "业主、物业使用人、物业服务人" "予以配合"
theorem rule_cbae8a51b995_58 (f : Key → Fact) :
    evaluate check_cbae8a51b995_58 f = .opposed ↔ Opposed check_cbae8a51b995_58 f :=
  opposed_iff _ _
example : probes check_cbae8a51b995_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
