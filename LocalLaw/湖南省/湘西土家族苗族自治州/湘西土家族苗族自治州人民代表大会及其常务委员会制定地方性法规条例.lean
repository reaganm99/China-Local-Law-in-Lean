import Std

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
湘西土家族苗族自治州人民代表大会 · 索引公布日 2020-06-22，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例»

/- 原文
第四十四条　交付州人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 未获通过的地方性法规案重新提出及列入议程。交付全体会议表决未获通过的地方性法规案，提案人认为必须制定的，可以按本条例规定的程序重新提出，是否列入议程由主席团或主任会议决定。 -/
def mayResubmit (failedPlenaryVote consideredNecessary followsProcedure : Bool) : Bool :=
  failedPlenaryVote && consideredNecessary && followsProcedure

def resubmittedBillEntersAgenda
    (failedPlenaryVote consideredNecessary followsProcedure approvedByAgendaAuthority : Bool) :
    Bool :=
  mayResubmit failedPlenaryVote consideredNecessary followsProcedure && approvedByAgendaAuthority

theorem noAgendaEntryWithoutDecision (failedPlenaryVote consideredNecessary followsProcedure : Bool) :
    resubmittedBillEntersAgenda failedPlenaryVote consideredNecessary followsProcedure false =
      false := by
  simp [resubmittedBillEntersAgenda]

example : resubmittedBillEntersAgenda true true true true = true := by decide
example : resubmittedBillEntersAgenda true true true false = false := by decide
example : mayResubmit true true false = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例»
