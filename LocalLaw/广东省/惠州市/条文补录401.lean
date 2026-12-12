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

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第十八条（节选）　用户申请增容、变更用电的，供电企业应当按照国家有关规定予以办理。
条件义务
-/
def check_8f5ab9f310b9_18 : Clause := .duty "用户申请增容、变更用电的" "供电企业" "按照国家有关规定予以办理"
theorem rule_8f5ab9f310b9_18 (f : Key → Fact) :
    evaluate check_8f5ab9f310b9_18 f = .opposed ↔ Opposed check_8f5ab9f310b9_18 f :=
  opposed_iff _ _
example : probes check_8f5ab9f310b9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第十二条（节选）　城乡管理和综合执法部门应当以便民为原则设置登记办理点，并公布登记办理点名单。
并列义务
-/
def check_88a671645e71_12 : Clause := .both "城乡管理和综合执法部门" "以便民为原则设置登记办理点" "公布登记办理点名单"
theorem rule_88a671645e71_12 (f : Key → Fact) :
    evaluate check_88a671645e71_12 f = .opposed ↔ Opposed check_88a671645e71_12 f :=
  opposed_iff _ _
example : probes check_88a671645e71_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第十九条（节选）　被伤害人是未成年人、老年人或者残疾人的，应当立即告知被伤害人的监护人或者亲属。
条件义务
-/
def check_88a671645e71_19 : Clause := .duty "被伤害人是未成年人、老年人或者残疾人的" "" "立即告知被伤害人的监护人或者亲属"
theorem rule_88a671645e71_19 (f : Key → Fact) :
    evaluate check_88a671645e71_19 f = .opposed ↔ Opposed check_88a671645e71_19 f :=
  opposed_iff _ _
example : probes check_88a671645e71_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第十四条（节选）　未能按时提出法规草案的，应当向常务委员会作出书面报告。
条件义务
-/
def check_7ec086671e9d_14 : Clause := .duty "未能按时提出法规草案的" "" "向常务委员会作出书面报告"
theorem rule_7ec086671e9d_14 (f : Key → Fact) :
    evaluate check_7ec086671e9d_14 f = .opposed ↔ Opposed check_7ec086671e9d_14 f :=
  opposed_iff _ _
example : probes check_7ec086671e9d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第二十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_7ec086671e9d_29 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_7ec086671e9d_29 (f : Key → Fact) :
    evaluate check_7ec086671e9d_29 f = .opposed ↔ Opposed check_7ec086671e9d_29 f :=
  opposed_iff _ _
example : probes check_7ec086671e9d_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第四十四条（节选）　附修改意见批准的，应当依照修改意见进行修改后公布实施。
条件义务
-/
def check_7ec086671e9d_44 : Clause := .duty "附修改意见批准的" "" "依照修改意见进行修改后公布实施"
theorem rule_7ec086671e9d_44 (f : Key → Fact) :
    evaluate check_7ec086671e9d_44 f = .opposed ↔ Opposed check_7ec086671e9d_44 f :=
  opposed_iff _ _
example : probes check_7ec086671e9d_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第五十条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_7ec086671e9d_50 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_7ec086671e9d_50 (f : Key → Fact) :
    evaluate check_7ec086671e9d_50 f = .opposed ↔ Opposed check_7ec086671e9d_50 f :=
  opposed_iff _ _
example : probes check_7ec086671e9d_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文节选
第十七条（节选）　树木影响交通、管线、房屋和人身安全的，管理人应当及时修剪、扶正。
条件义务
-/
def check_7ad360d7d3af_17 : Clause := .duty "树木影响交通、管线、房屋和人身安全的" "管理人" "及时修剪、扶正"
theorem rule_7ad360d7d3af_17 (f : Key → Fact) :
    evaluate check_7ad360d7d3af_17 f = .opposed ↔ Opposed check_7ad360d7d3af_17 f :=
  opposed_iff _ _
example : probes check_7ad360d7d3af_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第九条（节选）　风景名胜区详细规划未经批准的，不得进行各类建设活动。
条件禁止
-/
def check_2f0eb137315d_9 : Clause := .ban "风景名胜区详细规划未经批准的" "" "进行各类建设活动"
theorem rule_2f0eb137315d_9 (f : Key → Fact) :
    evaluate check_2f0eb137315d_9 f = .opposed ↔ Opposed check_2f0eb137315d_9 f :=
  opposed_iff _ _
example : probes check_2f0eb137315d_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
