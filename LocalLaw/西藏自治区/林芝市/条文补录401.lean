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

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第八条（节选）　因上述原因不能参加会议的，应当通过常务委员会办事机构向常务委员会主任或者主持日常工作的副主任书面请假。
条件义务
-/
def check_31051b4ec6b7_8 : Clause := .duty "因上述原因不能参加会议的" "" "通过常务委员会办事机构向常务委员会主任或者主持日常工作的副主任书面请假"
theorem rule_31051b4ec6b7_8 (f : Key → Fact) :
    evaluate check_31051b4ec6b7_8 f = .opposed ↔ Opposed check_31051b4ec6b7_8 f :=
  opposed_iff _ _
example : probes check_31051b4ec6b7_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第十一条（节选）　确定列席常务委员会会议的人员因病或者其他特殊原因不能参加的，应当通过常务委员会办事机构向常务委员会主任或者主持日常工作的副主任请假。
条件义务
-/
def check_31051b4ec6b7_11 : Clause := .duty "确定列席常务委员会会议的人员因病或者其他特殊原因不能参加的" "" "通过常务委员会办事机构向常务委员会主任或者主持日常工作的副主任请假"
theorem rule_31051b4ec6b7_11 (f : Key → Fact) :
    evaluate check_31051b4ec6b7_11 f = .opposed ↔ Opposed check_31051b4ec6b7_11 f :=
  opposed_iff _ _
example : probes check_31051b4ec6b7_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第二十三条（节选）　提请常务委员会审议的重大事项属于人民代表大会职权范围内的，应当依法提请人民代表大会讨论、决定。
条件义务
-/
def check_31051b4ec6b7_23 : Clause := .duty "提请常务委员会审议的重大事项属于人民代表大会职权范围内的" "" "依法提请人民代表大会讨论、决定"
theorem rule_31051b4ec6b7_23 (f : Key → Fact) :
    evaluate check_31051b4ec6b7_23 f = .opposed ↔ Opposed check_31051b4ec6b7_23 f :=
  opposed_iff _ _
example : probes check_31051b4ec6b7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第三十二条（节选）　质询案以书面答复的，应当由受质询机关负责人签署。
条件义务
-/
def check_31051b4ec6b7_32 : Clause := .duty "质询案以书面答复的" "" "由受质询机关负责人签署"
theorem rule_31051b4ec6b7_32 (f : Key → Fact) :
    evaluate check_31051b4ec6b7_32 f = .opposed ↔ Opposed check_31051b4ec6b7_32 f :=
  opposed_iff _ _
example : probes check_31051b4ec6b7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二十三条（节选）　因病或者其他特殊原因不能列席的，应当按照规定请假。
条件义务
-/
def check_bbf407120c28_23 : Clause := .duty "因病或者其他特殊原因不能列席的" "" "按照规定请假"
theorem rule_bbf407120c28_23 (f : Key → Fact) :
    evaluate check_bbf407120c28_23 f = .opposed ↔ Opposed check_bbf407120c28_23 f :=
  opposed_iff _ _
example : probes check_bbf407120c28_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十九条（节选）　市人民代表大会常务委员会决定接受辞职的，应当报市人民代表大会下次会议备案。
条件义务
-/
def check_bbf407120c28_49 : Clause := .duty "市人民代表大会常务委员会决定接受辞职的" "" "报市人民代表大会下次会议备案"
theorem rule_bbf407120c28_49 (f : Key → Fact) :
    evaluate check_bbf407120c28_49 f = .opposed ↔ Opposed check_bbf407120c28_49 f :=
  opposed_iff _ _
example : probes check_bbf407120c28_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第五十七条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_bbf407120c28_57 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_bbf407120c28_57 (f : Key → Fact) :
    evaluate check_bbf407120c28_57 f = .opposed ↔ Opposed check_bbf407120c28_57 f :=
  opposed_iff _ _
example : probes check_bbf407120c28_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第二十四条（节选）　聘请物业服务企业作为统一管理人的，物业服务企业应当按照合同约定提供消防安全管理服务。
条件义务
-/
def check_f4fe4f2bf951_24 : Clause := .duty "聘请物业服务企业作为统一管理人的" "物业服务企业" "按照合同约定提供消防安全管理服务"
theorem rule_f4fe4f2bf951_24 (f : Key → Fact) :
    evaluate check_f4fe4f2bf951_24 f = .opposed ↔ Opposed check_f4fe4f2bf951_24 f :=
  opposed_iff _ _
example : probes check_f4fe4f2bf951_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第三十条（节选）　有关部门在执法中发现属于其他相关部门负责查处的违法行为的，应当及时通报并移交有关材料及线索。
条件义务
-/
def check_f4fe4f2bf951_30 : Clause := .duty "有关部门在执法中发现属于其他相关部门负责查处的违法行为的" "" "及时通报并移交有关材料及线索"
theorem rule_f4fe4f2bf951_30 (f : Key → Fact) :
    evaluate check_f4fe4f2bf951_30 f = .opposed ↔ Opposed check_f4fe4f2bf951_30 f :=
  opposed_iff _ _
example : probes check_f4fe4f2bf951_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第三十条（节选）　不列入市人民代表大会常务委员会会议议程的，应当由常务委员会主任会议向市人民代表大会常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_50e926db5f3d_30 : Clause := .duty "不列入市人民代表大会常务委员会会议议程的" "" "由常务委员会主任会议向市人民代表大会常务委员会会议报告或者向提案人说明"
theorem rule_50e926db5f3d_30 (f : Key → Fact) :
    evaluate check_50e926db5f3d_30 f = .opposed ↔ Opposed check_50e926db5f3d_30 f :=
  opposed_iff _ _
example : probes check_50e926db5f3d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第四十一条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_50e926db5f3d_41 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_50e926db5f3d_41 (f : Key → Fact) :
    evaluate check_50e926db5f3d_41 f = .opposed ↔ Opposed check_50e926db5f3d_41 f :=
  opposed_iff _ _
example : probes check_50e926db5f3d_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第四十二条（节选）　市人民代表大会专门委员会之间对法规案的重要问题意见不一致的，应当提请常务委员会主任会议决定。
条件义务
-/
def check_50e926db5f3d_42 : Clause := .duty "市人民代表大会专门委员会之间对法规案的重要问题意见不一致的" "" "提请常务委员会主任会议决定"
theorem rule_50e926db5f3d_42 (f : Key → Fact) :
    evaluate check_50e926db5f3d_42 f = .opposed ↔ Opposed check_50e926db5f3d_42 f :=
  opposed_iff _ _
example : probes check_50e926db5f3d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第十六条（节选）　确需建设非永久性建（构）筑物、雕塑或者其他设施的，应当依法履行审批手续。
条件义务
-/
def check_c6fdfacb15a4_16 : Clause := .duty "确需建设非永久性建（构）筑物、雕塑或者其他设施的" "" "依法履行审批手续"
theorem rule_c6fdfacb15a4_16 (f : Key → Fact) :
    evaluate check_c6fdfacb15a4_16 f = .opposed ↔ Opposed check_c6fdfacb15a4_16 f :=
  opposed_iff _ _
example : probes check_c6fdfacb15a4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第十七条（节选）　出现破损、污损等影响市容的，其产权所有人、管理人或者使用人应当及时整修、清洁。
条件义务
-/
def check_c6fdfacb15a4_17 : Clause := .duty "出现破损、污损等影响市容的" "其产权所有人、管理人或者使用人" "及时整修、清洁"
theorem rule_c6fdfacb15a4_17 (f : Key → Fact) :
    evaluate check_c6fdfacb15a4_17 f = .opposed ↔ Opposed check_c6fdfacb15a4_17 f :=
  opposed_iff _ _
example : probes check_c6fdfacb15a4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第十八条（节选）　发现住宿人员利用民宿实施违法犯罪活动的，应当立即向公安机关报告。
条件义务
-/
def check_1a0c1522651b_18 : Clause := .duty "发现住宿人员利用民宿实施违法犯罪活动的" "" "立即向公安机关报告"
theorem rule_1a0c1522651b_18 (f : Key → Fact) :
    evaluate check_1a0c1522651b_18 f = .opposed ↔ Opposed check_1a0c1522651b_18 f :=
  opposed_iff _ _
example : probes check_1a0c1522651b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
