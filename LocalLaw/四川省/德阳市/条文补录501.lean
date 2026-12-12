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

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第四十五条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_bf0f55f0c6b3_45 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_bf0f55f0c6b3_45 (f : Key → Fact) :
    evaluate check_bf0f55f0c6b3_45 f = .opposed ↔ Opposed check_bf0f55f0c6b3_45 f :=
  opposed_iff _ _
example : probes check_bf0f55f0c6b3_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第十条（节选）　未经城市管理主管部门和公安交通管理部门批准，任何单位和个人不得占用或者挖掘城市道路。
批准或同意等前提
-/
def check_44fc5c5e9d0f_10 : Clause := .ban "未经城市管理主管部门和公安交通管理部门批准" "任何单位和个人" "占用或者挖掘城市道路"
theorem rule_44fc5c5e9d0f_10 (f : Key → Fact) :
    evaluate check_44fc5c5e9d0f_10 f = .opposed ↔ Opposed check_44fc5c5e9d0f_10 f :=
  opposed_iff _ _
example : probes check_44fc5c5e9d0f_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第二十六条（节选）　在建设工程、拆除工程、道桥维护工程、河道整治、物料运输和堆放、预拌混凝土（砂浆）和沥青搅拌等建设施工活动中，建设单位以及施工单位应当按照规定采取封闭或者其他有效降低扬尘污染的防治措施。
阶段义务
-/
def check_2f28138581ab_26 : Clause := .duty "在建设工程、拆除工程、道桥维护工程、河道整治、物料运输和堆放、预拌混凝土（砂浆）和沥青搅拌等建设施工活动中" "建设单位以及施工单位" "按照规定采取封闭或者其他有效降低扬尘污染的防治措施"
theorem rule_2f28138581ab_26 (f : Key → Fact) :
    evaluate check_2f28138581ab_26 f = .opposed ↔ Opposed check_2f28138581ab_26 f :=
  opposed_iff _ _
example : probes check_2f28138581ab_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第三十条（节选）　建设单位在商品住房和商业用房销售过程中，应当公示、告知所销售的楼盘专用烟道设置情况。
阶段义务
-/
def check_2f28138581ab_30 : Clause := .duty "建设单位在商品住房和商业用房销售过程中" "" "公示、告知所销售的楼盘专用烟道设置情况"
theorem rule_2f28138581ab_30 (f : Key → Fact) :
    evaluate check_2f28138581ab_30 f = .opposed ↔ Opposed check_2f28138581ab_30 f :=
  opposed_iff _ _
example : probes check_2f28138581ab_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第二十七条（节选）　行政执法部门对不文明行为实施处罚时，当事人应当如实提供姓名、住址、联系方式等身份证明信息。
阶段义务
-/
def check_75944c281c74_27 : Clause := .duty "行政执法部门对不文明行为实施处罚时" "当事人" "如实提供姓名、住址、联系方式等身份证明信息"
theorem rule_75944c281c74_27 (f : Key → Fact) :
    evaluate check_75944c281c74_27 f = .opposed ↔ Opposed check_75944c281c74_27 f :=
  opposed_iff _ _
example : probes check_75944c281c74_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第十五条（节选）　相关职能部门在出具联合验收意见书或者质量监督报告时，应当载明海绵城市建设相关内容的落实情况。
阶段义务
-/
def check_6807aac419f3_15 : Clause := .duty "相关职能部门在出具联合验收意见书或者质量监督报告时" "" "载明海绵城市建设相关内容的落实情况"
theorem rule_6807aac419f3_15 (f : Key → Fact) :
    evaluate check_6807aac419f3_15 f = .opposed ↔ Opposed check_6807aac419f3_15 f :=
  opposed_iff _ _
example : probes check_6807aac419f3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
