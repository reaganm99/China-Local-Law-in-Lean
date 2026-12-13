import Std

/- 《衡水市城市供水用水管理条例》
衡水市人民代表大会常务委员会 · 索引公布日 2022-12-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市城市供水用水管理条例»

/- 原文
第五条　市、县（市、区）人民政府确定的城市供水行政主管部门负责本行政区域内城市供水用水管理工作。
发展改革、自然资源和规划、财政、城市管理、住房和城乡建设、卫生健康、生态环境、水行政、公安、行政审批、应急管理、市场监督管理等部门在各自的职责范围内共同做好城市供水用水管理工作。 
-/

/- 城市供水用水管理职责。政府确定的供水主管部门负责本行政区域管理，其他所列部门在各自职责范围内共同参与。 -/
def managesUrbanWater (designated inArea : Bool) : Bool :=
  designated && inArea

def cooperatesOnUrbanWater (listed withinRemit : Bool) : Bool :=
  listed && withinRemit

theorem cooperationDoesNotConferLeadRole (inArea : Bool) :
    cooperatesOnUrbanWater true true = true ∧ managesUrbanWater false inArea = false := by
  cases inArea <;> decide

example : managesUrbanWater true true = true := by decide
example : managesUrbanWater true false = false := by decide
example : cooperatesOnUrbanWater true false = false := by decide

/- 原文
第三十六条　  城市供水依法实行政府定价，按照用水性质分类定价。城市供水价格应当遵循“覆盖成本、合理收益、节约用水、公平负担”的原则制定。
本市实行居民生活用水阶梯价格制度、非居民用水及特种用水超定额累进加价制度。
发展和改革行政主管部门应当根据经济社会发展状况，依照法定程序制定或者调整城市供水价格，报同级人民政府批准后，向社会公布。
-/

/- 水价分类制度及公布程序。居民生活用水实行阶梯价格，非居民用水和特种用水实行超定额累进加价。发展改革主管部门依程序制定或调整水价，经同级政府批准后公布。 -/
inductive UrbanWaterUse
  | residential | nonResidential | special

inductive WaterPriceScheme
  | tiered | progressiveOverQuota
  deriving DecidableEq

def waterPriceScheme : UrbanWaterUse → WaterPriceScheme
  | .residential => .tiered
  | .nonResidential | .special => .progressiveOverQuota

def readyForPricePublication (setByDevelopmentReformUnderProcedure
    approvedBySameLevelGovernment : Bool) : Bool :=
  setByDevelopmentReformUnderProcedure && approvedBySameLevelGovernment

theorem publicationRequiresApproval (underProcedure approved : Bool)
    (ready : readyForPricePublication underProcedure approved = true) :
    approved = true := by
  exact (Bool.and_eq_true_iff.mp ready).2

example : waterPriceScheme .residential = .tiered := by decide
example : waterPriceScheme .special = .progressiveOverQuota := by decide
example : readyForPricePublication true true = true := by decide
example : readyForPricePublication true false = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市城市供水用水管理条例»
