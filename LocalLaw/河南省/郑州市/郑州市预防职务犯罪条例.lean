import Std

/- 《郑州市预防职务犯罪条例》
郑州市人民代表大会常务委员会 · 索引公布日 2006-10-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市预防职务犯罪条例»

/- 原文
第三条　预防职务犯罪应当贯彻标本兼治、综合治理、惩防并举、注重预防的方针，坚持教育、制度、监督并重的原则，实行内部预防、专门预防和社会预防等多种方法。
-/

/- 预防职务犯罪的方针、原则和方法。贯彻标本兼治、综合治理、惩防并举、注重预防的方针，兼重教育、制度、监督，并实施内部、专门、社会预防等多种方法。参数分别核对上述四项方针、三项原则和三类列举方法。 -/
def dutyCrimePreventionPolicy (causesAndSymptoms integrated punishmentAndPrevention preventionFocus education institutions oversight internal specialized social : Bool) : Bool :=
  causesAndSymptoms && integrated && punishmentAndPrevention && preventionFocus &&
    education && institutions && oversight && internal && specialized && social

theorem dutyCrimePreventionPolicy_rule : dutyCrimePreventionPolicy true true true true true true false true true true = false := by
  decide

example : dutyCrimePreventionPolicy true true true true true true true true true true = true := by decide
example : dutyCrimePreventionPolicy true true true false true true true true true true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市预防职务犯罪条例»
