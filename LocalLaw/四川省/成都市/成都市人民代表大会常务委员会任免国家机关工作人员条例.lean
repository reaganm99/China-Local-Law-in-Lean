import Std

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
成都市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2023-12-05
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
-/

namespace LocalLaw.«四川省».«成都市».«成都市人民代表大会常务委员会任免国家机关工作人员条例»

/- 原文
第六条　根据市监察委员会主任的提名，市人大常委会任免市监察委员会副主任、委员。
-/

/- 市监察委员会副主任和委员的任免。采用主任提名和市人大常委会任免作为两项条件。 -/
inductive SupervisionOffice where
  | deputyDirector | member

def supervisionAppointmentProcedure (_ : SupervisionOffice)
    (nominatedByDirector decidedByStandingCommittee : Bool) : Bool :=
  nominatedByDirector && decidedByStandingCommittee

theorem supervisionAppointmentProcedure_iff (office : SupervisionOffice) (nomination decision : Bool) :
    supervisionAppointmentProcedure office nomination decision = true ↔ nomination = true ∧ decision = true := by
  simp [supervisionAppointmentProcedure, Bool.and_eq_true]

example : supervisionAppointmentProcedure .deputyDirector true true = true := rfl
example : supervisionAppointmentProcedure .member false true = false := rfl

/- 原文
第七条　根据市中级人民法院院长的提名，市人大常委会任免市中级人民法院副院长、审判委员会委员、庭长、副庭长、审判员。
根据市中级人民法院院长的提名，市人大常委会任免经批准设立的相关人民法院的院长、副院长、审判委员会委员、庭长、副庭长、审判员。
-/

/- 人民法院相关职务任免。市中级人民法院与经批准设立的相关人民法院均适用市中级人民法院院长提名和市人大常委会任免。院长一职列入后者的范围。 -/
inductive CourtCategory where
  | intermediate | related
  deriving DecidableEq

inductive CourtOffice where
  | president | vicePresident | adjudicationCommitteeMember | divisionChief | deputyDivisionChief | judge
  deriving DecidableEq

def courtAppointmentProcedure (court : CourtCategory) (office : CourtOffice)
    (establishmentApproved nominatedByIntermediatePresident decidedByStandingCommittee : Bool) : Bool :=
  let covered := match court, office with
    | .intermediate, .president => false
    | .intermediate, _ => true
    | .related, _ => establishmentApproved
  covered && nominatedByIntermediatePresident && decidedByStandingCommittee

theorem intermediateCourtPresidentOutsideArticle (approved nominated decided : Bool) :
    courtAppointmentProcedure .intermediate .president approved nominated decided = false := by
  cases nominated <;> cases decided <;> rfl

example : courtAppointmentProcedure .intermediate .judge false true true = true := rfl
example : courtAppointmentProcedure .related .president true true true = true := rfl
example : courtAppointmentProcedure .related .president false true true = false := rfl

/- 原文
第二十一条　由市人大常委会任免和决定接受辞职、撤销职务的人员，其任职离职时间以常委会会议通过的时间为准。
-/

/- 任职和离职时点。对市人大常委会通过的任命、免职、接受辞职和撤销职务事项，以会议通过时点为准。自然数表示抽象时间。 -/
inductive OfficeDecision where
  | appointment | removal | acceptanceOfResignation | revocationOfOffice

def effectiveOfficeTime (_ : OfficeDecision) (meetingPassageTime claimedTime : Nat) : Bool :=
  decide (claimedTime = meetingPassageTime)

theorem effectiveOfficeTime_iff (decision : OfficeDecision) (passage claimed : Nat) :
    effectiveOfficeTime decision passage claimed = true ↔ claimed = passage := by
  simp [effectiveOfficeTime]

example : effectiveOfficeTime .appointment 20 20 = true := rfl
example : effectiveOfficeTime .acceptanceOfResignation 20 21 = false := rfl

/- 原文
第二十八条　根据区（市）县人大常委会的报请，市人大常委会批准撤换区（市）县人民法院院长。
根据市人民检察院检察长的提请，市人大常委会批准罢免区（市）县人民检察院检察长的职务。
-/

/- 区（市）县法院院长撤换与检察院检察长罢免。法院院长撤换由区（市）县人大常委会报请，检察长罢免由市检察院检察长提请，两类事项均由市人大常委会批准。 -/
inductive LocalOfficeRemoval where
  | replacementOfCourtPresident | dismissalOfChiefProcurator

def localOfficeRemovalProcedure (action : LocalOfficeRemoval)
    (requestedByLocalStandingCommittee proposedByMunicipalChiefProcurator approvedByMunicipalStandingCommittee : Bool) : Bool :=
  let properRequest := match action with
    | .replacementOfCourtPresident => requestedByLocalStandingCommittee
    | .dismissalOfChiefProcurator => proposedByMunicipalChiefProcurator
  properRequest && approvedByMunicipalStandingCommittee

theorem procuratorRemovalProcedure_iff (localRequest proposal approval : Bool) :
    localOfficeRemovalProcedure .dismissalOfChiefProcurator localRequest proposal approval = true ↔
      proposal = true ∧ approval = true := by
  simp [localOfficeRemovalProcedure, Bool.and_eq_true]

example : localOfficeRemovalProcedure .replacementOfCourtPresident true false true = true := rfl
example : localOfficeRemovalProcedure .dismissalOfChiefProcurator true false true = false := rfl

end LocalLaw.«四川省».«成都市».«成都市人民代表大会常务委员会任免国家机关工作人员条例»
