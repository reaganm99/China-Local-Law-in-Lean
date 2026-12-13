import Std

/- 《朔州市城市垃圾管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市城市垃圾管理条例»

/- 原文
第十条　生活垃圾分为可回收物、厨余垃圾、有害垃圾、其他垃圾，具体按照下列要求分类：
（一）可回收物，是指适宜回收利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等；
（二）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾；
（三）有害垃圾，是指对人体健康或者自然环境具有直接或者潜在危害且应当进行专门处理的生活垃圾，包括废电池、废荧光灯管、废温度计、废血压计、废药品及其包装物、废油漆和溶剂及其包装物、废杀虫剂和消毒剂及其包装物、废矿物油及其包装物、废胶片及废相纸等；
（四）其他垃圾，是指除可回收物、厨余垃圾、有害垃圾以外的其他生活垃圾。
-/

/- 生活垃圾中其他垃圾的认定。其他垃圾排除可回收物、厨余垃圾和有害垃圾。 -/
def isOtherWaste (recyclable kitchen hazardous : Bool) : Bool :=
  !(recyclable || kitchen || hazardous)

theorem listedCategoryRulesOutOtherWaste {recyclable kitchen hazardous : Bool}
    (listed : recyclable = true ∨ kitchen = true ∨ hazardous = true) :
    isOtherWaste recyclable kitchen hazardous = false := by
  rcases listed with h | h | h <;> simp [isOtherWaste, h]

example : isOtherWaste false false false = true := by decide
example : isOtherWaste true false false = false := by decide
example : isOtherWaste false true true = false := by decide

/- 原文
第十九条　生活垃圾和建筑垃圾投放实行管理责任人制度。管理责任人按照下列规定确定：
（一）国家机关、企业事业单位、社会团体等单位的办公和生产经营场所，本单位或者其委托的物业服务企业为管理责任人；
（二）道路、公园、广场、机场、客运站以及旅游景区、公共文化服务设施、商场等公共场所，管理单位或者其委托的物业服务企业为管理责任人；
（三）住宅小区，物业服务企业或者其他管理人为管理责任人。
按照前款规定无法确定管理责任人的，由所在地乡镇人民政府、街道办事处管理或者由其确定管理责任人。
-/

/- 投放管理责任人无法确定时的兜底。办公生产经营场所、公共场所及住宅小区有各自的确定途径，按规定无法确定责任人时才进入属地管理或指定途径。 -/
inductive WasteSite where
  | workplace | publicPlace | housing
  deriving DecidableEq

def managerIdentified (site : WasteSite)
    (unit publicManager propertyCompany otherHousingManager : Bool) : Bool :=
  match site with
  | .workplace => unit || propertyCompany
  | .publicPlace => publicManager || propertyCompany
  | .housing => propertyCompany || otherHousingManager

def localFallback (site : WasteSite)
    (unit publicManager propertyCompany otherHousingManager : Bool) : Bool :=
  !(managerIdentified site unit publicManager propertyCompany otherHousingManager)

theorem identifiedManagerPrecludesLocalFallback
    {site : WasteSite} {unit publicManager propertyCompany otherHousingManager : Bool}
    (assigned : managerIdentified site unit publicManager propertyCompany
      otherHousingManager = true) :
    localFallback site unit publicManager propertyCompany otherHousingManager = false := by
  simp [localFallback, assigned]

example : localFallback .housing false false false true = false := by decide
example : localFallback .workplace false true false true = true := by decide
example : localFallback .publicPlace false false true false = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市城市垃圾管理条例»
