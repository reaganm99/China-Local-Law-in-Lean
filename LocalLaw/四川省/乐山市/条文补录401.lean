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

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第十九条（节选）　乐山大佛核心保护区内常驻人口数量超出世界遗产保护规划确定的承载能力的，应当采取必要的搬迁措施。
条件义务
-/
def check_97f6520b1cbd_19 : Clause := .duty "乐山大佛核心保护区内常驻人口数量超出世界遗产保护规划确定的承载能力的" "" "采取必要的搬迁措施"
theorem rule_97f6520b1cbd_19 (f : Key → Fact) :
    evaluate check_97f6520b1cbd_19 f = .opposed ↔ Opposed check_97f6520b1cbd_19 f :=
  opposed_iff _ _
example : probes check_97f6520b1cbd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第二十七条（节选）　经营者利用原住居民合法修建的房屋等场地从事农家乐（民宿）或者其他经营活动的，应当按照规定配套建设符合要求的污染治理、安全和消防等设施。
条件义务
-/
def check_97f6520b1cbd_27 : Clause := .duty "经营者利用原住居民合法修建的房屋等场地从事农家乐（民宿）或者其他经营活动的" "" "按照规定配套建设符合要求的污染治理、安全和消防等设施"
theorem rule_97f6520b1cbd_27 (f : Key → Fact) :
    evaluate check_97f6520b1cbd_27 f = .opposed ↔ Opposed check_97f6520b1cbd_27 f :=
  opposed_iff _ _
example : probes check_97f6520b1cbd_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第三条（节选）　市人民政府城乡规划建设行政主管部门应当将绿心的范围向社会公布，并设置边界标志。
并列义务
-/
def check_d878293bde03_3 : Clause := .both "市人民政府城乡规划建设行政主管部门" "将绿心的范围向社会公布" "设置边界标志"
theorem rule_d878293bde03_3 (f : Key → Fact) :
    evaluate check_d878293bde03_3 f = .opposed ↔ Opposed check_d878293bde03_3 f :=
  opposed_iff _ _
example : probes check_d878293bde03_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第九条（节选）　市人民政府应当依据乐山市城市总体规划编制绿心保护规划，并将编制情况报市人民代表大会常务委员会审议。
并列义务
-/
def check_d878293bde03_9 : Clause := .both "市人民政府" "依据乐山市城市总体规划编制绿心保护规划" "将编制情况报市人民代表大会常务委员会审议"
theorem rule_d878293bde03_9 (f : Key → Fact) :
    evaluate check_d878293bde03_9 f = .opposed ↔ Opposed check_d878293bde03_9 f :=
  opposed_iff _ _
example : probes check_d878293bde03_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第十四条（节选）　市中区人民政府、市人民政府有关行政主管部门应当按照绿心保护规划制定保护和管理的具体工作方案，并开展绿心生态环境状况的监测和评估。
并列义务
-/
def check_d878293bde03_14 : Clause := .both "市中区人民政府、市人民政府有关行政主管部门" "按照绿心保护规划制定保护和管理的具体工作方案" "开展绿心生态环境状况的监测和评估"
theorem rule_d878293bde03_14 (f : Key → Fact) :
    evaluate check_d878293bde03_14 f = .opposed ↔ Opposed check_d878293bde03_14 f :=
  opposed_iff _ _
example : probes check_d878293bde03_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第十五条（节选）　确因更新、抚育、安全需要采伐、移植的，应当依法办理审批手续。
条件义务
-/
def check_d878293bde03_15 : Clause := .duty "确因更新、抚育、安全需要采伐、移植的" "" "依法办理审批手续"
theorem rule_d878293bde03_15 (f : Key → Fact) :
    evaluate check_d878293bde03_15 f = .opposed ↔ Opposed check_d878293bde03_15 f :=
  opposed_iff _ _
example : probes check_d878293bde03_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第十六条（节选）　新设行政许可、行政处罚、行政强制措施和其他涉及行政管理部门与管理相对人之间重大利害关系的，应当依法举行听证。
条件义务
-/
def check_30daabc5cd8f_16 : Clause := .duty "新设行政许可、行政处罚、行政强制措施和其他涉及行政管理部门与管理相对人之间重大利害关系的" "" "依法举行听证"
theorem rule_30daabc5cd8f_16 (f : Key → Fact) :
    evaluate check_30daabc5cd8f_16 f = .opposed ↔ Opposed check_30daabc5cd8f_16 f :=
  opposed_iff _ _
example : probes check_30daabc5cd8f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第十七条（节选）　若不能按照年度立法计划规定的时间完成起草任务的，应当向市人民代表大会常务委员会书面报告未完成的原因和有关情况。
条件义务
-/
def check_30daabc5cd8f_17 : Clause := .duty "若不能按照年度立法计划规定的时间完成起草任务的" "" "向市人民代表大会常务委员会书面报告未完成的原因和有关情况"
theorem rule_30daabc5cd8f_17 (f : Key → Fact) :
    evaluate check_30daabc5cd8f_17 f = .opposed ↔ Opposed check_30daabc5cd8f_17 f :=
  opposed_iff _ _
example : probes check_30daabc5cd8f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第二十条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_30daabc5cd8f_20 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_30daabc5cd8f_20 (f : Key → Fact) :
    evaluate check_30daabc5cd8f_20 f = .opposed ↔ Opposed check_30daabc5cd8f_20 f :=
  opposed_iff _ _
example : probes check_30daabc5cd8f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第三十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_30daabc5cd8f_30 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_30daabc5cd8f_30 (f : Key → Fact) :
    evaluate check_30daabc5cd8f_30 f = .opposed ↔ Opposed check_30daabc5cd8f_30 f :=
  opposed_iff _ _
example : probes check_30daabc5cd8f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第三十九条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_30daabc5cd8f_39 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_30daabc5cd8f_39 (f : Key → Fact) :
    evaluate check_30daabc5cd8f_39 f = .opposed ↔ Opposed check_30daabc5cd8f_39 f :=
  opposed_iff _ _
example : probes check_30daabc5cd8f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第六十二条（节选）　地方性法规明确要求有关单位对专门事项作出配套的具体规定的，有关单位应当自地方性法规施行之日起一年内作出规定。
条件义务
-/
def check_30daabc5cd8f_62 : Clause := .duty "地方性法规明确要求有关单位对专门事项作出配套的具体规定的" "有关单位" "自地方性法规施行之日起一年内作出规定"
theorem rule_30daabc5cd8f_62 (f : Key → Fact) :
    evaluate check_30daabc5cd8f_62 f = .opposed ↔ Opposed check_30daabc5cd8f_62 f :=
  opposed_iff _ _
example : probes check_30daabc5cd8f_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第十三条（节选）　门店牌匾存在安全隐患或者出现破损、污迹、图文残缺、严重褪色等影响市容市貌的，产权人或者实际使用人应当及时维修、翻新、更换或者拆除。
条件义务
-/
def check_2aaf9b5d74ea_13 : Clause := .duty "门店牌匾存在安全隐患或者出现破损、污迹、图文残缺、严重褪色等影响市容市貌的" "产权人或者实际使用人" "及时维修、翻新、更换或者拆除"
theorem rule_2aaf9b5d74ea_13 (f : Key → Fact) :
    evaluate check_2aaf9b5d74ea_13 f = .opposed ↔ Opposed check_2aaf9b5d74ea_13 f :=
  opposed_iff _ _
example : probes check_2aaf9b5d74ea_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第十七条（节选）　确需占用或者挖掘的，应当经市政工程行政主管部门和公安机关交通管理部门批准。
条件义务
-/
def check_2aaf9b5d74ea_17 : Clause := .duty "确需占用或者挖掘的" "" "经市政工程行政主管部门和公安机关交通管理部门批准"
theorem rule_2aaf9b5d74ea_17 (f : Key → Fact) :
    evaluate check_2aaf9b5d74ea_17 f = .opposed ↔ Opposed check_2aaf9b5d74ea_17 f :=
  opposed_iff _ _
example : probes check_2aaf9b5d74ea_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第十八条（节选）　市、县级人民政府应当制定发布畜禽、水产养殖产业发展和污染防治的激励奖补政策清单目录，并提供相应的指导和服务。
并列义务
-/
def check_5e7772b01814_18 : Clause := .both "市、县级人民政府" "制定发布畜禽、水产养殖产业发展和污染防治的激励奖补政策清单目录" "提供相应的指导和服务"
theorem rule_5e7772b01814_18 (f : Key → Fact) :
    evaluate check_5e7772b01814_18 f = .opposed ↔ Opposed check_5e7772b01814_18 f :=
  opposed_iff _ _
example : probes check_5e7772b01814_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第九条（节选）　集中式饮用水水源因自然环境发生变化等不可抗力因素导致水源功能丧失或者有更优质的水源替代需要调整的，应当按照法定程序报请批准。
条件义务
-/
def check_ee8a81935659_9 : Clause := .duty "集中式饮用水水源因自然环境发生变化等不可抗力因素导致水源功能丧失或者有更优质的水源替代需要调整的" "" "按照法定程序报请批准"
theorem rule_ee8a81935659_9 (f : Key → Fact) :
    evaluate check_ee8a81935659_9 f = .opposed ↔ Opposed check_ee8a81935659_9 f :=
  opposed_iff _ _
example : probes check_ee8a81935659_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第十四条（节选）　市、县（市、区）人民政府住房和城乡建设、城市管理等有关部门应当加强集中式饮用水水源保护区上游沿河、沿库的城镇生活污水集中处理设施及配套管网、生活垃圾收集及无害化处置设施建设，并保障正常运转。
并列义务
-/
def check_ee8a81935659_14 : Clause := .both "市、县（市、区）人民政府住房和城乡建设、城市管理等有关部门" "加强集中式饮用水水源保护区上游沿河、沿库的城镇生活污水集中处理设施及配套管网、生活垃圾收集及无害化处置设施建设" "保障正常运转"
theorem rule_ee8a81935659_14 (f : Key → Fact) :
    evaluate check_ee8a81935659_14 f = .opposed ↔ Opposed check_ee8a81935659_14 f :=
  opposed_iff _ _
example : probes check_ee8a81935659_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二十二条（节选）　峨眉山核心保护区内常驻人口数量超出世界遗产保护规划确定的承载能力的，应当采取必要的搬迁措施。
条件义务
-/
def check_6ddf28d3f5e0_22 : Clause := .duty "峨眉山核心保护区内常驻人口数量超出世界遗产保护规划确定的承载能力的" "" "采取必要的搬迁措施"
theorem rule_6ddf28d3f5e0_22 (f : Key → Fact) :
    evaluate check_6ddf28d3f5e0_22 f = .opposed ↔ Opposed check_6ddf28d3f5e0_22 f :=
  opposed_iff _ _
example : probes check_6ddf28d3f5e0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第三十一条（节选）　经营者利用原住居民合法修建的房屋等场地从事农家乐（民宿）或者其他经营活动的，应当按照规定配套建设符合要求的污染治理、安全和消防等设施。
条件义务
-/
def check_6ddf28d3f5e0_31 : Clause := .duty "经营者利用原住居民合法修建的房屋等场地从事农家乐（民宿）或者其他经营活动的" "" "按照规定配套建设符合要求的污染治理、安全和消防等设施"
theorem rule_6ddf28d3f5e0_31 (f : Key → Fact) :
    evaluate check_6ddf28d3f5e0_31 f = .opposed ↔ Opposed check_6ddf28d3f5e0_31 f :=
  opposed_iff _ _
example : probes check_6ddf28d3f5e0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
