import Std

/- 《河北省宗教事务条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-01-08，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
-/

namespace LocalLaw.«河北省».«本级».«河北省宗教事务条例»

/- 原文
第三十条　宗教活动场所地处景区的，对该宗教活动场所的宗教教职人员和工作人员，与景区内宗教活动场所所属的宗教是同一宗教的宗教教职人员，或者举行过入教仪式并持有有效证件的同一宗教信教公民，其景区管理组织应当按照国家有关规定免收门票。
-/

/- 免收景区门票。活动场所应当位于景区内，人员须符合列明类别之一 -/
inductive ScenicVisitor where
  | venueClergy
  | venueWorker
  | otherClergy (sameReligion : Bool)
  | believer (sameReligion initiated validDocument : Bool)
  | other

def scenicTicketExempt (venueInScenicArea : Bool) (visitor : ScenicVisitor) : Bool :=
  venueInScenicArea && (match visitor with
    | .venueClergy | .venueWorker => true
    | .otherClergy sameReligion => sameReligion
    | .believer sameReligion initiated validDocument =>
        sameReligion && initiated && validDocument
    | .other => false)

theorem believer_ticket_exemption (sameReligion initiated validDocument : Bool) :
    scenicTicketExempt true (.believer sameReligion initiated validDocument) = true ↔
      sameReligion = true ∧ initiated = true ∧ validDocument = true := by
  cases sameReligion <;> cases initiated <;> cases validDocument <;> decide

example : scenicTicketExempt true (.believer true true true) = true := rfl
example : scenicTicketExempt true (.believer true true false) = false := rfl
example : scenicTicketExempt false .venueWorker = false := rfl

/- 原文
第三十六条　宗教活动场所主要教职实行任期制，每届任期三至五年。
宗教活动场所主要教职兼任其他宗教活动场所主要教职，应当经拟兼任的宗教活动场所所在地宗教团体同意，由该场所将兼任情况报县级人民政府宗教事务部门，县级人民政府宗教事务部门逐级报省宗教事务部门备案，未经同意和备案的不得兼任。
-/

/- 第一款主要教职每届任期。每届任期三年至五年，包含上下限 -/
def principalOfficeTermValid (years : Rat) : Prop :=
  3 ≤ years ∧ years ≤ 5

theorem term_within_both_bounds {years : Rat} (valid : principalOfficeTermValid years) :
    3 ≤ years ∧ years ≤ 5 := valid

example : principalOfficeTermValid 3 := by unfold principalOfficeTermValid; decide
example : principalOfficeTermValid 5 := by unfold principalOfficeTermValid; decide
example : ¬ principalOfficeTermValid 2 := by unfold principalOfficeTermValid; decide
example : ¬ principalOfficeTermValid 6 := by unfold principalOfficeTermValid; decide

end LocalLaw.«河北省».«本级».«河北省宗教事务条例»
