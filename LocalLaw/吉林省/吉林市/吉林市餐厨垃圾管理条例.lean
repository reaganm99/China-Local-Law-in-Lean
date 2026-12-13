import Std

/- 《吉林市餐厨垃圾管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2016-04-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市餐厨垃圾管理条例»

/- 原文
第三条　本条例所称餐厨垃圾，是指除居民家庭生活以外的食品生产加工及销售、单位供餐、餐饮服务等活动过程中产生的加工废料、食物残余和废弃食用油脂等废弃物。
前款所称废弃食用油脂，是指不能再食用的动植物油脂和各类油水混合物。
-/

/- 餐厨垃圾和废弃食用油脂。排除居民家庭生活来源，按食品相关活动和废弃物类别认定。 -/
def discardedCookingOil (inedibleAnimalOrPlantOil oilWaterMixture : Bool) : Bool :=
  inedibleAnimalOrPlantOil || oilWaterMixture

def isKitchenWaste (household foodActivity scraps leftovers discardedOil similarWaste : Bool) : Bool :=
  !household && foodActivity && (scraps || leftovers || discardedOil || similarWaste)

theorem householdExcluded (activity scraps leftovers oil similar : Bool) :
    isKitchenWaste true activity scraps leftovers oil similar = false := by rfl

example : isKitchenWaste false true false false (discardedCookingOil true false) false = true := by decide
example : isKitchenWaste true true true false false false = false := by decide

/- 原文
第二十五条　餐厨垃圾排放单位违反本条例有关规定的，由城市管理行政执法部门按照下列规定予以处罚：
（一）违反第八条第二款、第十条第（五）项规定，未将餐厨垃圾交由取得特许经营权的企业收运，或者随意倾倒、堆放的，责令改正，处5000元至20000元的罚款；
（二）违反第十条第（一）项规定，拒不与餐厨垃圾收运企业签订餐厨垃圾收运协议或者未将收运协议报区环境卫生行政主管部门备案的，责令限期改正；逾期不改正的，处2000元的罚款；
（三）违反第十条第（二）项、第（三）项、第（四）项规定，餐厨垃圾产生后24小时内未将其交给餐厨垃圾收运企业，将餐厨垃圾混入其它垃圾，或者收集容器未保持完好、密闭、整洁的，责令改正，处500元至1000元的罚款；
（四）违反第十七条规定，未执行转运联单管理有关规定的，责令改正，处1000元至5000元的罚款。
-/

/- 排放单位行政处罚。按四类违法行为确定责令改正、限期改正和罚款区间，主管机关为城市管理行政执法部门。 -/
inductive DischargerBreach where
  | unauthorizedCollectionOrDumping | refusalOrMissingFiling | lateMixedOrBadContainer | missingManifest

def dischargerPenalty (breach : DischargerBreach) (deadlineMissed : Bool) :
    Bool × Option (Nat × Nat) :=
  match breach with
  | .unauthorizedCollectionOrDumping => (false, some (5000, 20000))
  | .refusalOrMissingFiling => (true, if deadlineMissed then some (2000, 2000) else none)
  | .lateMixedOrBadContainer => (false, some (500, 1000))
  | .missingManifest => (false, some (1000, 5000))
-- The first component records whether the correction order has a specified deadline.
theorem timelyFilingNoFine :
    (dischargerPenalty .refusalOrMissingFiling false).2 = none := by rfl

example : dischargerPenalty .refusalOrMissingFiling true = (true, some (2000, 2000)) := by decide
example : dischargerPenalty .lateMixedOrBadContainer false ≠ (false, some (1000, 5000)) := by decide

/- 原文
第二十六条　餐厨垃圾收运和处置企业违反本条例有关规定的，由城市管理行政执法部门按照下列规定予以处罚：
（一）违反第十二条第（一）项、第（二）项、第（三）项规定，未按照环境卫生作业标准、规范和收运协议约定收运餐厨垃圾，或者收集餐厨垃圾作业后未清理作业场所的，责令改正，处2000元的罚款；收运餐厨垃圾未使用专用密闭车辆，运输车辆及相关设施未保持完好、整洁，或者在运输过程中出现滴漏、撒落的，责令改正，处5000元至10000元的罚款；
（二）违反第十二条第（四）项、第十六条第（四）项规定，未按照规定的时间和路线将餐厨垃圾运至餐厨垃圾处置企业的，责令改正，给予警告；将其他物质混入餐厨垃圾或者擅自倾倒、买卖、处置餐厨垃圾以及非法掏捞、交易餐厨垃圾的，责令改正，处30000元的罚款；
（三）违反第十四条第（一）项、第（二）项、第（三）项和第（五）项规定，未按要求配备处置设施、设备或者配备的设施、设备不能正常运行，或者未按照规定设立安全机构、配备安全管理人员、执行安全管理制度的，责令改正，处30000元至50000元的罚款；未按照国家有关规定和技术标准处置餐厨垃圾，将餐厨垃圾转交其他单位或者个人处置，或者未定期对餐厨垃圾处置设施的性能和环保指标进行检测、评价的，责令改正，处50000元至100000元的罚款；
（四）违反第十五条规定，未经市环境卫生行政主管部门同意擅自停业或者歇业的，责令改正，每停业或者歇业1日处10000元的罚款；造成损失的，依法承担赔偿责任；
（五）违反第十七条、第十八条、第二十条第一款规定，未执行转运联单管理有关规定，未建立收运、处置台账或者台账记载不真实、完整，或者擅自拆除、改装、闲置、损毁在线视频监控设备的，责令改正，处10000元至30000元的罚款。
-/

/- 收运与处置企业的行政处罚。按违法类别确定罚款或警告，责令改正。未经同意停歇业按日计罚，造成损失承担赔偿责任。 -/
inductive OperatorBreach where
  | collectionStandardsAgreementOrCleanup | vehiclesFacilitiesOrSpillage
  | deliveryTimeOrRoute | mixingOrUnauthorizedHandling | disposalEquipmentOrStaffing
  | disposalStandardsTransferOrEvaluation | unauthorizedClosure | manifestsOrRecords

inductive OperatorSanction where
  | warning
  | fine (minimum maximum : Nat) (compensate : Bool)
  deriving DecidableEq

def operatorSanction (breach : OperatorBreach) (closedDays : Nat) (loss : Bool) : OperatorSanction :=
  match breach with
  | .collectionStandardsAgreementOrCleanup => .fine 2000 2000 false
  | .vehiclesFacilitiesOrSpillage => .fine 5000 10000 false
  | .deliveryTimeOrRoute => .warning
  | .mixingOrUnauthorizedHandling => .fine 30000 30000 false
  | .disposalEquipmentOrStaffing => .fine 30000 50000 false
  | .disposalStandardsTransferOrEvaluation => .fine 50000 100000 false
  | .unauthorizedClosure => .fine (10000 * closedDays) (10000 * closedDays) loss
  | .manifestsOrRecords => .fine 10000 30000 false

theorem closureFinePerDay (days : Nat) (loss : Bool) :
    operatorSanction .unauthorizedClosure days loss =
      .fine (10000 * days) (10000 * days) loss := by rfl

example : operatorSanction .unauthorizedClosure 2 true = .fine 20000 20000 true := by decide
example : operatorSanction .deliveryTimeOrRoute 0 false ≠ .fine 2000 2000 false := by decide

/- 原文
第二十八条　因违反本条例规定被依法处理的，作为不良信用记录纳入有关诚信机制管理。
-/

/- 不良信用记录。因违反本条例规定被依法处理的，纳入有关诚信机制。 -/
def recordAdverseCredit (violatedRegulation lawfullyHandledForViolation : Bool) : Bool :=
  violatedRegulation && lawfullyHandledForViolation

theorem requiresLawfulHandling (violated : Bool) :
    recordAdverseCredit violated false = false := by cases violated <;> rfl

example : recordAdverseCredit true true = true := by decide
example : recordAdverseCredit true false = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市餐厨垃圾管理条例»
