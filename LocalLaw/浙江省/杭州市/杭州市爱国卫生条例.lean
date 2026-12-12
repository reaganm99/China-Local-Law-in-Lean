import Std

/- 《杭州市爱国卫生条例》
杭州市人民代表大会常务委员会 · 索引公布日 2004-06-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市爱国卫生条例»

/- 原文
第十二条　国家机关、社会团体、企业事业单位、村（居）民委员会和其他组织，应当根据本单位的实际情况设立爱国卫生组织或者配备专（兼）职爱国卫生工作人员，在当地爱国卫生运动委员会的指导下，开展本单位的爱国卫生工作。
-/

/- 单位的爱国卫生工作安排。单位根据本单位实际情况设立组织或配备专职或兼职人员，并在当地爱国卫生运动委员会指导下开展本单位工作。 -/
def unitPatrioticHealthArrangement
    (appropriateToUnit hasOrganization hasFullTimeStaff hasPartTimeStaff
      worksUnderLocalCommitteeGuidance : Bool) : Bool :=
  appropriateToUnit && (hasOrganization || hasFullTimeStaff || hasPartTimeStaff) &&
    worksUnderLocalCommitteeGuidance

theorem unitWorkRequiresLocalGuidance (appropriate organization fullTime partTime : Bool) :
    unitPatrioticHealthArrangement appropriate organization fullTime partTime false = false := by
  simp [unitPatrioticHealthArrangement]

example : unitPatrioticHealthArrangement true false false true true = true := rfl
example : unitPatrioticHealthArrangement true false false false true = false := rfl

/- 原文
第二十四条　爱国卫生运动委员会可以根据工作需要，聘任爱国卫生义务监督员。爱国卫生义务监督员对本区域内的爱国卫生工作进行社会监督，其主要职责是：
（一）宣传有关爱国卫生的法律、法规、规章和政策；
（二）对违反有关爱国卫生的法律、法规、规章的行为进行劝导或举报；
（三）负责同级爱国卫生运动委员会委托的其他爱国卫生管理工作。
爱国卫生义务监督员在进行监督检查时应当佩带标志或出示证件。
-/

/- 义务监督员监督检查时的身份表明。爱国卫生义务监督员进行监督检查时应佩带标志或出示证件，两者择一即可。 -/
def inspectionIdentificationCompliant
    (conductingInspection wearingBadge showingCredentials : Bool) : Bool :=
  !conductingInspection || wearingBadge || showingCredentials

theorem inspectionRequiresBadgeOrCredentials (badge credentials : Bool) :
    inspectionIdentificationCompliant true badge credentials = true ↔
      badge = true ∨ credentials = true := by
  cases badge <;> cases credentials <;> decide

example : inspectionIdentificationCompliant true false true = true := rfl
example : inspectionIdentificationCompliant true false false = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市爱国卫生条例»
