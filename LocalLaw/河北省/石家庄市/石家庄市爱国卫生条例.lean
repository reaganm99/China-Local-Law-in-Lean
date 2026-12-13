import Std

/- 《石家庄市爱国卫生条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2022-04-02，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市爱国卫生条例»

/- 原文
第四条　市、县(市、区)人民政府应当加强对爱国卫生工作的领导,将爱国卫生工作纳入国民经济和社会发展规划,建立爱国卫生工作考核评价制度,健全与城乡发展水平和规模相适应的爱国卫生工作机构、人员和经费保障机制,经费列入本级财政预算。
-/

/- 市、县（市、区）政府的爱国卫生保障。将爱国卫生纳入发展规划，建立考评制度，并将保障经费列入本级财政预算 -/
def planningDutiesMet (inDevelopmentPlan evaluationSystem budgetedAtOwnLevel : Bool) : Bool :=
  inDevelopmentPlan && evaluationSystem && budgetedAtOwnLevel

theorem budgetOmissionFailsPlanningDuties :
    planningDutiesMet true true false = false := by decide

example : planningDutiesMet true true true = true := by decide
example : planningDutiesMet true false true = false := by decide

/- 原文
第七条　公民有享受良好公共环境卫生、免于健康危害的权利,有接受爱国卫生教育、参加爱国卫生活动、自觉维护公共环境卫生的义务。
任何单位和个人对违反爱国卫生工作的行为,有权予以制止或者举报。有关行政主管部门应当公开举报、投诉受理方式,及时受理并处理举报、投诉事宜。
-/

/- 有关行政主管部门对举报、投诉的义务。公开受理方式，并及时受理和处理举报、投诉 -/
def complaintDutiesMet (channelsPublished timelyAcceptance timelyHandling : Bool) : Bool :=
  channelsPublished && timelyAcceptance && timelyHandling

theorem complaintDutiesRequireAllSteps (channelsPublished timelyAcceptance timelyHandling : Bool) :
    complaintDutiesMet channelsPublished timelyAcceptance timelyHandling = true ↔
      channelsPublished = true ∧ timelyAcceptance = true ∧ timelyHandling = true := by
  cases channelsPublished <;> cases timelyAcceptance <;> cases timelyHandling <;> decide

example : complaintDutiesMet true true true = true := by decide
example : complaintDutiesMet true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市爱国卫生条例»
