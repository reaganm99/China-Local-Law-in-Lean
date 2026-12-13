import Std

/- 《通辽市大气污染防治条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市大气污染防治条例»

/- 原文
第十条　露天煤矿煤层灭火、防火，在采矿权有效期内的，由开采企业负责，不在采矿权有效期或者无开采企业的，由旗县级人民政府负责。
-/

/- 露天煤矿煤层灭火与防火。采矿权有效且有开采企业的由企业负责，其余情形由旗县级人民政府负责 -/
inductive FireDuty where
  | enterprise
  | countyGovernment
  deriving DecidableEq

def fireDuty (miningRightValid hasOperator : Bool) : FireDuty :=
  if miningRightValid && hasOperator then .enterprise else .countyGovernment

theorem countyResponsibility (valid operator : Bool) :
    fireDuty valid operator = .countyGovernment ↔ valid = false ∨ operator = false := by
  cases valid <;> cases operator <;> decide

example : fireDuty true false = .countyGovernment := by decide
example : fireDuty true true = .enterprise := by decide

/- 原文
第十一条　禁止单位和个人从事下列影响大气环境质量的活动：
（一）侵占、损毁或者擅自移动、改变污染监测设施设备，指使干扰、破坏生态环境监测设施、设备或者篡改、人为操纵影响监测数据；
（二）在人口集中地区从事露天喷漆、喷涂、喷砂、制作玻璃钢以及其他散发有毒有害气体的作业；
（三）在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；
（四）餐饮服务经营者和单位食堂等采取排入住宅小区、绿化带、雨污管道或者暗管、地沟等方式排放餐饮油烟；
（五）在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质，在人口集中地区、机场周围、交通干线附近以及国家和自治区划定的其他区域和规定的时段露天焚烧秸秆、杂草、落叶、树枝等产生烟尘污染的物质；
（六）法律、法规规定的其他禁止从事的活动。
-/

/- 第三项。在列举场所，新建、改建或扩建产生油烟、异味或废气的餐饮服务项目属于禁止活动 -/
inductive FoodProjectLocation where
  | residential
  | mixedWithoutDedicatedFlue
  | mixedCommercialAdjacentToResidence
  | other

def listedFoodProjectLocation : FoodProjectLocation → Bool
  | .other => false
  | _ => true

def prohibitedFoodProject (location : FoodProjectLocation)
    (newAlteredOrExpanded fumes odors exhaust : Bool) : Bool :=
  listedFoodProjectLocation location && newAlteredOrExpanded && (fumes || odors || exhaust)

theorem foodProjectEmissions (location : FoodProjectLocation)
    (fumes odors exhaust : Bool) (listed : listedFoodProjectLocation location = true) :
    prohibitedFoodProject location true fumes odors exhaust = true ↔
      fumes = true ∨ odors = true ∨ exhaust = true := by
  unfold prohibitedFoodProject
  rw [listed]
  cases fumes <;> cases odors <;> cases exhaust <;> decide

example : prohibitedFoodProject .mixedWithoutDedicatedFlue true false true false = true := by decide
example : prohibitedFoodProject .other true true true true = false := by decide
example : prohibitedFoodProject .residential false true false false = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市大气污染防治条例»


/- 《通辽市大气污染防治条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市大气污染防治条例».Extra21

/- 原文
第二十一条　在实行城市化管理的区域和城乡接合部推行以集中供热为主，因地制宜实施煤改气、煤改电或者其他分散式取暖为辅的清洁取暖工程。
在农村牧区有序推进煤改电、煤改气、集中供热等清洁取暖工程。
-/

/- 城乡清洁取暖推进范围。城市化区域及城乡接合部以集中供热为主，农村牧区有序推进条列清洁取暖工程 -/
def cleanHeatingRegionalPolicy (urbanizedArea urbanRuralFringe prioritizesCentralHeating ruralOrPastoral eligibleCleanHeatingProject : Bool) : Bool :=
  ((urbanizedArea || urbanRuralFringe) && prioritizesCentralHeating) || (ruralOrPastoral && eligibleCleanHeatingProject)

theorem cleanHeatingRegionalPolicyBoundary :
    cleanHeatingRegionalPolicy true true true true true = true ∧ cleanHeatingRegionalPolicy true true false true false = false := by decide

example : cleanHeatingRegionalPolicy true true true true true = true := by decide
example : cleanHeatingRegionalPolicy true true false true false = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市大气污染防治条例».Extra21
