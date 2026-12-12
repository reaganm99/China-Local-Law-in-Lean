import Std

/- 《四川省宪法宣誓制度实施办法》
四川省人民代表大会常务委员会 · 索引公布日 2018-03-29，施行日 2018-03-29
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
-/

namespace LocalLaw.«四川省».«本级».«四川省宪法宣誓制度实施办法»

/- 原文
第二条　本省地方各级人民代表大会以及县级以上地方各级人民代表大会常务委员会选举、任命、决定任命或者表决通过的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在按照法定程序产生后，就职时应当公开进行宪法宣誓。
-/

/- 就职时公开宣誓的人员范围。地方人大及县级以上地方人大常委会的四类产生方式与地方政府、监察委、法院、检察院任命并列，均须依法定程序产生。 -/
inductive OathAuthority where
  | congress
  | standingCommittee (countyOrHigher : Bool)
  | appointingBody
  | other

inductive SelectionMethod where
  | election
  | appointment
  | appointmentDecision
  | affirmativeVote
  | other

def coveredSelection (authority : OathAuthority) (method : SelectionMethod) : Bool :=
  match authority, method with
  | .congress, .election => true
  | .congress, .appointment => true
  | .congress, .appointmentDecision => true
  | .congress, .affirmativeVote => true
  | .standingCommittee level, .election => level
  | .standingCommittee level, .appointment => level
  | .standingCommittee level, .appointmentDecision => level
  | .standingCommittee level, .affirmativeVote => level
  | .appointingBody, .appointment => true
  | _, _ => false

def publicOathAtTakingOffice (authority : OathAuthority) (method : SelectionMethod)
    (stateWorker legalProcedure : Bool) : Bool :=
  stateWorker && legalProcedure && coveredSelection authority method

theorem standingCommitteeNeedsCountyLevel (method : SelectionMethod)
    (stateWorker legalProcedure : Bool) :
    publicOathAtTakingOffice (.standingCommittee false) method stateWorker legalProcedure = false := by
  cases method <;> cases stateWorker <;> cases legalProcedure <;> rfl

example : publicOathAtTakingOffice .appointingBody .appointment true true = true := rfl
example : publicOathAtTakingOffice .appointingBody .election true true = false := rfl

end LocalLaw.«四川省».«本级».«四川省宪法宣誓制度实施办法»
