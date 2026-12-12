import Std

/- 《河南省国家工作人员宪法宣誓办法》
河南省人民代表大会常务委员会 · 索引公布日 2018-06-04，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d4546a37067f
-/

namespace LocalLaw.«河南省».«本级».«河南省国家工作人员宪法宣誓办法»

/- 原文
第二条　本省地方各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者任命、决定任命、批准任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
-/

/- 本省国家工作人员就职时的公开宪法宣誓。区分机关类别和人员产生方式，判断就职环节是否要求公开宪法宣誓。 -/
inductive OathAuthority where
  | localCongress | countyOrHigherStandingCommittee | otherStandingCommittee
  | localGovernment | localSupervisoryCommission | localCourt | localProcuratorate
  deriving DecidableEq

inductive EntryMethod where
  | election | appointment | decisionToAppoint | approvalOfAppointment
  deriving DecidableEq

def publicOathRequired (authority : OathAuthority) (method : EntryMethod)
    (stateWorker takingOffice : Bool) : Bool :=
  stateWorker && takingOffice &&
    (match authority with
    | .localCongress | .countyOrHigherStandingCommittee => true
    | .otherStandingCommittee => false
    | .localGovernment | .localSupervisoryCommission | .localCourt |
      .localProcuratorate => decide (method = .appointment))

theorem courtRequiresAppointment :
    publicOathRequired .localCourt .election true true = false ∧
      publicOathRequired .localCourt .appointment true true = true := by decide

example : publicOathRequired .countyOrHigherStandingCommittee .approvalOfAppointment true true = true := by decide
example : publicOathRequired .otherStandingCommittee .approvalOfAppointment true true = false := by decide
example : publicOathRequired .localCongress .election true false = false := by decide

/- 原文
第八条　宣誓仪式可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词。
诵读誓词后，宣誓人报自己的姓名。
宣誓人员应当着正装。
宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
宣誓仪式应当奏唱中华人民共和国国歌。
-/

/- 宪法宣誓仪式的动作、集体领誓人数与共同要求。单独宣誓检查宣誓人动作，集体宣誓检查一名领誓人和其余宣誓人动作，另检查诵读后报姓名、着装、场所、标志及国歌。 -/
inductive OathForm where
  | solo (leftOnConstitution rightFist readsText : Bool)
  | collective (leaders : Nat) (leaderLeftOnConstitution leaderRightFist leaderReads
      othersInOrder othersRightFist othersRepeat : Bool)

def oathFormComplies : OathForm → Bool
  | .solo left right reads => left && right && reads
  | .collective leaders left right reads inOrder otherFists repeats =>
      (leaders == 1) && left && right && reads && inOrder && otherFists && repeats

def oathCeremonyComplies (form : OathForm)
    (namesAfterRecital formalAttire solemnVenue flag emblem anthem : Bool) : Bool :=
  oathFormComplies form && namesAfterRecital && formalAttire &&
    solemnVenue && (flag || emblem) && anthem

theorem collectiveRequiresExactlyOneLeader :
    oathFormComplies (.collective 1 true true true true true true) = true ∧
      oathFormComplies (.collective 2 true true true true true true) = false := by decide

example : oathCeremonyComplies (.solo true true true) true true true false true true = true := by decide
example : oathCeremonyComplies (.solo true true true) true true true false false true = false := by decide
example : oathFormComplies (.collective 1 true true true false true true) = false := by decide

end LocalLaw.«河南省».«本级».«河南省国家工作人员宪法宣誓办法»
