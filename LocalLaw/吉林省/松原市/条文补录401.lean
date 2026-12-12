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

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第二十六条（节选）　城镇污水管网能够延伸到农村区域的，应当将农村污水接入城镇污水管网集中处理。
条件义务
-/
def check_9ba7285563b9_26 : Clause := .duty "城镇污水管网能够延伸到农村区域的" "" "将农村污水接入城镇污水管网集中处理"
theorem rule_9ba7285563b9_26 (f : Key → Fact) :
    evaluate check_9ba7285563b9_26 f = .opposed ↔ Opposed check_9ba7285563b9_26 f :=
  opposed_iff _ _
example : probes check_9ba7285563b9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第十条（节选）　难以及时修复和排除的，应当在危险路段按照规定设置警示或者限行限载标志。
条件义务
-/
def check_76077ec60450_10 : Clause := .duty "难以及时修复和排除的" "" "在危险路段按照规定设置警示或者限行限载标志"
theorem rule_76077ec60450_10 (f : Key → Fact) :
    evaluate check_76077ec60450_10 f = .opposed ↔ Opposed check_76077ec60450_10 f :=
  opposed_iff _ _
example : probes check_76077ec60450_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第二十三条（节选）　客运经营者及其从业人员应当保证车辆安全带配备齐全、完好、整洁，并告知乘客正确使用。
并列义务
-/
def check_76077ec60450_23 : Clause := .both "客运经营者及其从业人员" "保证车辆安全带配备齐全、完好、整洁" "告知乘客正确使用"
theorem rule_76077ec60450_23 (f : Key → Fact) :
    evaluate check_76077ec60450_23 f = .opposed ↔ Opposed check_76077ec60450_23 f :=
  opposed_iff _ _
example : probes check_76077ec60450_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第十条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_d308f6e77b95_10 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_d308f6e77b95_10 (f : Key → Fact) :
    evaluate check_d308f6e77b95_10 f = .opposed ↔ Opposed check_d308f6e77b95_10 f :=
  opposed_iff _ _
example : probes check_d308f6e77b95_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第十二条（节选）　未按时限落实的，提案单位应当向主任会议说明情况。
条件义务
-/
def check_d308f6e77b95_12 : Clause := .duty "未按时限落实的" "提案单位" "向主任会议说明情况"
theorem rule_d308f6e77b95_12 (f : Key → Fact) :
    evaluate check_d308f6e77b95_12 f = .opposed ↔ Opposed check_d308f6e77b95_12 f :=
  opposed_iff _ _
example : probes check_d308f6e77b95_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d308f6e77b95_26 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_d308f6e77b95_26 (f : Key → Fact) :
    evaluate check_d308f6e77b95_26 f = .opposed ↔ Opposed check_d308f6e77b95_26 f :=
  opposed_iff _ _
example : probes check_d308f6e77b95_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第三十四条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_d308f6e77b95_34 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_d308f6e77b95_34 (f : Key → Fact) :
    evaluate check_d308f6e77b95_34 f = .opposed ↔ Opposed check_d308f6e77b95_34 f :=
  opposed_iff _ _
example : probes check_d308f6e77b95_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第五十二条（节选）　地方性法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_d308f6e77b95_52 : Clause := .duty "地方性法规被修改的" "" "公布新的法规文本"
theorem rule_d308f6e77b95_52 (f : Key → Fact) :
    evaluate check_d308f6e77b95_52 f = .opposed ↔ Opposed check_d308f6e77b95_52 f :=
  opposed_iff _ _
example : probes check_d308f6e77b95_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第五十四条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_d308f6e77b95_54 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_d308f6e77b95_54 (f : Key → Fact) :
    evaluate check_d308f6e77b95_54 f = .opposed ↔ Opposed check_d308f6e77b95_54 f :=
  opposed_iff _ _
example : probes check_d308f6e77b95_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第五十五条（节选）　地方性法规公布实施满一年的，法规实施机关应当将法规实施情况书面报告常务委员会。
条件义务
-/
def check_d308f6e77b95_55 : Clause := .duty "地方性法规公布实施满一年的" "法规实施机关" "将法规实施情况书面报告常务委员会"
theorem rule_d308f6e77b95_55 (f : Key → Fact) :
    evaluate check_d308f6e77b95_55 f = .opposed ↔ Opposed check_d308f6e77b95_55 f :=
  opposed_iff _ _
example : probes check_d308f6e77b95_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第七条（节选）　相关部门应当及时处理，并将处理情况告知举报人、投诉人。
并列义务
-/
def check_3a41ff4b21d5_7 : Clause := .both "相关部门" "及时处理" "将处理情况告知举报人、投诉人"
theorem rule_3a41ff4b21d5_7 (f : Key → Fact) :
    evaluate check_3a41ff4b21d5_7 f = .opposed ↔ Opposed check_3a41ff4b21d5_7 f :=
  opposed_iff _ _
example : probes check_3a41ff4b21d5_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第十八条（节选）　携带外地犬只进入城市建成区的，应当持有犬只免疫证明。
条件义务
-/
def check_3a41ff4b21d5_18 : Clause := .duty "携带外地犬只进入城市建成区的" "" "持有犬只免疫证明"
theorem rule_3a41ff4b21d5_18 (f : Key → Fact) :
    evaluate check_3a41ff4b21d5_18 f = .opposed ↔ Opposed check_3a41ff4b21d5_18 f :=
  opposed_iff _ _
example : probes check_3a41ff4b21d5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第二十七条（节选）　其他单位和个人发现犬只染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_3a41ff4b21d5_27 : Clause := .duty "其他单位和个人发现犬只染疫或者疑似染疫的" "" "及时报告"
theorem rule_3a41ff4b21d5_27 (f : Key → Fact) :
    evaluate check_3a41ff4b21d5_27 f = .opposed ↔ Opposed check_3a41ff4b21d5_27 f :=
  opposed_iff _ _
example : probes check_3a41ff4b21d5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第三十一条（节选）　从事犬只诊疗、美容、寄养、训练等经营活动的，应当符合有关法律、法规的规定。
条件义务
-/
def check_3a41ff4b21d5_31 : Clause := .duty "从事犬只诊疗、美容、寄养、训练等经营活动的" "" "符合有关法律、法规的规定"
theorem rule_3a41ff4b21d5_31 (f : Key → Fact) :
    evaluate check_3a41ff4b21d5_31 f = .opposed ↔ Opposed check_3a41ff4b21d5_31 f :=
  opposed_iff _ _
example : probes check_3a41ff4b21d5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_940757cafb8c_11 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_940757cafb8c_11 (f : Key → Fact) :
    evaluate check_940757cafb8c_11 f = .opposed ↔ Opposed check_940757cafb8c_11 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第十三条（节选）　建设单位应当按照供热方案设计施工，并在工程开工前与热经营企业签订入网协议。
并列义务
-/
def check_940757cafb8c_13 : Clause := .both "建设单位" "按照供热方案设计施工" "在工程开工前与热经营企业签订入网协议"
theorem rule_940757cafb8c_13 (f : Key → Fact) :
    evaluate check_940757cafb8c_13 f = .opposed ↔ Opposed check_940757cafb8c_13 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第十六条（节选）　没有安装或没有正确安装的，不得按照合格工程验收。
条件禁止
-/
def check_940757cafb8c_16 : Clause := .ban "没有安装或没有正确安装的" "" "按照合格工程验收"
theorem rule_940757cafb8c_16 (f : Key → Fact) :
    evaluate check_940757cafb8c_16 f = .opposed ↔ Opposed check_940757cafb8c_16 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第十九条（节选）　热经营企业或者热用户发生变更的，应当重新签订供用热合同。
条件义务
-/
def check_940757cafb8c_19 : Clause := .duty "热经营企业或者热用户发生变更的" "" "重新签订供用热合同"
theorem rule_940757cafb8c_19 (f : Key → Fact) :
    evaluate check_940757cafb8c_19 f = .opposed ↔ Opposed check_940757cafb8c_19 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第二十二条（节选）　推迟开始供热或者提前停止供热的，应当向热用户退还相应热费。
条件义务
-/
def check_940757cafb8c_22 : Clause := .duty "推迟开始供热或者提前停止供热的" "" "向热用户退还相应热费"
theorem rule_940757cafb8c_22 (f : Key → Fact) :
    evaluate check_940757cafb8c_22 f = .opposed ↔ Opposed check_940757cafb8c_22 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第二十七条（节选）　逾期未交纳热费的，热经营企业应当向热用户进行催缴。
条件义务
-/
def check_940757cafb8c_27 : Clause := .duty "逾期未交纳热费的" "热经营企业" "向热用户进行催缴"
theorem rule_940757cafb8c_27 (f : Key → Fact) :
    evaluate check_940757cafb8c_27 f = .opposed ↔ Opposed check_940757cafb8c_27 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第三十一条（节选）　双方对测温结果没有异议的，应当共同签字确认。
条件义务
-/
def check_940757cafb8c_31 : Clause := .duty "双方对测温结果没有异议的" "" "共同签字确认"
theorem rule_940757cafb8c_31 (f : Key → Fact) :
    evaluate check_940757cafb8c_31 f = .opposed ↔ Opposed check_940757cafb8c_31 f :=
  opposed_iff _ _
example : probes check_940757cafb8c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第二十五条（节选）　利用公园和广场场地、设施临时举办展览、宣传、演出、影视剧拍摄、商业摄影、公益活动等大型活动的，应当符合安全管理规定。
条件义务
-/
def check_eabaa9c45c24_25 : Clause := .duty "利用公园和广场场地、设施临时举办展览、宣传、演出、影视剧拍摄、商业摄影、公益活动等大型活动的" "" "符合安全管理规定"
theorem rule_eabaa9c45c24_25 (f : Key → Fact) :
    evaluate check_eabaa9c45c24_25 f = .opposed ↔ Opposed check_eabaa9c45c24_25 f :=
  opposed_iff _ _
example : probes check_eabaa9c45c24_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十六条（节选）　摆摊设点的经营者应当在规定的地点、时间范围内经营，并保持周围市容和环境卫生整洁。
并列义务
-/
def check_aa906319a45d_16 : Clause := .both "摆摊设点的经营者" "在规定的地点、时间范围内经营" "保持周围市容和环境卫生整洁"
theorem rule_aa906319a45d_16 (f : Key → Fact) :
    evaluate check_aa906319a45d_16 f = .opposed ↔ Opposed check_aa906319a45d_16 f :=
  opposed_iff _ _
example : probes check_aa906319a45d_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文节选
第十五条（节选）　建筑垃圾运输单位或者其运输车辆信息发生变化的，应当及时向城市管理部门重新申请核发建筑垃圾处置核准文件。
条件义务
-/
def check_3ab3ac688d78_15 : Clause := .duty "建筑垃圾运输单位或者其运输车辆信息发生变化的" "" "及时向城市管理部门重新申请核发建筑垃圾处置核准文件"
theorem rule_3ab3ac688d78_15 (f : Key → Fact) :
    evaluate check_3ab3ac688d78_15 f = .opposed ↔ Opposed check_3ab3ac688d78_15 f :=
  opposed_iff _ _
example : probes check_3ab3ac688d78_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第二十四条（节选）　确需占用城市绿地设置公益性广告设施的，应当经所在地城市绿化主管部门批准后方可实施。
条件义务
-/
def check_30543a89d603_24 : Clause := .duty "确需占用城市绿地设置公益性广告设施的" "" "经所在地城市绿化主管部门批准后方可实施"
theorem rule_30543a89d603_24 (f : Key → Fact) :
    evaluate check_30543a89d603_24 f = .opposed ↔ Opposed check_30543a89d603_24 f :=
  opposed_iff _ _
example : probes check_30543a89d603_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第五条（节选）　生态环境主管部门应当会同社会信用部门对排放大气污染物的重点企业实施环境信用评价，并将评价结果纳入社会诚信体系建设内容。
并列义务
-/
def check_ccb20c851112_5 : Clause := .both "生态环境主管部门" "会同社会信用部门对排放大气污染物的重点企业实施环境信用评价" "将评价结果纳入社会诚信体系建设内容"
theorem rule_ccb20c851112_5 (f : Key → Fact) :
    evaluate check_ccb20c851112_5 f = .opposed ↔ Opposed check_ccb20c851112_5 f :=
  opposed_iff _ _
example : probes check_ccb20c851112_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第十一条（节选）　市、县（市、区）人民政府应当根据预警等级启动应急预案，并根据应急预案采取相应的应急措施。
并列义务
-/
def check_ccb20c851112_11 : Clause := .both "市、县（市、区）人民政府" "根据预警等级启动应急预案" "根据应急预案采取相应的应急措施"
theorem rule_ccb20c851112_11 (f : Key → Fact) :
    evaluate check_ccb20c851112_11 f = .opposed ↔ Opposed check_ccb20c851112_11 f :=
  opposed_iff _ _
example : probes check_ccb20c851112_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第二十九条（节选）　有关单位应当及时受理，并将办理结果告知建议人、投诉人。
并列义务
-/
def check_6158e2e1cca6_29 : Clause := .both "有关单位" "及时受理" "将办理结果告知建议人、投诉人"
theorem rule_6158e2e1cca6_29 (f : Key → Fact) :
    evaluate check_6158e2e1cca6_29 f = .opposed ↔ Opposed check_6158e2e1cca6_29 f :=
  opposed_iff _ _
example : probes check_6158e2e1cca6_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第三十八条（节选）　未获得各级卫生乡镇（街道）、卫生社区（村）或卫生先进单位荣誉称号的，不得评为同级文明乡镇（街道）、文明社区（村）或文明单位。
条件禁止
-/
def check_a3af22f897c6_38 : Clause := .ban "未获得各级卫生乡镇（街道）、卫生社区（村）或卫生先进单位荣誉称号的" "" "评为同级文明乡镇（街道）、文明社区（村）或文明单位"
theorem rule_a3af22f897c6_38 (f : Key → Fact) :
    evaluate check_a3af22f897c6_38 f = .opposed ↔ Opposed check_a3af22f897c6_38 f :=
  opposed_iff _ _
example : probes check_a3af22f897c6_38 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第二十三条（节选）　不能资源化利用的，应当进行无害化处理。
条件义务
-/
def check_ce6447a3e0bb_23 : Clause := .duty "不能资源化利用的" "" "进行无害化处理"
theorem rule_ce6447a3e0bb_23 (f : Key → Fact) :
    evaluate check_ce6447a3e0bb_23 f = .opposed ↔ Opposed check_ce6447a3e0bb_23 f :=
  opposed_iff _ _
example : probes check_ce6447a3e0bb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第二十七条（节选）　生活垃圾分类收集、分类运输、分类处理单位应当制定突发事件应急预案，并报送市、县（市、区）人民政府城市管理主管部门备案。
并列义务
-/
def check_ce6447a3e0bb_27 : Clause := .both "生活垃圾分类收集、分类运输、分类处理单位" "制定突发事件应急预案" "报送市、县（市、区）人民政府城市管理主管部门备案"
theorem rule_ce6447a3e0bb_27 (f : Key → Fact) :
    evaluate check_ce6447a3e0bb_27 f = .opposed ↔ Opposed check_ce6447a3e0bb_27 f :=
  opposed_iff _ _
example : probes check_ce6447a3e0bb_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
