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

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第二十一条（节选）　建设工程开工前，建设单位应当向供水企业核实地下供水设施情况。
阶段义务
-/
def check_16538e860a12_21 : Clause := .duty "建设工程开工前" "建设单位" "向供水企业核实地下供水设施情况"
theorem rule_16538e860a12_21 (f : Key → Fact) :
    evaluate check_16538e860a12_21 f = .opposed ↔ Opposed check_16538e860a12_21 f :=
  opposed_iff _ _
example : probes check_16538e860a12_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第二十九条（节选）　采取供水应急措施时，应当优先保障居民基本生活用水。
阶段义务
-/
def check_16538e860a12_29 : Clause := .duty "采取供水应急措施时" "" "优先保障居民基本生活用水"
theorem rule_16538e860a12_29 (f : Key → Fact) :
    evaluate check_16538e860a12_29 f = .opposed ↔ Opposed check_16538e860a12_29 f :=
  opposed_iff _ _
example : probes check_16538e860a12_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第十条（节选）　立法建议项目列入市人民代表大会常务委员会立法规划和年度立法计划前，应当进行立项论证。
阶段义务
-/
def check_b88b5d80b6ad_10 : Clause := .duty "立法建议项目列入市人民代表大会常务委员会立法规划和年度立法计划前" "" "进行立项论证"
theorem rule_b88b5d80b6ad_10 (f : Key → Fact) :
    evaluate check_b88b5d80b6ad_10 f = .opposed ↔ Opposed check_b88b5d80b6ad_10 f :=
  opposed_iff _ _
example : probes check_b88b5d80b6ad_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第十二条（节选）　立法规划和年度立法计划公布后，应当抄送省人民代表大会常务委员会法制工作机构。
阶段义务
-/
def check_b88b5d80b6ad_12 : Clause := .duty "立法规划和年度立法计划公布后" "" "抄送省人民代表大会常务委员会法制工作机构"
theorem rule_b88b5d80b6ad_12 (f : Key → Fact) :
    evaluate check_b88b5d80b6ad_12 f = .opposed ↔ Opposed check_b88b5d80b6ad_12 f :=
  opposed_iff _ _
example : probes check_b88b5d80b6ad_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第三十六条（节选）　市人民代表大会常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_b88b5d80b6ad_36 : Clause := .duty "市人民代表大会常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_b88b5d80b6ad_36 (f : Key → Fact) :
    evaluate check_b88b5d80b6ad_36 f = .opposed ↔ Opposed check_b88b5d80b6ad_36 f :=
  opposed_iff _ _
example : probes check_b88b5d80b6ad_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第六条（节选）　市人民政府以及有关部门在制定涉及前山河流域保护的行政规范性文件时，应当书面征求珠海市人民政府以及有关部门的意见。
阶段义务
-/
def check_07cf58786979_6 : Clause := .duty "市人民政府以及有关部门在制定涉及前山河流域保护的行政规范性文件时" "" "书面征求珠海市人民政府以及有关部门的意见"
theorem rule_07cf58786979_6 (f : Key → Fact) :
    evaluate check_07cf58786979_6 f = .opposed ↔ Opposed check_07cf58786979_6 f :=
  opposed_iff _ _
example : probes check_07cf58786979_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第十一条（节选）　在台风等自然灾害或者其他紧急情况发生后，责任人应当协助相关部门及时清理责任区范围内的垃圾和扶正倒伏的树木。
阶段义务
-/
def check_1efbe0267573_11 : Clause := .duty "在台风等自然灾害或者其他紧急情况发生后" "责任人" "协助相关部门及时清理责任区范围内的垃圾和扶正倒伏的树木"
theorem rule_1efbe0267573_11 (f : Key → Fact) :
    evaluate check_1efbe0267573_11 f = .opposed ↔ Opposed check_1efbe0267573_11 f :=
  opposed_iff _ _
example : probes check_1efbe0267573_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十二条（节选）　公共排水设施建设项目以及需要与公共排水设施相连接的新建、改建、扩建建设工程竣工后，建设单位应当依法组织竣工验收。
阶段义务
-/
def check_90f6773ccffc_22 : Clause := .duty "公共排水设施建设项目以及需要与公共排水设施相连接的新建、改建、扩建建设工程竣工后" "建设单位" "依法组织竣工验收"
theorem rule_90f6773ccffc_22 (f : Key → Fact) :
    evaluate check_90f6773ccffc_22 f = .opposed ↔ Opposed check_90f6773ccffc_22 f :=
  opposed_iff _ _
example : probes check_90f6773ccffc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
