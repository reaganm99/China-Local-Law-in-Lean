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

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第十二条（节选）　确定城市更新单元（片区）时，应当优先考虑居住环境差、存在重大安全隐患、市政基础设施和公共服务设施薄弱、历史风貌整体提升需求强烈以及现有土地用途、建筑物使用功能、产业结构不适应经济社会发展等急需更新的区域。
阶段义务
-/
def check_cf8fad24ff9a_12 : Clause := .duty "确定城市更新单元（片区）时" "" "优先考虑居住环境差、存在重大安全隐患、市政基础设施和公共服务设施薄弱、历史风貌整体提升需求强烈以及现有土地用途、建筑物使用功能、产业结构不适应经济社会发展等急需更新的区域"
theorem rule_cf8fad24ff9a_12 (f : Key → Fact) :
    evaluate check_cf8fad24ff9a_12 f = .opposed ↔ Opposed check_cf8fad24ff9a_12 f :=
  opposed_iff _ _
example : probes check_cf8fad24ff9a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十四条（节选）　自然资源部门在审查建设项目设计方案时，应当征求同级民政部门意见。
阶段义务
-/
def check_794d13e6434f_14 : Clause := .duty "自然资源部门在审查建设项目设计方案时" "" "征求同级民政部门意见"
theorem rule_794d13e6434f_14 (f : Key → Fact) :
    evaluate check_794d13e6434f_14 f = .opposed ↔ Opposed check_794d13e6434f_14 f :=
  opposed_iff _ _
example : probes check_794d13e6434f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十八条（节选）　调整社会公共服务设施、城乡社区配套设施用途时，应当优先用于居家养老服务。
阶段义务
-/
def check_794d13e6434f_18 : Clause := .duty "调整社会公共服务设施、城乡社区配套设施用途时" "" "优先用于居家养老服务"
theorem rule_794d13e6434f_18 (f : Key → Fact) :
    evaluate check_794d13e6434f_18 f = .opposed ↔ Opposed check_794d13e6434f_18 f :=
  opposed_iff _ _
example : probes check_794d13e6434f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
