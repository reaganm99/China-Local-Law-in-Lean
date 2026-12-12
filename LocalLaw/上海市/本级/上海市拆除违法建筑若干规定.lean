import Std

/- 《上海市拆除违法建筑若干规定》
上海市人民代表大会常务委员会 · 索引公布日 2018-05-24，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
-/

namespace LocalLaw.«上海市».«上海市拆除违法建筑若干规定»

/- 原文
第九条　拆违实施部门应当依法将责令限期拆除决定送达当事人，并予以公告。当事人难以确定或者难以送达的，可以采用通告形式，告示期限自通告发布之日起不少于十日。
-/

/- 限期拆除决定的通告形式与告示期限。当事人难以确定或难以送达时，可以采用通告形式，告示自发布之日起不少于十日。 -/
def qualifiesForNotice (hardToIdentify hardToServe : Bool) (noticeDays : Nat) : Prop :=
  (hardToIdentify = true ∨ hardToServe = true) ∧ 10 ≤ noticeDays

theorem noticeForDifficultServiceIffTenDays (days : Nat) :
    qualifiesForNotice false true days ↔ 10 ≤ days := by
  simp [qualifiesForNotice]

example : qualifiesForNotice true false 10 := by
  unfold qualifiesForNotice
  decide

example : ¬ qualifiesForNotice true true 9 := by
  unfold qualifiesForNotice
  decide

example : ¬ qualifiesForNotice false false 15 := by
  unfold qualifiesForNotice
  decide

end LocalLaw.«上海市».«上海市拆除违法建筑若干规定»
