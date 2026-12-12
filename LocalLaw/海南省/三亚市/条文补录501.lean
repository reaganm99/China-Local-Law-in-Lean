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

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第二十六条（节选）　住房和城乡建设主管部门、产业园区管理机构组织配建中小学校、幼儿园的新建居住区项目竣工联合验收时，应当通知教育主管部门参加。
阶段义务
-/
def check_b5a4d57e07a4_26 : Clause := .duty "住房和城乡建设主管部门、产业园区管理机构组织配建中小学校、幼儿园的新建居住区项目竣工联合验收时" "" "通知教育主管部门参加"
theorem rule_b5a4d57e07a4_26 (f : Key → Fact) :
    evaluate check_b5a4d57e07a4_26 f = .opposed ↔ Opposed check_b5a4d57e07a4_26 f :=
  opposed_iff _ _
example : probes check_b5a4d57e07a4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第十一条（节选）　自然资源和规划主管部门在编制控制性详细规划时，应当会同园林绿化主管部门在公园周边划定一定范围的控制区。
阶段义务
-/
def check_e0227a6c11db_11 : Clause := .duty "自然资源和规划主管部门在编制控制性详细规划时" "" "会同园林绿化主管部门在公园周边划定一定范围的控制区"
theorem rule_e0227a6c11db_11 (f : Key → Fact) :
    evaluate check_e0227a6c11db_11 f = .opposed ↔ Opposed check_e0227a6c11db_11 f :=
  opposed_iff _ _
example : probes check_e0227a6c11db_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第三十七条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_f499fe853f4c_37 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_f499fe853f4c_37 (f : Key → Fact) :
    evaluate check_f499fe853f4c_37 f = .opposed ↔ Opposed check_f499fe853f4c_37 f :=
  opposed_iff _ _
example : probes check_f499fe853f4c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第四十一条（节选）　法制委员会、有关专门委员会和常务委员会有关工作机构审议、审查地方性法规案时，应当听取各方面的意见。
阶段义务
-/
def check_f499fe853f4c_41 : Clause := .duty "法制委员会、有关专门委员会和常务委员会有关工作机构审议、审查地方性法规案时" "" "听取各方面的意见"
theorem rule_f499fe853f4c_41 (f : Key → Fact) :
    evaluate check_f499fe853f4c_41 f = .opposed ↔ Opposed check_f499fe853f4c_41 f :=
  opposed_iff _ _
example : probes check_f499fe853f4c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第十六条（节选）　规划建设城市道路、广场、公园绿地时，应当充分利用地下空间同步规划建设公共停车场。
阶段义务
-/
def check_1c2267857186_16 : Clause := .duty "规划建设城市道路、广场、公园绿地时" "" "充分利用地下空间同步规划建设公共停车场"
theorem rule_1c2267857186_16 (f : Key → Fact) :
    evaluate check_1c2267857186_16 f = .opposed ↔ Opposed check_1c2267857186_16 f :=
  opposed_iff _ _
example : probes check_1c2267857186_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第七条（节选）　每年元旦、春节、五一、国庆等重大节假日和重大活动期间，各单位应当集中开展以环境卫生综合整治为主的爱国卫生活动。
阶段义务
-/
def check_d457c7ee24ad_7 : Clause := .duty "每年元旦、春节、五一、国庆等重大节假日和重大活动期间" "各单位" "集中开展以环境卫生综合整治为主的爱国卫生活动"
theorem rule_d457c7ee24ad_7 (f : Key → Fact) :
    evaluate check_d457c7ee24ad_7 f = .opposed ↔ Opposed check_d457c7ee24ad_7 f :=
  opposed_iff _ _
example : probes check_d457c7ee24ad_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第三十八条（节选）　爱国卫生监督员在履行职责时，应当主动出示相关证件。
阶段义务
-/
def check_d457c7ee24ad_38 : Clause := .duty "爱国卫生监督员在履行职责时" "" "主动出示相关证件"
theorem rule_d457c7ee24ad_38 (f : Key → Fact) :
    evaluate check_d457c7ee24ad_38 f = .opposed ↔ Opposed check_d457c7ee24ad_38 f :=
  opposed_iff _ _
example : probes check_d457c7ee24ad_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
