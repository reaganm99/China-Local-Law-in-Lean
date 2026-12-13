import Std

/- 《福州市住宅专项维修资金管理办法》
福州市人民代表大会常务委员会 · 索引公布日 2025-08-05，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
-/

namespace LocalLaw.«福建省».«福州市».«福州市住宅专项维修资金管理办法»

/- 原文
第四十一条　本办法所称住宅共用部位，是指根据法律、法规和房屋买卖合同，由单幢住宅内业主或者单幢住宅内业主以及与之结构相连的非住宅业主共用的部位，一般包括：住宅的基础、承重墙体、柱、梁、楼板、屋顶以及户外的墙面、门厅、楼梯间、走廊通道、通风采光井等。
本办法所称住宅共用设施设备，是指根据法律、法规和房屋买卖合同，由住宅业主或者住宅业主以及有关非住宅业主共用的附属设施设备，一般包括：电梯、天线、公共照明设施、消防设施、人民防空设施、绿地、道路、沟渠、池、污水井、共用车位、公益性文体设施和共用设施设备使用的建筑物、构筑物等。
-/

/- 共用部位与设施定义。法律法规及合同确定由住宅业主或有关非住宅业主共用的部位及附属设施依法纳入 -/
def housingCommonAreasAndEquipment (commonUseBasedOnLawOrContract residentialOwners structuralOrPublicArea singleOrConnectedStructure sharedAncillaryEquipment : Bool) : Bool :=
  commonUseBasedOnLawOrContract && residentialOwners && ((structuralOrPublicArea && singleOrConnectedStructure) || sharedAncillaryEquipment)

theorem housingCommonAreasAndEquipmentBoundary :
    housingCommonAreasAndEquipment true true true true true = true ∧ housingCommonAreasAndEquipment true false true true true = false := by decide

example : housingCommonAreasAndEquipment true true true true true = true := by decide
example : housingCommonAreasAndEquipment true false true true true = false := by decide

end LocalLaw.«福建省».«福州市».«福州市住宅专项维修资金管理办法»
