import Std

/- 《普洱市文明行为促进条例》
普洱市人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
-/

namespace LocalLaw.«云南省».«普洱市».«普洱市文明行为促进条例»

/- 原文
第十三条　公民应当维护社区文明，自觉遵守下列行为规范：
（一）合理使用公共区域，不私搭乱建，不在建筑物的阳台外、窗外、屋顶、外走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全的物品，不在公共绿地、楼道和楼顶等公共空间饲养动物、种植农作物；
（二）爱护共用设施设备，不在绿地、他人车位和车库门口停车，不妨碍物业管理区域内道路通行；
（三）饲养宠物，按照规定进行检疫免疫，保持环境卫生，不干扰他人生活；出户遛犬用束犬链（绳）牵领，主动避让他人，及时清理犬只粪便；
（四）装修房屋，室内使用电器、乐器或者进行其他娱乐、体育锻炼等活动，不干扰他人正常工作、学习和生活；
（五）其他社区文明行为规范。
-/

/- 社区公共空间、共用设施、停车、养宠卫生与遛犬及室内活动。列出所建模情形下的禁止行为。宠物检疫免疫及第五项外部规范留在模型之外。 -/
inductive CommunityConduct where
  | unauthorizedConstruction | disruptiveOrDangerousExteriorStorage
  | keepingAnimalsInCommonSpace | growingCropsInCommonSpace
  | damagingSharedFacilities | parkingOnGreenSpace | parkingInOthersSpace
  | parkingAtGarageEntrance | blockingPropertyRoad | unsanitaryPetKeeping
  | petDisturbance | walkingDogWithoutLeash | failingToYieldWhileWalkingDog
  | leavingDogWaste | disruptiveIndoorActivity | ordinaryUse

def violatesCommunityRule : CommunityConduct → Bool
  | .ordinaryUse => false
  | _ => true

theorem unleashedWalkViolates :
    violatesCommunityRule .walkingDogWithoutLeash = true := rfl

example : violatesCommunityRule .blockingPropertyRoad = true := rfl
example : violatesCommunityRule .ordinaryUse = false := rfl

/- 原文
第十七条　公民应当增强生态保护和公共卫生安全意识，移风易俗，革除滥食野生动物陋习，不购买、食用法律、法规规定的禁止交易、食用的野生动物。
-/

/- 依法禁止交易或食用野生动物的购买与食用。以法律法规已给出的禁交易、禁食用状态作为外部参数，按行为类别判断。 -/
inductive WildlifeConduct where
  | purchase | consumption

def violatesWildlifeRestriction (tradeProhibited consumptionProhibited : Bool) :
    WildlifeConduct → Bool
  | .purchase => tradeProhibited
  | .consumption => consumptionProhibited

theorem purchaseOfTradeProhibitedWildlife (consumptionProhibited : Bool) :
    violatesWildlifeRestriction true consumptionProhibited .purchase = true := rfl

example : violatesWildlifeRestriction false true .consumption = true := rfl
example : violatesWildlifeRestriction false true .purchase = false := rfl

end LocalLaw.«云南省».«普洱市».«普洱市文明行为促进条例»
