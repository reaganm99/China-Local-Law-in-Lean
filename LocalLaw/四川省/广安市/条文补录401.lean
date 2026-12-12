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

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第二十六条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_a86f31bf00d7_26 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_a86f31bf00d7_26 (f : Key → Fact) :
    evaluate check_a86f31bf00d7_26 f = .opposed ↔ Opposed check_a86f31bf00d7_26 f :=
  opposed_iff _ _
example : probes check_a86f31bf00d7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第三十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a86f31bf00d7_35 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a86f31bf00d7_35 (f : Key → Fact) :
    evaluate check_a86f31bf00d7_35 f = .opposed ↔ Opposed check_a86f31bf00d7_35 f :=
  opposed_iff _ _
example : probes check_a86f31bf00d7_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第三十六条（节选）　有关专门委员会、常务委员会法制工作机构认为地方性法规草案需要进一步研究的，应当向起草责任单位提出理由、依据和补充完善的建议意见。
条件义务
-/
def check_a86f31bf00d7_36 : Clause := .duty "有关专门委员会、常务委员会法制工作机构认为地方性法规草案需要进一步研究的" "" "向起草责任单位提出理由、依据和补充完善的建议意见"
theorem rule_a86f31bf00d7_36 (f : Key → Fact) :
    evaluate check_a86f31bf00d7_36 f = .opposed ↔ Opposed check_a86f31bf00d7_36 f :=
  opposed_iff _ _
example : probes check_a86f31bf00d7_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第四十一条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_a86f31bf00d7_41 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_a86f31bf00d7_41 (f : Key → Fact) :
    evaluate check_a86f31bf00d7_41 f = .opposed ↔ Opposed check_a86f31bf00d7_41 f :=
  opposed_iff _ _
example : probes check_a86f31bf00d7_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六十二条（节选）　地方性法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_a86f31bf00d7_62 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_a86f31bf00d7_62 (f : Key → Fact) :
    evaluate check_a86f31bf00d7_62 f = .opposed ↔ Opposed check_a86f31bf00d7_62 f :=
  opposed_iff _ _
example : probes check_a86f31bf00d7_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第九条（节选）　未取得营业执照的，不得从事公共餐具饮具集中清洗、消毒经营服务活动。
条件禁止
-/
def check_b074ccfd5f01_9 : Clause := .ban "未取得营业执照的" "" "从事公共餐具饮具集中清洗、消毒经营服务活动"
theorem rule_b074ccfd5f01_9 (f : Key → Fact) :
    evaluate check_b074ccfd5f01_9 f = .opposed ↔ Opposed check_b074ccfd5f01_9 f :=
  opposed_iff _ _
example : probes check_b074ccfd5f01_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第十六条（节选）　餐饮服务提供者委托清洗消毒公共餐具饮具的，应当委托符合法律法规规定条件的餐具、饮具集中消毒服务单位。
条件义务
-/
def check_b074ccfd5f01_16 : Clause := .duty "餐饮服务提供者委托清洗消毒公共餐具饮具的" "" "委托符合法律法规规定条件的餐具、饮具集中消毒服务单位"
theorem rule_b074ccfd5f01_16 (f : Key → Fact) :
    evaluate check_b074ccfd5f01_16 f = .opposed ↔ Opposed check_b074ccfd5f01_16 f :=
  opposed_iff _ _
example : probes check_b074ccfd5f01_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第二十二条（节选）　市、县级人民政府应当将公共餐具饮具清洗消毒的监督管理纳入食品安全年度监督管理计划，并将公共餐具、饮具清洗消毒突发公共卫生事件应对纳入食品安全事故应急预案。
并列义务
-/
def check_b074ccfd5f01_22 : Clause := .both "市、县级人民政府" "将公共餐具饮具清洗消毒的监督管理纳入食品安全年度监督管理计划" "将公共餐具、饮具清洗消毒突发公共卫生事件应对纳入食品安全事故应急预案"
theorem rule_b074ccfd5f01_22 (f : Key → Fact) :
    evaluate check_b074ccfd5f01_22 f = .opposed ↔ Opposed check_b074ccfd5f01_22 f :=
  opposed_iff _ _
example : probes check_b074ccfd5f01_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第二十五条（节选）　经考核不合格的，不得上岗。
条件禁止
-/
def check_b074ccfd5f01_25 : Clause := .ban "经考核不合格的" "" "上岗"
theorem rule_b074ccfd5f01_25 (f : Key → Fact) :
    evaluate check_b074ccfd5f01_25 f = .opposed ↔ Opposed check_b074ccfd5f01_25 f :=
  opposed_iff _ _
example : probes check_b074ccfd5f01_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第十五条（节选）　属于重点排污单位的医疗机构应当安装污水自动在线监控设备，并与当地生态环境部门的在线监测设备联网。
并列义务
-/
def check_7a56283a42de_15 : Clause := .both "属于重点排污单位的医疗机构" "安装污水自动在线监控设备" "与当地生态环境部门的在线监测设备联网"
theorem rule_7a56283a42de_15 (f : Key → Fact) :
    evaluate check_7a56283a42de_15 f = .opposed ↔ Opposed check_7a56283a42de_15 f :=
  opposed_iff _ _
example : probes check_7a56283a42de_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第十条（节选）　确需变更的，应当按照原批准程序重新审批。
条件义务
-/
def check_95a3f9332520_10 : Clause := .duty "确需变更的" "" "按照原批准程序重新审批"
theorem rule_95a3f9332520_10 (f : Key → Fact) :
    evaluate check_95a3f9332520_10 f = .opposed ↔ Opposed check_95a3f9332520_10 f :=
  opposed_iff _ _
example : probes check_95a3f9332520_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第十一条（节选）　因调整绿线减少绿化规划用地的，应当在控制性详细规划内就近落实补足相同等级、面积的绿化规划用地。
条件义务
-/
def check_95a3f9332520_11 : Clause := .duty "因调整绿线减少绿化规划用地的" "" "在控制性详细规划内就近落实补足相同等级、面积的绿化规划用地"
theorem rule_95a3f9332520_11 (f : Key → Fact) :
    evaluate check_95a3f9332520_11 f = .opposed ↔ Opposed check_95a3f9332520_11 f :=
  opposed_iff _ _
example : probes check_95a3f9332520_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第二十五条（节选）　调整永久保护绿地用途的，应当同时按照不低于调整面积的标准补偿新的绿地。
条件义务
-/
def check_95a3f9332520_25 : Clause := .duty "调整永久保护绿地用途的" "" "同时按照不低于调整面积的标准补偿新的绿地"
theorem rule_95a3f9332520_25 (f : Key → Fact) :
    evaluate check_95a3f9332520_25 f = .opposed ↔ Opposed check_95a3f9332520_25 f :=
  opposed_iff _ _
example : probes check_95a3f9332520_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第三十九条（节选）　建设项目影响名木古树大树正常生长的，建设单位应当采取避让措施。
条件义务
-/
def check_95a3f9332520_39 : Clause := .duty "建设项目影响名木古树大树正常生长的" "建设单位" "采取避让措施"
theorem rule_95a3f9332520_39 (f : Key → Fact) :
    evaluate check_95a3f9332520_39 f = .opposed ↔ Opposed check_95a3f9332520_39 f :=
  opposed_iff _ _
example : probes check_95a3f9332520_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第八条（节选）　市、县级人民政府相关主管部门应当将海绵城市建设有关要求和内容纳入国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划，并将雨水年径流总量控制率纳入国土空间详细规划。
并列义务
-/
def check_5e4999fb96d6_8 : Clause := .both "市、县级人民政府相关主管部门" "将海绵城市建设有关要求和内容纳入国土空间总体规划、详细规划以及道路、绿地、水系、防洪、排水防涝、山体保护、生态环境保护等相关专项规划" "将雨水年径流总量控制率纳入国土空间详细规划"
theorem rule_5e4999fb96d6_8 (f : Key → Fact) :
    evaluate check_5e4999fb96d6_8 f = .opposed ↔ Opposed check_5e4999fb96d6_8 f :=
  opposed_iff _ _
example : probes check_5e4999fb96d6_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第九条（节选）　公民、法人和其他组织提供红色资源信息、线索的，县（市、区）人民政府红色资源主管部门应当开展调查。
条件义务
-/
def check_f9e301db3516_9 : Clause := .duty "公民、法人和其他组织提供红色资源信息、线索的" "县（市、区）人民政府红色资源主管部门" "开展调查"
theorem rule_f9e301db3516_9 (f : Key → Fact) :
    evaluate check_f9e301db3516_9 f = .opposed ↔ Opposed check_f9e301db3516_9 f :=
  opposed_iff _ _
example : probes check_f9e301db3516_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第十条（节选）　由红色资源使用人申请认定的，应当征得其所有人同意。
条件义务
-/
def check_f9e301db3516_10 : Clause := .duty "由红色资源使用人申请认定的" "" "征得其所有人同意"
theorem rule_f9e301db3516_10 (f : Key → Fact) :
    evaluate check_f9e301db3516_10 f = .opposed ↔ Opposed check_f9e301db3516_10 f :=
  opposed_iff _ _
example : probes check_f9e301db3516_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第十二条（节选）　确需调整的，应当按照规划编制程序报批。
条件义务
-/
def check_35c5acb87b53_12 : Clause := .duty "确需调整的" "" "按照规划编制程序报批"
theorem rule_35c5acb87b53_12 (f : Key → Fact) :
    evaluate check_35c5acb87b53_12 f = .opposed ↔ Opposed check_35c5acb87b53_12 f :=
  opposed_iff _ _
example : probes check_35c5acb87b53_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第九条（节选）　市、县级人民政府应当制定多方主体共同参与、从源头到用户全程兼顾的集中式饮用水应急预案，并定期组织演练。
并列义务
-/
def check_6d672fd32cbf_9 : Clause := .both "市、县级人民政府" "制定多方主体共同参与、从源头到用户全程兼顾的集中式饮用水应急预案" "定期组织演练"
theorem rule_6d672fd32cbf_9 (f : Key → Fact) :
    evaluate check_6d672fd32cbf_9 f = .opposed ↔ Opposed check_6d672fd32cbf_9 f :=
  opposed_iff _ _
example : probes check_6d672fd32cbf_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第二十八条（节选）　市、县级人民政府应当在供水管网和设施周围划定安全保护范围，并根据国家有关图形标志规范设立保护标志。
并列义务
-/
def check_6d672fd32cbf_28 : Clause := .both "市、县级人民政府" "在供水管网和设施周围划定安全保护范围" "根据国家有关图形标志规范设立保护标志"
theorem rule_6d672fd32cbf_28 (f : Key → Fact) :
    evaluate check_6d672fd32cbf_28 f = .opposed ↔ Opposed check_6d672fd32cbf_28 f :=
  opposed_iff _ _
example : probes check_6d672fd32cbf_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
