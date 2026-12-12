import Std

/- 《宁夏回族自治区全民阅读促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区全民阅读促进条例»

/- 原文
第十一条　公共图书馆应当通过开展公益性讲座、阅读指导、读书交流、演讲诵读、图书互换共享等活动，推广全民阅读。
全民阅读公共服务设施管理单位应当向社会公布其服务项目、开放时间等，并按照国家和自治区有关规定，向公众免费开放。鼓励全民阅读公共服务设施在法定节假日、公休日期间适当延长开放时间，保障公众的阅读需求。
-/

/- 全民阅读公共服务设施的管理单位。向社会公布服务项目和开放时间，并按有关规定免费向公众开放。 -/
def readingFacilityAccess (servicesPublished hoursPublished freeAccess : Bool) : Bool :=
  servicesPublished && hoursPublished && freeAccess

theorem freeAccessRequiredDespiteDisclosure (freeAccess : Bool) :
    readingFacilityAccess true true freeAccess = freeAccess := rfl

example : readingFacilityAccess true true true = true := by decide
example : readingFacilityAccess true true false = false := by decide
example : readingFacilityAccess true false true = false := by decide

/- 原文
第二十九条　任何单位和个人不得侵占、损坏或者擅自拆除全民阅读公共服务设施，不得擅自改变全民阅读公共服务设施的功能和用途。
因城乡建设确需拆除全民阅读公共服务设施或者改变其功能、用途的，应当不低于原有的规模和标准重建、改建。
-/

/- 城乡建设确需拆除全民阅读公共服务设施或者改变其功能、用途时的重建、改建要求。重建或改建的规模和标准分别不得低于原有水平。模型以自然数表示可比较的规模与标准等级。 -/
def readingFacilityReplacement
    (originalSize originalStandard replacementSize replacementStandard : Nat) : Prop :=
  originalSize ≤ replacementSize ∧ originalStandard ≤ replacementStandard

theorem replacementMustMeetBothMinimums
    (originalSize originalStandard replacementSize replacementStandard : Nat)
    (belowMinimum : replacementSize < originalSize ∨ replacementStandard < originalStandard) :
    ¬ readingFacilityReplacement originalSize originalStandard replacementSize replacementStandard := by
  intro meets
  rcases belowMinimum with size | standard
  · exact (Nat.not_lt_of_ge meets.1) size
  · exact (Nat.not_lt_of_ge meets.2) standard

example : readingFacilityReplacement 100 3 100 4 := by
  unfold readingFacilityReplacement
  decide
example : ¬ readingFacilityReplacement 100 3 200 2 := by
  unfold readingFacilityReplacement
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区全民阅读促进条例»
