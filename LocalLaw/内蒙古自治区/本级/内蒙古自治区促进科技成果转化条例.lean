import Std

/- 《内蒙古自治区促进科技成果转化条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2018-12-06，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区促进科技成果转化条例»

/- 原文
第二十三条　鼓励研究开发机构、高等院校、企业与社会共享大型科学仪器设施、实验室、科技文献等科技资源，为科技成果转化活动提供服务。
以财政资金全额或者部分出资购买、建设的大型设备以及科研重大基础设施，设备、设施管理单位应当依法向社会提供共享服务。
-/

/- 财政出资设施的共享义务。大型设备、科研重大基础设施以财政资金全额或部分出资购买、建设时，管理单位应依法提供共享服务。 -/
def mandatoryPublicSharing
    (largeEquipment majorResearchFacility purchasedOrBuilt fullPublic partialPublic : Bool) :
    Bool :=
  (largeEquipment || majorResearchFacility) && purchasedOrBuilt && (fullPublic || partialPublic)

theorem partial_public_funding_triggers_sharing
    (largeEquipment majorResearchFacility : Bool) :
    mandatoryPublicSharing largeEquipment majorResearchFacility true false true =
      (largeEquipment || majorResearchFacility) := by
  cases largeEquipment <;> cases majorResearchFacility <;> rfl

example : mandatoryPublicSharing false true true false true = true := by decide
example : mandatoryPublicSharing true false true false false = false := by decide

/- 原文
第三十三条　研究开发机构、高等院校等事业单位在科技成果转化过程中，可以奖励科技成果完成人一定比例的科技成果权属份额，取得科技成果权属份额的科技成果完成人不再参与该项科技成果转化后单位所获收益的分配。科技成果完成人要求按照第三十二条第一款第一、二、三项规定获取奖励的除外。
-/

/- 以权属份额奖励后的收益分配。已获得科技成果权属份额的完成人原则上不参与单位收益分配，要求按第三十二条第一款前三项奖励的情形除外。 -/
def distributionExcluded
    (hasOwnershipShare requestsFirst requestsSecond requestsThird : Bool) : Bool :=
  hasOwnershipShare && !(requestsFirst || requestsSecond || requestsThird)

theorem reward_request_exception (hasOwnershipShare requestsFirst requestsSecond : Bool) :
    distributionExcluded hasOwnershipShare requestsFirst requestsSecond true = false := by
  cases hasOwnershipShare <;> cases requestsFirst <;> cases requestsSecond <;> rfl

example : distributionExcluded true false false false = true := by decide
example : distributionExcluded true false true false = false := by decide
example : distributionExcluded false false false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区促进科技成果转化条例»
