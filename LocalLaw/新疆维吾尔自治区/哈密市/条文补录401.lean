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

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第五十五条（节选）　地方性法规案设定行政许可、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况。
条件义务
-/
def check_0e16491dc8bb_55 : Clause := .duty "地方性法规案设定行政许可、行政处罚、行政强制以及涉及社会公众切身利益等内容的" "" "具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况"
theorem rule_0e16491dc8bb_55 (f : Key → Fact) :
    evaluate check_0e16491dc8bb_55 f = .opposed ↔ Opposed check_0e16491dc8bb_55 f :=
  opposed_iff _ _
example : probes check_0e16491dc8bb_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第六十三条（节选）　地方性法规施行满二年的，实施地方性法规的主管机关应当向市人民代表大会常务委员会书面报告地方性法规的实施情况。
条件义务
-/
def check_0e16491dc8bb_63 : Clause := .duty "地方性法规施行满二年的" "实施地方性法规的主管机关" "向市人民代表大会常务委员会书面报告地方性法规的实施情况"
theorem rule_0e16491dc8bb_63 (f : Key → Fact) :
    evaluate check_0e16491dc8bb_63 f = .opposed ↔ Opposed check_0e16491dc8bb_63 f :=
  opposed_iff _ _
example : probes check_0e16491dc8bb_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第六十四条（节选）　地方性法规部分条文修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_0e16491dc8bb_64 : Clause := .duty "地方性法规部分条文修改的" "" "公布新的地方性法规文本"
theorem rule_0e16491dc8bb_64 (f : Key → Fact) :
    evaluate check_0e16491dc8bb_64 f = .opposed ↔ Opposed check_0e16491dc8bb_64 f :=
  opposed_iff _ _
example : probes check_0e16491dc8bb_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第九条（节选）　确需变更的，应当依法报原批准机关批准。
条件义务
-/
def check_6b3f4aedbbce_9 : Clause := .duty "确需变更的" "" "依法报原批准机关批准"
theorem rule_6b3f4aedbbce_9 (f : Key → Fact) :
    evaluate check_6b3f4aedbbce_9 f = .opposed ↔ Opposed check_6b3f4aedbbce_9 f :=
  opposed_iff _ _
example : probes check_6b3f4aedbbce_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_6b3f4aedbbce_11 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_6b3f4aedbbce_11 (f : Key → Fact) :
    evaluate check_6b3f4aedbbce_11 f = .opposed ↔ Opposed check_6b3f4aedbbce_11 f :=
  opposed_iff _ _
example : probes check_6b3f4aedbbce_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十二条（节选）　供热工程验收合格的，建设单位应当向市、区（县）住房和城乡建设主管部门和供热单位提供全部供热设施档案资料。
条件义务
-/
def check_6b3f4aedbbce_12 : Clause := .duty "供热工程验收合格的" "建设单位" "向市、区（县）住房和城乡建设主管部门和供热单位提供全部供热设施档案资料"
theorem rule_6b3f4aedbbce_12 (f : Key → Fact) :
    evaluate check_6b3f4aedbbce_12 f = .opposed ↔ Opposed check_6b3f4aedbbce_12 f :=
  opposed_iff _ _
example : probes check_6b3f4aedbbce_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十四条（节选）　新建、改建、扩建的地下管线影响热网管道安全的，应当由市、区（县）住房和城乡建设主管部门组织相关单位解决。
条件义务
-/
def check_6b3f4aedbbce_14 : Clause := .duty "新建、改建、扩建的地下管线影响热网管道安全的" "" "由市、区（县）住房和城乡建设主管部门组织相关单位解决"
theorem rule_6b3f4aedbbce_14 (f : Key → Fact) :
    evaluate check_6b3f4aedbbce_14 f = .opposed ↔ Opposed check_6b3f4aedbbce_14 f :=
  opposed_iff _ _
example : probes check_6b3f4aedbbce_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十四条（节选）　不具备分户用热计量条件的，应当按照供热面积收取热费。
条件义务
-/
def check_6b3f4aedbbce_24 : Clause := .duty "不具备分户用热计量条件的" "" "按照供热面积收取热费"
theorem rule_6b3f4aedbbce_24 (f : Key → Fact) :
    evaluate check_6b3f4aedbbce_24 f = .opposed ↔ Opposed check_6b3f4aedbbce_24 f :=
  opposed_iff _ _
example : probes check_6b3f4aedbbce_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第三十二条（节选）　符合开展特殊消防设计情形的，应当按照有关规定开展特殊消防设计专家评审。
条件义务
-/
def check_cf8fad24ff9a_32 : Clause := .duty "符合开展特殊消防设计情形的" "" "按照有关规定开展特殊消防设计专家评审"
theorem rule_cf8fad24ff9a_32 (f : Key → Fact) :
    evaluate check_cf8fad24ff9a_32 f = .opposed ↔ Opposed check_cf8fad24ff9a_32 f :=
  opposed_iff _ _
example : probes check_cf8fad24ff9a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第三十条（节选）　市、区（县）民政部门应当会同有关部门根据居家老年人身心状况评估结果来确定需求类型、照料护理等级和养老服务补贴标准等，并向社会公示。
并列义务
-/
def check_794d13e6434f_30 : Clause := .both "市、区（县）民政部门" "会同有关部门根据居家老年人身心状况评估结果来确定需求类型、照料护理等级和养老服务补贴标准等" "向社会公示"
theorem rule_794d13e6434f_30 (f : Key → Fact) :
    evaluate check_794d13e6434f_30 f = .opposed ↔ Opposed check_794d13e6434f_30 f :=
  opposed_iff _ _
example : probes check_794d13e6434f_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第十条（节选）　接到举报的机关应当及时处理，并依法保护举报人的合法权益。
并列义务
-/
def check_5fe796f193c5_10 : Clause := .both "接到举报的机关" "及时处理" "依法保护举报人的合法权益"
theorem rule_5fe796f193c5_10 (f : Key → Fact) :
    evaluate check_5fe796f193c5_10 f = .opposed ↔ Opposed check_5fe796f193c5_10 f :=
  opposed_iff _ _
example : probes check_5fe796f193c5_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第九条（节选）　市、区（县）相关行政部门编制涉及水资源专项规划的，应当征求同级水行政部门的意见。
条件义务
-/
def check_e74a124d20f1_9 : Clause := .duty "市、区（县）相关行政部门编制涉及水资源专项规划的" "" "征求同级水行政部门的意见"
theorem rule_e74a124d20f1_9 (f : Key → Fact) :
    evaluate check_e74a124d20f1_9 f = .opposed ↔ Opposed check_e74a124d20f1_9 f :=
  opposed_iff _ _
example : probes check_e74a124d20f1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第二十二条（节选）　中介服务机构应当明确办理法定行政审批中介服务的条件、流程、时限、收费标准，并向社会公开。
并列义务
-/
def check_b0f68332bc60_22 : Clause := .both "中介服务机构" "明确办理法定行政审批中介服务的条件、流程、时限、收费标准" "向社会公开"
theorem rule_b0f68332bc60_22 (f : Key → Fact) :
    evaluate check_b0f68332bc60_22 f = .opposed ↔ Opposed check_b0f68332bc60_22 f :=
  opposed_iff _ _
example : probes check_b0f68332bc60_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第十七条（节选）　自驾游车辆在湿地公园的停车场停泊、驾乘人员留宿的，应当遵守湿地公园相关规定。
条件义务
-/
def check_593cb5228a2f_17 : Clause := .duty "自驾游车辆在湿地公园的停车场停泊、驾乘人员留宿的" "" "遵守湿地公园相关规定"
theorem rule_593cb5228a2f_17 (f : Key → Fact) :
    evaluate check_593cb5228a2f_17 f = .opposed ↔ Opposed check_593cb5228a2f_17 f :=
  opposed_iff _ _
example : probes check_593cb5228a2f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
