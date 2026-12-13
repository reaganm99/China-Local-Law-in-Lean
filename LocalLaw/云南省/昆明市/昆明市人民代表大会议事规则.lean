import Std

/- 《昆明市人民代表大会议事规则》
昆明市人民代表大会 · 索引公布日 2023-06-15，施行日 2023-06-15
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市人民代表大会议事规则»

/- 原文
第四十二条　列入大会议程的地方性法规案、议案，不列入大会议程的议案的审议和程序，代表提出的建议、批评和意见的处理办法，另行规定，并依照执行。
-/

/- 全文。列入或未列入议程议案与代表建议等依另行规定程序执行。 -/
def congressSeparateRules42 (agendaLocalRegulation agendaMotion nonAgendaMotion deputyProposal appliesSeparatelyPrescribedProcedure : Bool) : Bool := (agendaLocalRegulation || agendaMotion || nonAgendaMotion || deputyProposal) && appliesSeparatelyPrescribedProcedure
theorem congressSeparateRules42Positive : congressSeparateRules42 false false false true true = true := rfl
example : congressSeparateRules42 false false false true true = true := rfl
example : congressSeparateRules42 false false false true false = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市人民代表大会议事规则»
