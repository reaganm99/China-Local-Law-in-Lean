import Std

/- 《林芝市出租房安全管理条例》
林芝市人民代表大会常务委员会 · 索引公布日 2024-12-06，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
-/

namespace LocalLaw.«西藏自治区».«林芝市».«林芝市出租房安全管理条例»

/- 原文
第二条　本市行政区域内出租房的租赁、治安、消防等安全管理及其监督活动，适用本条例。
本条例所称出租房，是指出租人将其房屋依照约定交付承租人使用、收益，承租人支付租金，用于居住、生产经营的各类房屋；不包括民宿、旅馆业客房。
-/

/- 房屋租赁安全管理适用范围。以市内安全管理及监督为范围，并核对约定交付供使用收益、付租、用途和两类排除项 -/
def article2 (inCity safetyActivity delivered rent qualifyingUse homestay hotel : Bool) : Bool :=
  inCity && safetyActivity && delivered && rent && qualifyingUse && !homestay && !hotel

theorem hotelRoomsExcludedFromRentalScope (city activity delivered rent use stay : Bool) : article2 city activity delivered rent use stay true = false := by
  simp [article2]

example : article2 true true true true true false false = true := by decide
example : article2 true true true true true true false = false := by decide

/- 原文
第十条　任何单位和个人对在房屋租赁安全管理过程中获悉的相关房屋及个人信息，应当依法予以保密，不得泄露、出售或者非法提供给他人。
-/

/- 租赁管理信息保密。对管理中获悉的房屋或个人信息，核对保密及禁止泄露、出售或非法提供的要求 -/
def article10 (learnedInManagement covered keptConfidential disclosed sold unlawfullyProvided : Bool) : Bool :=
  !(learnedInManagement && covered) || (keptConfidential && !disclosed && !sold && !unlawfullyProvided)

theorem sellingCoveredInformationViolatesConfidentiality (kept disclosed provided : Bool) : article10 true true kept disclosed true provided = false := by
  simp [article10]

example : article10 true true true false false false = true := by decide
example : article10 true true true false false true = false := by decide

/- 原文
第十八条　公安机关对出租房实行治安管理，建立信息登记、安全检查等管理制度。
-/

/- 出租房治安管理制度。核对公安机关建立信息登记和安全检查两项行政制度 -/
def article18 (registrationSystem inspectionSystem : Bool) : Bool :=
  registrationSystem && inspectionSystem

theorem registrationAloneInsufficient : article18 true false = false := by
  decide

example : article18 true true = true := by decide
example : article18 true false = false := by decide

/- 原文
第二十二条　出租房应当符合下列消防安全要求：
（一）疏散楼梯、疏散通道、安全出口、逃生窗等设施的设置符合国家、自治区消防技术标准；
（二）建筑外窗一般不得设置影响逃生和灭火救援的障碍物，确需安装金属栅栏等设施的，应当便于从内部开启；
（三）建筑外墙装修装饰、建筑屋面使用以及广告牌等设施的设置，不得影响防火、逃生和灭火救援；
（四）按照消防安全技术标准，在出入口、主要通道等公共区域方便取用的位置配备灭火、逃生器材，并保证其正常使用；
（五）法律、法规规定的其他消防安全要求。
集中式租赁住房出租人应当在每间居室以及公共区域安装火灾探测报警器或者智能火灾预警装置，在公共区域安装应急照明灯，并在每间居室张贴应急疏散路线图。
鼓励在出租住房安装简易消防设施，配备防烟面罩、强光手电筒、救生缓降器、自救呼吸器等逃生辅助装置。
-/

/- 出租房消防合规。抽象核对技术标准合规与集中式租赁住房的附加合规要求 -/
def article22 (generalCompliance centralized extraCompliance : Bool) : Bool :=
  generalCompliance && (!centralized || extraCompliance)

theorem centralizedRentalsRequireAdditionalCompliance : article22 true true false = false := by
  decide

example : article22 true false false = true := by decide
example : article22 true true false = false := by decide

/- 原文
第二十三条　出租人、承租人不得实施下列不符合消防安全要求的行为：
（一）违反消防安全要求分隔房屋；
（二）违反规定在出租房所在建筑的公共部位堆放可燃物；
（三）违反规定在出租房内生产、储存、销售、使用、销毁易燃、易爆危险品；
（四）私拉乱接电线、超负荷用电，违反规定在出租房内安装、使用电器、燃气设施。
（五）法律、法规规定的其他危害消防安全的行为。
-/

/- 禁止违反出租房消防要求。核对出租人或承租人违规分隔房屋的禁止条款 -/
def article23 (landlord tenant unlawfulPartition : Bool) : Bool :=
  (landlord || tenant) && unlawfulPartition

theorem unlawfulPartitionByTenantProhibited : article23 false true true = true := by
  decide

example : article23 true false true = true := by decide
example : article23 true false false = false := by decide

/- 原文
第三十七条　违反本条例规定应当给予处罚的其他行为，按照有关法律、法规的规定执行。
-/

/- 其他应处罚行为。对违反本条例且应处罚的其他行为转引有关法律法规 -/
def article37 (otherAct violatesRegulation punishable : Bool) : Bool :=
  otherAct && violatesRegulation && punishable

theorem crossReferenceRequiresPunishableViolation (otherAct : Bool) : article37 otherAct true false = false := by
  simp [article37]

example : article37 true true true = true := by decide
example : article37 true true false = false := by decide

end LocalLaw.«西藏自治区».«林芝市».«林芝市出租房安全管理条例»
