import Std

/-
《北京市中小学生人身伤害事故预防与处理条例》 · 2003年9月5日通过，2021年3月12日修正
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
-/

namespace LocalLaw.«北京市».«学生人身伤害事故»

/- 原文
第十七条　事故发生后，学校应当在二十四小时内将有关情况报告学校所在地的区教育部门；属于重大事故的，应当在二小时内报告区教育部门及有关部门，区教育部门接到报告后，应当在二小时内报告同级人民政府和市教育部门，并及时派人指导、协助事故处理。
-/

-- 只比较报告时限，分别自事故发生和区教育部门收到报告起算；具体接收机关和派员义务见原文。
@[reducible]
def timelySchoolReport (major : Bool) (hoursAfterAccident : Nat) : Prop :=
  hoursAfterAccident ≤ (if major then 2 else 24)

@[reducible]
def timelyDistrictMajorReport (hoursAfterReceipt : Nat) : Prop :=
  hoursAfterReceipt ≤ 2

theorem majorAccidentHasTwoReportingDeadlines (schoolHours districtHours : Nat) :
    (timelySchoolReport true schoolHours ∧ timelyDistrictMajorReport districtHours) ↔
      schoolHours ≤ 2 ∧ districtHours ≤ 2 := Iff.rfl

example : timelySchoolReport false 24 := by decide
example : ¬ timelySchoolReport false 25 := by decide
example : timelySchoolReport true 2 ∧ timelyDistrictMajorReport 2 := by decide
example : ¬ timelySchoolReport true 3 := by decide
example : ¬ timelyDistrictMajorReport 3 := by decide

/- 原文
第十九条　对事故的处理，当事人可以通过协商方式解决，也可以按照自愿的原则，书面请求学校所在地的区教育部门协调。经协调，当事人对事故处理达成一致意见的，应当签订事故处理协议。区教育部门自接到请求之日起超过六十日，经协调仍不能达成一致意见的，可以终止协调。

当事人不愿协商、协调，或者经协商、协调不能达成一致意见的，可以依法向人民法院提起诉讼。
-/

-- 限于应书面请求已进行的区教育部门协调；天数以接到请求之日为起算点。
@[reducible]
def mayEndCoordination (daysElapsed : Nat) (agreementReached : Bool) : Prop :=
  60 < daysElapsed ∧ agreementReached = false

theorem sixtiethDayDoesNotPermitTermination (agreementReached : Bool) :
    ¬ mayEndCoordination 60 agreementReached := by
  simp [mayEndCoordination]

example : mayEndCoordination 61 false := by decide
example : ¬ mayEndCoordination 60 false := by decide
example : ¬ mayEndCoordination 61 true := by decide

/- 原文
第二十三条　学校可以本着自愿原则，根据其条件和实际情况，对非因学校责任受到伤害的学生提供帮助。
-/

-- 只判断本条自愿帮助的适用范围；自身条件和实际情况由学校评估。
@[reducible]
def mayOfferVoluntaryAid (schoolResponsible schoolVolunteers conditionsAllow : Bool) : Prop :=
  schoolResponsible = false ∧ schoolVolunteers = true ∧ conditionsAllow = true

theorem schoolResponsibilityExcludesVoluntaryAidRule (schoolVolunteers conditionsAllow : Bool) :
    ¬ mayOfferVoluntaryAid true schoolVolunteers conditionsAllow := by
  simp [mayOfferVoluntaryAid]

example : mayOfferVoluntaryAid false true true := by decide
example : ¬ mayOfferVoluntaryAid false false true := by decide
example : ¬ mayOfferVoluntaryAid false true false := by decide

end LocalLaw.«北京市».«学生人身伤害事故»
