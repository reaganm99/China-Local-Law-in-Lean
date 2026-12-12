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
第十八条（节选）　年度立法计划中的立法项目有特殊情况需要调整的，应当提请主任会议决定。
条件义务
-/
def check_bf0f55f0c6b3_18 : Clause := .duty "年度立法计划中的立法项目有特殊情况需要调整的" "" "提请主任会议决定"
theorem rule_bf0f55f0c6b3_18 (f : Key → Fact) :
    evaluate check_bf0f55f0c6b3_18 f = .opposed ↔ Opposed check_bf0f55f0c6b3_18 f :=
  opposed_iff _ _
example : probes check_bf0f55f0c6b3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第二十五条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_bf0f55f0c6b3_25 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_bf0f55f0c6b3_25 (f : Key → Fact) :
    evaluate check_bf0f55f0c6b3_25 f = .opposed ↔ Opposed check_bf0f55f0c6b3_25 f :=
  opposed_iff _ _
example : probes check_bf0f55f0c6b3_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第三十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_bf0f55f0c6b3_34 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_bf0f55f0c6b3_34 (f : Key → Fact) :
    evaluate check_bf0f55f0c6b3_34 f = .opposed ↔ Opposed check_bf0f55f0c6b3_34 f :=
  opposed_iff _ _
example : probes check_bf0f55f0c6b3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第四十三条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_bf0f55f0c6b3_43 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_bf0f55f0c6b3_43 (f : Key → Fact) :
    evaluate check_bf0f55f0c6b3_43 f = .opposed ↔ Opposed check_bf0f55f0c6b3_43 f :=
  opposed_iff _ _
example : probes check_bf0f55f0c6b3_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_bf0f55f0c6b3_65 : Clause := .duty "市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_bf0f55f0c6b3_65 (f : Key → Fact) :
    evaluate check_bf0f55f0c6b3_65 f = .opposed ↔ Opposed check_bf0f55f0c6b3_65 f :=
  opposed_iff _ _
example : probes check_bf0f55f0c6b3_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十八条（节选）　地方性法规实施满一年的，市人民政府应当向常务委员会报告法规实施情况。
条件义务
-/
def check_bf0f55f0c6b3_68 : Clause := .duty "地方性法规实施满一年的" "市人民政府" "向常务委员会报告法规实施情况"
theorem rule_bf0f55f0c6b3_68 (f : Key → Fact) :
    evaluate check_bf0f55f0c6b3_68 f = .opposed ↔ Opposed check_bf0f55f0c6b3_68 f :=
  opposed_iff _ _
example : probes check_bf0f55f0c6b3_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第三十四条（节选）　市和区（市、县）人民政府及其有关部门应当定期对其制定的涉企惠企政策执行情况进行评估，并根据评估结果及时调整政策、改进工作。
并列义务
-/
def check_493a3e7989c6_34 : Clause := .both "市和区（市、县）人民政府及其有关部门" "定期对其制定的涉企惠企政策执行情况进行评估" "根据评估结果及时调整政策、改进工作"
theorem rule_493a3e7989c6_34 (f : Key → Fact) :
    evaluate check_493a3e7989c6_34 f = .opposed ↔ Opposed check_493a3e7989c6_34 f :=
  opposed_iff _ _
example : probes check_493a3e7989c6_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文节选
第十三条（节选）　导致饮用水供应停止的，应当立即启动供水保障预案。
条件义务
-/
def check_423f8109b586_13 : Clause := .duty "导致饮用水供应停止的" "" "立即启动供水保障预案"
theorem rule_423f8109b586_13 (f : Key → Fact) :
    evaluate check_423f8109b586_13 f = .opposed ↔ Opposed check_423f8109b586_13 f :=
  opposed_iff _ _
example : probes check_423f8109b586_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第十八条（节选）　新建公共、商业、民用建筑物的，应当按照规划要求同步配套建设充电设施。
条件义务
-/
def check_2f28138581ab_18 : Clause := .duty "新建公共、商业、民用建筑物的" "" "按照规划要求同步配套建设充电设施"
theorem rule_2f28138581ab_18 (f : Key → Fact) :
    evaluate check_2f28138581ab_18 f = .opposed ↔ Opposed check_2f28138581ab_18 f :=
  opposed_iff _ _
example : probes check_2f28138581ab_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第二十一条（节选）　生态环境主管部门发现机动车排放不合格、排放黑烟或者其他明显可视污染物的，应当及时将相关证据资料移送公安机关交通管理部门依法处理。
条件义务
-/
def check_2f28138581ab_21 : Clause := .duty "生态环境主管部门发现机动车排放不合格、排放黑烟或者其他明显可视污染物的" "" "及时将相关证据资料移送公安机关交通管理部门依法处理"
theorem rule_2f28138581ab_21 (f : Key → Fact) :
    evaluate check_2f28138581ab_21 f = .opposed ↔ Opposed check_2f28138581ab_21 f :=
  opposed_iff _ _
example : probes check_2f28138581ab_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第二十八条（节选）　既有但不符合大气环境治理要求的，应当按照区（市、县）人民政府规定逐步外迁。
条件义务
-/
def check_2f28138581ab_28 : Clause := .duty "既有但不符合大气环境治理要求的" "" "按照区（市、县）人民政府规定逐步外迁"
theorem rule_2f28138581ab_28 (f : Key → Fact) :
    evaluate check_2f28138581ab_28 f = .opposed ↔ Opposed check_2f28138581ab_28 f :=
  opposed_iff _ _
example : probes check_2f28138581ab_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第三十五条（节选）　新建、改建、扩建洗染店的，应当使用具有净化回收干洗溶剂功能的全封闭式干洗机。
条件义务
-/
def check_2f28138581ab_35 : Clause := .duty "新建、改建、扩建洗染店的" "" "使用具有净化回收干洗溶剂功能的全封闭式干洗机"
theorem rule_2f28138581ab_35 (f : Key → Fact) :
    evaluate check_2f28138581ab_35 f = .opposed ↔ Opposed check_2f28138581ab_35 f :=
  opposed_iff _ _
example : probes check_2f28138581ab_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第五条（节选）　区（市、县）人民政府应当明确街道办事处（乡镇人民政府）承担指导和监督物业管理活动的工作机构和人员，并保障工作经费。
并列义务
-/
def check_aaa98b92eee5_5 : Clause := .both "区（市、县）人民政府" "明确街道办事处（乡镇人民政府）承担指导和监督物业管理活动的工作机构和人员" "保障工作经费"
theorem rule_aaa98b92eee5_5 (f : Key → Fact) :
    evaluate check_aaa98b92eee5_5 f = .opposed ↔ Opposed check_aaa98b92eee5_5 f :=
  opposed_iff _ _
example : probes check_aaa98b92eee5_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第十三条（节选）　有关部门应当积极支持，并依法管理。
并列义务
-/
def check_62f0ed91e0b8_13 : Clause := .both "有关部门" "积极支持" "依法管理"
theorem rule_62f0ed91e0b8_13 (f : Key → Fact) :
    evaluate check_62f0ed91e0b8_13 f = .opposed ↔ Opposed check_62f0ed91e0b8_13 f :=
  opposed_iff _ _
example : probes check_62f0ed91e0b8_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第十一条（节选）　对依法认定为国家、省、市级绵竹年画保护单位和代表性传承人的，市、所在地的县（市、区）人民政府应当给予资金补助。
条件义务
-/
def check_2ce8be850ce8_11 : Clause := .duty "对依法认定为国家、省、市级绵竹年画保护单位和代表性传承人的" "市、所在地的县（市、区）人民政府" "给予资金补助"
theorem rule_2ce8be850ce8_11 (f : Key → Fact) :
    evaluate check_2ce8be850ce8_11 f = .opposed ↔ Opposed check_2ce8be850ce8_11 f :=
  opposed_iff _ _
example : probes check_2ce8be850ce8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第二十条（节选）　对认定为绵竹年画工匠的，所在地的县（市、区）人民政府应当参照代表性传承人的补助标准给予资金补助。
条件义务
-/
def check_2ce8be850ce8_20 : Clause := .duty "对认定为绵竹年画工匠的" "所在地的县（市、区）人民政府" "参照代表性传承人的补助标准给予资金补助"
theorem rule_2ce8be850ce8_20 (f : Key → Fact) :
    evaluate check_2ce8be850ce8_20 f = .opposed ↔ Opposed check_2ce8be850ce8_20 f :=
  opposed_iff _ _
example : probes check_2ce8be850ce8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
