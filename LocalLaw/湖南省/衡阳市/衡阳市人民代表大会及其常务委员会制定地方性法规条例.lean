import Std

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2025-12-05，施行日 2025-12-05
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市人民代表大会及其常务委员会制定地方性法规条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。
-/

/- 活动适用范围。市人大或其常委会制定、修改、废止、解释地方性法规及其相关活动适用。 -/
def appliesToMunicipalLegislation (cityLegislature making amending repealing interpreting related : Bool) : Bool :=
  cityLegislature && (making || amending || repealing || interpreting || related)

theorem appliesToMunicipalLegislation_positive : appliesToMunicipalLegislation true false false true false false = true := by decide

example : appliesToMunicipalLegislation true false false true false false = true := by decide

example : appliesToMunicipalLegislation false true true true true true = false := by decide

/- 原文
第二十一条　列入市人民代表大会常务委员会会议议程的地方性法规案，经两次常务委员会会议审议，各方面意见比较一致的，可以由法制委员会建议、主任会议决定，交付表决；调整事项较为单一或者部分修改的地方性法规案、地方性法规废止案经一次常务委员会会议审议，各方面意见比较一致的，或者遇有紧急情形的，可以由法制委员会建议、主任会议决定，交付表决。
前款规定的地方性法规案表决前，法制委员会应当提出审议结果的报告并印发常务委员会会议审议。
-/

/- 通常两审交付表决。列入常委会议程的法规案经两审且各方意见较一致时，仍需法制委员会建议和主任会议决定。 -/
def maySubmitAfterTwoReadings (onAgenda consensus recommended approved : Bool) (readings : Nat) : Bool :=
  onAgenda && consensus && recommended && approved && (readings == 2)

theorem maySubmitAfterTwoReadings_positive : maySubmitAfterTwoReadings true true true true 2 = true := by decide

example : maySubmitAfterTwoReadings true true true true 2 = true := by decide

example : maySubmitAfterTwoReadings true true true false 2 = false := by decide

/- 原文
第四十五条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 重新提出程序。交付表决未通过、提案人认为必须制定且按规定程序提出时，可以重新提出。 -/
def mayResubmitBill (failed necessary prescribedProcedure : Bool) : Bool :=
  failed && necessary && prescribedProcedure

theorem mayResubmitBill_positive : mayResubmitBill true true true = true := by decide

example : mayResubmitBill true true true = true := by decide

example : mayResubmitBill true false true = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市人民代表大会及其常务委员会制定地方性法规条例»
