import Std

/- 《呼和浩特市人民代表大会代表工作条例》
呼和浩特市人民代表大会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会代表工作条例»

/- 原文
第八条　代表联组活动每半年至少一次；代表小组活动每季度至少一次。
-/

/- 代表联组和代表小组的活动频次。在所考察半年内，联组至少活动一次，小组在该半年各季度至少活动一次。 -/
def meetsHalfYearActivityFrequency (jointGroup firstQuarter secondQuarter : Nat) : Bool :=
  decide (1 ≤ jointGroup ∧ 1 ≤ firstQuarter ∧ 1 ≤ secondQuarter)

theorem minimumMeetingFrequencies : meetsHalfYearActivityFrequency 1 1 1 = true := by decide

example : meetsHalfYearActivityFrequency 3 2 1 = true := by decide
example : meetsHalfYearActivityFrequency 1 2 0 = false := by decide
example : meetsHalfYearActivityFrequency 0 2 2 = false := by decide

/- 原文
第三十九条　代表在市人民代表大会闭会期间，参加由市人民代表大会常务委员会或者委托下一级人民代表大会常务委员会组织代表活动所占用的时间，每年为十五天左右，代表所在单位必须给予时间保障。
-/

/- 闭会期间组织代表活动的时间保障。闭会期间，由市人大常委会组织或委托下一级人大常委会组织的代表活动，每年占用时间约十五天，代表所在单位须给予时间保障。模型刻画时间保障义务的活动范围。 -/
inductive RepresentativeActivityOrganizer where
  | cityStandingCommittee
  | lowerStandingCommittee (entrustedByCity : Bool)
  | other

def requiresRepresentativeActivityTimeProtection (inRecess : Bool)
    (organizer : RepresentativeActivityOrganizer) : Bool :=
  inRecess && (match organizer with
    | .cityStandingCommittee => true
    | .lowerStandingCommittee entrustedByCity => entrustedByCity
    | .other => false)

theorem delegatedActivityTimeProtection :
    requiresRepresentativeActivityTimeProtection true (.lowerStandingCommittee true) = true := rfl

example : requiresRepresentativeActivityTimeProtection true .cityStandingCommittee = true := by decide
example : requiresRepresentativeActivityTimeProtection true (.lowerStandingCommittee false) = false := by decide
example : requiresRepresentativeActivityTimeProtection false .cityStandingCommittee = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会代表工作条例»


/- 《呼和浩特市人民代表大会代表工作条例》
呼和浩特市人民代表大会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会代表工作条例».Extra25

/- 原文
第二十五条　常务委员会主任、副主任要定期接待代表。
-/

/- 常委会负责人接待代表。常委会主任、副主任须定期接待代表。 -/
def delegateReception (chairOrViceChair regularReception : Bool) : Bool :=
  !(chairOrViceChair) || (regularReception)
theorem delegateReceptionRequired (regularReception : Bool) :
    delegateReception true regularReception = true ↔ regularReception = true := by
  simp [delegateReception]
example : delegateReception true true = true := by decide
example : delegateReception true false = false := by decide

/- 原文
第二十六条　常务委员会组成人员到基层视察、调查研究，要走访所在地的代表，听取他们的意见和要求。
-/

/- 基层调研走访。常委会组成人员下基层视察调研时，走访当地代表、听取意见和要求。 -/
def grassrootsDelegateConsultation (standingCommitteeMember grassrootsInspectionOrResearch visitsLocalDelegates hearsViewsAndRequests : Bool) : Bool :=
  !(standingCommitteeMember && grassrootsInspectionOrResearch) || (visitsLocalDelegates && hearsViewsAndRequests)
theorem grassrootsDelegateConsultationRequired (visitsLocalDelegates hearsViewsAndRequests : Bool) :
    grassrootsDelegateConsultation true true visitsLocalDelegates hearsViewsAndRequests = true ↔ visitsLocalDelegates = true ∧ hearsViewsAndRequests = true := by
  simp [grassrootsDelegateConsultation, Bool.and_eq_true]
example : grassrootsDelegateConsultation true true true true = true := by decide
example : grassrootsDelegateConsultation true true false true = false := by decide

/- 原文
第三十条　各旗县区人民代表大会常务委员会、呼和浩特警备区政治工作处要指定一名代表工作联络员，负责本旗县区和解放军、武警代表联组、代表小组活动的联络、组织工作，并与市人民代表大会常务委员会代表工作部门保持联系。
-/

/- 联络员与职责。相应各单位指定一名联络员，负责活动联络组织并联系市人大常委会代表工作部门。 -/
def delegateLiaisonCompliance (qualifyingUnit : Bool) (liaisons : Nat)
    (organizesActivities maintainsCityContact : Bool) : Bool :=
  !qualifyingUnit || ((liaisons == 1) && organizesActivities && maintainsCityContact)
theorem delegateLiaisonSingleAppointment (liaisons : Nat) :
    delegateLiaisonCompliance true liaisons true true = true ↔ liaisons = 1 := by
  simp [delegateLiaisonCompliance]
example : delegateLiaisonCompliance true 1 true true = true := by decide
example : delegateLiaisonCompliance true 2 true true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会代表工作条例».Extra25
