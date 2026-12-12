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

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第二十六条（节选）　不附法规草案的，应当说明需要规范的主要内容和法律依据。
条件义务
-/
def check_d7aad9c26b2b_26 : Clause := .duty "不附法规草案的" "" "说明需要规范的主要内容和法律依据"
theorem rule_d7aad9c26b2b_26 (f : Key → Fact) :
    evaluate check_d7aad9c26b2b_26 f = .opposed ↔ Opposed check_d7aad9c26b2b_26 f :=
  opposed_iff _ _
example : probes check_d7aad9c26b2b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d7aad9c26b2b_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_d7aad9c26b2b_37 (f : Key → Fact) :
    evaluate check_d7aad9c26b2b_37 f = .opposed ↔ Opposed check_d7aad9c26b2b_37 f :=
  opposed_iff _ _
example : probes check_d7aad9c26b2b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四十九条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_d7aad9c26b2b_49 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_d7aad9c26b2b_49 (f : Key → Fact) :
    evaluate check_d7aad9c26b2b_49 f = .opposed ↔ Opposed check_d7aad9c26b2b_49 f :=
  opposed_iff _ _
example : probes check_d7aad9c26b2b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第六十八条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_d7aad9c26b2b_68 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_d7aad9c26b2b_68 (f : Key → Fact) :
    evaluate check_d7aad9c26b2b_68 f = .opposed ↔ Opposed check_d7aad9c26b2b_68 f :=
  opposed_iff _ _
example : probes check_d7aad9c26b2b_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第五条（节选）　未经公平竞争审查的，不得提交司法行政部门进行合法性审查。
条件禁止
-/
def check_be9b4bb2d1ff_5 : Clause := .ban "未经公平竞争审查的" "" "提交司法行政部门进行合法性审查"
theorem rule_be9b4bb2d1ff_5 (f : Key → Fact) :
    evaluate check_be9b4bb2d1ff_5 f = .opposed ↔ Opposed check_be9b4bb2d1ff_5 f :=
  opposed_iff _ _
example : probes check_be9b4bb2d1ff_5 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二十六条（节选）　市、县人民政府应当建立和完善农村垃圾治理考评制度，并将考评结果纳入政府绩效考核体系。
并列义务
-/
def check_d37c537ce573_26 : Clause := .both "市、县人民政府" "建立和完善农村垃圾治理考评制度" "将考评结果纳入政府绩效考核体系"
theorem rule_d37c537ce573_26 (f : Key → Fact) :
    evaluate check_d37c537ce573_26 f = .opposed ↔ Opposed check_d37c537ce573_26 f :=
  opposed_iff _ _
example : probes check_d37c537ce573_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第十条（节选）　依法改变建筑物使用性质的，应当按照改变使用性质后的标准配建停车场。
条件义务
-/
def check_51a6279df315_10 : Clause := .duty "依法改变建筑物使用性质的" "" "按照改变使用性质后的标准配建停车场"
theorem rule_51a6279df315_10 (f : Key → Fact) :
    evaluate check_51a6279df315_10 f = .opposed ↔ Opposed check_51a6279df315_10 f :=
  opposed_iff _ _
example : probes check_51a6279df315_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第十八条（节选）　政府投资建设的停车设施委托第三方经营的，应当通过招标、竞争性谈判等竞争方式选择经营者。
条件义务
-/
def check_51a6279df315_18 : Clause := .duty "政府投资建设的停车设施委托第三方经营的" "" "通过招标、竞争性谈判等竞争方式选择经营者"
theorem rule_51a6279df315_18 (f : Key → Fact) :
    evaluate check_51a6279df315_18 f = .opposed ↔ Opposed check_51a6279df315_18 f :=
  opposed_iff _ _
example : probes check_51a6279df315_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第七条（节选）　专项规划确需变更的，应当经原批准机关批准。
条件义务
-/
def check_f1358fea9ff0_7 : Clause := .duty "专项规划确需变更的" "" "经原批准机关批准"
theorem rule_f1358fea9ff0_7 (f : Key → Fact) :
    evaluate check_f1358fea9ff0_7 f = .opposed ↔ Opposed check_f1358fea9ff0_7 f :=
  opposed_iff _ _
example : probes check_f1358fea9ff0_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第十五条（节选）　在实施人工影响天气作业过程中造成公民、法人和其他组织人身损害或者财产损失的，县人民政府应当组织有关主管部门、乡镇人民政府或者街道办事处按照有关规定做好事故处理工作。
条件义务
-/
def check_8191661c3847_15 : Clause := .duty "在实施人工影响天气作业过程中造成公民、法人和其他组织人身损害或者财产损失的" "县人民政府" "组织有关主管部门、乡镇人民政府或者街道办事处按照有关规定做好事故处理工作"
theorem rule_8191661c3847_15 (f : Key → Fact) :
    evaluate check_8191661c3847_15 f = .opposed ↔ Opposed check_8191661c3847_15 f :=
  opposed_iff _ _
example : probes check_8191661c3847_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第二十条（节选）　市、县气象主管机构应当对本地区的气候资源状况进行调查，并根据气候资源数据库和调查结果组织编制气候资源区划。
并列义务
-/
def check_8191661c3847_20 : Clause := .both "市、县气象主管机构" "对本地区的气候资源状况进行调查" "根据气候资源数据库和调查结果组织编制气候资源区划"
theorem rule_8191661c3847_20 (f : Key → Fact) :
    evaluate check_8191661c3847_20 f = .opposed ↔ Opposed check_8191661c3847_20 f :=
  opposed_iff _ _
example : probes check_8191661c3847_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第六条（节选）　市、县人民政府应当将清洁取暖促进工作纳入能源发展、供热、城乡建设等专项规划，并建立长效工作机制。
并列义务
-/
def check_272fcc10bcc2_6 : Clause := .both "市、县人民政府" "将清洁取暖促进工作纳入能源发展、供热、城乡建设等专项规划" "建立长效工作机制"
theorem rule_272fcc10bcc2_6 (f : Key → Fact) :
    evaluate check_272fcc10bcc2_6 f = .opposed ↔ Opposed check_272fcc10bcc2_6 f :=
  opposed_iff _ _
example : probes check_272fcc10bcc2_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第七条（节选）　市、细河流域县人民政府应当建立细河河长制工作考核制度，并将考核结果作为领导干部综合考核评价以及自然资源资产离任审计的重要依据。
并列义务
-/
def check_99b2301e1739_7 : Clause := .both "市、细河流域县人民政府" "建立细河河长制工作考核制度" "将考核结果作为领导干部综合考核评价以及自然资源资产离任审计的重要依据"
theorem rule_99b2301e1739_7 (f : Key → Fact) :
    evaluate check_99b2301e1739_7 f = .opposed ↔ Opposed check_99b2301e1739_7 f :=
  opposed_iff _ _
example : probes check_99b2301e1739_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第三十条（节选）　临时占用的，应当在占用期满后及时恢复原状。
条件义务
-/
def check_99b2301e1739_30 : Clause := .duty "临时占用的" "" "在占用期满后及时恢复原状"
theorem rule_99b2301e1739_30 (f : Key → Fact) :
    evaluate check_99b2301e1739_30 f = .opposed ↔ Opposed check_99b2301e1739_30 f :=
  opposed_iff _ _
example : probes check_99b2301e1739_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第九条（节选）　确需征收、征用、使用草原的，应当依法办理审批手续。
条件义务
-/
def check_bdeef2c0502c_9 : Clause := .duty "确需征收、征用、使用草原的" "" "依法办理审批手续"
theorem rule_bdeef2c0502c_9 (f : Key → Fact) :
    evaluate check_bdeef2c0502c_9 f = .opposed ↔ Opposed check_bdeef2c0502c_9 f :=
  opposed_iff _ _
example : probes check_bdeef2c0502c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第十一条（节选）　市、县人民政府应当因地制宜制定退耕还草计划，并严格组织实施。
并列义务
-/
def check_bdeef2c0502c_11 : Clause := .both "市、县人民政府" "因地制宜制定退耕还草计划" "严格组织实施"
theorem rule_bdeef2c0502c_11 (f : Key → Fact) :
    evaluate check_bdeef2c0502c_11 f = .opposed ↔ Opposed check_bdeef2c0502c_11 f :=
  opposed_iff _ _
example : probes check_bdeef2c0502c_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第十四条（节选）　市、县林业和草原行政主管部门应当定期对本行政区域内土地沙化程度和发展趋势进行监测，并将监测结果向本级人民政府及上一级相关行政主管部门报告。
并列义务
-/
def check_b8d03d69c54a_14 : Clause := .both "市、县林业和草原行政主管部门" "定期对本行政区域内土地沙化程度和发展趋势进行监测" "将监测结果向本级人民政府及上一级相关行政主管部门报告"
theorem rule_b8d03d69c54a_14 (f : Key → Fact) :
    evaluate check_b8d03d69c54a_14 f = .opposed ↔ Opposed check_b8d03d69c54a_14 f :=
  opposed_iff _ _
example : probes check_b8d03d69c54a_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
