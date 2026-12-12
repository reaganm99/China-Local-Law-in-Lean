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

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第十五条（节选）　市人民政府城乡规划主管部门应当将揭阳古城保护名录纳入规划管理信息系统进行管理，并加强与其他部门的信息共享。
并列义务
-/
def check_be9b879c95b4_15 : Clause := .both "市人民政府城乡规划主管部门" "将揭阳古城保护名录纳入规划管理信息系统进行管理" "加强与其他部门的信息共享"
theorem rule_be9b879c95b4_15 (f : Key → Fact) :
    evaluate check_be9b879c95b4_15 f = .opposed ↔ Opposed check_be9b879c95b4_15 f :=
  opposed_iff _ _
example : probes check_be9b879c95b4_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第十九条（节选）　市人民政府、榕城区人民政府应当加强历史文化街区和历史建筑潜在对象以及其他历史文化遗产的普查工作，并及时向社会公布普查工作情况。
并列义务
-/
def check_be9b879c95b4_19 : Clause := .both "市人民政府、榕城区人民政府" "加强历史文化街区和历史建筑潜在对象以及其他历史文化遗产的普查工作" "及时向社会公布普查工作情况"
theorem rule_be9b879c95b4_19 (f : Key → Fact) :
    evaluate check_be9b879c95b4_19 f = .opposed ↔ Opposed check_be9b879c95b4_19 f :=
  opposed_iff _ _
example : probes check_be9b879c95b4_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第四十条（节选）　在揭阳古城内涉及文物、非物质文化遗产、古树名木、传统地名保护的，应当执行文物保护等相关法律、法规的规定。
条件义务
-/
def check_be9b879c95b4_40 : Clause := .duty "在揭阳古城内涉及文物、非物质文化遗产、古树名木、传统地名保护的" "" "执行文物保护等相关法律、法规的规定"
theorem rule_be9b879c95b4_40 (f : Key → Fact) :
    evaluate check_be9b879c95b4_40 f = .opposed ↔ Opposed check_be9b879c95b4_40 f :=
  opposed_iff _ _
example : probes check_be9b879c95b4_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第二十六条（节选）　公职人员兼任专职工作人员或者担任业主委员会委员的，不得违反规定领取报酬和津贴。
条件禁止
-/
def check_a0526a89e243_26 : Clause := .ban "公职人员兼任专职工作人员或者担任业主委员会委员的" "" "违反规定领取报酬和津贴"
theorem rule_a0526a89e243_26 (f : Key → Fact) :
    evaluate check_a0526a89e243_26 f = .opposed ↔ Opposed check_a0526a89e243_26 f :=
  opposed_iff _ _
example : probes check_a0526a89e243_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第五十四条（节选）　维修、更新物业共用部位、共用设施设备的，相关业主、物业使用人应当予以配合。
条件义务
-/
def check_a0526a89e243_54 : Clause := .duty "维修、更新物业共用部位、共用设施设备的" "相关业主、物业使用人" "予以配合"
theorem rule_a0526a89e243_54 (f : Key → Fact) :
    evaluate check_a0526a89e243_54 f = .opposed ↔ Opposed check_a0526a89e243_54 f :=
  opposed_iff _ _
example : probes check_a0526a89e243_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第五十八条（节选）　业主或者物业使用人对住宅进行装饰装修的，应当事先告知物业服务人。
条件义务
-/
def check_a0526a89e243_58 : Clause := .duty "业主或者物业使用人对住宅进行装饰装修的" "" "事先告知物业服务人"
theorem rule_a0526a89e243_58 (f : Key → Fact) :
    evaluate check_a0526a89e243_58 f = .opposed ↔ Opposed check_a0526a89e243_58 f :=
  opposed_iff _ _
example : probes check_a0526a89e243_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第六十条（节选）　建设单位自留或者自用物业已办理权属初始登记的，应当依法交存住宅专项维修资金。
条件义务
-/
def check_a0526a89e243_60 : Clause := .duty "建设单位自留或者自用物业已办理权属初始登记的" "" "依法交存住宅专项维修资金"
theorem rule_a0526a89e243_60 (f : Key → Fact) :
    evaluate check_a0526a89e243_60 f = .opposed ↔ Opposed check_a0526a89e243_60 f :=
  opposed_iff _ _
example : probes check_a0526a89e243_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第九条（节选）　利用人防工程建设停车场的，应当遵守人防工程管理法律、法规的规定。
条件义务
-/
def check_218ae6f58736_9 : Clause := .duty "利用人防工程建设停车场的" "" "遵守人防工程管理法律、法规的规定"
theorem rule_218ae6f58736_9 (f : Key → Fact) :
    evaluate check_218ae6f58736_9 f = .opposed ↔ Opposed check_218ae6f58736_9 f :=
  opposed_iff _ _
example : probes check_218ae6f58736_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第十条（节选）　需要调整的，应当经同级人民政府批准后向社会公布。
条件义务
-/
def check_218ae6f58736_10 : Clause := .duty "需要调整的" "" "经同级人民政府批准后向社会公布"
theorem rule_218ae6f58736_10 (f : Key → Fact) :
    evaluate check_218ae6f58736_10 f = .opposed ↔ Opposed check_218ae6f58736_10 f :=
  opposed_iff _ _
example : probes check_218ae6f58736_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第八条（节选）　市、县（市、区）绿化委员会应当在每年三月集中组织开展全民义务植树活动，并在其他适合植树的时间适当安排全民义务植树活动。
并列义务
-/
def check_1c6400d2e016_8 : Clause := .both "市、县（市、区）绿化委员会" "在每年三月集中组织开展全民义务植树活动" "在其他适合植树的时间适当安排全民义务植树活动"
theorem rule_1c6400d2e016_8 (f : Key → Fact) :
    evaluate check_1c6400d2e016_8 f = .opposed ↔ Opposed check_1c6400d2e016_8 f :=
  opposed_iff _ _
example : probes check_1c6400d2e016_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第十三条（节选）　提出年度立法计划项目建议的，应当报送立法项目建议书。
条件义务
-/
def check_7c8889f3aa24_13 : Clause := .duty "提出年度立法计划项目建议的" "" "报送立法项目建议书"
theorem rule_7c8889f3aa24_13 (f : Key → Fact) :
    evaluate check_7c8889f3aa24_13 f = .opposed ↔ Opposed check_7c8889f3aa24_13 f :=
  opposed_iff _ _
example : probes check_7c8889f3aa24_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四十条（节选）　不列入会议议程的，应当向市人民代表大会常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_7c8889f3aa24_40 : Clause := .duty "不列入会议议程的" "" "向市人民代表大会常务委员会会议报告或者向提案人说明"
theorem rule_7c8889f3aa24_40 (f : Key → Fact) :
    evaluate check_7c8889f3aa24_40 f = .opposed ↔ Opposed check_7c8889f3aa24_40 f :=
  opposed_iff _ _
example : probes check_7c8889f3aa24_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四十九条（节选）　对市人民代表大会有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见没有采纳的，应当予以反馈。
条件义务
-/
def check_7c8889f3aa24_49 : Clause := .duty "对市人民代表大会有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见没有采纳的" "" "予以反馈"
theorem rule_7c8889f3aa24_49 (f : Key → Fact) :
    evaluate check_7c8889f3aa24_49 f = .opposed ↔ Opposed check_7c8889f3aa24_49 f :=
  opposed_iff _ _
example : probes check_7c8889f3aa24_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第六十六条（节选）　附修改意见批准的，应当依照修改意见进行修改后公布实施。
条件义务
-/
def check_7c8889f3aa24_66 : Clause := .duty "附修改意见批准的" "" "依照修改意见进行修改后公布实施"
theorem rule_7c8889f3aa24_66 (f : Key → Fact) :
    evaluate check_7c8889f3aa24_66 f = .opposed ↔ Opposed check_7c8889f3aa24_66 f :=
  opposed_iff _ _
example : probes check_7c8889f3aa24_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第七十四条（节选）　有关国家机关未能在期限内作出配套规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_7c8889f3aa24_74 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_7c8889f3aa24_74 (f : Key → Fact) :
    evaluate check_7c8889f3aa24_74 f = .opposed ↔ Opposed check_7c8889f3aa24_74 f :=
  opposed_iff _ _
example : probes check_7c8889f3aa24_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第三十一条（节选）　临时经营场点的经营者应当按照批准的地点、时段等规范经营，并保持环境卫生整洁。
并列义务
-/
def check_08d869833df1_31 : Clause := .both "临时经营场点的经营者" "按照批准的地点、时段等规范经营" "保持环境卫生整洁"
theorem rule_08d869833df1_31 (f : Key → Fact) :
    evaluate check_08d869833df1_31 f = .opposed ↔ Opposed check_08d869833df1_31 f :=
  opposed_iff _ _
example : probes check_08d869833df1_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第九条（节选）　建设单位应当将扬尘污染防治的费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任。
并列义务
-/
def check_0657ce3964f6_9 : Clause := .both "建设单位" "将扬尘污染防治的费用列入工程造价" "在施工承包合同中明确施工单位扬尘污染防治责任"
theorem rule_0657ce3964f6_9 (f : Key → Fact) :
    evaluate check_0657ce3964f6_9 f = .opposed ↔ Opposed check_0657ce3964f6_9 f :=
  opposed_iff _ _
example : probes check_0657ce3964f6_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十一条（节选）　在工地内堆放砂石、土方等物料的，应当采用防尘布或者防尘网覆盖。
条件义务
-/
def check_0657ce3964f6_11 : Clause := .duty "在工地内堆放砂石、土方等物料的" "" "采用防尘布或者防尘网覆盖"
theorem rule_0657ce3964f6_11 (f : Key → Fact) :
    evaluate check_0657ce3964f6_11 f = .opposed ↔ Opposed check_0657ce3964f6_11 f :=
  opposed_iff _ _
example : probes check_0657ce3964f6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第十二条（节选）　未成年人燃放烟花爆竹的，应当由监护人或者其他成年人陪同看护。
条件义务
-/
def check_8d1266d5c659_12 : Clause := .duty "未成年人燃放烟花爆竹的" "" "由监护人或者其他成年人陪同看护"
theorem rule_8d1266d5c659_12 (f : Key → Fact) :
    evaluate check_8d1266d5c659_12 f = .opposed ↔ Opposed check_8d1266d5c659_12 f :=
  opposed_iff _ _
example : probes check_8d1266d5c659_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第十三条（节选）　公安机关作出准予许可决定的，应当将许可燃放的时间、地点、烟花爆竹种类、规格、数量向社会公告。
条件义务
-/
def check_8d1266d5c659_13 : Clause := .duty "公安机关作出准予许可决定的" "" "将许可燃放的时间、地点、烟花爆竹种类、规格、数量向社会公告"
theorem rule_8d1266d5c659_13 (f : Key → Fact) :
    evaluate check_8d1266d5c659_13 f = .opposed ↔ Opposed check_8d1266d5c659_13 f :=
  opposed_iff _ _
example : probes check_8d1266d5c659_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第四条（节选）　村（居）民委员会应当组织做好本村（社区）内生活垃圾的清扫保洁和收集等工作，并协助做好生活垃圾源头减量、分类投放等的组织、宣传、引导工作。
并列义务
-/
def check_f77949ce1559_4 : Clause := .both "村（居）民委员会" "组织做好本村（社区）内生活垃圾的清扫保洁和收集等工作" "协助做好生活垃圾源头减量、分类投放等的组织、宣传、引导工作"
theorem rule_f77949ce1559_4 (f : Key → Fact) :
    evaluate check_f77949ce1559_4 f = .opposed ↔ Opposed check_f77949ce1559_4 f :=
  opposed_iff _ _
example : probes check_f77949ce1559_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第十四条（节选）　餐饮服务单位应当在服务场所设置不剩餐的醒目标识，并在服务过程中提示消费者适量点餐。
并列义务
-/
def check_f77949ce1559_14 : Clause := .both "餐饮服务单位" "在服务场所设置不剩餐的醒目标识" "在服务过程中提示消费者适量点餐"
theorem rule_f77949ce1559_14 (f : Key → Fact) :
    evaluate check_f77949ce1559_14 f = .opposed ↔ Opposed check_f77949ce1559_14 f :=
  opposed_iff _ _
example : probes check_f77949ce1559_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第二十一条（节选）　市环境卫生主管部门应当制定清扫保洁质量要求和评价指标，并向社会公布。
并列义务
-/
def check_f77949ce1559_21 : Clause := .both "市环境卫生主管部门" "制定清扫保洁质量要求和评价指标" "向社会公布"
theorem rule_f77949ce1559_21 (f : Key → Fact) :
    evaluate check_f77949ce1559_21 f = .opposed ↔ Opposed check_f77949ce1559_21 f :=
  opposed_iff _ _
example : probes check_f77949ce1559_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
