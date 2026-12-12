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

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第二十条（节选）　后期开发物业交付使用后，应当增补业主委员会委员。
阶段义务
-/
def check_5f4a28452e50_20 : Clause := .duty "后期开发物业交付使用后" "" "增补业主委员会委员"
theorem rule_5f4a28452e50_20 (f : Key → Fact) :
    evaluate check_5f4a28452e50_20 f = .opposed ↔ Opposed check_5f4a28452e50_20 f :=
  opposed_iff _ _
example : probes check_5f4a28452e50_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第五十七条（节选）　业主委员会成立后，物业服务人应当将经审计的公共收益会计资料及款项移交给业主委员会。
阶段义务
-/
def check_5f4a28452e50_57 : Clause := .duty "业主委员会成立后" "物业服务人" "将经审计的公共收益会计资料及款项移交给业主委员会"
theorem rule_5f4a28452e50_57 (f : Key → Fact) :
    evaluate check_5f4a28452e50_57 f = .opposed ↔ Opposed check_5f4a28452e50_57 f :=
  opposed_iff _ _
example : probes check_5f4a28452e50_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十五条（节选）　未经该证明商标注册人许可，任何单位和个人不得擅自使用英德红茶证明商标。
批准或同意等前提
-/
def check_91177504fb57_15 : Clause := .ban "未经该证明商标注册人许可" "任何单位和个人" "擅自使用英德红茶证明商标"
theorem rule_91177504fb57_15 (f : Key → Fact) :
    evaluate check_91177504fb57_15 f = .opposed ↔ Opposed check_91177504fb57_15 f :=
  opposed_iff _ _
example : probes check_91177504fb57_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第十五条（节选）　立法建议项目列入市人民代表大会常务委员会年度立法计划前，应当进行论证。
阶段义务
-/
def check_90a8829823c6_15 : Clause := .duty "立法建议项目列入市人民代表大会常务委员会年度立法计划前" "" "进行论证"
theorem rule_90a8829823c6_15 (f : Key → Fact) :
    evaluate check_90a8829823c6_15 f = .opposed ↔ Opposed check_90a8829823c6_15 f :=
  opposed_iff _ _
example : probes check_90a8829823c6_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第四十一条（节选）　市人民代表大会常务委员会收到提请审议的地方性法规案后，有关的专门委员会或者常务委员会工作机构应当提出审议意见或者初步审查意见。
阶段义务
-/
def check_90a8829823c6_41 : Clause := .duty "市人民代表大会常务委员会收到提请审议的地方性法规案后" "有关的专门委员会或者常务委员会工作机构" "提出审议意见或者初步审查意见"
theorem rule_90a8829823c6_41 (f : Key → Fact) :
    evaluate check_90a8829823c6_41 f = .opposed ↔ Opposed check_90a8829823c6_41 f :=
  opposed_iff _ _
example : probes check_90a8829823c6_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第四十四条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_90a8829823c6_44 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_90a8829823c6_44 (f : Key → Fact) :
    evaluate check_90a8829823c6_44 f = .opposed ↔ Opposed check_90a8829823c6_44 f :=
  opposed_iff _ _
example : probes check_90a8829823c6_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第五十五条（节选）　专门委员会审议地方性法规案时，应当召开全体会议。
阶段义务
-/
def check_90a8829823c6_55 : Clause := .duty "专门委员会审议地方性法规案时" "" "召开全体会议"
theorem rule_90a8829823c6_55 (f : Key → Fact) :
    evaluate check_90a8829823c6_55 f = .opposed ↔ Opposed check_90a8829823c6_55 f :=
  opposed_iff _ _
example : probes check_90a8829823c6_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第五十六条（节选）　专门委员会之间、常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_90a8829823c6_56 : Clause := .duty "专门委员会之间、常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_90a8829823c6_56 (f : Key → Fact) :
    evaluate check_90a8829823c6_56 f = .opposed ↔ Opposed check_90a8829823c6_56 f :=
  opposed_iff _ _
example : probes check_90a8829823c6_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第十六条（节选）　各级防汛防旱防风指挥机构在编制本行政区域的防汛应急预案时，应当将暴雨预警纳入应急响应启动条件。
阶段义务
-/
def check_c983fd148268_16 : Clause := .duty "各级防汛防旱防风指挥机构在编制本行政区域的防汛应急预案时" "" "将暴雨预警纳入应急响应启动条件"
theorem rule_c983fd148268_16 (f : Key → Fact) :
    evaluate check_c983fd148268_16 f = .opposed ↔ Opposed check_c983fd148268_16 f :=
  opposed_iff _ _
example : probes check_c983fd148268_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第十八条（节选）　行业主管部门和有关单位接收到暴雨灾害预警信息后，应当及时向本行业、本系统传播。
阶段义务
-/
def check_c983fd148268_18 : Clause := .duty "行业主管部门和有关单位接收到暴雨灾害预警信息后" "" "及时向本行业、本系统传播"
theorem rule_c983fd148268_18 (f : Key → Fact) :
    evaluate check_c983fd148268_18 f = .opposed ↔ Opposed check_c983fd148268_18 f :=
  opposed_iff _ _
example : probes check_c983fd148268_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第二十二条（节选）　紧急情况解除后，发布决定、命令的人民政府应当及时通知被转移人员。
阶段义务
-/
def check_c983fd148268_22 : Clause := .duty "紧急情况解除后" "发布决定、命令的人民政府" "及时通知被转移人员"
theorem rule_c983fd148268_22 (f : Key → Fact) :
    evaluate check_c983fd148268_22 f = .opposed ↔ Opposed check_c983fd148268_22 f :=
  opposed_iff _ _
example : probes check_c983fd148268_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二十一条（节选）　取得乡村建设规划许可证的农村村民在住宅建设开工前，应当向乡镇人民政府提出验线的书面申请。
阶段义务
-/
def check_410b59294965_21 : Clause := .duty "取得乡村建设规划许可证的农村村民在住宅建设开工前" "" "向乡镇人民政府提出验线的书面申请"
theorem rule_410b59294965_21 (f : Key → Fact) :
    evaluate check_410b59294965_21 f = .opposed ↔ Opposed check_410b59294965_21 f :=
  opposed_iff _ _
example : probes check_410b59294965_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
