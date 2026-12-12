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

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第三十五条（节选）　常务委员会会议审议地方性法规案时，应当保证常务委员会组成人员和列席会议的人民代表大会代表有充足的时间发表意见。
阶段义务
-/
def check_797c8ad1598d_35 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "保证常务委员会组成人员和列席会议的人民代表大会代表有充足的时间发表意见"
theorem rule_797c8ad1598d_35 (f : Key → Fact) :
    evaluate check_797c8ad1598d_35 f = .opposed ↔ Opposed check_797c8ad1598d_35 f :=
  opposed_iff _ _
example : probes check_797c8ad1598d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第四十条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_797c8ad1598d_40 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_797c8ad1598d_40 (f : Key → Fact) :
    evaluate check_797c8ad1598d_40 f = .opposed ↔ Opposed check_797c8ad1598d_40 f :=
  opposed_iff _ _
example : probes check_797c8ad1598d_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第四十九条（节选）　报请省人民代表大会常务委员会批准时，应当按照规定提交报请批准地方性法规的书面报告、地方性法规文本和草案的说明、审议结果报告等有关资料。
阶段义务
-/
def check_797c8ad1598d_49 : Clause := .duty "报请省人民代表大会常务委员会批准时" "" "按照规定提交报请批准地方性法规的书面报告、地方性法规文本和草案的说明、审议结果报告等有关资料"
theorem rule_797c8ad1598d_49 (f : Key → Fact) :
    evaluate check_797c8ad1598d_49 f = .opposed ↔ Opposed check_797c8ad1598d_49 f :=
  opposed_iff _ _
example : probes check_797c8ad1598d_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会制定或者修改的地方性法规实施一年后，主要负责执行的部门应当将法规实施情况书面报告市人民代表大会常务委员会。
阶段义务
-/
def check_797c8ad1598d_69 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况书面报告市人民代表大会常务委员会"
theorem rule_797c8ad1598d_69 (f : Key → Fact) :
    evaluate check_797c8ad1598d_69 f = .opposed ↔ Opposed check_797c8ad1598d_69 f :=
  opposed_iff _ _
example : probes check_797c8ad1598d_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第二十三条（节选）　国有建设用地使用权出让或者划拨前，应当由市、县城乡规划主管部门依据控制性详细规划提出规划条件。
阶段义务
-/
def check_4a91a1a6dd0d_23 : Clause := .duty "国有建设用地使用权出让或者划拨前" "" "由市、县城乡规划主管部门依据控制性详细规划提出规划条件"
theorem rule_4a91a1a6dd0d_23 (f : Key → Fact) :
    evaluate check_4a91a1a6dd0d_23 f = .opposed ↔ Opposed check_4a91a1a6dd0d_23 f :=
  opposed_iff _ _
example : probes check_4a91a1a6dd0d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第三十二条（节选）　建设工程竣工后，建设单位或者个人应当向市、县城乡规划主管部门申请竣工规划核实。
阶段义务
-/
def check_4a91a1a6dd0d_32 : Clause := .duty "建设工程竣工后" "建设单位或者个人" "向市、县城乡规划主管部门申请竣工规划核实"
theorem rule_4a91a1a6dd0d_32 (f : Key → Fact) :
    evaluate check_4a91a1a6dd0d_32 f = .opposed ↔ Opposed check_4a91a1a6dd0d_32 f :=
  opposed_iff _ _
example : probes check_4a91a1a6dd0d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第四十二条（节选）　城市管理执法部门对违法建设项目查处终结前，城乡规划主管部门应当暂停办理该建设项目的规划许可或者许可变更手续。
阶段义务
-/
def check_4a91a1a6dd0d_42 : Clause := .duty "城市管理执法部门对违法建设项目查处终结前" "城乡规划主管部门" "暂停办理该建设项目的规划许可或者许可变更手续"
theorem rule_4a91a1a6dd0d_42 (f : Key → Fact) :
    evaluate check_4a91a1a6dd0d_42 f = .opposed ↔ Opposed check_4a91a1a6dd0d_42 f :=
  opposed_iff _ _
example : probes check_4a91a1a6dd0d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第三十四条（节选）　供水设施发生故障时，城市供水专业经营单位应当立即采取有效措施组织抢修。
阶段义务
-/
def check_b2664fadfd5f_34 : Clause := .duty "供水设施发生故障时" "城市供水专业经营单位" "立即采取有效措施组织抢修"
theorem rule_b2664fadfd5f_34 (f : Key → Fact) :
    evaluate check_b2664fadfd5f_34 f = .opposed ↔ Opposed check_b2664fadfd5f_34 f :=
  opposed_iff _ _
example : probes check_b2664fadfd5f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第二十条（节选）　未经批准，任何单位和个人不得擅自占用城镇非主要道路、天桥、广场、公园以及其他公共场地设置摊点或者从事生产、销售、修理、加工等经营活动。
批准或同意等前提
-/
def check_3d281de1720f_20 : Clause := .ban "未经批准" "任何单位和个人" "擅自占用城镇非主要道路、天桥、广场、公园以及其他公共场地设置摊点或者从事生产、销售、修理、加工等经营活动"
theorem rule_3d281de1720f_20 (f : Key → Fact) :
    evaluate check_3d281de1720f_20 f = .opposed ↔ Opposed check_3d281de1720f_20 f :=
  opposed_iff _ _
example : probes check_3d281de1720f_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第二十五条（节选）　施工完成后，应当及时拆除临时设施、清理现场、恢复原状。
阶段义务
-/
def check_3d281de1720f_25 : Clause := .duty "施工完成后" "" "及时拆除临时设施、清理现场、恢复原状"
theorem rule_3d281de1720f_25 (f : Key → Fact) :
    evaluate check_3d281de1720f_25 f = .opposed ↔ Opposed check_3d281de1720f_25 f :=
  opposed_iff _ _
example : probes check_3d281de1720f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第二十条（节选）　生产、使用和储存挥发性有机溶剂的工业企业在计划开工和维修、检修、停工过程中，应当按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制。
阶段义务
-/
def check_68710c08cc61_20 : Clause := .duty "生产、使用和储存挥发性有机溶剂的工业企业在计划开工和维修、检修、停工过程中" "" "按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制"
theorem rule_68710c08cc61_20 (f : Key → Fact) :
    evaluate check_68710c08cc61_20 f = .opposed ↔ Opposed check_68710c08cc61_20 f :=
  opposed_iff _ _
example : probes check_68710c08cc61_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第二十九条（节选）　单位和个人在开展病媒生物预防控制时，应当科学安全投放药品和设置器械。
阶段义务
-/
def check_43baf589ed49_29 : Clause := .duty "单位和个人在开展病媒生物预防控制时" "" "科学安全投放药品和设置器械"
theorem rule_43baf589ed49_29 (f : Key → Fact) :
    evaluate check_43baf589ed49_29 f = .opposed ↔ Opposed check_43baf589ed49_29 f :=
  opposed_iff _ _
example : probes check_43baf589ed49_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
