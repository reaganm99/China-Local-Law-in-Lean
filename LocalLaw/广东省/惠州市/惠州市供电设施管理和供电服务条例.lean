import Std

/- 《惠州市供电设施管理和供电服务条例》
惠州市人民代表大会常务委员会 · 索引公布日 2025-01-22，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市供电设施管理和供电服务条例»

/- 原文
第八条　电力行政主管部门、发展改革、工业和信息化、自然资源、住房和城乡建设等部门与供电企业共享工程建设项目等信息。供电企业提前获取用电需求，前置开展电网管廊建设、网架完善、线路迁改、开关房（站）布点、临电及永电接入点配置等工作，提高核心区域和重要用户的相关线路、变电站建设标准，加快配电网改造和智慧升级，满足新型电力系统建设和分布式新能源接网需求。
-/

/- 工程建设项目信息共享。电力行政等所列部门应与供电企业共享工程建设项目信息。 -/
def constructionProjectSharingRequired (isConstructionProjectInformation isListedDepartment : Bool) : Bool :=
  isConstructionProjectInformation && isListedDepartment

theorem constructionProjectSharingRequired_requires_isConstructionProjectInformation (isListedDepartment : Bool) : constructionProjectSharingRequired false isListedDepartment = false := rfl

example : constructionProjectSharingRequired true true = true := rfl
example : constructionProjectSharingRequired true false = false := rfl

/- 原文
第十三条　禁止破坏、擅自拆卸供电设施的器材、标志，或者损坏其建筑物、构筑物。
禁止实施下列危害架空电力线路设施或者可能危及其安全的行为：
（一）擅自攀登架空电力线路的杆塔等设施，或者在其杆塔上架设线路、张贴广告、悬挂广告牌及其他物品；
（二）在杆塔、拉线基础外缘的规定范围内取土、堆土、打桩、钻探、开挖或者倾倒酸、碱、盐及其他有害化学物质；
（三）在架空电力线路导线两侧各三百米的区域内施放风筝、气球、孔明灯等空中飘浮物体或者进行未经依法批准的飞行、滑翔活动；
（四）在架空电力线路保护区内烧窑、烧荒、烧田埂、烧稻草和燃放烟花爆竹等可能危及供电设施安全的野外用火；
（五）在架空电力线路保护区内种植树木、竹子等高杆植物或者搭建棚屋、铁皮屋等建筑物、构筑物可能危及供电设施安全的；
（六）在架空电力线路保护区内堆放谷物、草料、垃圾、矿渣、帆布、塑料薄膜以及其他易燃物、易爆物、易飘挂物或者使用钓竿、钓线等可能危及供电设施安全的物品；
（七）法律、法规规定的其他行为。
-/

/- 擅自拆卸供电设施标志。未经授权拆卸供电设施标志属于首款禁止行为。 -/
def signRemovalProhibited (isUnauthorized removesPowerFacilitySign : Bool) : Bool :=
  isUnauthorized && removesPowerFacilitySign

theorem signRemovalProhibited_requires_isUnauthorized (removesPowerFacilitySign : Bool) : signRemovalProhibited false removesPowerFacilitySign = false := rfl

example : signRemovalProhibited true true = true := rfl
example : signRemovalProhibited true false = false := rfl

/- 原文
第二十二条　供电企业和用户对供电设施、受电设施的运行维护管理范围按照产权归属确定，供用电合同另有约定的除外。产权归属不明并且双方无约定的，按照国家有关规定执行。
供电企业发现受电设施存在用电安全隐患的，应当书面通知或者指导用户采取有效措施消除隐患。用户应当按照国家有关规定消除隐患。用户拒不消除隐患，严重威胁电力系统安全运行或者人身安全的，供电企业可以依法对该用户中止供电。隐患消除后，供电企业应当及时恢复供电。
专用变压器用户、住宅小区以及户外公共场所用电设备管理人应当建立安全管理制度和操作规程，依法配备具有相应资质的电工。
-/

/- 运行维护管理范围的国家规定兜底。产权归属不明且双方无约定时，运行维护管理范围按国家有关规定执行。 -/
def usesNationalMaintenanceRules (ownershipUnknown noAgreement : Bool) : Bool :=
  ownershipUnknown && noAgreement

theorem usesNationalMaintenanceRules_requires_ownershipUnknown (noAgreement : Bool) : usesNationalMaintenanceRules false noAgreement = false := rfl

example : usesNationalMaintenanceRules true true = true := rfl
example : usesNationalMaintenanceRules true false = false := rfl

/- 原文
第二十七条　违反本条例第十九条第二款规定，商品交易市场、商业综合体、商业办公用房、产业园区等既有用户提高电价标准或者在电费中加收额外费用的，由市场监督管理部门给予警告，责令返还违法收取的费用，可以并处违法收取费用五倍以下的罚款。
-/

/- 可并处罚款的最高额。市场监督管理部门可并处违法收取费用五倍以下的罚款。 -/
def optionalFineWithinCap (unlawfullyCollected proposedFine : Nat) : Bool :=
  decide (proposedFine ≤ 5 * unlawfullyCollected)

theorem optionalFineCapped (unlawfullyCollected : Nat) :
    optionalFineWithinCap unlawfullyCollected (5 * unlawfullyCollected) = true := by
  simp [optionalFineWithinCap]

example : optionalFineWithinCap 1000 5000 = true := by decide
example : optionalFineWithinCap 1000 5001 = false := by decide

end LocalLaw.«广东省».«惠州市».«惠州市供电设施管理和供电服务条例»
