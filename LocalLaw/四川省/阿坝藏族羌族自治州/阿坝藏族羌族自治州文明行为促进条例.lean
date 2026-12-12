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
