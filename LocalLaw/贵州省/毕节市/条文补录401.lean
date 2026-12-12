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

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第二十三条（节选）　经批准拆除公共体育场地设施或者改变其功能、用途的，应当依照有关法律、法规的规定先行择地重建。
条件义务
-/
def check_00e1b4ab477f_23 : Clause := .duty "经批准拆除公共体育场地设施或者改变其功能、用途的" "" "依照有关法律、法规的规定先行择地重建"
theorem rule_00e1b4ab477f_23 (f : Key → Fact) :
    evaluate check_00e1b4ab477f_23 f = .opposed ↔ Opposed check_00e1b4ab477f_23 f :=
  opposed_iff _ _
example : probes check_00e1b4ab477f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第七条（节选）　新建、改建、扩建专项供热工程以及其他建设项目涉及供热工程的，应当符合供热专项规划的要求。
条件义务
-/
def check_16409ff17925_7 : Clause := .duty "新建、改建、扩建专项供热工程以及其他建设项目涉及供热工程的" "" "符合供热专项规划的要求"
theorem rule_16409ff17925_7 (f : Key → Fact) :
    evaluate check_16409ff17925_7 f = .opposed ↔ Opposed check_16409ff17925_7 f :=
  opposed_iff _ _
example : probes check_16409ff17925_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第十六条（节选）　立法事项涉及相关利益群体的，应当听取相关利益群体代表的意见。
条件义务
-/
def check_637dda4ef60e_16 : Clause := .duty "立法事项涉及相关利益群体的" "" "听取相关利益群体代表的意见"
theorem rule_637dda4ef60e_16 (f : Key → Fact) :
    evaluate check_637dda4ef60e_16 f = .opposed ↔ Opposed check_637dda4ef60e_16 f :=
  opposed_iff _ _
example : probes check_637dda4ef60e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_637dda4ef60e_30 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_637dda4ef60e_30 (f : Key → Fact) :
    evaluate check_637dda4ef60e_30 f = .opposed ↔ Opposed check_637dda4ef60e_30 f :=
  opposed_iff _ _
example : probes check_637dda4ef60e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第四十一条（节选）　市人民代表大会专门委员会之间对法规草案的重要问题意见不一致的，应当提请主任会议决定。
条件义务
-/
def check_637dda4ef60e_41 : Clause := .duty "市人民代表大会专门委员会之间对法规草案的重要问题意见不一致的" "" "提请主任会议决定"
theorem rule_637dda4ef60e_41 (f : Key → Fact) :
    evaluate check_637dda4ef60e_41 f = .opposed ↔ Opposed check_637dda4ef60e_41 f :=
  opposed_iff _ _
example : probes check_637dda4ef60e_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五十六条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_637dda4ef60e_56 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_637dda4ef60e_56 (f : Key → Fact) :
    evaluate check_637dda4ef60e_56 f = .opposed ↔ Opposed check_637dda4ef60e_56 f :=
  opposed_iff _ _
example : probes check_637dda4ef60e_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第八条（节选）　在城乡规划区内进行矿产资源开采的，不得影响城乡规划的实施。
条件禁止
-/
def check_2022ca70e534_8 : Clause := .ban "在城乡规划区内进行矿产资源开采的" "" "影响城乡规划的实施"
theorem rule_2022ca70e534_8 (f : Key → Fact) :
    evaluate check_2022ca70e534_8 f = .opposed ↔ Opposed check_2022ca70e534_8 f :=
  opposed_iff _ _
example : probes check_2022ca70e534_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第二十四条（节选）　不能同步实施的，应当预留相应的空间。
条件义务
-/
def check_2022ca70e534_24 : Clause := .duty "不能同步实施的" "" "预留相应的空间"
theorem rule_2022ca70e534_24 (f : Key → Fact) :
    evaluate check_2022ca70e534_24 f = .opposed ↔ Opposed check_2022ca70e534_24 f :=
  opposed_iff _ _
example : probes check_2022ca70e534_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第二十九条（节选）　在镇、乡、村寨规划区范围内进行建设活动的，应当办理规划许可证。
条件义务
-/
def check_2022ca70e534_29 : Clause := .duty "在镇、乡、村寨规划区范围内进行建设活动的" "" "办理规划许可证"
theorem rule_2022ca70e534_29 (f : Key → Fact) :
    evaluate check_2022ca70e534_29 f = .opposed ↔ Opposed check_2022ca70e534_29 f :=
  opposed_iff _ _
example : probes check_2022ca70e534_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第六条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，并将文明行为促进工作经费纳入年度财政预算。
并列义务
-/
def check_4000e221409e_6 : Clause := .both "市、县（区）人民政府" "将文明行为促进工作纳入国民经济和社会发展规划" "将文明行为促进工作经费纳入年度财政预算"
theorem rule_4000e221409e_6 (f : Key → Fact) :
    evaluate check_4000e221409e_6 f = .opposed ↔ Opposed check_4000e221409e_6 f :=
  opposed_iff _ _
example : probes check_4000e221409e_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第三十七条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持。
条件义务
-/
def check_4000e221409e_37 : Clause := .duty "志愿者参加志愿服务活动的" "所在单位" "给予支持"
theorem rule_4000e221409e_37 (f : Key → Fact) :
    evaluate check_4000e221409e_37 f = .opposed ↔ Opposed check_4000e221409e_37 f :=
  opposed_iff _ _
example : probes check_4000e221409e_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第三十三条（节选）　物业服务人接受供水、供电、供气、供热、通信、有线电视等单位委托代收有关费用的，不得向业主收取手续费等额外费用。
条件禁止
-/
def check_b1a783e046e3_33 : Clause := .ban "物业服务人接受供水、供电、供气、供热、通信、有线电视等单位委托代收有关费用的" "" "向业主收取手续费等额外费用"
theorem rule_b1a783e046e3_33 (f : Key → Fact) :
    evaluate check_b1a783e046e3_33 f = .opposed ↔ Opposed check_b1a783e046e3_33 f :=
  opposed_iff _ _
example : probes check_b1a783e046e3_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第三十四条（节选）　利用已经核定为文物保护单位的传统民居从事经营活动或者发展其他产业的，应当根据其级别报相应的文化和旅游主管部门备案。
条件义务
-/
def check_3ce9f09745cc_34 : Clause := .duty "利用已经核定为文物保护单位的传统民居从事经营活动或者发展其他产业的" "" "根据其级别报相应的文化和旅游主管部门备案"
theorem rule_3ce9f09745cc_34 (f : Key → Fact) :
    evaluate check_3ce9f09745cc_34 f = .opposed ↔ Opposed check_3ce9f09745cc_34 f :=
  opposed_iff _ _
example : probes check_3ce9f09745cc_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第十一条（节选）　确需变更或者调整的，应当按照原批准程序办理相关手续。
条件义务
-/
def check_cf28c853c3ef_11 : Clause := .duty "确需变更或者调整的" "" "按照原批准程序办理相关手续"
theorem rule_cf28c853c3ef_11 (f : Key → Fact) :
    evaluate check_cf28c853c3ef_11 f = .opposed ↔ Opposed check_cf28c853c3ef_11 f :=
  opposed_iff _ _
example : probes check_cf28c853c3ef_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第二十一条（节选）　因景区保护致使权利人合法权益受到损害的，应当依法给予相应补偿。
条件义务
-/
def check_cf28c853c3ef_21 : Clause := .duty "因景区保护致使权利人合法权益受到损害的" "" "依法给予相应补偿"
theorem rule_cf28c853c3ef_21 (f : Key → Fact) :
    evaluate check_cf28c853c3ef_21 f = .opposed ↔ Opposed check_cf28c853c3ef_21 f :=
  opposed_iff _ _
example : probes check_cf28c853c3ef_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
