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

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第四十条（节选）　国家对从业资格有规定的，轨道交通从业人员应当取得相应资格。
条件义务
-/
def check_b80a31a8a63a_40 : Clause := .duty "国家对从业资格有规定的" "轨道交通从业人员" "取得相应资格"
theorem rule_b80a31a8a63a_40 (f : Key → Fact) :
    evaluate check_b80a31a8a63a_40 f = .opposed ↔ Opposed check_b80a31a8a63a_40 f :=
  opposed_iff _ _
example : probes check_b80a31a8a63a_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第二十六条（节选）　当事人提出的事实、理由或者证据成立的，查处机关应当采纳。
条件义务
-/
def check_c24146af72c0_26 : Clause := .duty "当事人提出的事实、理由或者证据成立的" "查处机关" "采纳"
theorem rule_c24146af72c0_26 (f : Key → Fact) :
    evaluate check_c24146af72c0_26 f = .opposed ↔ Opposed check_c24146af72c0_26 f :=
  opposed_iff _ _
example : probes check_c24146af72c0_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第三条（节选）　市、区（市）人民政府应当组织编制本地区金融发展规划，并纳入国民经济和社会发展规划。
并列义务
-/
def check_c7aa265ed432_3 : Clause := .both "市、区（市）人民政府" "组织编制本地区金融发展规划" "纳入国民经济和社会发展规划"
theorem rule_c7aa265ed432_3 (f : Key → Fact) :
    evaluate check_c7aa265ed432_3 f = .opposed ↔ Opposed check_c7aa265ed432_3 f :=
  opposed_iff _ _
example : probes check_c7aa265ed432_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第十条（节选）　市、区（市）人民政府金融工作部门应当依法对小额贷款公司、融资性担保公司的设立、变更、退出等申请资料进行审核辅导，并按照规定办理相关事项、开展日常监管服务工作。
并列义务
-/
def check_c7aa265ed432_10 : Clause := .both "市、区（市）人民政府金融工作部门" "依法对小额贷款公司、融资性担保公司的设立、变更、退出等申请资料进行审核辅导" "按照规定办理相关事项、开展日常监管服务工作"
theorem rule_c7aa265ed432_10 (f : Key → Fact) :
    evaluate check_c7aa265ed432_10 f = .opposed ↔ Opposed check_c7aa265ed432_10 f :=
  opposed_iff _ _
example : probes check_c7aa265ed432_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_17611a428358_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_17611a428358_9 (f : Key → Fact) :
    evaluate check_17611a428358_9 f = .opposed ↔ Opposed check_17611a428358_9 f :=
  opposed_iff _ _
example : probes check_17611a428358_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第八条（节选）　有关部门、单位应当予以配合，并提供必要的条件和资料。
并列义务
-/
def check_b6efe121ab1a_8 : Clause := .both "有关部门、单位" "予以配合" "提供必要的条件和资料"
theorem rule_b6efe121ab1a_8 (f : Key → Fact) :
    evaluate check_b6efe121ab1a_8 f = .opposed ↔ Opposed check_b6efe121ab1a_8 f :=
  opposed_iff _ _
example : probes check_b6efe121ab1a_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第二十七条（节选）　财政部门、预算部门应当根据绩效评价情况作出评价结论以及改进预算管理建议，并将评价结果以书面形式反馈被评价部门、单位。
并列义务
-/
def check_a4cb8e30f921_27 : Clause := .both "财政部门、预算部门" "根据绩效评价情况作出评价结论以及改进预算管理建议" "将评价结果以书面形式反馈被评价部门、单位"
theorem rule_a4cb8e30f921_27 (f : Key → Fact) :
    evaluate check_a4cb8e30f921_27 f = .opposed ↔ Opposed check_a4cb8e30f921_27 f :=
  opposed_iff _ _
example : probes check_a4cb8e30f921_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第二十六条（节选）　在饮用水水源二级保护区内从事非规模化的畜禽养殖活动的，应当设置畜禽粪便、污水污染防治设施。
条件义务
-/
def check_018cd44129b4_26 : Clause := .duty "在饮用水水源二级保护区内从事非规模化的畜禽养殖活动的" "" "设置畜禽粪便、污水污染防治设施"
theorem rule_018cd44129b4_26 (f : Key → Fact) :
    evaluate check_018cd44129b4_26 f = .opposed ↔ Opposed check_018cd44129b4_26 f :=
  opposed_iff _ _
example : probes check_018cd44129b4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十条（节选）　危险化学品运输确实需要穿越饮用水水源保护区、保护范围的，市、区（市）人民政府以及交通运输等部门应当按照有关规定采取安全防护措施、做好运输工具的安全管理。
条件义务
-/
def check_018cd44129b4_30 : Clause := .duty "危险化学品运输确实需要穿越饮用水水源保护区、保护范围的" "市、区（市）人民政府以及交通运输等部门" "按照有关规定采取安全防护措施、做好运输工具的安全管理"
theorem rule_018cd44129b4_30 (f : Key → Fact) :
    evaluate check_018cd44129b4_30 f = .opposed ↔ Opposed check_018cd44129b4_30 f :=
  opposed_iff _ _
example : probes check_018cd44129b4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
