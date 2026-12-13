import Std

/- 《本溪市文明行为促进条例》
本溪市人民代表大会常务委员会 · 索引公布日 2021-10-15，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市文明行为促进条例»

/- 原文
第十七条　车站、医疗机构、大型商场、娱乐场所等公共场所，应当逐步设置独立的母婴室和方便残疾人、儿童及行动不便者使用的厕位以及亲子共用厕位。
-/

/- 公共场所设施的逐步设置。记录独立母婴室、便利用厕厕位和亲子共用厕位的设置目标 -/
def publicFacilityTargetMet (independentNursingRoom accessibleToilet familyToilet : Bool) :
    Bool :=
  independentNursingRoom && accessibleToilet && familyToilet

theorem facilityTargetRequiresFamilyToilet (nursing accessible : Bool) :
    publicFacilityTargetMet nursing accessible false = false := by
  cases nursing <;> cases accessible <;> rfl

example : publicFacilityTargetMet true true true = true := by decide
example : publicFacilityTargetMet true false true = false := by decide

/- 原文
第二十八条　单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、举报，对相关部门、单位不履行工作职责的情况予以投诉、反映。
鼓励对不文明行为进行劝阻、举报。执法部门应当及时受理举报，依法查处违法行为，并将处理结果告知举报人。
5.  法律责任
-/

/- 第二款举报处理。刻画已查明违法的举报案件及时受理、依法查处和结果告知三项要求 -/
def completeReportHandling (promptAcceptance lawfulDisposition reporterNotified : Bool) :
    Bool :=
  promptAcceptance && lawfulDisposition && reporterNotified

theorem reportHandlingRequiresNotice (notified : Bool) :
    completeReportHandling true true notified = notified := rfl

example : completeReportHandling true true true = true := by decide
example : completeReportHandling true true false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市文明行为促进条例»
