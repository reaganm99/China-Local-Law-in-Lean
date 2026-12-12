import Std

/- 《江苏省职业教育校企合作促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2019-03-29，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
-/

namespace LocalLaw.«江苏省».«本级».«江苏省职业教育校企合作促进条例»

/- 原文
第二十九条　公办学校在核定岗位总量内，可以按照有关规定自主招聘符合教育教学要求的合作企业的经营管理人员、专业技术人员和高技能人才。
从企业招聘的学校专职教师可以按照有关规定申请职称同级转评，从非教师系列职称转评为教师系列职称。
中等职业学校可以先行聘用特殊紧缺岗位的专业课教师，被聘用人员应当在聘用之日起三年内取得相应教师资格。
-/

/- 公办学校自主招聘。公办学校在核定岗位总量内，按规定自主招聘符合教育教学要求的合作企业经营管理人员、专业技术人员和高技能人才。 -/
def mayRecruitFromPartner
    (publicSchool withinPostQuota followsRules meetsTeachingRequirements fromPartner
      eligiblePersonnel : Bool) : Bool :=
  publicSchool && withinPostQuota && followsRules && meetsTeachingRequirements &&
    fromPartner && eligiblePersonnel

theorem recruitmentRequiresAvailablePost
    (publicSchool followsRules meetsTeachingRequirements fromPartner eligiblePersonnel : Bool) :
    mayRecruitFromPartner publicSchool false followsRules meetsTeachingRequirements
      fromPartner eligiblePersonnel = false := by
  cases publicSchool <;> rfl

example : mayRecruitFromPartner true true true true true true = true := by decide
example : mayRecruitFromPartner true false true true true true = false := by decide
example : mayRecruitFromPartner true true true true false true = false := by decide

/- 原文
第三十二条　学校教师、专业技术人员在履行好岗位职责、完成本职工作的前提下，经所在学校同意，可以按照合作协议约定或者有关规定，在企业或者其他高校、科研机构、社会组织兼职，并直接取得合法报酬。
-/

/- 学校人员兼职及报酬。学校教师和专业技术人员须履行岗位职责、完成本职工作并取得学校同意，方可依协议或有关规定在条文所列单位兼职并直接取得合法报酬。 -/
def mayTakePaidOutsideWork
    (eligibleStaff performedDuties completedRegularWork schoolConsents
      underAgreement underRules eligibleHost lawfulPay : Bool) : Bool :=
  eligibleStaff && performedDuties && completedRegularWork && schoolConsents &&
    (underAgreement || underRules) && eligibleHost && lawfulPay

theorem paidOutsideWorkRequiresSchoolConsent
    (underAgreement underRules eligibleHost lawfulPay : Bool) :
    mayTakePaidOutsideWork true true true false underAgreement underRules
      eligibleHost lawfulPay = false := by rfl

example : mayTakePaidOutsideWork true true true true false true true true = true := by decide
example : mayTakePaidOutsideWork true true true false true false true true = false := by decide
example : mayTakePaidOutsideWork true true true true false false true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省职业教育校企合作促进条例»
