import Std

/- 《徐州市基础教育促进条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-04-01，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市基础教育促进条例»

/- 原文
第十一条　中小学（幼儿园）应当按照标准配齐实验室，音乐、体育、美术等学科功能教室，创客空间以及室内室外学生活动场馆等教育教学设施。接收残疾儿童、少年的中小学（幼儿园）应当按照标准配备融合教育资源教室。
中小学应当加强智慧校园建设，完善智慧教学设施，建设面向中小学师生的网络学习空间。
中小学（幼儿园）教室应当配备空调、多媒体设备、环保课桌椅和符合省教室照明技术规范的照明系统。
-/

/- 第十一条第一款，中小学和幼儿园的教育教学设施。应按标准配齐一般教育教学设施。接收残疾儿童、少年的，还应按标准配备融合教育资源教室。 -/
def teachingFacilitiesComply
    (standardFacilities receivesChildrenWithDisabilities standardResourceRoom : Bool) : Bool :=
  standardFacilities && (!receivesChildrenWithDisabilities || standardResourceRoom)

theorem receivingStudentsRequiresResourceRoom (standardResourceRoom : Bool) :
    teachingFacilitiesComply true true standardResourceRoom = standardResourceRoom := by
  cases standardResourceRoom <;> rfl

example : teachingFacilitiesComply true false false = true := rfl
example : teachingFacilitiesComply true true false = false := rfl
example : teachingFacilitiesComply false true true = false := rfl

/- 原文
第四十四条　市、县（市）、区人民代表大会常务委员会应当加强对基础教育促进工作的监督，每一届至少听取审议一次人民政府关于基础教育促进工作的专项报告，或者开展一次教育法律法规和本条例实施情况的检查。
-/

/- 第四十四条，本级人大常委会每届监督活动的最低次数。每一届至少听取审议一次专项报告，或者至少开展一次实施情况检查。 -/
def termOversightComplies (reportsHeardAndReviewed implementationInspections : Nat) : Prop :=
  1 ≤ reportsHeardAndReviewed ∨ 1 ≤ implementationInspections

theorem termOversightFailsExactlyWhenNeitherOccurs (reportsHeardAndReviewed implementationInspections : Nat) :
    ¬ termOversightComplies reportsHeardAndReviewed implementationInspections ↔
      reportsHeardAndReviewed = 0 ∧ implementationInspections = 0 := by
  unfold termOversightComplies
  omega

example : termOversightComplies 1 0 := by unfold termOversightComplies; decide
example : termOversightComplies 0 1 := by unfold termOversightComplies; decide
example : ¬ termOversightComplies 0 0 := by unfold termOversightComplies; decide

end LocalLaw.«江苏省».«徐州市».«徐州市基础教育促进条例»
