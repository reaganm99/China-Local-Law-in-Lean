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

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第八条（节选）　在传统村落保护发展规划的编制、传统建筑保护、修缮、利用等工作中，应当听取专家意见。
阶段义务
-/
def check_de5ed7ab6582_8 : Clause := .duty "在传统村落保护发展规划的编制、传统建筑保护、修缮、利用等工作中" "" "听取专家意见"
theorem rule_de5ed7ab6582_8 (f : Key → Fact) :
    evaluate check_de5ed7ab6582_8 f = .opposed ↔ Opposed check_de5ed7ab6582_8 f :=
  opposed_iff _ _
example : probes check_de5ed7ab6582_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第二十八条（节选）　违法建设当事人收到限期拆除决定后，应当在规定的期限内自行拆除。
阶段义务
-/
def check_fc9e81568cf3_28 : Clause := .duty "违法建设当事人收到限期拆除决定后" "" "在规定的期限内自行拆除"
theorem rule_fc9e81568cf3_28 (f : Key → Fact) :
    evaluate check_fc9e81568cf3_28 f = .opposed ↔ Opposed check_fc9e81568cf3_28 f :=
  opposed_iff _ _
example : probes check_fc9e81568cf3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第十六条（节选）　建设单位向自然资源和规划部门报送建设工程设计方案时，应当同时报送建设工程项目附属绿化工程设计方案。
阶段义务
-/
def check_64d87ce544c6_16 : Clause := .duty "建设单位向自然资源和规划部门报送建设工程设计方案时" "" "同时报送建设工程项目附属绿化工程设计方案"
theorem rule_64d87ce544c6_16 (f : Key → Fact) :
    evaluate check_64d87ce544c6_16 f = .opposed ↔ Opposed check_64d87ce544c6_16 f :=
  opposed_iff _ _
example : probes check_64d87ce544c6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第二十三条（节选）　自然资源和规划部门在核定建设工程项目用地位置和界线时，应当兼顾管线安全和树木生长需要。
阶段义务
-/
def check_64d87ce544c6_23 : Clause := .duty "自然资源和规划部门在核定建设工程项目用地位置和界线时" "" "兼顾管线安全和树木生长需要"
theorem rule_64d87ce544c6_23 (f : Key → Fact) :
    evaluate check_64d87ce544c6_23 f = .opposed ↔ Opposed check_64d87ce544c6_23 f :=
  opposed_iff _ _
example : probes check_64d87ce544c6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第二十六条（节选）　业主或者物业使用人在装饰装修房屋前，应当向物业服务企业办理登记手续。
阶段义务
-/
def check_9665922ead78_26 : Clause := .duty "业主或者物业使用人在装饰装修房屋前" "" "向物业服务企业办理登记手续"
theorem rule_9665922ead78_26 (f : Key → Fact) :
    evaluate check_9665922ead78_26 f = .opposed ↔ Opposed check_9665922ead78_26 f :=
  opposed_iff _ _
example : probes check_9665922ead78_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第二十八条（节选）　在火灾隐患消除前，有关责任单位和个人应当采取有效措施确保消防安全。
阶段义务
-/
def check_9665922ead78_28 : Clause := .duty "在火灾隐患消除前" "有关责任单位和个人" "采取有效措施确保消防安全"
theorem rule_9665922ead78_28 (f : Key → Fact) :
    evaluate check_9665922ead78_28 f = .opposed ↔ Opposed check_9665922ead78_28 f :=
  opposed_iff _ _
example : probes check_9665922ead78_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第二十条（节选）　重污染天气的预警解除后，市、县（市）、石龙区人民政府应当及时发布公告。
阶段义务
-/
def check_a44181cdb2bd_20 : Clause := .duty "重污染天气的预警解除后" "市、县（市）、石龙区人民政府" "及时发布公告"
theorem rule_a44181cdb2bd_20 (f : Key → Fact) :
    evaluate check_a44181cdb2bd_20 f = .opposed ↔ Opposed check_a44181cdb2bd_20 f :=
  opposed_iff _ _
example : probes check_a44181cdb2bd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十二条（节选）　发展改革、自然资源和规划、生态环境、住房城乡建设、交通运输、农业农村、文化和旅游、林业等部门在编制涉及河道管理的相关规划时，应当征求水行政主管部门的意见。
阶段义务
-/
def check_64c74ade5b74_12 : Clause := .duty "发展改革、自然资源和规划、生态环境、住房城乡建设、交通运输、农业农村、文化和旅游、林业等部门在编制涉及河道管理的相关规划时" "" "征求水行政主管部门的意见"
theorem rule_64c74ade5b74_12 (f : Key → Fact) :
    evaluate check_64c74ade5b74_12 f = .opposed ↔ Opposed check_64c74ade5b74_12 f :=
  opposed_iff _ _
example : probes check_64c74ade5b74_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十三条（节选）　沿河城镇在编制和审查城镇规划时，应当征求水行政主管部门的意见。
阶段义务
-/
def check_64c74ade5b74_13 : Clause := .duty "沿河城镇在编制和审查城镇规划时" "" "征求水行政主管部门的意见"
theorem rule_64c74ade5b74_13 (f : Key → Fact) :
    evaluate check_64c74ade5b74_13 f = .opposed ↔ Opposed check_64c74ade5b74_13 f :=
  opposed_iff _ _
example : probes check_64c74ade5b74_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第二十七条（节选）　建设项目施工时，市、县（市、区）水行政主管部门应当进行监督检查。
阶段义务
-/
def check_64c74ade5b74_27 : Clause := .duty "建设项目施工时" "市、县（市、区）水行政主管部门" "进行监督检查"
theorem rule_64c74ade5b74_27 (f : Key → Fact) :
    evaluate check_64c74ade5b74_27 f = .opposed ↔ Opposed check_64c74ade5b74_27 f :=
  opposed_iff _ _
example : probes check_64c74ade5b74_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第三十条（节选）　未经许可，任何单位和个人不得从事河道采砂活动。
批准或同意等前提
-/
def check_64c74ade5b74_30 : Clause := .ban "未经许可" "任何单位和个人" "从事河道采砂活动"
theorem rule_64c74ade5b74_30 (f : Key → Fact) :
    evaluate check_64c74ade5b74_30 f = .opposed ↔ Opposed check_64c74ade5b74_30 f :=
  opposed_iff _ _
example : probes check_64c74ade5b74_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
