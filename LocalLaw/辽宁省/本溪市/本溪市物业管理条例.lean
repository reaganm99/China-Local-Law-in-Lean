import Std

/- 《本溪市物业管理条例》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612859090b1868
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市物业管理条例»

/- 原文
第三条　本条例所称物业管理，是指建设单位通过选聘物业服务企业，签订书面合同，进行前期物业管理；业主通过选聘物业服务企业或其他管理人，按照物业服务合同的约定，或者通过自助式物业管理、简单式物业管理等自主管理方式，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
-/

/- 建设单位的前期物业管理。选聘物业服务企业及签订书面合同为本款列出的前期物业管理方式 -/
def developerInitialManagement (companySelected writtenContract : Bool) : Bool :=
  companySelected && writtenContract
theorem selection_without_written_contract_insufficient : developerInitialManagement true false = false := rfl
example : developerInitialManagement true true = true := by decide
example : developerInitialManagement true false = false := by decide

/- 原文
第四十七条　占用物业管理区域内公共部位或者其他场地设置车位的，其车位设置、管理、收费等事项由业主委员会根据业主大会的决定组织实施并向业主公示。场地使用费属于全体业主共有，但物业服务合同另有约定的除外。
在物业管理区域内停放车辆，应当服从物业服务企业管理人员的管理。不得占用消防通道、疏散通道和影响其他车辆和行人的正常通行。
违反前款规定的，由公安机关协助市物业行政主管部门予以查处。
-/

/- 场地使用费归属。本条车位场地使用费在合同没有另约时归全体业主共有 -/
def commonParkingSiteFee (coveredSite contractProvidesOtherwise : Bool) : Bool :=
  coveredSite && !contractProvidesOtherwise
theorem site_fee_common_without_contract_exception : commonParkingSiteFee true false = true := rfl
example : commonParkingSiteFee true false = true := by decide
example : commonParkingSiteFee true true = false := by decide

/- 原文
第五十三条　业主可以在管理规约中约定，物业共用部位、共用设施设备保修期满
或者属专项维修资金使用范围内的物业，发生下列情况时，物业服务企业应当配合业主委员会或业主先行组织维修、更新或者采取应急防范措施，所需费用经市、自治县物业行政主管部门核定后在专项维修资金中予以支付：
（一）屋面防水损坏造成渗漏的；
（二）电梯、消防、安防等共用设施设备存在严重安全隐患的；
（三）楼体外墙墙面有脱落危险，危及人身安全的；
（四）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍，危及人身财产安全的；
（五）其他危及公共安全和物业使用功能的紧急情况。
-/

/- 屋面渗漏维修费用支付。管理规约有约定且发生屋面防水损坏渗漏时，满足保修期满或资金范围条件并经主管部门核定，则从专项资金支付 -/
def roofRepairFundPayment (managementCovenant warrantyExpired inFundScope waterproofingLeak authorityVerified : Bool) : Bool :=
  managementCovenant && (warrantyExpired || inFundScope) && waterproofingLeak && authorityVerified
theorem expired_warranty_supports_verified_roof_repair_payment : roofRepairFundPayment true true false true true = true := rfl
example : roofRepairFundPayment true false true true true = true := by decide
example : roofRepairFundPayment true true false true false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市物业管理条例»
