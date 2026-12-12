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

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门在制定涉及行业利益的公共政策、行政措施、行业发展规划或者技术标准时，应当听取相关行业协会商会的意见。
阶段义务
-/
def check_48e94eece620_9 : Clause := .duty "市、县（区）人民政府及其有关部门在制定涉及行业利益的公共政策、行政措施、行业发展规划或者技术标准时" "" "听取相关行业协会商会的意见"
theorem rule_48e94eece620_9 (f : Key → Fact) :
    evaluate check_48e94eece620_9 f = .opposed ↔ Opposed check_48e94eece620_9 f :=
  opposed_iff _ _
example : probes check_48e94eece620_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第十八条（节选）　解除查封、扣押后，应当立即退还财物。
阶段义务
-/
def check_dd412df72c76_18 : Clause := .duty "解除查封、扣押后" "" "立即退还财物"
theorem rule_dd412df72c76_18 (f : Key → Fact) :
    evaluate check_dd412df72c76_18 f = .opposed ↔ Opposed check_dd412df72c76_18 f :=
  opposed_iff _ _
example : probes check_dd412df72c76_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第二十二条（节选）　自然资源和规划部门在审核规划方案时，应当对规划图纸中标注的物业服务用房的位置、面积进行审核。
阶段义务
-/
def check_f884e4c798b8_22 : Clause := .duty "自然资源和规划部门在审核规划方案时" "" "对规划图纸中标注的物业服务用房的位置、面积进行审核"
theorem rule_f884e4c798b8_22 (f : Key → Fact) :
    evaluate check_f884e4c798b8_22 f = .opposed ↔ Opposed check_f884e4c798b8_22 f :=
  opposed_iff _ _
example : probes check_f884e4c798b8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第二十六条（节选）　公安、自然资源、民政、交通运输、住房和城乡建设、文化和旅游、城市管理等部门制作辖区地图、命名道路、开发公众服务平台、建设公共交通站点、设置旅游交通标识时，应当体现革命遗址遗迹相关内容。
阶段义务
-/
def check_11cf1ac2f1c6_26 : Clause := .duty "公安、自然资源、民政、交通运输、住房和城乡建设、文化和旅游、城市管理等部门制作辖区地图、命名道路、开发公众服务平台、建设公共交通站点、设置旅游交通标识时" "" "体现革命遗址遗迹相关内容"
theorem rule_11cf1ac2f1c6_26 (f : Key → Fact) :
    evaluate check_11cf1ac2f1c6_26 f = .opposed ↔ Opposed check_11cf1ac2f1c6_26 f :=
  opposed_iff _ _
example : probes check_11cf1ac2f1c6_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第三条（节选）　县级以上人民政府每年在向本级人民代表大会或者常务委员会报告环境状况和环境保护目标完成情况时，应当报告饮用水水源环境保护情况。
阶段义务
-/
def check_6db625576631_3 : Clause := .duty "县级以上人民政府每年在向本级人民代表大会或者常务委员会报告环境状况和环境保护目标完成情况时" "" "报告饮用水水源环境保护情况"
theorem rule_6db625576631_3 (f : Key → Fact) :
    evaluate check_6db625576631_3 f = .opposed ↔ Opposed check_6db625576631_3 f :=
  opposed_iff _ _
example : probes check_6db625576631_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
