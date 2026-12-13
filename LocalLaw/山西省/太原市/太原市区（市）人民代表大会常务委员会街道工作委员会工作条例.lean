import Std

/- 《太原市区（市）人民代表大会常务委员会街道工作委员会工作条例》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281375755405
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405
-/

namespace LocalLaw.«山西省».«太原市».«太原市区（市）人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第七条　街道工作委员会举行会议时，根据工作需要，可以通知街道办事处、区（市）人民政府所属部门派驻街道的工作机构及有关单位负责人列席；也可以邀请辖区内的区（市）人民代表大会代表列席。
-/

/- 街道工作委员会会议列席。街道工作委员会举行会议时，可以按工作需要通知有关负责人列席，也可以邀请辖区内区（市）人大代表列席 -/
inductive MeetingAttendee where
  | subdistrictOfficeHead
  | stationedGovernmentOfficeHead
  | relatedUnitHead
  | districtOrCityDeputy (withinArea : Bool)

def eligibleForAttendance (holdingMeeting workNeedsAttendance : Bool)
    (attendee : MeetingAttendee) : Bool :=
  holdingMeeting && (match attendee with
    | .districtOrCityDeputy withinArea => withinArea
    | .subdistrictOfficeHead | .stationedGovernmentOfficeHead | .relatedUnitHead =>
      workNeedsAttendance)

theorem outsideAreaDeputyIneligible (holdingMeeting workNeedsAttendance : Bool) :
    eligibleForAttendance holdingMeeting workNeedsAttendance (.districtOrCityDeputy false) =
      false := by
  cases holdingMeeting <;> rfl

example : eligibleForAttendance true true .subdistrictOfficeHead = true := rfl
example : eligibleForAttendance true false .relatedUnitHead = false := rfl
example : eligibleForAttendance true true (.districtOrCityDeputy true) = true := rfl
example : eligibleForAttendance false true (.districtOrCityDeputy true) = false := rfl

end LocalLaw.«山西省».«太原市».«太原市区（市）人民代表大会常务委员会街道工作委员会工作条例»


/- 《太原市区（市）人民代表大会常务委员会街道工作委员会工作条例》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281375755405
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405
-/

namespace LocalLaw.«山西省».«太原市».«太原市区（市）人民代表大会常务委员会街道工作委员会工作条例».Extra6

/- 原文
第六条　街道工作委员会负责人列席区（市）人民代表大会常务委员会会议。
-/

/- 全文。街道工委负责人列席区市人大常委会会议。 -/
def streetCommitteeAttendance6 (streetWorkingCommitteeHead districtOrCityRnpcStandingCommitteeMeeting : Bool) : Bool := streetWorkingCommitteeHead && districtOrCityRnpcStandingCommitteeMeeting
theorem streetCommitteeAttendance6Positive : streetCommitteeAttendance6 true true = true := rfl
example : streetCommitteeAttendance6 true true = true := rfl
example : streetCommitteeAttendance6 true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市区（市）人民代表大会常务委员会街道工作委员会工作条例».Extra6
