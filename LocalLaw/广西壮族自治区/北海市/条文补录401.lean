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

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第二十条（节选）　树木移植后一年内未成活的，移植树木的单位或者个人应当在第一个绿化季节补植相应的树木。
条件义务
-/
def check_5beb8b9688e2_20 : Clause := .duty "树木移植后一年内未成活的" "移植树木的单位或者个人" "在第一个绿化季节补植相应的树木"
theorem rule_5beb8b9688e2_20 (f : Key → Fact) :
    evaluate check_5beb8b9688e2_20 f = .opposed ↔ Opposed check_5beb8b9688e2_20 f :=
  opposed_iff _ _
example : probes check_5beb8b9688e2_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第九条（节选）　兼营食品销售和餐饮服务的，应当依法取得食品经营许可。
条件义务
-/
def check_81b656b923e3_9 : Clause := .duty "兼营食品销售和餐饮服务的" "" "依法取得食品经营许可"
theorem rule_81b656b923e3_9 (f : Key → Fact) :
    evaluate check_81b656b923e3_9 f = .opposed ↔ Opposed check_81b656b923e3_9 f :=
  opposed_iff _ _
example : probes check_81b656b923e3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第三十条（节选）　单位和个人建设建（构）筑物的，应当依法办理建设批准手续。
条件义务
-/
def check_f3bf2095b7ad_30 : Clause := .duty "单位和个人建设建（构）筑物的" "" "依法办理建设批准手续"
theorem rule_f3bf2095b7ad_30 (f : Key → Fact) :
    evaluate check_f3bf2095b7ad_30 f = .opposed ↔ Opposed check_f3bf2095b7ad_30 f :=
  opposed_iff _ _
example : probes check_f3bf2095b7ad_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第九条（节选）　在本市开采高岭土矿、石英砂矿等本地区特色矿种的，应当进行深加工。
条件义务
-/
def check_acc68d3d4573_9 : Clause := .duty "在本市开采高岭土矿、石英砂矿等本地区特色矿种的" "" "进行深加工"
theorem rule_acc68d3d4573_9 (f : Key → Fact) :
    evaluate check_acc68d3d4573_9 f = .opposed ↔ Opposed check_acc68d3d4573_9 f :=
  opposed_iff _ _
example : probes check_acc68d3d4573_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十四条（节选）　未收到恢复供电通知的，不得擅自恢复供电。
条件禁止
-/
def check_acc68d3d4573_14 : Clause := .ban "未收到恢复供电通知的" "" "擅自恢复供电"
theorem rule_acc68d3d4573_14 (f : Key → Fact) :
    evaluate check_acc68d3d4573_14 f = .opposed ↔ Opposed check_acc68d3d4573_14 f :=
  opposed_iff _ _
example : probes check_acc68d3d4573_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第三十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_321b9ca12ad7_33 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_321b9ca12ad7_33 (f : Key → Fact) :
    evaluate check_321b9ca12ad7_33 f = .opposed ↔ Opposed check_321b9ca12ad7_33 f :=
  opposed_iff _ _
example : probes check_321b9ca12ad7_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第五十三条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_321b9ca12ad7_53 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_321b9ca12ad7_53 (f : Key → Fact) :
    evaluate check_321b9ca12ad7_53 f = .opposed ↔ Opposed check_321b9ca12ad7_53 f :=
  opposed_iff _ _
example : probes check_321b9ca12ad7_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七十条（节选）　地方性法规部分条文被修改的，应当公布新的文本。
条件义务
-/
def check_321b9ca12ad7_70 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的文本"
theorem rule_321b9ca12ad7_70 (f : Key → Fact) :
    evaluate check_321b9ca12ad7_70 f = .opposed ↔ Opposed check_321b9ca12ad7_70 f :=
  opposed_iff _ _
example : probes check_321b9ca12ad7_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七十二条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当书面向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_321b9ca12ad7_72 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "书面向市人民代表大会常务委员会说明情况"
theorem rule_321b9ca12ad7_72 (f : Key → Fact) :
    evaluate check_321b9ca12ad7_72 f = .opposed ↔ Opposed check_321b9ca12ad7_72 f :=
  opposed_iff _ _
example : probes check_321b9ca12ad7_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第十二条（节选）　市、县（区）网格化服务管理机构应当会同相关网格化服务管理联动部门编制网格化服务管理事项清单，并向社会公布。
并列义务
-/
def check_bd1c3c02e585_12 : Clause := .both "市、县（区）网格化服务管理机构" "会同相关网格化服务管理联动部门编制网格化服务管理事项清单" "向社会公布"
theorem rule_bd1c3c02e585_12 (f : Key → Fact) :
    evaluate check_bd1c3c02e585_12 f = .opposed ↔ Opposed check_bd1c3c02e585_12 f :=
  opposed_iff _ _
example : probes check_bd1c3c02e585_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第十三条（节选）　未纳入网格化服务管理事项清单的，不得要求网格工作人员办理或者协助。
条件禁止
-/
def check_bd1c3c02e585_13 : Clause := .ban "未纳入网格化服务管理事项清单的" "" "要求网格工作人员办理或者协助"
theorem rule_bd1c3c02e585_13 (f : Key → Fact) :
    evaluate check_bd1c3c02e585_13 f = .opposed ↔ Opposed check_bd1c3c02e585_13 f :=
  opposed_iff _ _
example : probes check_bd1c3c02e585_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
