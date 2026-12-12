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

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第十六条（节选）　市人民政府及其有关部门未能在期限内作出配套的具体规定的，应当向常务委员会书面说明情况。
条件义务
-/
def check_d623301e6458_16 : Clause := .duty "市人民政府及其有关部门未能在期限内作出配套的具体规定的" "" "向常务委员会书面说明情况"
theorem rule_d623301e6458_16 (f : Key → Fact) :
    evaluate check_d623301e6458_16 f = .opposed ↔ Opposed check_d623301e6458_16 f :=
  opposed_iff _ _
example : probes check_d623301e6458_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第四十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d623301e6458_44 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_d623301e6458_44 (f : Key → Fact) :
    evaluate check_d623301e6458_44 f = .opposed ↔ Opposed check_d623301e6458_44 f :=
  opposed_iff _ _
example : probes check_d623301e6458_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第五十九条（节选）　有关专门委员会的审议意见和常务委员会组成人员的重要意见未被采纳的，应当给予反馈。
条件义务
-/
def check_d623301e6458_59 : Clause := .duty "有关专门委员会的审议意见和常务委员会组成人员的重要意见未被采纳的" "" "给予反馈"
theorem rule_d623301e6458_59 (f : Key → Fact) :
    evaluate check_d623301e6458_59 f = .opposed ↔ Opposed check_d623301e6458_59 f :=
  opposed_iff _ _
example : probes check_d623301e6458_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第六十五条（节选）　涉及改革发展稳定大局、关系人民群众切身利益的，应当组织开展社会稳定风险评估。
条件义务
-/
def check_d623301e6458_65 : Clause := .duty "涉及改革发展稳定大局、关系人民群众切身利益的" "" "组织开展社会稳定风险评估"
theorem rule_d623301e6458_65 (f : Key → Fact) :
    evaluate check_d623301e6458_65 f = .opposed ↔ Opposed check_d623301e6458_65 f :=
  opposed_iff _ _
example : probes check_d623301e6458_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十九条（节选）　属于危险废物的，应当委托有资质的单位处置。
条件义务
-/
def check_4f04aee2ba23_29 : Clause := .duty "属于危险废物的" "" "委托有资质的单位处置"
theorem rule_4f04aee2ba23_29 (f : Key → Fact) :
    evaluate check_4f04aee2ba23_29 f = .opposed ↔ Opposed check_4f04aee2ba23_29 f :=
  opposed_iff _ _
example : probes check_4f04aee2ba23_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第七条（节选）　市、区（县）人民政府应当将公园规划、建设、管理和保护纳入国民经济和社会发展规划，并将政府投资建设管理的公园所需经费纳入本级财政预算。
并列义务
-/
def check_8541475737e4_7 : Clause := .both "市、区（县）人民政府" "将公园规划、建设、管理和保护纳入国民经济和社会发展规划" "将政府投资建设管理的公园所需经费纳入本级财政预算"
theorem rule_8541475737e4_7 (f : Key → Fact) :
    evaluate check_8541475737e4_7 f = .opposed ↔ Opposed check_8541475737e4_7 f :=
  opposed_iff _ _
example : probes check_8541475737e4_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第三十条（节选）　因节假日、大型群众活动等原因造成游人数量大幅上升的，公园管理单位应当加强游人集中区域的管理。
条件义务
-/
def check_8541475737e4_30 : Clause := .duty "因节假日、大型群众活动等原因造成游人数量大幅上升的" "公园管理单位" "加强游人集中区域的管理"
theorem rule_8541475737e4_30 (f : Key → Fact) :
    evaluate check_8541475737e4_30 f = .opposed ↔ Opposed check_8541475737e4_30 f :=
  opposed_iff _ _
example : probes check_8541475737e4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第十条（节选）　市、县人民政府应当组织城市规划行政主管部门会同城市绿化行政主管部门共同编制本行政区域内的城市绿地系统规划，并纳入国土空间总体规划。
并列义务
-/
def check_3394170469fc_10 : Clause := .both "市、县人民政府" "组织城市规划行政主管部门会同城市绿化行政主管部门共同编制本行政区域内的城市绿地系统规划" "纳入国土空间总体规划"
theorem rule_3394170469fc_10 (f : Key → Fact) :
    evaluate check_3394170469fc_10 f = .opposed ↔ Opposed check_3394170469fc_10 f :=
  opposed_iff _ _
example : probes check_3394170469fc_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第二十一条（节选）　对审批范围外的其他城市绿地及设施造成损坏的，应当承担赔偿责任。
条件义务
-/
def check_3394170469fc_21 : Clause := .duty "对审批范围外的其他城市绿地及设施造成损坏的" "" "承担赔偿责任"
theorem rule_3394170469fc_21 (f : Key → Fact) :
    evaluate check_3394170469fc_21 f = .opposed ↔ Opposed check_3394170469fc_21 f :=
  opposed_iff _ _
example : probes check_3394170469fc_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第十三条（节选）　住宅小区增设停车泊位或对已有停车设施进行改造的，住房和城乡建设、公安机关交通管理、城市管理、消防等部门应当给予指导。
条件义务
-/
def check_db33760e3529_13 : Clause := .duty "住宅小区增设停车泊位或对已有停车设施进行改造的" "住房和城乡建设、公安机关交通管理、城市管理、消防等部门" "给予指导"
theorem rule_db33760e3529_13 (f : Key → Fact) :
    evaluate check_db33760e3529_13 f = .opposed ↔ Opposed check_db33760e3529_13 f :=
  opposed_iff _ _
example : probes check_db33760e3529_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第二十条（节选）　市、县（区）人民政府应当定期组织相关部门开展停车资源普查，并将普查结果纳入停车信息管理和发布平台。
并列义务
-/
def check_db33760e3529_20 : Clause := .both "市、县（区）人民政府" "定期组织相关部门开展停车资源普查" "将普查结果纳入停车信息管理和发布平台"
theorem rule_db33760e3529_20 (f : Key → Fact) :
    evaluate check_db33760e3529_20 f = .opposed ↔ Opposed check_db33760e3529_20 f :=
  opposed_iff _ _
example : probes check_db33760e3529_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第三十条（节选）　对违法行为依法不予行政处罚的，应当对当事人进行批评教育。
条件义务
-/
def check_e0e6eb9a73f8_30 : Clause := .duty "对违法行为依法不予行政处罚的" "" "对当事人进行批评教育"
theorem rule_e0e6eb9a73f8_30 (f : Key → Fact) :
    evaluate check_e0e6eb9a73f8_30 f = .opposed ↔ Opposed check_e0e6eb9a73f8_30 f :=
  opposed_iff _ _
example : probes check_e0e6eb9a73f8_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
