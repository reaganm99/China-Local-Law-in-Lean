import Std

/- 《南京市制定地方性法规条例》
南京市人民代表大会 · 索引公布日 2024-04-03，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
-/

namespace LocalLaw.«江苏省».«南京市».«南京市制定地方性法规条例»

/- 原文
第三十三条　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
-/

/- 市人民代表大会会议议程内法规案的表决前撤回。提案人表决前要求撤回并说明理由，经主席团同意且向大会报告后，审议即行终止。 -/
def withdrawalTerminates
    (onAgenda beforeVote requested reasonGiven approved reported : Bool) : Bool :=
  onAgenda && beforeVote && requested && reasonGiven && approved && reported

theorem withdrawalWithoutReportDoesNotTerminate
    (onAgenda beforeVote requested reasonGiven approved : Bool) :
    withdrawalTerminates onAgenda beforeVote requested reasonGiven approved false = false := by
  simp [withdrawalTerminates]

example : withdrawalTerminates true true true true true true = true := by decide
example : withdrawalTerminates true true true true false true = false := by decide

/- 原文
第五十八条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。
-/

/- 因重大分歧搁置或暂不付表决后的审议终止。对列入常委会会议审议的法规案，因重大分歧搁置满一年，或暂不付表决后满一年未再次列入议程审议，主任会议可决定终止审议并向常委会报告。 -/
def terminationPermitted (listed majorDisagreementShelving voteDeferred relisted : Bool)
    (shelvedFullYears deferredFullYears : Nat) : Bool :=
  listed && ((majorDisagreementShelving && decide (1 ≤ shelvedFullYears)) ||
    (voteDeferred && !relisted && decide (1 ≤ deferredFullYears)))

theorem noTerminationBeforeOneYearWithoutOtherGround
    (listed voteDeferred : Bool) (deferredFullYears : Nat) :
    terminationPermitted listed true voteDeferred true 0 deferredFullYears = false := by
  simp [terminationPermitted]

example : terminationPermitted true true false false 1 0 = true := by decide
example : terminationPermitted true false true false 0 1 = true := by decide
example : terminationPermitted true false true true 0 1 = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市制定地方性法规条例»
