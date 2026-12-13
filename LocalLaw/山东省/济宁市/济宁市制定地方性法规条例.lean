import Std

/- 《济宁市制定地方性法规条例》
济宁市人民代表大会 · 索引公布日 2016-03-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市制定地方性法规条例»

/- 原文
第八条　制定地方性法规，对上位法已经明确规定的内容，一般不作重复性规定。
-/

/- 地方性法规制定中的一般规则。上位法已经明确规定的内容一般不重复规定 -/
def ordinaryAvoidanceApplies (explicitInSuperiorLaw draftRepeats : Bool) : Bool :=
  explicitInSuperiorLaw && draftRepeats

theorem clearDuplicateTriggersDefault : ordinaryAvoidanceApplies true true = true := by decide

example : ordinaryAvoidanceApplies true true = true := by decide
example : ordinaryAvoidanceApplies false true = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市制定地方性法规条例»
