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

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三十七条（节选）　监督检查人员在履行监督检查职责时，应当主动出示执法证件。
阶段义务
-/
def check_c03a27a1bde6_37 : Clause := .duty "监督检查人员在履行监督检查职责时" "" "主动出示执法证件"
theorem rule_c03a27a1bde6_37 (f : Key → Fact) :
    evaluate check_c03a27a1bde6_37 f = .opposed ↔ Opposed check_c03a27a1bde6_37 f :=
  opposed_iff _ _
example : probes check_c03a27a1bde6_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第十四条（节选）　采取供水应急措施时，应当优先保障居民生活用水。
阶段义务
-/
def check_08883c70dd4b_14 : Clause := .duty "采取供水应急措施时" "" "优先保障居民生活用水"
theorem rule_08883c70dd4b_14 (f : Key → Fact) :
    evaluate check_08883c70dd4b_14 f = .opposed ↔ Opposed check_08883c70dd4b_14 f :=
  opposed_iff _ _
example : probes check_08883c70dd4b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第十六条（节选）　城市供水工程竣工验收合格后，建设单位应当在三个月内将工程档案资料移交城建档案管理机构和供水单位。
阶段义务
-/
def check_08883c70dd4b_16 : Clause := .duty "城市供水工程竣工验收合格后" "建设单位" "在三个月内将工程档案资料移交城建档案管理机构和供水单位"
theorem rule_08883c70dd4b_16 (f : Key → Fact) :
    evaluate check_08883c70dd4b_16 f = .opposed ↔ Opposed check_08883c70dd4b_16 f :=
  opposed_iff _ _
example : probes check_08883c70dd4b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第九条（节选）　快递从业人员在进入上述区域为用户提供快递服务时，应当遵守物业服务单位对作业时间、通行路线、停靠区域等的相关规定。
阶段义务
-/
def check_fcc82348d1ae_9 : Clause := .duty "快递从业人员在进入上述区域为用户提供快递服务时" "" "遵守物业服务单位对作业时间、通行路线、停靠区域等的相关规定"
theorem rule_fcc82348d1ae_9 (f : Key → Fact) :
    evaluate check_fcc82348d1ae_9 f = .opposed ↔ Opposed check_fcc82348d1ae_9 f :=
  opposed_iff _ _
example : probes check_fcc82348d1ae_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第九条（节选）　自然资源和规划部门供应城市建设用地时，应当在规划条件中明确海绵城市建设指标和要求。
阶段义务
-/
def check_a9f786702985_9 : Clause := .duty "自然资源和规划部门供应城市建设用地时" "" "在规划条件中明确海绵城市建设指标和要求"
theorem rule_a9f786702985_9 (f : Key → Fact) :
    evaluate check_a9f786702985_9 f = .opposed ↔ Opposed check_a9f786702985_9 f :=
  opposed_iff _ _
example : probes check_a9f786702985_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第二十九条（节选）　换届改选小组成立至新一届业主委员会选举产生期间，业主委员会不得就选聘、解聘物业服务人等事项组织召开业主大会会议。
阶段禁止
-/
def check_56d1cfab6dd6_29 : Clause := .ban "换届改选小组成立至新一届业主委员会选举产生期间" "业主委员会" "就选聘、解聘物业服务人等事项组织召开业主大会会议"
theorem rule_56d1cfab6dd6_29 (f : Key → Fact) :
    evaluate check_56d1cfab6dd6_29 f = .opposed ↔ Opposed check_56d1cfab6dd6_29 f :=
  opposed_iff _ _
example : probes check_56d1cfab6dd6_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十三条（节选）　市、县级人民政府水行政主管部门在建设项目水资源论证审查、办理或者换发取水许可证以及下达年度用水计划时，应当严格执行国家和省制定的用水定额。
阶段义务
-/
def check_3c866d3e024b_13 : Clause := .duty "市、县级人民政府水行政主管部门在建设项目水资源论证审查、办理或者换发取水许可证以及下达年度用水计划时" "" "严格执行国家和省制定的用水定额"
theorem rule_3c866d3e024b_13 (f : Key → Fact) :
    evaluate check_3c866d3e024b_13 f = .opposed ↔ Opposed check_3c866d3e024b_13 f :=
  opposed_iff _ _
example : probes check_3c866d3e024b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
