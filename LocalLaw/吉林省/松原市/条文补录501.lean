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

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第二十七条（节选）　常务委员会会议审议法规案时，应当邀请相关领域的省人民代表大会代表、市人民代表大会代表列席会议。
阶段义务
-/
def check_d308f6e77b95_27 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请相关领域的省人民代表大会代表、市人民代表大会代表列席会议"
theorem rule_d308f6e77b95_27 (f : Key → Fact) :
    evaluate check_d308f6e77b95_27 f = .opposed ↔ Opposed check_d308f6e77b95_27 f :=
  opposed_iff _ _
example : probes check_d308f6e77b95_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第三十五条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_d308f6e77b95_35 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_d308f6e77b95_35 (f : Key → Fact) :
    evaluate check_d308f6e77b95_35 f = .opposed ↔ Opposed check_d308f6e77b95_35 f :=
  opposed_iff _ _
example : probes check_d308f6e77b95_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第十条（节选）　自然资源管理部门在审批建设项目用地时，应当保证热源厂、热力站、中继泵站和供热管线等建设用地。
阶段义务
-/
def check_940757cafb8c_10 : Clause := .duty "自然资源管理部门在审批建设项目用地时" "" "保证热源厂、热力站、中继泵站和供热管线等建设用地"
theorem rule_940757cafb8c_10 (f : Key → Fact) :
    evaluate check_940757cafb8c_10 f = .opposed ↔ Opposed check_940757cafb8c_10 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第二十四条（节选）　价格主管部门在确定和调整城市供热价格时，应当依据相关法律、法规规定开展。
阶段义务
-/
def check_940757cafb8c_24 : Clause := .duty "价格主管部门在确定和调整城市供热价格时" "" "依据相关法律、法规规定开展"
theorem rule_940757cafb8c_24 (f : Key → Fact) :
    evaluate check_940757cafb8c_24 f = .opposed ↔ Opposed check_940757cafb8c_24 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第二十六条（节选）　热用户的用热权益不能得到有效保障时，热经营企业不得退出或者部分退出供热经营活动。
阶段禁止
-/
def check_940757cafb8c_26 : Clause := .ban "热用户的用热权益不能得到有效保障时" "热经营企业" "退出或者部分退出供热经营活动"
theorem rule_940757cafb8c_26 (f : Key → Fact) :
    evaluate check_940757cafb8c_26 f = .opposed ↔ Opposed check_940757cafb8c_26 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第三十六条（节选）　涉及城市供热设施安全的建设工程开工前，建设单位应当向有管理权的单位查明供热管网情况。
阶段义务
-/
def check_940757cafb8c_36 : Clause := .duty "涉及城市供热设施安全的建设工程开工前" "建设单位" "向有管理权的单位查明供热管网情况"
theorem rule_940757cafb8c_36 (f : Key → Fact) :
    evaluate check_940757cafb8c_36 f = .opposed ↔ Opposed check_940757cafb8c_36 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十三条（节选）　主要街道两侧的建筑物、构筑物前，应当选用透景、半透景的围墙、栅栏或者绿篱、花池、草坪作为分界。
阶段义务
-/
def check_aa906319a45d_13 : Clause := .duty "主要街道两侧的建筑物、构筑物前" "" "选用透景、半透景的围墙、栅栏或者绿篱、花池、草坪作为分界"
theorem rule_aa906319a45d_13 (f : Key → Fact) :
    evaluate check_aa906319a45d_13 f = .opposed ↔ Opposed check_aa906319a45d_13 f :=
  opposed_iff _ _
example : probes check_aa906319a45d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第十七条（节选）　审查工程建设项目的附属绿化工程设计方案时，应当审查设计单位的风景园林工程设计资质证书、城市园林绿化工程设计方案。
阶段义务
-/
def check_30543a89d603_17 : Clause := .duty "审查工程建设项目的附属绿化工程设计方案时" "" "审查设计单位的风景园林工程设计资质证书、城市园林绿化工程设计方案"
theorem rule_30543a89d603_17 (f : Key → Fact) :
    evaluate check_30543a89d603_17 f = .opposed ↔ Opposed check_30543a89d603_17 f :=
  opposed_iff _ _
example : probes check_30543a89d603_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第三十三条（节选）　爱国卫生监督员在履行职责时，应当主动出示相关证件。
阶段义务
-/
def check_a3af22f897c6_33 : Clause := .duty "爱国卫生监督员在履行职责时" "" "主动出示相关证件"
theorem rule_a3af22f897c6_33 (f : Key → Fact) :
    evaluate check_a3af22f897c6_33 f = .opposed ↔ Opposed check_a3af22f897c6_33 f :=
  opposed_iff _ _
example : probes check_a3af22f897c6_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
