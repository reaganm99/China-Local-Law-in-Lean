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

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第十条（节选）　新建、改建、扩建道路计划确定后，道路建设单位应当及时通知并统筹协调供热企业做好供热管网的同步敷设或者改造工作。
阶段义务
-/
def check_43aa2e61ea56_10 : Clause := .duty "新建、改建、扩建道路计划确定后" "道路建设单位" "及时通知并统筹协调供热企业做好供热管网的同步敷设或者改造工作"
theorem rule_43aa2e61ea56_10 (f : Key → Fact) :
    evaluate check_43aa2e61ea56_10 f = .opposed ↔ Opposed check_43aa2e61ea56_10 f :=
  opposed_iff _ _
example : probes check_43aa2e61ea56_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第十五条（节选）　市人民代表大会常务委员会编制地方立法规划和年度立法计划时，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_36473c9b213a_15 : Clause := .duty "市人民代表大会常务委员会编制地方立法规划和年度立法计划时" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_36473c9b213a_15 (f : Key → Fact) :
    evaluate check_36473c9b213a_15 f = .opposed ↔ Opposed check_36473c9b213a_15 f :=
  opposed_iff _ _
example : probes check_36473c9b213a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第四十条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_36473c9b213a_40 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_36473c9b213a_40 (f : Key → Fact) :
    evaluate check_36473c9b213a_40 f = .opposed ↔ Opposed check_36473c9b213a_40 f :=
  opposed_iff _ _
example : probes check_36473c9b213a_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第十六条（节选）　城乡供水工程竣工后，建设单位应当按照国家规定组织验收并将工程竣工验收资料移交城建档案管理机构。
阶段义务
-/
def check_85f4f6db0340_16 : Clause := .duty "城乡供水工程竣工后" "建设单位" "按照国家规定组织验收并将工程竣工验收资料移交城建档案管理机构"
theorem rule_85f4f6db0340_16 (f : Key → Fact) :
    evaluate check_85f4f6db0340_16 f = .opposed ↔ Opposed check_85f4f6db0340_16 f :=
  opposed_iff _ _
example : probes check_85f4f6db0340_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第三十八条（节选）　在城乡公共供水管网覆盖范围内的工程项目开工前，建设单位或者施工单位应当向城乡供水单位查明地下供水管网情况。
阶段义务
-/
def check_85f4f6db0340_38 : Clause := .duty "在城乡公共供水管网覆盖范围内的工程项目开工前" "建设单位或者施工单位" "向城乡供水单位查明地下供水管网情况"
theorem rule_85f4f6db0340_38 (f : Key → Fact) :
    evaluate check_85f4f6db0340_38 f = .opposed ↔ Opposed check_85f4f6db0340_38 f :=
  opposed_iff _ _
example : probes check_85f4f6db0340_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第十四条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_fc2b1d646032_14 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_fc2b1d646032_14 (f : Key → Fact) :
    evaluate check_fc2b1d646032_14 f = .opposed ↔ Opposed check_fc2b1d646032_14 f :=
  opposed_iff _ _
example : probes check_fc2b1d646032_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第十七条（节选）　停止供气或者调整供气量时，应当优先保障居民生活用气、集中供热用气以及医院、养老院、学校、公交车等民生用气。
阶段义务
-/
def check_02cc5790fb53_17 : Clause := .duty "停止供气或者调整供气量时" "" "优先保障居民生活用气、集中供热用气以及医院、养老院、学校、公交车等民生用气"
theorem rule_02cc5790fb53_17 (f : Key → Fact) :
    evaluate check_02cc5790fb53_17 f = .opposed ↔ Opposed check_02cc5790fb53_17 f :=
  opposed_iff _ _
example : probes check_02cc5790fb53_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第十八条（节选）　政府组织实施的高标准农田建设项目竣工验收后，县（市、区）农业农村主管部门应当与项目所在地乡镇人民政府、街道办事处办理资产移交手续。
阶段义务
-/
def check_26e356267ebd_18 : Clause := .duty "政府组织实施的高标准农田建设项目竣工验收后" "县（市、区）农业农村主管部门" "与项目所在地乡镇人民政府、街道办事处办理资产移交手续"
theorem rule_26e356267ebd_18 (f : Key → Fact) :
    evaluate check_26e356267ebd_18 f = .opposed ↔ Opposed check_26e356267ebd_18 f :=
  opposed_iff _ _
example : probes check_26e356267ebd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
