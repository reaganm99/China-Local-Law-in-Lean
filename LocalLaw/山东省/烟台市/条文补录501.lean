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

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第三十五条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_77fa3048e858_35 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_77fa3048e858_35 (f : Key → Fact) :
    evaluate check_77fa3048e858_35 f = .opposed ↔ Opposed check_77fa3048e858_35 f :=
  opposed_iff _ _
example : probes check_77fa3048e858_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第十八条（节选）　供水单位接到城市公共供水设施发生跑水、漏水等故障报告后，应当立即组织抢修。
阶段义务
-/
def check_331ac3496683_18 : Clause := .duty "供水单位接到城市公共供水设施发生跑水、漏水等故障报告后" "" "立即组织抢修"
theorem rule_331ac3496683_18 (f : Key → Fact) :
    evaluate check_331ac3496683_18 f = .opposed ↔ Opposed check_331ac3496683_18 f :=
  opposed_iff _ _
example : probes check_331ac3496683_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第三十六条（节选）　新建、改建、扩建的建筑物对水压要求超过城市公共供水管网服务压力时，应当配套建设二次供水设施。
阶段义务
-/
def check_331ac3496683_36 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城市公共供水管网服务压力时" "" "配套建设二次供水设施"
theorem rule_331ac3496683_36 (f : Key → Fact) :
    evaluate check_331ac3496683_36 f = .opposed ↔ Opposed check_331ac3496683_36 f :=
  opposed_iff _ _
example : probes check_331ac3496683_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第三十条（节选）　生产经营单位发生生产安全事故后，应当立即启动应急救援预案。
阶段义务
-/
def check_a3518b1c0700_30 : Clause := .duty "生产经营单位发生生产安全事故后" "" "立即启动应急救援预案"
theorem rule_a3518b1c0700_30 (f : Key → Fact) :
    evaluate check_a3518b1c0700_30 f = .opposed ↔ Opposed check_a3518b1c0700_30 f :=
  opposed_iff _ _
example : probes check_a3518b1c0700_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第三十一条（节选）　生产安全事故发生后，市、区（市）人民政府应当按照国家、省关于事故等级和管理权限的有关规定开展事故调查。
阶段义务
-/
def check_a3518b1c0700_31 : Clause := .duty "生产安全事故发生后" "市、区（市）人民政府" "按照国家、省关于事故等级和管理权限的有关规定开展事故调查"
theorem rule_a3518b1c0700_31 (f : Key → Fact) :
    evaluate check_a3518b1c0700_31 f = .opposed ↔ Opposed check_a3518b1c0700_31 f :=
  opposed_iff _ _
example : probes check_a3518b1c0700_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十四条（节选）　山体修复治理责任人在山体修复治理过程中，不得对修复治理区域周边的生态环境造成新的破坏。
阶段禁止
-/
def check_7fc810291c8b_24 : Clause := .ban "山体修复治理责任人在山体修复治理过程中" "" "对修复治理区域周边的生态环境造成新的破坏"
theorem rule_7fc810291c8b_24 (f : Key → Fact) :
    evaluate check_7fc810291c8b_24 f = .opposed ↔ Opposed check_7fc810291c8b_24 f :=
  opposed_iff _ _
example : probes check_7fc810291c8b_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第十三条（节选）　房屋装饰装修前，房屋使用安全责任人应当告知物业服务企业或者其他管理人。
阶段义务
-/
def check_07aa9b60418a_13 : Clause := .duty "房屋装饰装修前" "房屋使用安全责任人" "告知物业服务企业或者其他管理人"
theorem rule_07aa9b60418a_13 (f : Key → Fact) :
    evaluate check_07aa9b60418a_13 f = .opposed ↔ Opposed check_07aa9b60418a_13 f :=
  opposed_iff _ _
example : probes check_07aa9b60418a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第九条（节选）　在政府部门招标投标活动中，不得以企业经营年限、注册资金、非强制资质认证、特定区域或者特定行业业绩等对民营经济组织额外设置限制条件。
阶段禁止
-/
def check_e5b0635233d0_9 : Clause := .ban "在政府部门招标投标活动中" "" "以企业经营年限、注册资金、非强制资质认证、特定区域或者特定行业业绩等对民营经济组织额外设置限制条件"
theorem rule_e5b0635233d0_9 (f : Key → Fact) :
    evaluate check_e5b0635233d0_9 f = .opposed ↔ Opposed check_e5b0635233d0_9 f :=
  opposed_iff _ _
example : probes check_e5b0635233d0_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第二十二条（节选）　配备甚高频（VHF）无线电装置的渔业船舶在航行、停泊、作业期间，应当保持在甚高频无线电话（VHF-16）守听。
阶段义务
-/
def check_f8f28f0c95a6_22 : Clause := .duty "配备甚高频（VHF）无线电装置的渔业船舶在航行、停泊、作业期间" "" "保持在甚高频无线电话（VHF-16）守听"
theorem rule_f8f28f0c95a6_22 (f : Key → Fact) :
    evaluate check_f8f28f0c95a6_22 f = .opposed ↔ Opposed check_f8f28f0c95a6_22 f :=
  opposed_iff _ _
example : probes check_f8f28f0c95a6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
