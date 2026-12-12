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

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第三十一条（节选）　对重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_5618bb46c001_31 : Clause := .duty "对重要意见没有采纳的" "" "予以反馈"
theorem rule_5618bb46c001_31 (f : Key → Fact) :
    evaluate check_5618bb46c001_31 f = .opposed ↔ Opposed check_5618bb46c001_31 f :=
  opposed_iff _ _
example : probes check_5618bb46c001_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第二十五条（节选）　列席会议人员因病或者其他原因不能列席会议的，应当向会议秘书处书面请假。
条件义务
-/
def check_6c7a4130b23d_25 : Clause := .duty "列席会议人员因病或者其他原因不能列席会议的" "" "向会议秘书处书面请假"
theorem rule_6c7a4130b23d_25 (f : Key → Fact) :
    evaluate check_6c7a4130b23d_25 f = .opposed ↔ Opposed check_6c7a4130b23d_25 f :=
  opposed_iff _ _
example : probes check_6c7a4130b23d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十条（节选）　有关机关、组织应当认真研究办理代表建议、批评和意见，并自交办之日起三个月内答复。
并列义务
-/
def check_6c7a4130b23d_40 : Clause := .both "有关机关、组织" "认真研究办理代表建议、批评和意见" "自交办之日起三个月内答复"
theorem rule_6c7a4130b23d_40 (f : Key → Fact) :
    evaluate check_6c7a4130b23d_40 f = .opposed ↔ Opposed check_6c7a4130b23d_40 f :=
  opposed_iff _ _
example : probes check_6c7a4130b23d_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六十九条（节选）　提供材料的单位和个人要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_6c7a4130b23d_69 : Clause := .duty "提供材料的单位和个人要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_6c7a4130b23d_69 (f : Key → Fact) :
    evaluate check_6c7a4130b23d_69 f = .opposed ↔ Opposed check_6c7a4130b23d_69 f :=
  opposed_iff _ _
example : probes check_6c7a4130b23d_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第十九条（节选）　城乡规划组织编制机关委托编制城乡规划的，应当按照国家和自治区有关规定采用招标或者其他竞争方式进行方案征选。
条件义务
-/
def check_da8b8b846083_19 : Clause := .duty "城乡规划组织编制机关委托编制城乡规划的" "" "按照国家和自治区有关规定采用招标或者其他竞争方式进行方案征选"
theorem rule_da8b8b846083_19 (f : Key → Fact) :
    evaluate check_da8b8b846083_19 f = .opposed ↔ Opposed check_da8b8b846083_19 f :=
  opposed_iff _ _
example : probes check_da8b8b846083_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第三十一条（节选）　在城市和镇规划区内的乡、村进行建设活动的，应当按照城市和镇规划管理的要求办理规划许可。
条件义务
-/
def check_da8b8b846083_31 : Clause := .duty "在城市和镇规划区内的乡、村进行建设活动的" "" "按照城市和镇规划管理的要求办理规划许可"
theorem rule_da8b8b846083_31 (f : Key → Fact) :
    evaluate check_da8b8b846083_31 f = .opposed ↔ Opposed check_da8b8b846083_31 f :=
  opposed_iff _ _
example : probes check_da8b8b846083_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第三十八条（节选）　涉及铁路、河道、道路、绿化、环保和消防及其他设施的，建设单位或者个人应当先征求相关部门的意见。
条件义务
-/
def check_da8b8b846083_38 : Clause := .duty "涉及铁路、河道、道路、绿化、环保和消防及其他设施的" "建设单位或者个人" "先征求相关部门的意见"
theorem rule_da8b8b846083_38 (f : Key → Fact) :
    evaluate check_da8b8b846083_38 f = .opposed ↔ Opposed check_da8b8b846083_38 f :=
  opposed_iff _ _
example : probes check_da8b8b846083_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
