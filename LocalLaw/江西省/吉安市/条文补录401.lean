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

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第十七条（节选）　市、县（市、区）人民政府有关部门应当公开投诉举报渠道，并及时处理投诉举报。
并列义务
-/
def check_f1694e5fcd24_17 : Clause := .both "市、县（市、区）人民政府有关部门" "公开投诉举报渠道" "及时处理投诉举报"
theorem rule_f1694e5fcd24_17 (f : Key → Fact) :
    evaluate check_f1694e5fcd24_17 f = .opposed ↔ Opposed check_f1694e5fcd24_17 f :=
  opposed_iff _ _
example : probes check_f1694e5fcd24_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第十二条（节选）　分期开发的新建住宅物业尚未建设物业服务用房的，应当在本期住宅物业交付使用前提供不低于规划用于物业服务用房面积的房屋作为物业服务临时用房。
条件义务
-/
def check_a557d4ea7abe_12 : Clause := .duty "分期开发的新建住宅物业尚未建设物业服务用房的" "" "在本期住宅物业交付使用前提供不低于规划用于物业服务用房面积的房屋作为物业服务临时用房"
theorem rule_a557d4ea7abe_12 (f : Key → Fact) :
    evaluate check_a557d4ea7abe_12 f = .opposed ↔ Opposed check_a557d4ea7abe_12 f :=
  opposed_iff _ _
example : probes check_a557d4ea7abe_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第十三条（节选）　采用出售、出租方式处置的，应当在预（销）售时约定出售价格或者出租方式、出租价格、出租期限等内容。
条件义务
-/
def check_a557d4ea7abe_13 : Clause := .duty "采用出售、出租方式处置的" "" "在预（销）售时约定出售价格或者出租方式、出租价格、出租期限等内容"
theorem rule_a557d4ea7abe_13 (f : Key → Fact) :
    evaluate check_a557d4ea7abe_13 f = .opposed ↔ Opposed check_a557d4ea7abe_13 f :=
  opposed_iff _ _
example : probes check_a557d4ea7abe_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第二十三条（节选）　业主委员会应当按照财务要求对物业共用部位和共用设施设备经营收益、业主大会和业主委员会工作经费分别建账管理，并对原始凭证及相关会计资料妥善保管。
并列义务
-/
def check_a557d4ea7abe_23 : Clause := .both "业主委员会" "按照财务要求对物业共用部位和共用设施设备经营收益、业主大会和业主委员会工作经费分别建账管理" "对原始凭证及相关会计资料妥善保管"
theorem rule_a557d4ea7abe_23 (f : Key → Fact) :
    evaluate check_a557d4ea7abe_23 f = .opposed ↔ Opposed check_a557d4ea7abe_23 f :=
  opposed_iff _ _
example : probes check_a557d4ea7abe_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第七条（节选）　市、县（市、区）人民政府应当将水库水质保护纳入生态文明建设目标管理考评，并将水库水质保护目标完成情况纳入对本级人民政府负有水库水质保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容。
并列义务
-/
def check_63b72d68c5c6_7 : Clause := .both "市、县（市、区）人民政府" "将水库水质保护纳入生态文明建设目标管理考评" "将水库水质保护目标完成情况纳入对本级人民政府负有水库水质保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容"
theorem rule_63b72d68c5c6_7 (f : Key → Fact) :
    evaluate check_63b72d68c5c6_7 f = .opposed ↔ Opposed check_63b72d68c5c6_7 f :=
  opposed_iff _ _
example : probes check_63b72d68c5c6_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第三十二条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_66c67b599b06_32 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_66c67b599b06_32 (f : Key → Fact) :
    evaluate check_66c67b599b06_32 f = .opposed ↔ Opposed check_66c67b599b06_32 f :=
  opposed_iff _ _
example : probes check_66c67b599b06_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第三十九条（节选）　对有关的专门委员会的审议意见或者常务委员会工作机构的审查意见没有采纳的，应当予以反馈。
条件义务
-/
def check_66c67b599b06_39 : Clause := .duty "对有关的专门委员会的审议意见或者常务委员会工作机构的审查意见没有采纳的" "" "予以反馈"
theorem rule_66c67b599b06_39 (f : Key → Fact) :
    evaluate check_66c67b599b06_39 f = .opposed ↔ Opposed check_66c67b599b06_39 f :=
  opposed_iff _ _
example : probes check_66c67b599b06_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
