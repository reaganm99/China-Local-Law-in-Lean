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

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第九条（节选）　建设单位申请建设工程规划许可时，应当提交管道燃气工程总平面图和工程所在地管道燃气经营者确认的燃气管道线路衔接技术方案。
阶段义务
-/
def check_481862debaf4_9 : Clause := .duty "建设单位申请建设工程规划许可时" "" "提交管道燃气工程总平面图和工程所在地管道燃气经营者确认的燃气管道线路衔接技术方案"
theorem rule_481862debaf4_9 (f : Key → Fact) :
    evaluate check_481862debaf4_9 f = .opposed ↔ Opposed check_481862debaf4_9 f :=
  opposed_iff _ _
example : probes check_481862debaf4_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第三十条（节选）　安装和维修人员在安装和维修燃气燃烧器具时，应当检查燃气燃烧器具是否属于合格产品。
阶段义务
-/
def check_481862debaf4_30 : Clause := .duty "安装和维修人员在安装和维修燃气燃烧器具时" "" "检查燃气燃烧器具是否属于合格产品"
theorem rule_481862debaf4_30 (f : Key → Fact) :
    evaluate check_481862debaf4_30 f = .opposed ↔ Opposed check_481862debaf4_30 f :=
  opposed_iff _ _
example : probes check_481862debaf4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第三十五条（节选）　建设单位在开工前，应当查明施工区域内地下燃气管道设施情况。
阶段义务
-/
def check_481862debaf4_35 : Clause := .duty "建设单位在开工前" "" "查明施工区域内地下燃气管道设施情况"
theorem rule_481862debaf4_35 (f : Key → Fact) :
    evaluate check_481862debaf4_35 f = .opposed ↔ Opposed check_481862debaf4_35 f :=
  opposed_iff _ _
example : probes check_481862debaf4_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第四十一条（节选）　安全隐患整改到位后，管道燃气经营者应当在保证安全的前提下及时恢复供气。
阶段义务
-/
def check_481862debaf4_41 : Clause := .duty "安全隐患整改到位后" "管道燃气经营者" "在保证安全的前提下及时恢复供气"
theorem rule_481862debaf4_41 (f : Key → Fact) :
    evaluate check_481862debaf4_41 f = .opposed ↔ Opposed check_481862debaf4_41 f :=
  opposed_iff _ _
example : probes check_481862debaf4_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
原文节选
第九条（节选）　医疗卫生机构在提供医疗卫生服务时，应当对患者进行健康教育。
阶段义务
-/
def check_76e8e76704ba_9 : Clause := .duty "医疗卫生机构在提供医疗卫生服务时" "" "对患者进行健康教育"
theorem rule_76e8e76704ba_9 (f : Key → Fact) :
    evaluate check_76e8e76704ba_9 f = .opposed ↔ Opposed check_76e8e76704ba_9 f :=
  opposed_iff _ _
example : probes check_76e8e76704ba_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第二十三条（节选）　驾驶人接受罚款处罚后，应当及时退还被扣留车辆。
阶段义务
-/
def check_4128eb28702e_23 : Clause := .duty "驾驶人接受罚款处罚后" "" "及时退还被扣留车辆"
theorem rule_4128eb28702e_23 (f : Key → Fact) :
    evaluate check_4128eb28702e_23 f = .opposed ↔ Opposed check_4128eb28702e_23 f :=
  opposed_iff _ _
example : probes check_4128eb28702e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第三十六条（节选）　专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_918c4982f5e0_36 : Clause := .duty "专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_918c4982f5e0_36 (f : Key → Fact) :
    evaluate check_918c4982f5e0_36 f = .opposed ↔ Opposed check_918c4982f5e0_36 f :=
  opposed_iff _ _
example : probes check_918c4982f5e0_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第四十八条（节选）　市人民代表大会常务委员会审议法规草案过程中，应当将法规草案及修改稿送省人民代表大会常务委员会法制工作机构征求意见。
阶段义务
-/
def check_918c4982f5e0_48 : Clause := .duty "市人民代表大会常务委员会审议法规草案过程中" "" "将法规草案及修改稿送省人民代表大会常务委员会法制工作机构征求意见"
theorem rule_918c4982f5e0_48 (f : Key → Fact) :
    evaluate check_918c4982f5e0_48 f = .opposed ↔ Opposed check_918c4982f5e0_48 f :=
  opposed_iff _ _
example : probes check_918c4982f5e0_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第五十二条（节选）　地方性法规公布后，市人民代表大会常务委员会法制工作机构应当及时将文本录入江西省法规规章规范性文件数据库。
阶段义务
-/
def check_918c4982f5e0_52 : Clause := .duty "地方性法规公布后" "市人民代表大会常务委员会法制工作机构" "及时将文本录入江西省法规规章规范性文件数据库"
theorem rule_918c4982f5e0_52 (f : Key → Fact) :
    evaluate check_918c4982f5e0_52 f = .opposed ↔ Opposed check_918c4982f5e0_52 f :=
  opposed_iff _ _
example : probes check_918c4982f5e0_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
