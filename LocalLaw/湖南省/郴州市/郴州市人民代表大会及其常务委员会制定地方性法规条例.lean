import Std

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
郴州市人民代表大会 · 索引公布日 2020-04-20，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市人民代表大会及其常务委员会制定地方性法规条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。
-/

/- 条例适用范围。市人大及其常委会办理地方性法规制定、修改、废止、解释及相关活动适用本条例。 -/
def scope2 (cityBody localRegulationActivity : Bool) : Bool :=
  cityBody && localRegulationActivity

theorem scope_requires_city_body (activity : Bool) : scope2 false activity = false := by
  simp [scope2]

example : scope2 true true = true := by decide
example : scope2 false true = false := by decide

/- 原文
第四十四条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 表决未获通过后的重新提出。表决未获通过且提案人认为必须制定的，可以按条例程序重新提出，是否列入议程由主席团、主任会议决定。 -/
def agenda44 (voteFailed deemedNecessary procedureFollowed agendaApproved : Bool) : Bool :=
  voteFailed && deemedNecessary && procedureFollowed && agendaApproved

theorem agenda_requires_decision (failed necessary procedure : Bool) : agenda44 failed necessary procedure false = false := by
  simp [agenda44]

example : agenda44 true true true true = true := by decide
example : agenda44 true true true false = false := by decide

end LocalLaw.«湖南省».«郴州市».«郴州市人民代表大会及其常务委员会制定地方性法规条例»
