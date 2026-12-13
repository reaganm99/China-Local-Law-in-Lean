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
