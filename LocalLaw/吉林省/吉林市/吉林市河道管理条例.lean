import Std

/- 《吉林市河道管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2020-03-27，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市河道管理条例»

/- 原文
第十五条　跨县（市）、区的河道和界河，未经有关各方达成协议或者上级河道主管部门批准,禁止单方修建排水、阻水、引水、蓄水工程及河道整治工程。
现已给对岸或上、下游造成危害的前款所指工程，由原建设单位采取补救措施，不能采取补救措施的，应限期拆除。
-/

/- 第一款所列工程在跨县（市）、区河道或界河上的单方修建。单方修建此类工程须有各方协议或上级河道主管部门批准。 -/
def article15Prohibited (crossCountyOrDistrict boundaryRiver unilateral agreement approval : Bool) : Bool :=
  (crossCountyOrDistrict || boundaryRiver) && unilateral && !(agreement || approval)

theorem article15_agreement_or_approval (crossCountyOrDistrict boundaryRiver agreement approval : Bool)
    (authorized : agreement = true ∨ approval = true) :
    article15Prohibited crossCountyOrDistrict boundaryRiver true agreement approval = false := by
  rcases authorized with h | h <;> simp [article15Prohibited, h]

example : article15Prohibited false true true false false = true := by decide
example : article15Prohibited true false true false true = false := by decide

/- 原文
第三十条　禁止在河道管理范围内进行下列活动：
(一)修筑围堤、阻水渠道和阻水道路等建筑物；
(二)修建厂房、仓库等工业和民用建筑物（堤防管理房除外）；
(三)种植高杆农作物和树木(护堤护岸林除外)；
(四)设置拦河渔具；
(五)弃置和倾倒矿渣、石渣、砂石、淤泥、煤灰、残土、垃圾等废物。
-/

/- 河道管理范围内修建厂房、仓库等工业和民用建筑物的第二项禁令。河道管理范围内禁止修建此类建筑物，堤防管理房除外。 -/
def article30BuildingProhibited (inManagedArea industrialOrCivil managementBuilding : Bool) : Bool :=
  inManagedArea && industrialOrCivil && !managementBuilding

theorem article30_management_building_exception (inManagedArea industrialOrCivil managementBuilding : Bool)
    (exception : managementBuilding = true) :
    article30BuildingProhibited inManagedArea industrialOrCivil managementBuilding = false := by
  simp [article30BuildingProhibited, exception]

example : article30BuildingProhibited true true false = true := by decide
example : article30BuildingProhibited true true true = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市河道管理条例»


/- 《吉林市河道管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2020-03-27，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市河道管理条例».Extra31

/- 原文
第三十一条　禁止在堤防和护堤地上开荒种地、放牧、堆放物料、晒粮、开展集市贸易、建窑、修渠、埋坟、取土、采石、打井、挖洞、开沟、爆破、挖筑鱼塘、开采地下资源、进行考古发掘以及其他影响河道、堤防安全等活动。
-/

/- 区域及禁令。堤防和护堤地禁止列举活动以及其他影响河道堤防安全的活动。 -/
def leveeLandConductBar31 (levee leveeProtectionLand enumeratedConduct threatensRiverOrLeveeSafety : Bool) : Bool := (levee || leveeProtectionLand) && (enumeratedConduct || threatensRiverOrLeveeSafety)
theorem leveeLandConductBar31Positive : leveeLandConductBar31 false true false true = true := rfl
example : leveeLandConductBar31 false true false true = true := rfl
example : leveeLandConductBar31 false false false true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市河道管理条例».Extra31
