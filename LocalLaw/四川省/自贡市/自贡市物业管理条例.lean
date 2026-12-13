import Std

/- 《自贡市物业管理条例》
自贡市人民代表大会常务委员会 · 索引公布日 2024-10-14，施行日 2024-10-14
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
-/

namespace LocalLaw.«四川省».«自贡市».«自贡市物业管理条例»

/- 原文
第十三条　不动产登记簿记载的房屋所有权人为业主。业主在物业管理活动中，根据法律法规规定、管理规约和物业服务合同约定，享有业主权利，承担业主义务。尚未依法办理房屋所有权登记，但是符合法律法规规定的，在物业管理活动中享有业主权利，承担业主义务。
-/

/- 业主权利义务。登记簿记载的房屋所有权人，以及尚未依法登记但符合法律法规规定的人，享有业主权利并承担业主义务。 -/
def hasOwnerRightsDuties (registeredOwner notYetRegistered legallyQualifies : Bool) : Bool :=
  registeredOwner || (notYetRegistered && legallyQualifies)

theorem noOwnerRightsDutiesWithoutQualifyingBasis (notYetRegistered : Bool) :
    hasOwnerRightsDuties false notYetRegistered false = false := by
  cases notYetRegistered <;> decide

example : hasOwnerRightsDuties false true true = true := by decide
example : hasOwnerRightsDuties false true false = false := by decide

/- 原文
第四十八条　本条例中下列用语的含义：
（一）共用部位，是指房屋主体承重结构部位（包括基础、内外承重墙体、柱、梁、楼板、屋顶等）、户外墙面、门厅、管道及电梯等设施设备井、楼梯间、架空层、走廊通道等；
（二）共用设施设备，是指物业服务区域内建设费用已分摊进入房屋销售价格的共用上下水管道、落水管、水箱、加压水泵、电梯、天线、照明、锅炉、消防设施、绿地、道路、路灯、渠、池、湖、井、露天广场、非经营性车场车库、公益性文体器械与场所及其使用的房屋等。
-/

/- 共用设施设备列举中的电梯。物业服务区域内的共用电梯，建设费用已分摊进入房屋销售价格的，属共用设施设备。 -/
def elevatorIsSharedEquipment (inServiceArea shared costIncludedInSalePrice : Bool) : Bool :=
  inServiceArea && shared && costIncludedInSalePrice

theorem unallocatedElevatorFailsListedCriteria (inServiceArea shared : Bool) :
    elevatorIsSharedEquipment inServiceArea shared false = false := by
  cases inServiceArea <;> cases shared <;> decide

example : elevatorIsSharedEquipment true true true = true := by decide
example : elevatorIsSharedEquipment true true false = false := by decide

end LocalLaw.«四川省».«自贡市».«自贡市物业管理条例»
