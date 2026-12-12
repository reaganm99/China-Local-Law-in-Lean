import Std

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
浙江省人民代表大会常务委员会 · 索引公布日 2023-07-28，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
-/

namespace LocalLaw.«浙江省».«本级».«浙江省人民代表大会常务委员会任免国家机关工作人员条例»

/- 原文
第六条　国家监察机关中的下列人员，由省人大常委会任免：
（一）在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务时，根据省人大常委会主任会议提名，从省监察委员会副主任中决定监察委员会代理主任。代理的人选不是省监察委员会副主任的，可以由省人大常委会主任会议提名，任命为省监察委员会副主任后，决定其代理主任的职务；
（二）根据省监察委员会主任提名，任免省监察委员会副主任、委员。
-/

/- 省监察委员会代理主任。闭会且主任不能任职时，主任会议提名后可从现任副主任中决定代理，也可先任命被提名人为副主任。 -/
def mayDecideActingDirector (recess unable nominated deputy appointedFirst : Bool) : Bool :=
  recess && unable && nominated && (deputy || appointedFirst)

theorem deputyNeedsNoPriorAppointment (appointedFirst : Bool) :
    mayDecideActingDirector true true true true appointedFirst = true := by
  cases appointedFirst <;> decide

example : mayDecideActingDirector true true true false true = true := by decide
example : mayDecideActingDirector true true true false false = false := by decide

/- 原文
第十五条　对提请省人大常委会任命而未获得通过的人选，提请机关认为必要的，可以再次提请省人大常委会任命。经两次提请未获得通过的，在省人大常委会本届任期内，不得再提请任命其担任同一职务。
-/

/- 未获通过后的同一职务再次提请。提请机关认为必要且未触发本届同一职务的两次未通过限制时，可再次提请。 -/
def mayResubmitAfterRejection (necessary sameTerm sameOffice : Bool)
    (priorRejections : Nat) : Bool :=
  necessary && !(sameTerm && sameOffice && decide (2 ≤ priorRejections))

theorem secondRejectionBarsSameTermOffice (necessary : Bool) :
    mayResubmitAfterRejection necessary true true 2 = false := by
  cases necessary <;> decide

example : mayResubmitAfterRejection true true true 1 = true := by decide
example : mayResubmitAfterRejection true true true 2 = false := by decide

/- 原文
第二十五条　人事任免案应当逐人表决，根据情况也可以合并表决。
人事任免案以省人大常委会全体组成人员过半数通过。表决结果由会议主持人当场宣布。
-/

/- 人事任免案的通过票数。赞成票必须超过常委会全体组成人员的一半。 -/
def passesPersonnelVote (votes members : Nat) : Prop :=
  2 * votes > members

theorem halfDoesNotPass (votes : Nat) : ¬ passesPersonnelVote votes (2 * votes) := by
  exact Nat.lt_irrefl (2 * votes)

example : passesPersonnelVote 6 10 := by unfold passesPersonnelVote; decide
example : ¬ passesPersonnelVote 5 10 := by unfold passesPersonnelVote; decide

end LocalLaw.«浙江省».«本级».«浙江省人民代表大会常务委员会任免国家机关工作人员条例»
