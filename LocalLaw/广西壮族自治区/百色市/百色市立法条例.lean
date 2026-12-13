import Std

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
按索引 2025-12-09 公布版本，2025-12-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。
向社会公布征求意见的情况，由常务委员会法制工作机构收集并研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«百色市».«草案征求意见»


/- 《百色市立法条例》
百色市人民代表大会 · 索引公布日 2025-12-09，施行日 2025-12-09
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«百色市立法条例».Extra37

/- 原文
第三十七条　交付市人民代表大会全体会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入会议议程。
-/

/- 市人民代表大会全体会议表决未获通过的法规案。提案人认为必须制定时，可以依本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入会议议程。 -/
structure Reintroduction where
  failedPlenaryVote : Bool
  proposerDeemsEnactmentNecessary : Bool
  followsOrdinanceProcedure : Bool
  resubmitsToCityCongress : Bool
  presidiumDecidesToList : Bool

def mayReintroduce (bill : Reintroduction) : Bool :=
  bill.failedPlenaryVote && bill.proposerDeemsEnactmentNecessary &&
    bill.followsOrdinanceProcedure && bill.resubmitsToCityCongress

def listedUnderArticle37 (bill : Reintroduction) : Bool :=
  mayReintroduce bill && bill.presidiumDecidesToList

theorem reintroductionAndAgendaUnderArticle37 (bill : Reintroduction)
    (failed : bill.failedPlenaryVote = true)
    (necessary : bill.proposerDeemsEnactmentNecessary = true)
    (procedure : bill.followsOrdinanceProcedure = true)
    (recipient : bill.resubmitsToCityCongress = true) :
    mayReintroduce bill = true ∧
      (listedUnderArticle37 bill = true ↔ bill.presidiumDecidesToList = true) := by
  simp [listedUnderArticle37, mayReintroduce, failed, necessary, procedure, recipient]

example : listedUnderArticle37 ⟨true, true, true, true, true⟩ = true := by decide
example : mayReintroduce ⟨true, true, true, true, false⟩ = true ∧
    listedUnderArticle37 ⟨true, true, true, true, false⟩ = false := by decide
example : mayReintroduce ⟨true, true, false, true, true⟩ = false := by decide

end LocalLaw.«广西壮族自治区».«百色市».«百色市立法条例».Extra37
