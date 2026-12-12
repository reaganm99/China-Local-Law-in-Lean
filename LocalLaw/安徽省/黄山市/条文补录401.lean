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

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_22728c35aecf_10 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_22728c35aecf_10 (f : Key → Fact) :
    evaluate check_22728c35aecf_10 f = .opposed ↔ Opposed check_22728c35aecf_10 f :=
  opposed_iff _ _
example : probes check_22728c35aecf_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第十九条（节选）　对有关专门委员会或者工作委员会的重要的审查意见没有采纳的，应当向有关专门委员会或者工作委员会反馈。
条件义务
-/
def check_22728c35aecf_19 : Clause := .duty "对有关专门委员会或者工作委员会的重要的审查意见没有采纳的" "" "向有关专门委员会或者工作委员会反馈"
theorem rule_22728c35aecf_19 (f : Key → Fact) :
    evaluate check_22728c35aecf_19 f = .opposed ↔ Opposed check_22728c35aecf_19 f :=
  opposed_iff _ _
example : probes check_22728c35aecf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第二十条（节选）　养犬人放弃饲养犬只、不符合办理养犬登记条件的，应当将犬只送交符合条件的其他个人、单位饲养或者送交犬只收容场所。
条件义务
-/
def check_1697c28ebab5_20 : Clause := .duty "养犬人放弃饲养犬只、不符合办理养犬登记条件的" "" "将犬只送交符合条件的其他个人、单位饲养或者送交犬只收容场所"
theorem rule_1697c28ebab5_20 (f : Key → Fact) :
    evaluate check_1697c28ebab5_20 f = .opposed ↔ Opposed check_1697c28ebab5_20 f :=
  opposed_iff _ _
example : probes check_1697c28ebab5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第二十条（节选）　市、县（区）人民政府商务、市场监督管理、文化和旅游主管部门应当建立餐饮企业制止浪费行为记录制度，并将记录作为评优、奖励的重要参考。
并列义务
-/
def check_68630ddc37b0_20 : Clause := .both "市、县（区）人民政府商务、市场监督管理、文化和旅游主管部门" "建立餐饮企业制止浪费行为记录制度" "将记录作为评优、奖励的重要参考"
theorem rule_68630ddc37b0_20 (f : Key → Fact) :
    evaluate check_68630ddc37b0_20 f = .opposed ↔ Opposed check_68630ddc37b0_20 f :=
  opposed_iff _ _
example : probes check_68630ddc37b0_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第十五条（节选）　因风景区开发建设需要砍伐少量竹子的，应当经管委会审查批准。
条件义务
-/
def check_11481a4da9fc_15 : Clause := .duty "因风景区开发建设需要砍伐少量竹子的" "" "经管委会审查批准"
theorem rule_11481a4da9fc_15 (f : Key → Fact) :
    evaluate check_11481a4da9fc_15 f = .opposed ↔ Opposed check_11481a4da9fc_15 f :=
  opposed_iff _ _
example : probes check_11481a4da9fc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第十九条（节选）　在太平湖自然水域进行垂钓的，应当遵守管委会对垂钓的时间、区域、鱼种、方式等作出的规定。
条件义务
-/
def check_11481a4da9fc_19 : Clause := .duty "在太平湖自然水域进行垂钓的" "" "遵守管委会对垂钓的时间、区域、鱼种、方式等作出的规定"
theorem rule_11481a4da9fc_19 (f : Key → Fact) :
    evaluate check_11481a4da9fc_19 f = .opposed ↔ Opposed check_11481a4da9fc_19 f :=
  opposed_iff _ _
example : probes check_11481a4da9fc_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第十三条（节选）　迁移出本市范围的，应当报市人民政府批准。
条件义务
-/
def check_3fbcb742542d_13 : Clause := .duty "迁移出本市范围的" "" "报市人民政府批准"
theorem rule_3fbcb742542d_13 (f : Key → Fact) :
    evaluate check_3fbcb742542d_13 f = .opposed ↔ Opposed check_3fbcb742542d_13 f :=
  opposed_iff _ _
example : probes check_3fbcb742542d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第十七条（节选）　在核心景区室外吸烟的，应当在管委会规定的地点进行。
条件义务
-/
def check_cd4986b2bce7_17 : Clause := .duty "在核心景区室外吸烟的" "" "在管委会规定的地点进行"
theorem rule_cd4986b2bce7_17 (f : Key → Fact) :
    evaluate check_cd4986b2bce7_17 f = .opposed ↔ Opposed check_cd4986b2bce7_17 f :=
  opposed_iff _ _
example : probes check_cd4986b2bce7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
