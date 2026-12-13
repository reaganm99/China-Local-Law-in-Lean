import Std

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128610bd3202d
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省罢免和补选各级人民代表大会代表程序的规定»

/- 原文
第十条　罢免县级以上地方各级人民代表大会选出的代表的决议，须报送上一级人民代表大会常务委员会备案、公告。
县级以上的各级人民代表大会代表资格的终止，由代表资格审查委员会报本级人民
代表大会常务委员会，由本级人民代表大会常务委员会予以公告。
乡级人民代表大会代表资格的终止，由代表资格审查委员会报本级人民代表大会主席团，由本级人民代表大会主席团予以公告。
-/

/- 第二、三款资格终止的报送和公告机关。依代表层级确定资格审查委员会的本级报送对象，由该对象公告。 -/
inductive RepresentativeLevel where
  | countyOrAbove | township

inductive LocalBody where
  | standingCommittee | presidium
  deriving DecidableEq

def reportRecipient : RepresentativeLevel → LocalBody
  | .countyOrAbove => .standingCommittee
  | .township => .presidium

def terminationAnnouncementBy (level : RepresentativeLevel) (body : LocalBody) : Bool :=
  decide (reportRecipient level = body)

theorem announcementFollowsReportRecipient (level : RepresentativeLevel) :
    terminationAnnouncementBy level .presidium = true ↔ level = .township := by
  cases level <;> simp [terminationAnnouncementBy, reportRecipient]

example : terminationAnnouncementBy .countyOrAbove .standingCommittee = true := rfl
example : terminationAnnouncementBy .township .standingCommittee = false := rfl

/- 原文
第十七条　补选县级和乡级人民代表大会代表，应在选举日五日以前公布正式代表候选人名单。
-/

/- 县级和乡级补选候选人名单公告期限。以同一日历中的日序号确认正式候选人名单的公布日距选举日最少五日。 -/
def candidateListTimely (published electionDay : Nat) : Bool :=
  decide (published + 5 ≤ electionDay)

theorem timelyCandidateListPrecedesElection (published electionDay : Nat)
    (timely : candidateListTimely published electionDay = true) :
    published < electionDay := by
  have deadline : published + 5 ≤ electionDay := of_decide_eq_true timely
  omega

example : candidateListTimely 15 20 = true := by decide
example : candidateListTimely 16 20 = false := by decide
example : candidateListTimely 21 20 = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省罢免和补选各级人民代表大会代表程序的规定»
