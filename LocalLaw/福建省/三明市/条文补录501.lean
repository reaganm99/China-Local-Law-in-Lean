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

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第八条（节选）　农村新建、改建供水管网时，应当按照规定设置消火栓。
阶段义务
-/
def check_5ce5789478fa_8 : Clause := .duty "农村新建、改建供水管网时" "" "按照规定设置消火栓"
theorem rule_5ce5789478fa_8 (f : Key → Fact) :
    evaluate check_5ce5789478fa_8 f = .opposed ↔ Opposed check_5ce5789478fa_8 f :=
  opposed_iff _ _
example : probes check_5ce5789478fa_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第十条（节选）　自然资源部门在编制房地产用地出让方案时，应当会同城市园林绿化主管部门明确配套建设的园林绿化相关要求。
阶段义务
-/
def check_44748d93c05a_10 : Clause := .duty "自然资源部门在编制房地产用地出让方案时" "" "会同城市园林绿化主管部门明确配套建设的园林绿化相关要求"
theorem rule_44748d93c05a_10 (f : Key → Fact) :
    evaluate check_44748d93c05a_10 f = .opposed ↔ Opposed check_44748d93c05a_10 f :=
  opposed_iff _ _
example : probes check_44748d93c05a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第十四条（节选）　园林绿化工程竣工后，建设单位应当依法组织验收。
阶段义务
-/
def check_44748d93c05a_14 : Clause := .duty "园林绿化工程竣工后" "建设单位" "依法组织验收"
theorem rule_44748d93c05a_14 (f : Key → Fact) :
    evaluate check_44748d93c05a_14 f = .opposed ↔ Opposed check_44748d93c05a_14 f :=
  opposed_iff _ _
example : probes check_44748d93c05a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
