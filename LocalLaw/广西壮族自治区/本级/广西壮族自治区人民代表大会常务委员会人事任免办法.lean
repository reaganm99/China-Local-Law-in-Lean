import Std

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-09-23，施行日 2022-09-23
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会常务委员会人事任免办法»

/- 原文
第十四条　自治区主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长提请的人事任免案，应当在常委会举行会议的十日以前向常委会提出，由主任会议决定提请常委会会议审议。个别特殊情况不能按时提出的，提请人应当向主任会议作出说明，经主任会议同意后，可以列入常委会当次会议议程。
-/

/- 四类提请人的常委会人事任免案。通常须在会议十日以前提出，由主任会议决定提请审议；特殊情况逾期的，说明并经同意后可以列入当次议程。 -/
def agendaRoute (daysBefore : Nat) (special explained approved : Bool) : Bool :=
  decide (10 ≤ daysBefore) && approved ||
    (decide (daysBefore < 10) && special && explained && approved)

theorem lateAgendaRequirements (d : Nat) (h : d < 10) (s e a : Bool) :
    agendaRoute d s e a = (s && e && a) := by
  simp [agendaRoute, h, Nat.not_le.mpr h]

example : agendaRoute 9 true true true = true := by decide
example : agendaRoute 9 true false true = false := by decide
example : agendaRoute 10 false false true = true := by decide

/- 原文
第二十一条　提请常委会任命的人选未获通过的，有关机关经过进一步研究后，提请人可以再次向常委会提请。连续两次未获通过的，在本届常委会任期内，不得再提请为同一职务的人选。
-/

/- 常委会任命人选再次提请。未获通过后经研究可以再次提请；连续两次未获通过的，同届对同一职务禁止再次提请。 -/
def mayRenewNomination (consecutiveFailures : Nat) (studied sameTerm samePost : Bool) : Bool :=
  decide (0 < consecutiveFailures) && studied &&
    !(decide (2 ≤ consecutiveFailures) && sameTerm && samePost)

theorem twoFailuresBarRenewal (n : Nat) (h : 2 ≤ n) (studied : Bool) :
    mayRenewNomination n studied true true = false := by
  simp [mayRenewNomination, h]

example : mayRenewNomination 1 true true true = true := by decide
example : mayRenewNomination 2 true true true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会常务委员会人事任免办法»
