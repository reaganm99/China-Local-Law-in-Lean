import Std

/- 《三门峡市文明行为促进条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市文明行为促进条例»

/- 原文
第十五条　公民应当参与文明社区建设，自觉遵守下列规定：
（一）不得侵占疏散通道、安全出口、消防通道、无障碍通道，不乱停乱放车辆和堆放杂物，不私搭乱建，不挤占公共区域，不私拉电线为电动车充电；
（二）进行装修装饰作业、娱乐健身等行为应当遵守有关规定，避免干扰周边居民正常生活；
（三）不在室外悬挂、摆放有碍观瞻或者危害公共安全的物品；
（四）不得从建筑物或者其他高空抛掷物品；
（五）法律、法规的其他规定。
-/

/- 第二项。装修装饰、娱乐健身活动须遵守规定并避免干扰周边居民正常生活。 -/
def article15ActivityCompliant (regulatedActivity followsRules disruptsNeighbors : Bool) : Bool :=
  !regulatedActivity || (followsRules && !disruptsNeighbors)

theorem disruptiveRenovationFails (followsRules : Bool) :
    article15ActivityCompliant true followsRules true = false := by
  cases followsRules <;> decide

example : article15ActivityCompliant true true false = true := by decide
example : article15ActivityCompliant true false false = false := by decide

/- 原文
第三十条　市、县（市、区）人民政府应当根据共享交通工具运营企业车辆管理和服务质量，控制其车辆投放总量。城市管理部门、公安机关交通管理部门共同指导共享交通工具停放管理。
共享交通工具运营企业应当按照当地政府规划，科学合理布局车辆停放点，规范用户停车行为，及时清理违规停放、存在安全隐患和不能使用的车辆。
-/

/- 第二款。运营企业须及时清理违规停放、存在安全隐患或不能使用的车辆。 -/
def article30PromptRemovalRequired (sharedVehicle improperlyParked hasSafetyHazard unusable : Bool) : Bool :=
  sharedVehicle && (improperlyParked || hasSafetyHazard || unusable)

theorem unusableVehicleRequiresRemoval (improperlyParked hasSafetyHazard : Bool) :
    article30PromptRemovalRequired true improperlyParked hasSafetyHazard true = true := by
  cases improperlyParked <;> cases hasSafetyHazard <;> decide

example : article30PromptRemovalRequired true true false false = true := by decide
example : article30PromptRemovalRequired true false false false = false := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市文明行为促进条例»


/- 《三门峡市文明行为促进条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市文明行为促进条例».Extra25

/- 原文
第二十五条　鼓励无偿献血，自愿捐献造血干细胞、人体器官（组织）的行为，依法保障捐献者的合法权益。
-/

/- 捐献行为的鼓励及捐献者合法权益保障。本条鼓励无偿献血和自愿捐献造血干细胞、人体器官（组织）的行为，并规定依法保障捐献者的合法权益。 -/
inductive DonationKind where
  | blood
  | hematopoieticStemCells
  | humanOrgansOrTissue

def donationEncouraged : DonationKind → Bool → Bool → Bool
  | .blood, unpaid, _ => unpaid
  | .hematopoieticStemCells, _, voluntary => voluntary
  | .humanOrgansOrTissue, _, voluntary => voluntary

def donationRightProtected (isDonor rightLawful : Bool) : Bool :=
  isDonor && rightLawful

theorem article25_bloodEncouragement (unpaid voluntary : Bool) :
    donationEncouraged .blood unpaid voluntary = unpaid := rfl

theorem article25_voluntaryOrganEncouragement (unpaid voluntary : Bool) :
    donationEncouraged .humanOrgansOrTissue unpaid voluntary = voluntary := rfl

example : donationEncouraged .blood true true = true := rfl
example : donationEncouraged .blood false true = false := rfl
example : donationEncouraged .hematopoieticStemCells true true = true := rfl
example : donationEncouraged .hematopoieticStemCells true false = false := rfl
example : donationRightProtected true true = true := rfl
example : donationRightProtected true false = false := rfl

end LocalLaw.«河南省».«三门峡市».«三门峡市文明行为促进条例».Extra25
