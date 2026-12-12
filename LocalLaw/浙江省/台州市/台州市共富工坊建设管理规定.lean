import Std

/- 《台州市共富工坊建设管理规定》
台州市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
-/

namespace LocalLaw.«浙江省».«台州市».«台州市共富工坊建设管理规定»

/- 原文
第五条　鼓励和支持以下类型共富工坊的建设和发展：
（一）依法利用农村闲置土地或者房屋，引导当地富余劳动力、低收入群体集中从事手工作业的来料加工式共富工坊；
（二）辖区内企业设置专门车间、岗位等，定向吸纳当地富余劳动力、低收入群体就业，建立较为稳定用工关系的定向招工式共富工坊；
（三）各类电商企业、直播平台与村级组织、农业企业、农民专业合作社、农业种植大户等合作，推动农民通过网络主播带货、开设网店等方式拓宽产品销售渠道的电商直播式共富工坊；
（四）在拥有特色资源的村庄发展文化创意、乡村旅游、民宿经营、农事体验、民俗传播、非遗传承、乡村研学等业态的农旅融合式共富工坊；
（五）引导企业等经营主体与村集体经济组织等合作，组织农民从事特色农渔产业种养殖，进行统一加工、包装、销售，打造农渔品牌提升产品附加值的品牌带动式共富工坊；
（六）依托农业科研院所、高职院校或者农业龙头企业，帮助提升农业现代化水平和农民生产技能，增强农民致富创富能力的产业赋能式共富工坊；
（七）其他符合认定条件的共富工坊。
-/

/- 第一项来料加工式工坊。依法利用农村闲置土地或房屋，并引导当地富余劳动力、低收入群体集中手工作业的工坊属鼓励支持类型 -/
def processingWorkshopSupported (lawfulUse idleRuralLand idleRuralHouse organizedLocalHandwork : Bool) : Bool :=
  lawfulUse && (idleRuralLand || idleRuralHouse) && organizedLocalHandwork
theorem idleHouseSufficesForResourceCondition (idleRuralLand : Bool) :
    processingWorkshopSupported true idleRuralLand true true = true := by
  cases idleRuralLand <;> rfl
example : processingWorkshopSupported true true false true = true := by decide
example : processingWorkshopSupported true true false false = false := by decide

/- 原文
第二十条　市、县（市、区）共富工坊主管部门和乡镇人民政府、街道办事处应当根据需要，依托现有的党群服务中心、便民服务中心、共富工坊服务中心等平台资源优势，提供项目对接、产品展销、就业培训、纠纷调解等服务。
-/

/- 四类列举服务及承担主体。列明的主管部门与乡镇、街道根据需要依托现有平台资源提供服务，模型按具体服务是否有需求判断 -/
inductive WorkshopService where
  | projectMatching | productSales | jobTraining | disputeMediation
def workshopServiceRequired (coveredAuthority : Bool) (needed : WorkshopService → Bool)
    (service : WorkshopService) : Bool :=
  coveredAuthority && needed service
def salesOnlyNeed : WorkshopService → Bool
  | .productSales => true
  | _ => false
theorem salesNeedAloneDoesNotRequireTraining :
    workshopServiceRequired true salesOnlyNeed .productSales = true ∧
    workshopServiceRequired true salesOnlyNeed .jobTraining = false := by decide
example : workshopServiceRequired true salesOnlyNeed .productSales = true := by decide
example : workshopServiceRequired false salesOnlyNeed .productSales = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市共富工坊建设管理规定»
