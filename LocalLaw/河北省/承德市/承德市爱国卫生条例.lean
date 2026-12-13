import Std

/- 《承德市爱国卫生条例》
承德市人民代表大会常务委员会 · 索引公布日 2023-12-13，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
-/

namespace LocalLaw.«河北省».«承德市».«承德市爱国卫生条例»

/- 原文
第七条　公民有享受良好公共环境卫生、免于健康危害的权利，有接受爱国卫生教育、参加爱国卫生活动、自觉维护公共环境卫生的义务。
任何单位和个人对违反爱国卫生工作的行为，有权予以制止或者举报。有关行政主管部门应当公开投诉举报电话及投诉受理方式，及时受理和处理投诉举报。
-/

/- 第二款制止、举报与受理。任何单位和个人可制止或者举报违反爱国卫生工作的行为；有关行政主管部门应当公开投诉举报电话和受理方式，及时受理并处理投诉举报。 -/
def Article7PublicationMet (hotlinePublished channelsPublished : Bool) : Bool :=
  hotlinePublished && channelsPublished

def Article7AuthorityDuties
    (hotlinePublished channelsPublished complaintOrReport receivedPromptly
      handledPromptly : Prop) : Prop :=
  hotlinePublished ∧ channelsPublished ∧
    (complaintOrReport → receivedPromptly ∧ handledPromptly)

theorem hotlineAloneDoesNotSatisfyPublication :
    Article7PublicationMet true false = false := by decide

example : Article7PublicationMet true true = true := by decide
example : Article7PublicationMet false true = false := by decide

/- 原文
第二十四条　爱卫会对不履行爱国卫生义务或者在检查评比中弄虚作假的单位和个人，给予通报批评；情节严重的，建议有关部门或者报告同级人民政府对其直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 通报批评及严重情节的处理建议。不履行爱国卫生义务或者在检查评比中弄虚作假的，爱卫会给予通报批评；情节严重的，爱卫会建议有关部门或者报告同级人民政府依法给予相应责任人员处分。 -/
def Article24PublicCriticism (dutyUnfulfilled assessmentFraud : Bool) : Bool :=
  dutyUnfulfilled || assessmentFraud

def Article24RecommendOrReport
    (dutyUnfulfilled assessmentFraud serious : Bool) : Bool :=
  Article24PublicCriticism dutyUnfulfilled assessmentFraud && serious

theorem seriousAssessmentFraudTriggersReferral :
    Article24RecommendOrReport false true true = true := by decide

example : Article24RecommendOrReport true false true = true := by decide
example : Article24RecommendOrReport false true false = false := by decide

end LocalLaw.«河北省».«承德市».«承德市爱国卫生条例»
