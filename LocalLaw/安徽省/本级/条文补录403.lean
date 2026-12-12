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

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十一条（节选）　通过网络食品交易第三方平台和自建网站等方式销售食品的，应当依法取得食品生产经营许可或者小餐饮备案证明。
条件义务
-/
def check_fc44524b33ec_21 : Clause := .duty "通过网络食品交易第三方平台和自建网站等方式销售食品的" "" "依法取得食品生产经营许可或者小餐饮备案证明"
theorem rule_fc44524b33ec_21 (f : Key → Fact) :
    evaluate check_fc44524b33ec_21 f = .opposed ↔ Opposed check_fc44524b33ec_21 f :=
  opposed_iff _ _
example : probes check_fc44524b33ec_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十三条（节选）　利用自动售货设备销售食品的，应当在自动售货设备的显著位置公示经营者的名称、地址、联系方式、食品经营许可证编号等信息。
条件义务
-/
def check_fc44524b33ec_23 : Clause := .duty "利用自动售货设备销售食品的" "" "在自动售货设备的显著位置公示经营者的名称、地址、联系方式、食品经营许可证编号等信息"
theorem rule_fc44524b33ec_23 (f : Key → Fact) :
    evaluate check_fc44524b33ec_23 f = .opposed ↔ Opposed check_fc44524b33ec_23 f :=
  opposed_iff _ _
example : probes check_fc44524b33ec_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第四十六条（节选）　县级人民政府食品安全监督管理部门的派出机构收到小餐饮、食品摊贩备案材料的，应当派人到经营场所进行现场核查。
条件义务
-/
def check_fc44524b33ec_46 : Clause := .duty "县级人民政府食品安全监督管理部门的派出机构收到小餐饮、食品摊贩备案材料的" "" "派人到经营场所进行现场核查"
theorem rule_fc44524b33ec_46 (f : Key → Fact) :
    evaluate check_fc44524b33ec_46 f = .opposed ↔ Opposed check_fc44524b33ec_46 f :=
  opposed_iff _ _
example : probes check_fc44524b33ec_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第二十七条（节选）　通过水路运输危险化学品的，应当遵守法律、行政法规以及国务院交通运输主管部门关于危险货物水路运输安全的规定。
条件义务
-/
def check_18b619e11c8a_27 : Clause := .duty "通过水路运输危险化学品的" "" "遵守法律、行政法规以及国务院交通运输主管部门关于危险货物水路运输安全的规定"
theorem rule_18b619e11c8a_27 (f : Key → Fact) :
    evaluate check_18b619e11c8a_27 f = .opposed ↔ Opposed check_18b619e11c8a_27 f :=
  opposed_iff _ _
example : probes check_18b619e11c8a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第二十八条（节选）　县级以上人民政府环境保护主管部门应当定期开展对饮用水水源环境状况的评估，并将评估结果报告本级人民政府。
并列义务
-/
def check_18b619e11c8a_28 : Clause := .both "县级以上人民政府环境保护主管部门" "定期开展对饮用水水源环境状况的评估" "将评估结果报告本级人民政府"
theorem rule_18b619e11c8a_28 (f : Key → Fact) :
    evaluate check_18b619e11c8a_28 f = .opposed ↔ Opposed check_18b619e11c8a_28 f :=
  opposed_iff _ _
example : probes check_18b619e11c8a_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第三十二条（节选）　饮用水水源污染事故跨行政区域的，应当及时将有关情况通报可能受污染事故影响地区的人民政府和共同的上一级人民政府。
条件义务
-/
def check_18b619e11c8a_32 : Clause := .duty "饮用水水源污染事故跨行政区域的" "" "及时将有关情况通报可能受污染事故影响地区的人民政府和共同的上一级人民政府"
theorem rule_18b619e11c8a_32 (f : Key → Fact) :
    evaluate check_18b619e11c8a_32 f = .opposed ↔ Opposed check_18b619e11c8a_32 f :=
  opposed_iff _ _
example : probes check_18b619e11c8a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第十二条（节选）　建设项目的环境影响报告书、报告表未依法经有审批权的生态环境主管部门审查或者审查后未予批准的，建设单位不得开工建设。
条件禁止
-/
def check_f2a9deaf6849_12 : Clause := .ban "建设项目的环境影响报告书、报告表未依法经有审批权的生态环境主管部门审查或者审查后未予批准的" "建设单位" "开工建设"
theorem rule_f2a9deaf6849_12 (f : Key → Fact) :
    evaluate check_f2a9deaf6849_12 f = .opposed ↔ Opposed check_f2a9deaf6849_12 f :=
  opposed_iff _ _
example : probes check_f2a9deaf6849_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第二十七条（节选）　排污单位间歇排放水污染物的，应当按照生态环境主管部门核定的时间排放。
条件义务
-/
def check_f2a9deaf6849_27 : Clause := .duty "排污单位间歇排放水污染物的" "" "按照生态环境主管部门核定的时间排放"
theorem rule_f2a9deaf6849_27 (f : Key → Fact) :
    evaluate check_f2a9deaf6849_27 f = .opposed ↔ Opposed check_f2a9deaf6849_27 f :=
  opposed_iff _ _
example : probes check_f2a9deaf6849_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第三十二条（节选）　污水集中处理设施正常运行经费不足的，当地市、县人民政府应当统筹安排。
条件义务
-/
def check_f2a9deaf6849_32 : Clause := .duty "污水集中处理设施正常运行经费不足的" "当地市、县人民政府" "统筹安排"
theorem rule_f2a9deaf6849_32 (f : Key → Fact) :
    evaluate check_f2a9deaf6849_32 f = .opposed ↔ Opposed check_f2a9deaf6849_32 f :=
  opposed_iff _ _
example : probes check_f2a9deaf6849_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第三十五条（节选）　确需建设生活垃圾填埋场的，应当按照国家规定的技术规范采取防渗漏等措施。
条件义务
-/
def check_f2a9deaf6849_35 : Clause := .duty "确需建设生活垃圾填埋场的" "" "按照国家规定的技术规范采取防渗漏等措施"
theorem rule_f2a9deaf6849_35 (f : Key → Fact) :
    evaluate check_f2a9deaf6849_35 f = .opposed ↔ Opposed check_f2a9deaf6849_35 f :=
  opposed_iff _ _
example : probes check_f2a9deaf6849_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第九条（节选）　确因保护管理及工程需要进行临时建设的，应当经管委会批准。
条件义务
-/
def check_f60178427837_9 : Clause := .duty "确因保护管理及工程需要进行临时建设的" "" "经管委会批准"
theorem rule_f60178427837_9 (f : Key → Fact) :
    evaluate check_f60178427837_9 f = .opposed ↔ Opposed check_f60178427837_9 f :=
  opposed_iff _ _
example : probes check_f60178427837_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
