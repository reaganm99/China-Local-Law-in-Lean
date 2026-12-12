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

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第十三条（节选）　立法建议项目列入市人民代表大会常务委员会立法规划和年度立法计划前，应当进行论证。
阶段义务
-/
def check_03071e0ac407_13 : Clause := .duty "立法建议项目列入市人民代表大会常务委员会立法规划和年度立法计划前" "" "进行论证"
theorem rule_03071e0ac407_13 (f : Key → Fact) :
    evaluate check_03071e0ac407_13 f = .opposed ↔ Opposed check_03071e0ac407_13 f :=
  opposed_iff _ _
example : probes check_03071e0ac407_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第四十五条（节选）　常务委员会审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_03071e0ac407_45 : Clause := .duty "常务委员会审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_03071e0ac407_45 (f : Key → Fact) :
    evaluate check_03071e0ac407_45 f = .opposed ↔ Opposed check_03071e0ac407_45 f :=
  opposed_iff _ _
example : probes check_03071e0ac407_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五十四条（节选）　专门委员会、有关工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_03071e0ac407_54 : Clause := .duty "专门委员会、有关工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_03071e0ac407_54 (f : Key → Fact) :
    evaluate check_03071e0ac407_54 f = .opposed ↔ Opposed check_03071e0ac407_54 f :=
  opposed_iff _ _
example : probes check_03071e0ac407_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第七十五条（节选）　地方性法规公布后，应当及时在市人民代表大会常务委员会公报、市人民代表大会网站以及在本行政区域范围内发行的报纸上刊载。
阶段义务
-/
def check_03071e0ac407_75 : Clause := .duty "地方性法规公布后" "" "及时在市人民代表大会常务委员会公报、市人民代表大会网站以及在本行政区域范围内发行的报纸上刊载"
theorem rule_03071e0ac407_75 (f : Key → Fact) :
    evaluate check_03071e0ac407_75 f = .opposed ↔ Opposed check_03071e0ac407_75 f :=
  opposed_iff _ _
example : probes check_03071e0ac407_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第十六条（节选）　有关部门在办理建设项目选址、施工手续时，应当征求林业主管部门的意见。
阶段义务
-/
def check_c1244ccf90f3_16 : Clause := .duty "有关部门在办理建设项目选址、施工手续时" "" "征求林业主管部门的意见"
theorem rule_c1244ccf90f3_16 (f : Key → Fact) :
    evaluate check_c1244ccf90f3_16 f = .opposed ↔ Opposed check_c1244ccf90f3_16 f :=
  opposed_iff _ _
example : probes check_c1244ccf90f3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第十九条（节选）　志愿者、志愿服务组织开展应对重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动时，应当接受县级以上人民政府设立的应急指挥机构的统一指挥、协调。
阶段义务
-/
def check_5a4520f509c9_19 : Clause := .duty "志愿者、志愿服务组织开展应对重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动时" "" "接受县级以上人民政府设立的应急指挥机构的统一指挥、协调"
theorem rule_5a4520f509c9_19 (f : Key → Fact) :
    evaluate check_5a4520f509c9_19 f = .opposed ↔ Opposed check_5a4520f509c9_19 f :=
  opposed_iff _ _
example : probes check_5a4520f509c9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第二十四条（节选）　行政执法部门对不文明行为实施处罚时，当事人应当如实提供姓名、住址、联系方式等身份证明信息。
阶段义务
-/
def check_16a035487d98_24 : Clause := .duty "行政执法部门对不文明行为实施处罚时" "当事人" "如实提供姓名、住址、联系方式等身份证明信息"
theorem rule_16a035487d98_24 (f : Key → Fact) :
    evaluate check_16a035487d98_24 f = .opposed ↔ Opposed check_16a035487d98_24 f :=
  opposed_iff _ _
example : probes check_16a035487d98_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十六条（节选）　精神文明建设领域的先进典型人物在生活困难时，市、县（区）人民政府应当给予帮扶。
阶段义务
-/
def check_16a035487d98_36 : Clause := .duty "精神文明建设领域的先进典型人物在生活困难时" "市、县（区）人民政府" "给予帮扶"
theorem rule_16a035487d98_36 (f : Key → Fact) :
    evaluate check_16a035487d98_36 f = .opposed ↔ Opposed check_16a035487d98_36 f :=
  opposed_iff _ _
example : probes check_16a035487d98_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十七条（节选）　电力设施与公用工程、城市绿化工程和其他工程在新建、改建或者扩建中相互妨碍时，应当按照规划在先的原则协商处理。
阶段义务
-/
def check_741c424fed92_17 : Clause := .duty "电力设施与公用工程、城市绿化工程和其他工程在新建、改建或者扩建中相互妨碍时" "" "按照规划在先的原则协商处理"
theorem rule_741c424fed92_17 (f : Key → Fact) :
    evaluate check_741c424fed92_17 f = .opposed ↔ Opposed check_741c424fed92_17 f :=
  opposed_iff _ _
example : probes check_741c424fed92_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
