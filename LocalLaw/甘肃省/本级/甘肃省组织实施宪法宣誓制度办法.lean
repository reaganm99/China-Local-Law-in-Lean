import Std

/- 《甘肃省组织实施宪法宣誓制度办法》
甘肃省人民代表大会常务委员会 · 索引公布日 2025-03-26，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
-/

namespace LocalLaw.«甘肃省».«本级».«甘肃省组织实施宪法宣誓制度办法»

/- 原文
第二条　本省各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
-/

/- 就职时公开宣誓的任职来源。各级人大选举或决定任命、县级以上人大常委会选举或决定任命，以及所列四类机关任命的国家工作人员，就职时须公开宣誓。 -/
inductive OathAppointmentSource where
  | peoplesCongress
  | standingCommittee (countyOrAbove : Bool)
  | government
  | supervisionCommission
  | court
  | procuratorate
  | other

def publicOathOnTakingOffice : OathAppointmentSource → Bool
  | .standingCommittee countyOrAbove => countyOrAbove
  | .other => false
  | _ => true

theorem standingCommitteeNeedsCountyLevel (countyOrAbove : Bool) :
    publicOathOnTakingOffice (.standingCommittee countyOrAbove) = countyOrAbove := by
  rfl

example : publicOathOnTakingOffice .supervisionCommission = true := by decide
example : publicOathOnTakingOffice (.standingCommittee false) = false := by decide

/- 原文
第十一条　负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对宣誓的具体事项作出规定。
-/

/- 宣誓仪式具体事项制定权限。组织宣誓仪式的机关可以根据本办法并结合实际情况制定具体规定。 -/
def maySpecifyOathDetails
    (organizesCeremony followsMeasures reflectsActualCircumstances : Bool) : Bool :=
  organizesCeremony && followsMeasures && reflectsActualCircumstances

theorem oathDetailsNeedOrganizingAuthority (organizesCeremony : Bool) :
    maySpecifyOathDetails organizesCeremony true true = organizesCeremony := by
  cases organizesCeremony <;> decide

example : maySpecifyOathDetails true true true = true := by decide
example : maySpecifyOathDetails true true false = false := by decide

end LocalLaw.«甘肃省».«本级».«甘肃省组织实施宪法宣誓制度办法»
