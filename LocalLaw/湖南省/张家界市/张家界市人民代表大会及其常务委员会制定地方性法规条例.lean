import Std

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
张家界市人民代表大会 · 索引公布日 2020-04-28，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市人民代表大会及其常务委员会制定地方性法规条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。
-/

/- 地方立法活动的适用范围。适用本条例的活动须为市人民代表大会或其常委会开展的地方性法规制定、修改、废止、解释及相关活动。 -/
def localLegislationScopeRule (eligibleBody coveredActivity : Bool) : Bool :=
  eligibleBody && coveredActivity
theorem localLegislationScope (eligibleBody : Bool) : localLegislationScopeRule eligibleBody false = false := by
  cases eligibleBody <;> rfl
example : localLegislationScopeRule true true = true := by decide
example : localLegislationScopeRule true false = false := by decide

/- 原文
第四十四条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 未通过的地方性法规案重新提出。全体会议表决未通过且提案人认为必须制定的，可按规定程序重新提出；是否列入议程由主席团或主任会议决定。 -/
def renewFailedBillRule (failedPlenaryVote proposerDeemsNecessary : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary
theorem renewFailedBill (failedPlenaryVote : Bool) : renewFailedBillRule failedPlenaryVote false = false := by
  cases failedPlenaryVote <;> rfl
example : renewFailedBillRule true true = true := by decide
example : renewFailedBillRule true false = false := by decide

end LocalLaw.«湖南省».«张家界市».«张家界市人民代表大会及其常务委员会制定地方性法规条例»
