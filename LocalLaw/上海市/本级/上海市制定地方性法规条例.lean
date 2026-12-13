import Std

/- 《上海市制定地方性法规条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
-/

namespace LocalLaw.«上海市».«本级».«上海市制定地方性法规条例»

/- 原文
第二十五条　拟提请常务委员会会议审议的地方性法规案，应当在会议举行的三十日前将法规案送常务委员会；未按规定期限送达的，一般不列入该次常务委员会会议议程。
-/

/- 全条。不迟于会议举行前三十日送达；迟送时一般不列入该次议程，保留原文的一般性限定。 -/
def deliveredOnTime (deliveryDay meetingDay : Nat) : Prop :=
  deliveryDay + 30 ≤ meetingDay

theorem lateDeliveryMissesAgendaDeadline (delivery meeting : Nat)
    (h : meeting < delivery + 30) : ¬ deliveredOnTime delivery meeting :=
  Nat.not_le_of_lt h

example : deliveredOnTime 20 50 := by
  unfold deliveredOnTime
  decide
example : ¬ deliveredOnTime 21 50 := by
  unfold deliveredOnTime
  decide

/- 原文
第七十五条　交付市人民代表大会或者常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，并具备提请审议条件的，可以在表决的六个月后按照本条例规定的程序重新提出，由主席团决定是否列入会议议程，或者由主任会议决定是否提请常务委员会会议审议；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 全条中的重新提出条件和人大未通过案去向。以六个月等待期已结束为输入；原案未获通过、提案人仍认为必须制定且具备条件时才可按程序重新提出；人大未通过的重新提出案须由人大审议。 -/
inductive BillForum where
  | congress
  | standingCommittee
  deriving DecidableEq

def renewedBillRouteComplies (failed necessary eligible waited : Bool)
    (originalForum nextForum : BillForum) : Prop :=
  failed = true ∧ necessary = true ∧ eligible = true ∧ waited = true ∧
    (originalForum = .congress → nextForum = .congress)

theorem failedCongressBillReturnsToCongress (failed necessary eligible waited : Bool)
    (original next : BillForum) (hc : original = .congress)
    (h : renewedBillRouteComplies failed necessary eligible waited original next) :
    next = .congress :=
  h.2.2.2.2 hc

example : renewedBillRouteComplies true true true true .congress .congress :=
  ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩
example : ¬ renewedBillRouteComplies true true true true .congress .standingCommittee := by
  intro h
  cases failedCongressBillReturnsToCongress true true true true
    .congress .standingCommittee rfl h

end LocalLaw.«上海市».«本级».«上海市制定地方性法规条例»


/- 《上海市制定地方性法规条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
-/

namespace LocalLaw.«上海市».«本级».«上海市制定地方性法规条例».Extra31

/- 原文
第三十一条　常务委员会会议第二次审议地方性法规案，先在全体会议上听取法制委员会关于法规草案审议结果的报告，再由全体会议或者分组会议对法规草案修改稿进行审议。
-/

/- 全文。法规案二审先全会听法委报告，再由全会或分组审议修改稿。 -/
def secondReadingProcedure31 (secondReading plenaryHearsLegalCommitteeReport plenaryOrGroupConsidersRevision : Bool) : Bool := secondReading && plenaryHearsLegalCommitteeReport && (plenaryOrGroupConsidersRevision)
theorem secondReadingProcedure31Positive : secondReadingProcedure31 true true true = true := rfl
example : secondReadingProcedure31 true true true = true := rfl
example : secondReadingProcedure31 true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市制定地方性法规条例».Extra31
