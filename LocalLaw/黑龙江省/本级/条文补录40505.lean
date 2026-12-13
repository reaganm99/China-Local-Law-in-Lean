import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第二十条（节选）　凡符合下列条件之一的个人可评为国防教育先进个人:\（一）热爱国防教育事业，认真履行职责，在国防教育中做出显著成绩的;\（二）积极研究探索，提出合理化建设，对国防教育工作做出突出贡献的;\（三）模范执行有关法律、法规，自觉履行国防义务，为国防建设做出突出成绩的;\（四）在其他方面对国防教育做出突出贡献的。
先进个人可评选的首项条件
-/
-- 限国防教育工作第一项可评选条件，其他项不作判断。
def appliesTo_6a34983e078d_20 (lovesEducation performsDuties outstandingResults : Bool) : Bool :=
  lovesEducation && performsDuties && outstandingResults
theorem rule_6a34983e078d_20 : appliesTo_6a34983e078d_20 true true true = true ∧ appliesTo_6a34983e078d_20 false true true = false := by decide
example : appliesTo_6a34983e078d_20 true true true = true := by decide
example : appliesTo_6a34983e078d_20 false true true = false := by decide
example : appliesTo_6a34983e078d_20 true false true = false := by decide
example : appliesTo_6a34983e078d_20 true true false = false := by decide

end LocalLaw.Supplement
