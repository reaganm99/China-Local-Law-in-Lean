import Std

/- 《广西壮族自治区村民委员会选举办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-03-25
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区村民委员会选举办法»

/- 原文
第十二条　村民选举委员会应当在选举前对下列人员进行登记，列入参加选举的村民名单：
（一）户籍在本村并且在本村居住的村民；
（二）户籍在本村，不在本村居住，本人表示参加选举的村民；
（三）户籍不在本村，在本村居住或者从事村务工作一年以上，本人申请参加选举，并经村民会议或者村民代表会议同意参加选举的公民。
已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
-/

/- 第十二条第一款第三项。户籍不在本村者须在本村居住或从事村务工作一年以上，本人申请，并经两类会议之一同意。 -/
def nonresidentRegistration (registeredLocally livesLocally workedAtLeastYear applied villageMeeting representativeMeeting : Bool) : Bool :=
  !registeredLocally && (livesLocally || workedAtLeastYear) && applied &&
    (villageMeeting || representativeMeeting)

theorem nonresidentRegistration_requires_application
    (registeredLocally livesLocally workedAtLeastYear villageMeeting representativeMeeting : Bool) :
    nonresidentRegistration registeredLocally livesLocally workedAtLeastYear false villageMeeting representativeMeeting = false := by
  simp [nonresidentRegistration]

example : nonresidentRegistration false false true true false true = true := by decide
example : nonresidentRegistration false true false true false false = false := by decide

/- 原文
第三十三条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以书面形式向村民委员会提出罢免村民委员会成员的要求，并说明要求罢免的理由，村民委员会应当在接到罢免要求的30日内，召开村民会议，投票表决罢免要求。被提出罢免的村民委员会成员有权提出申辩意见。
罢免村民委员会成员应当有登记参加选举的村民过半数投票，并应当经投票的村民过半数通过。
-/

/- 第三十三条第二款。罢免需要登记参加选举的村民过半数投票，且投票村民过半数通过。 -/
def recallMajorities (registered turnout inFavor : Nat) : Prop :=
  registered < 2 * turnout ∧ turnout < 2 * inFavor

theorem recall_fails_at_exact_half_support (registered turnout inFavor : Nat)
    (half : turnout = 2 * inFavor) : ¬ recallMajorities registered turnout inFavor := by
  intro accepted
  exact (Nat.lt_irrefl turnout) (half ▸ accepted.2)

example : recallMajorities 100 60 31 := by unfold recallMajorities; decide
example : ¬ recallMajorities 100 50 40 := by unfold recallMajorities; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区村民委员会选举办法»
