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

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第二十七条（节选）　基本设施出现故障的，应当及时更换、维修。
条件义务
-/
def check_95c5dd905a4d_27 : Clause := .duty "基本设施出现故障的" "" "及时更换、维修"
theorem rule_95c5dd905a4d_27 (f : Key → Fact) :
    evaluate check_95c5dd905a4d_27 f = .opposed ↔ Opposed check_95c5dd905a4d_27 f :=
  opposed_iff _ _
example : probes check_95c5dd905a4d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第十条（节选）　未取得《建筑垃圾处置（排放）许可证》的，不得排放建筑垃圾。
条件禁止
-/
def check_409349986b61_10 : Clause := .ban "未取得《建筑垃圾处置（排放）许可证》的" "" "排放建筑垃圾"
theorem rule_409349986b61_10 (f : Key → Fact) :
    evaluate check_409349986b61_10 f = .opposed ↔ Opposed check_409349986b61_10 f :=
  opposed_iff _ _
example : probes check_409349986b61_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第十三条（节选）　施工场地建筑垃圾排放量超过三万立方米或者施工工期超过半年的，施工单位应当在建设施工现场安装监控管理系统。
条件义务
-/
def check_409349986b61_13 : Clause := .duty "施工场地建筑垃圾排放量超过三万立方米或者施工工期超过半年的" "施工单位" "在建设施工现场安装监控管理系统"
theorem rule_409349986b61_13 (f : Key → Fact) :
    evaluate check_409349986b61_13 f = .opposed ↔ Opposed check_409349986b61_13 f :=
  opposed_iff _ _
example : probes check_409349986b61_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第八条（节选）　举报经查证属实的，应当按照有关规定给予奖励。
条件义务
-/
def check_74554da5cc20_8 : Clause := .duty "举报经查证属实的" "" "按照有关规定给予奖励"
theorem rule_74554da5cc20_8 (f : Key → Fact) :
    evaluate check_74554da5cc20_8 f = .opposed ↔ Opposed check_74554da5cc20_8 f :=
  opposed_iff _ _
example : probes check_74554da5cc20_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第八条（节选）　地方性法规所依据的上位法已经修改、废止或者所规范事项存在明显滞后不适合继续适用的，制定机关应当予以修改或者废止。
条件义务
-/
def check_905f717b5231_8 : Clause := .duty "地方性法规所依据的上位法已经修改、废止或者所规范事项存在明显滞后不适合继续适用的" "制定机关" "予以修改或者废止"
theorem rule_905f717b5231_8 (f : Key → Fact) :
    evaluate check_905f717b5231_8 f = .opposed ↔ Opposed check_905f717b5231_8 f :=
  opposed_iff _ _
example : probes check_905f717b5231_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第三十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_905f717b5231_35 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_905f717b5231_35 (f : Key → Fact) :
    evaluate check_905f717b5231_35 f = .opposed ↔ Opposed check_905f717b5231_35 f :=
  opposed_iff _ _
example : probes check_905f717b5231_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第四十三条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_905f717b5231_43 : Clause := .duty "对有关专门委员会的审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_905f717b5231_43 (f : Key → Fact) :
    evaluate check_905f717b5231_43 f = .opposed ↔ Opposed check_905f717b5231_43 f :=
  opposed_iff _ _
example : probes check_905f717b5231_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第五十五条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_905f717b5231_55 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_905f717b5231_55 (f : Key → Fact) :
    evaluate check_905f717b5231_55 f = .opposed ↔ Opposed check_905f717b5231_55 f :=
  opposed_iff _ _
example : probes check_905f717b5231_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第八条（节选）　市、县（区）人民政府应当保障违法建设防控和查处工作经费，并将其纳入本级财政预算。
并列义务
-/
def check_1160d2022599_8 : Clause := .both "市、县（区）人民政府" "保障违法建设防控和查处工作经费" "将其纳入本级财政预算"
theorem rule_1160d2022599_8 (f : Key → Fact) :
    evaluate check_1160d2022599_8 f = .opposed ↔ Opposed check_1160d2022599_8 f :=
  opposed_iff _ _
example : probes check_1160d2022599_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第十六条（节选）　对无施工许可证的，不得开工建设。
条件禁止
-/
def check_1160d2022599_16 : Clause := .ban "对无施工许可证的" "" "开工建设"
theorem rule_1160d2022599_16 (f : Key → Fact) :
    evaluate check_1160d2022599_16 f = .opposed ↔ Opposed check_1160d2022599_16 f :=
  opposed_iff _ _
example : probes check_1160d2022599_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第十五条（节选）　市、县（区）人民政府文化主管部门应当会同相关部门编制文化生态保护区保护规划，并负责组织实施。
并列义务
-/
def check_7554250bfca3_15 : Clause := .both "市、县（区）人民政府文化主管部门" "会同相关部门编制文化生态保护区保护规划" "负责组织实施"
theorem rule_7554250bfca3_15 (f : Key → Fact) :
    evaluate check_7554250bfca3_15 f = .opposed ↔ Opposed check_7554250bfca3_15 f :=
  opposed_iff _ _
example : probes check_7554250bfca3_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
