import Std

/- 《重庆市家庭教育促进条例》
重庆市人民代表大会常务委员会 · 索引公布日 2016-05-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
-/

namespace LocalLaw.«重庆市».«重庆市家庭教育促进条例»

/- 原文
第十三条　父母应当与未成年子女共同生活，依法履行监护职责。
父母未与未成年子女共同生活的，应当履行以下义务：
（一）委托有监护能力的其他成年人或者机构教育未成年子女；
（二）通过各种方式与未成年子女及其他监护人和学校联系交流，了解掌握未成年子女的生活、学习和心理状况，定期与未成年子女团聚；
（三）法律、法规规定的其他义务。
-/

/- 父母与未成年子女分居时的具体义务。分居时须落实合格委托，保持与子女、其他监护人和学校的联系，了解生活学习心理状况，并定期团聚。 -/
def separatedParentDuties (qualifiedDelegate childContact guardianContact schoolContact
    knowsSituation regularReunion : Bool) : Bool :=
  qualifiedDelegate && childContact && guardianContact && schoolContact &&
    knowsSituation && regularReunion

theorem separatedParentsNeedReunion (delegate child guardian school situation : Bool) :
    separatedParentDuties delegate child guardian school situation false = false := by
  simp [separatedParentDuties]

example : separatedParentDuties true true true true true true = true := by decide
example : separatedParentDuties true true true true true false = false := by decide

/- 原文
第二十二条　中小学、幼儿园应当定期开展家庭教育指导与交流活动。
中小学、幼儿园应当成立家长委员会、家长学校，向家长提供家庭教育咨询和辅导。
中小学的家长学校每学期应当开展两次以上家庭教育活动。幼儿园的家长学校每学期应当开展三次以上家庭教育活动。
-/

/- 中小学和幼儿园家长学校的每学期家庭教育活动次数。中小学家长学校每学期至少两次，幼儿园家长学校每学期至少三次。 -/
def parentSchoolActivityMinimum (kindergarten : Bool) : Nat :=
  if kindergarten then 3 else 2

def parentSchoolActivityCountMet (kindergarten : Bool) (activities : Nat) : Prop :=
  parentSchoolActivityMinimum kindergarten ≤ activities

theorem threeActivitiesSatisfyBothMinimums (kindergarten : Bool) :
    parentSchoolActivityCountMet kindergarten 3 := by
  cases kindergarten <;> unfold parentSchoolActivityCountMet <;> decide

example : parentSchoolActivityCountMet false 2 := by unfold parentSchoolActivityCountMet; decide
example : ¬ parentSchoolActivityCountMet true 2 := by unfold parentSchoolActivityCountMet; decide

/- 原文
第二十三条　父母或者其他监护人未按照要求参加学校家庭教育活动的，学校应当及时与其联系和沟通。
未成年人在学校有违纪、违法或者其他不良、不当行为的，学校应当及时告知其父母或者其他监护人。无法告知父母或者其他监护人或者告知后仍不履行家庭教育责任的，学校应当向其所在的单位或者村（居）民委员会通报情况。
父母或者其他监护人履行家庭教育职责有困难的，学校应当及时提供家庭教育指导和帮助。
-/

/- 校内出现所列行为后的通报条件。未成年人在学校有违纪、违法或其他不良不当行为，无法告知父母或者其他监护人，或告知后仍不履责的，学校须向相关单位或者村（居）民委员会通报。 -/
def schoolFurtherReportRequired (schoolMisconduct canNotify dutiesAfterNotice : Bool) : Bool :=
  schoolMisconduct && (!canNotify || !dutiesAfterNotice)

theorem guardianPerformancePreventsFurtherReport (schoolMisconduct : Bool) :
    schoolFurtherReportRequired schoolMisconduct true true = false := by
  simp [schoolFurtherReportRequired]

example : schoolFurtherReportRequired true false false = true := by decide
example : schoolFurtherReportRequired true true false = true := by decide
example : schoolFurtherReportRequired true true true = false := by decide
example : schoolFurtherReportRequired false false false = false := by decide

/- 原文
第三十六条　市、区县（自治县）人民政府及有关行政部门可以向社会组织购买家庭教育公共服务。购买家庭教育公共服务可以在同等条件下优先选择社会工作服务机构和志愿服务组织作为承接主体。
-/

/- 购买家庭教育公共服务时的优先选择。在同等条件下，可以优先选择社会工作服务机构或志愿服务组织。 -/
def familyServicePurchasePreference (equalConditions socialWorkAgency volunteerOrganization : Bool) : Bool :=
  equalConditions && (socialWorkAgency || volunteerOrganization)

theorem unequalConditionsExcludePreference (socialWorkAgency volunteerOrganization : Bool) :
    familyServicePurchasePreference false socialWorkAgency volunteerOrganization = false := by
  rfl

example : familyServicePurchasePreference true false true = true := by decide
example : familyServicePurchasePreference true true false = true := by decide
example : familyServicePurchasePreference true false false = false := by decide

end LocalLaw.«重庆市».«重庆市家庭教育促进条例»


/- 《重庆市家庭教育促进条例》
重庆市人民代表大会常务委员会 · 索引公布日 2016-05-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
-/

namespace LocalLaw.«重庆市».«本级».«重庆市家庭教育促进条例».Extra9

/- 原文
第九条　每年5月第三周的星期一为本市家庭教育日。
-/

/- 家庭教育日。每年五月第三周的星期一。周次由适用历法算出后输入。 -/
def familyEducationDay (month week weekdayMondayOne : Nat) : Bool :=
  (month == 5) && (week == 3) && (weekdayMondayOne == 1)
theorem familyEducationDayIff (month week weekdayMondayOne : Nat) :
    familyEducationDay month week weekdayMondayOne = true ↔ month = 5 ∧ week = 3 ∧ weekdayMondayOne = 1 := by
  simp [familyEducationDay, Bool.and_eq_true, and_assoc]
example : familyEducationDay 5 3 1 = true := by decide
example : familyEducationDay 5 3 2 = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市家庭教育促进条例».Extra9
