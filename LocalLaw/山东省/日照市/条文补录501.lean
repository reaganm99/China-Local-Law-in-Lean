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

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第三十一条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_7c2358d84109_31 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_7c2358d84109_31 (f : Key → Fact) :
    evaluate check_7c2358d84109_31 f = .opposed ↔ Opposed check_7c2358d84109_31 f :=
  opposed_iff _ _
example : probes check_7c2358d84109_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第二十三条（节选）　未经授权，不得擅自使用。
批准或同意等前提
-/
def check_c8919a5c769c_23 : Clause := .ban "未经授权" "" "擅自使用"
theorem rule_c8919a5c769c_23 (f : Key → Fact) :
    evaluate check_c8919a5c769c_23 f = .opposed ↔ Opposed check_c8919a5c769c_23 f :=
  opposed_iff _ _
example : probes check_c8919a5c769c_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第二十四条（节选）　载运危险货物的船舶在装货前，应当检查拟装船货物的运输资料和适运状况。
阶段义务
-/
def check_7d936bc43c44_24 : Clause := .duty "载运危险货物的船舶在装货前" "" "检查拟装船货物的运输资料和适运状况"
theorem rule_7d936bc43c44_24 (f : Key → Fact) :
    evaluate check_7d936bc43c44_24 f = .opposed ↔ Opposed check_7d936bc43c44_24 f :=
  opposed_iff _ _
example : probes check_7d936bc43c44_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第二十三条（节选）　当气象、海洋部门发布的海上风浪预报等级超过海洋牧场平台抗风浪等级时，所有人员应当撤离。
阶段义务
-/
def check_8be92b1744b7_23 : Clause := .duty "当气象、海洋部门发布的海上风浪预报等级超过海洋牧场平台抗风浪等级时" "所有人员" "撤离"
theorem rule_8be92b1744b7_23 (f : Key → Fact) :
    evaluate check_8be92b1744b7_23 f = .opposed ↔ Opposed check_8be92b1744b7_23 f :=
  opposed_iff _ _
example : probes check_8be92b1744b7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第十条（节选）　未经依法批准，不得占用沿海防护林、沙滩、湿地、礁石、海域。
批准或同意等前提
-/
def check_1fb9812f3fb9_10 : Clause := .ban "未经依法批准" "" "占用沿海防护林、沙滩、湿地、礁石、海域"
theorem rule_1fb9812f3fb9_10 (f : Key → Fact) :
    evaluate check_1fb9812f3fb9_10 f = .opposed ↔ Opposed check_1fb9812f3fb9_10 f :=
  opposed_iff _ _
example : probes check_1fb9812f3fb9_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十八条（节选）　供水主管部门接到报告后，应当通报生态环境、疾病预防控制、水利等部门。
阶段义务
-/
def check_bf14dc861168_28 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、疾病预防控制、水利等部门"
theorem rule_bf14dc861168_28 (f : Key → Fact) :
    evaluate check_bf14dc861168_28 f = .opposed ↔ Opposed check_bf14dc861168_28 f :=
  opposed_iff _ _
example : probes check_bf14dc861168_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
