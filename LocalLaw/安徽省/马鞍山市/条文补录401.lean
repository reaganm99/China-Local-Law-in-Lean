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

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_314279e63fed_8 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_314279e63fed_8 (f : Key → Fact) :
    evaluate check_314279e63fed_8 f = .opposed ↔ Opposed check_314279e63fed_8 f :=
  opposed_iff _ _
example : probes check_314279e63fed_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第十七条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_314279e63fed_17 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_314279e63fed_17 (f : Key → Fact) :
    evaluate check_314279e63fed_17 f = .opposed ↔ Opposed check_314279e63fed_17 f :=
  opposed_iff _ _
example : probes check_314279e63fed_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十五条（节选）　因公共利益需要改变养老服务设施建设用地用途、养老服务设施用途或者拆除养老服务设施的，应当按照不低于原有规模和标准就近补建或者置换。
条件义务
-/
def check_9fdd23174186_15 : Clause := .duty "因公共利益需要改变养老服务设施建设用地用途、养老服务设施用途或者拆除养老服务设施的" "" "按照不低于原有规模和标准就近补建或者置换"
theorem rule_9fdd23174186_15 (f : Key → Fact) :
    evaluate check_9fdd23174186_15 f = .opposed ↔ Opposed check_9fdd23174186_15 f :=
  opposed_iff _ _
example : probes check_9fdd23174186_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第十三条（节选）　市、县文物主管部门应当组织编制文物保护单位的矢量数据，并提供给同级自然资源和规划部门。
并列义务
-/
def check_ca0e308ea003_13 : Clause := .both "市、县文物主管部门" "组织编制文物保护单位的矢量数据" "提供给同级自然资源和规划部门"
theorem rule_ca0e308ea003_13 (f : Key → Fact) :
    evaluate check_ca0e308ea003_13 f = .opposed ↔ Opposed check_ca0e308ea003_13 f :=
  opposed_iff _ _
example : probes check_ca0e308ea003_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第七条（节选）　市、县（区）人民政府应当根据有关规定确定气象灾害防御重点单位，并向社会公布。
并列义务
-/
def check_b17968234f49_7 : Clause := .both "市、县（区）人民政府" "根据有关规定确定气象灾害防御重点单位" "向社会公布"
theorem rule_b17968234f49_7 (f : Key → Fact) :
    evaluate check_b17968234f49_7 f = .opposed ↔ Opposed check_b17968234f49_7 f :=
  opposed_iff _ _
example : probes check_b17968234f49_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第二十六条（节选）　市、县（区）人民政府应当制定电梯事故应急预案，并纳入应急处置与救援体系。
并列义务
-/
def check_65c545c4f346_26 : Clause := .both "市、县（区）人民政府" "制定电梯事故应急预案" "纳入应急处置与救援体系"
theorem rule_65c545c4f346_26 (f : Key → Fact) :
    evaluate check_65c545c4f346_26 f = .opposed ↔ Opposed check_65c545c4f346_26 f :=
  opposed_iff _ _
example : probes check_65c545c4f346_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第九条（节选）　确需修改的，应当依法报请原审批机关批准或者备案。
条件义务
-/
def check_0d0b2a2ed124_9 : Clause := .duty "确需修改的" "" "依法报请原审批机关批准或者备案"
theorem rule_0d0b2a2ed124_9 (f : Key → Fact) :
    evaluate check_0d0b2a2ed124_9 f = .opposed ↔ Opposed check_0d0b2a2ed124_9 f :=
  opposed_iff _ _
example : probes check_0d0b2a2ed124_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文节选
第十一条（节选）　接诊医疗机构应当设置救护车辆通道和专用停靠区域，并保持畅通。
并列义务
-/
def check_c13008f716c7_11 : Clause := .both "接诊医疗机构" "设置救护车辆通道和专用停靠区域" "保持畅通"
theorem rule_c13008f716c7_11 (f : Key → Fact) :
    evaluate check_c13008f716c7_11 f = .opposed ↔ Opposed check_c13008f716c7_11 f :=
  opposed_iff _ _
example : probes check_c13008f716c7_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第九条（节选）　推荐传承人的，应当征得被推荐人的书面同意。
条件义务
-/
def check_db93bfc20414_9 : Clause := .duty "推荐传承人的" "" "征得被推荐人的书面同意"
theorem rule_db93bfc20414_9 (f : Key → Fact) :
    evaluate check_db93bfc20414_9 f = .opposed ↔ Opposed check_db93bfc20414_9 f :=
  opposed_iff _ _
example : probes check_db93bfc20414_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第十五条（节选）　对列入国家级、省级、市级、县级代表性项目名录的，应当按照项目保护规划要求实行严格保护。
条件义务
-/
def check_db93bfc20414_15 : Clause := .duty "对列入国家级、省级、市级、县级代表性项目名录的" "" "按照项目保护规划要求实行严格保护"
theorem rule_db93bfc20414_15 (f : Key → Fact) :
    evaluate check_db93bfc20414_15 f = .opposed ↔ Opposed check_db93bfc20414_15 f :=
  opposed_iff _ _
example : probes check_db93bfc20414_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
