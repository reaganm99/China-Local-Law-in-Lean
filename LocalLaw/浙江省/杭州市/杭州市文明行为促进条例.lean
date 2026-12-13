import Std

/- 《杭州市文明行为促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2021-06-04，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市文明行为促进条例»

/- 原文
第十条　公民旅游观光时应当尊重当地风俗习惯，保护生态环境，保持环境卫生，不损坏花草树木，爱护文物古迹，爱护公共设施，不随意刻划，与他人友善相处。
旅游经营者应当在旅游合同中规定文明旅游的具体内容，鼓励、倡导、规范旅游者的文明行为。
-/

/- 第二款旅游经营者合同义务。旅游经营者向旅游者订立旅游合同时，应在合同中规定文明旅游的具体内容 -/
def civilizedTourismContractViolation
    (isTourOperator isTourContract specifiesCivilizedTourismContent : Bool) : Bool :=
  isTourOperator && isTourContract && !specifiesCivilizedTourismContent

theorem genericAppealDoesNotSatisfyContractDuty :
    civilizedTourismContractViolation true true false = true := rfl

example : civilizedTourismContractViolation true true true = false := rfl
example : civilizedTourismContractViolation false true false = false := rfl
example : civilizedTourismContractViolation true false false = false := rfl

/- 原文
第三十八条　本市建立文明行为记录档案，对受到县级以上人民政府表彰的个人文明行为予以记录，但是受表彰人员自愿放弃的除外。
本市建立公共信用信息平台，制定统一的信用信息采集和分类管理标准，实现信用信息的数据共享。
检查与监督
-/

/- 第一款受表彰行为记录及例外。对县级以上人民政府表彰的个人文明行为予以记录，受表彰人员自愿放弃的除外 -/
def commendationRecordRequired
    (isIndividualCivilizedConduct commendedByCountyLevelOrHigherGovernment
      voluntarilyWaived : Bool) : Bool :=
  isIndividualCivilizedConduct && commendedByCountyLevelOrHigherGovernment &&
    !voluntarilyWaived

theorem voluntaryWaiverOverridesCommendation
    (personal official : Bool) :
    commendationRecordRequired personal official true = false := by
  simp [commendationRecordRequired]

example : commendationRecordRequired true true false = true := rfl
example : commendationRecordRequired true false false = false := rfl
example : commendationRecordRequired true true true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市文明行为促进条例»


/- 《杭州市文明行为促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2021-06-04，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市文明行为促进条例».Extra19

/- 原文
第十九条　鼓励无偿献血和自愿捐献造血干细胞、遗体及遗体器官。
对无偿献血的个人，本人及其亲属可以在血液使用方面，依法获得优先、优惠待遇。
-/

/- 无偿献血者本人和亲属的用血优待。无偿献血者本人及亲属依法获得用血优先优惠 -/
def unpaidBloodDonorPriority (unpaidDonation donor donorRelative bloodUse statutoryConditions : Bool) : Bool :=
  unpaidDonation && (donor || donorRelative) && bloodUse && statutoryConditions

theorem unpaidBloodDonorPriorityBoundary :
    unpaidBloodDonorPriority true true true true true = true ∧ unpaidBloodDonorPriority true true true true false = false := by decide

example : unpaidBloodDonorPriority true true true true true = true := by decide
example : unpaidBloodDonorPriority true true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市文明行为促进条例».Extra19
