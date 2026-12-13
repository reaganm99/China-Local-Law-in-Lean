import Std

/- 《朔州市人民代表大会代表议案的提出和处理办法》
朔州市人民代表大会 · 索引公布日 2019-06-05，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市人民代表大会代表议案的提出和处理办法»

/- 原文
第二条　本办法所称代表议案，是指市人民代表大会一个代表团或者代表十人以上联名，向市人民代表大会提出的属于市人民代表大会职权范围内的议事原案。
-/

/- 代表议案的定义。形式化向市人民代表大会提出、属于其职权范围，且由一个代表团提出或十名以上代表联名的议事原案。 -/
def qualifiesAsMotion (assemblyRecipient withinRemit : Bool)
    (delegationCount signers : Nat) : Prop :=
  assemblyRecipient = true ∧ withinRemit = true ∧ (delegationCount = 1 ∨ 10 ≤ signers)

theorem below_ten_without_delegation (toAssembly inRemit : Bool) (signers : Nat)
    (hs : signers < 10) : ¬ qualifiesAsMotion toAssembly inRemit 0 signers := by
  intro h
  rcases h.2.2 with one | enough
  · contradiction
  · exact (Nat.not_le_of_gt hs) enough

example : qualifiesAsMotion true true 0 10 := by
  unfold qualifiesAsMotion
  decide
example : ¬ qualifiesAsMotion true true 0 9 := by
  unfold qualifiesAsMotion
  decide

/- 原文
第二十条　列入市人民代表大会议程的代表议案，在提请市人民代表大会全体会议表决前，提议案代表要求撤回的，经大会主席团同意，会议对该项议案的审议即行终止。代表要求撤回所提议案，应当采用书面形式。
-/

/- 撤回与终止审议。对已列入议程的议案，形式化提请全体会议表决前由提议案代表书面请求撤回并经主席团同意的终止审议条件。 -/
def terminatesDeliberation
    (onAgenda beforeSubmission proposerRequest written presidiumConsent : Bool) : Prop :=
  onAgenda = true ∧ beforeSubmission = true ∧ proposerRequest = true ∧
    written = true ∧ presidiumConsent = true

theorem withdrawal_without_approval (agenda before request written : Bool) :
    ¬ terminatesDeliberation agenda before request written false := by
  intro h
  have impossible := h.2.2.2.2
  contradiction

example : terminatesDeliberation true true true true true := by
  unfold terminatesDeliberation
  decide
example : ¬ terminatesDeliberation true true true false true := by
  unfold terminatesDeliberation
  decide

end LocalLaw.«山西省».«朔州市».«朔州市人民代表大会代表议案的提出和处理办法»


/- 《朔州市人民代表大会代表议案的提出和处理办法》
朔州市人民代表大会 · 索引公布日 2019-06-05，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市人民代表大会代表议案的提出和处理办法».Extra3

/- 原文
第三条　代表提出议案是执行代表职务，参加行使国家权力的一项重要工作。
处理代表议案，是有关机关或者机构的法定职责。
-/

/- 提出与处理的职责。代表提出议案属于履职并参与行使国家权力，有关机关或机构处理议案属于法定职责 -/
inductive ProposalAction where
  | memberSubmission | competentBodyHandling | unrelated
def proposalRole : ProposalAction → Option (Bool × Bool × Bool)
  | .memberSubmission => some (true, true, false)
  | .competentBodyHandling => some (false, false, true)
  | .unrelated => none
theorem proposalRoles :
    proposalRole .memberSubmission = some (true, true, false) ∧
    proposalRole .competentBodyHandling = some (false, false, true) := by decide
example : (proposalRole .memberSubmission).isSome = true := by decide
example : (proposalRole .unrelated).isSome = false := by decide

/- 原文
第十三条　大会秘书处议案办公室既是大会秘书处的工作机构，又是议案审查委员会的办公室，承办代表议案的具体事宜。
-/

/- 议案办公室的机构属性和任务。议案办公室同时服务于秘书处和审查委员会并承办具体事宜 -/
inductive OfficeFunction where
  | secretariatWork | reviewCommitteeOffice | handleProposalDetails | finalConferenceDecision
def assignedOfficeFunction : OfficeFunction → Bool
  | .secretariatWork | .reviewCommitteeOffice | .handleProposalDetails => true
  | .finalConferenceDecision => false
theorem proposalOfficeMandates :
    assignedOfficeFunction .secretariatWork = true ∧
    assignedOfficeFunction .reviewCommitteeOffice = true ∧
    assignedOfficeFunction .handleProposalDetails = true := by decide
example : assignedOfficeFunction .handleProposalDetails = true := by decide
example : assignedOfficeFunction .finalConferenceDecision = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市人民代表大会代表议案的提出和处理办法».Extra3
