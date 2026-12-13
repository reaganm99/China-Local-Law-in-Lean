import Std

/- 《阿坝藏族羌族自治州文明行为促进条例》
阿坝藏族羌族自治州人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州文明行为促进条例»

/- 原文
第十八条　自治州、县（市）人民政府有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为。对举报人、投诉人的身份信息等应当予以保密。
任何单位和个人有权举报、投诉不文明行为和不履行文明行为促进工作职责的单位及工作人员。
-/

/- 有关部门的投诉举报受理与保密。把受理、查处、身份信息保密作为并列条件 -/
def complaintHandling (accepted investigated confidential : Bool) : Bool :=
  accepted && investigated && confidential

theorem complaintHandlingRequiresConfidentiality :
    complaintHandling true true false = false := rfl

example : complaintHandling true true true = true := rfl
example : complaintHandling true false true = false := rfl

/- 原文
第二十七条　互联网租赁车辆运营者应当有序投放车辆，科学调度车辆，采用电子围栏等技术手段引导车辆租赁人规范停放车辆，及时清理违规停放、存在安全隐患和不能使用的车辆，维护车辆干净整洁。
-/

/- 互联网租赁车辆的及时清理。任一列举情形触发清理 -/
def rentalVehicleNeedsCleanup (improperlyParked hasSafetyHazard unusable : Bool) : Bool :=
  improperlyParked || hasSafetyHazard || unusable

theorem unusableRentalVehicleNeedsCleanup (improperlyParked hasSafetyHazard : Bool) :
    rentalVehicleNeedsCleanup improperlyParked hasSafetyHazard true = true := by
  cases improperlyParked <;> cases hasSafetyHazard <;> rfl

example : rentalVehicleNeedsCleanup false true false = true := rfl
example : rentalVehicleNeedsCleanup false false false = false := rfl

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州文明行为促进条例»


/- 《阿坝藏族羌族自治州文明行为促进条例》
阿坝藏族羌族自治州人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州文明行为促进条例».Extra24

/- 原文
第二十四条　在宠物饲养方面，重点治理下列行为：
（一）不按规定办证、领取宠物牌、注射疫苗；
（二）携宠物乘坐电梯或者出入人员密集场所，不为宠物配戴嘴套、不将宠物装入宠物袋或宠物笼；
（三）携带宠物出户，不使用牵引绳牵引，不主动避让路人，不及时清除宠物粪便；
（四）宠物鸣叫影响他人正常工作和休息；
（五）饲养犬只，在道路旁、村庄内不采用束犬链拴养，伤害他人及干扰他人生产生活；
（六）遗弃饲养的宠物；
（七）其他不按规定饲养宠物的不文明行为。
-/

/- 宠物饲养重点治理行为。无证无牌、携宠出户不牵引或不清理粪便、鸣叫扰民或遗弃等为重点治理行为 -/
def petCivilityEnforcementFocus (petKeeping missingRequiredRegistrationOrTag outdoorLeashOrWasteBreach disturbingNoise abandonment : Bool) : Bool :=
  petKeeping && (missingRequiredRegistrationOrTag || outdoorLeashOrWasteBreach || disturbingNoise || abandonment)

theorem petCivilityEnforcementFocusBoundary :
    petCivilityEnforcementFocus true true true true true = true ∧ petCivilityEnforcementFocus false true true true true = false := by decide

example : petCivilityEnforcementFocus true true true true true = true := by decide
example : petCivilityEnforcementFocus false true true true true = false := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州文明行为促进条例».Extra24
