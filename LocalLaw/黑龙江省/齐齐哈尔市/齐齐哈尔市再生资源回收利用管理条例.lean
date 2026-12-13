import Std

/- 《齐齐哈尔市再生资源回收利用管理条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-05-17，施行日 2022-05-17
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市再生资源回收利用管理条例»

/- 原文
第八条　设立再生资源回收经营场地应当符合本市行业发展、回收体系建设规划和环保要求，不得在城市主干道、排洪道、河道两侧以及水源保护区内建设或者设置再生资源回收集散市场；不得在城市主要道路两侧，学校、医院、铁路、矿区、码头、军事禁区、大型工矿企业等附近设立再生资源经营网点。
-/

/- 再生资源回收集散市场选址。选取集散市场的选址要求，经营场地须符合规划和环保要求，且不得选在条文所列限制地段。 -/
def collectionMarketSiteComplies
    (industryPlanning collectionNetworkPlanning environmentalRequirements restrictedLocation : Bool) : Bool :=
  industryPlanning && collectionNetworkPlanning && environmentalRequirements && !restrictedLocation

theorem restrictedLocationDefeatsMarketCompliance
    (industryPlanning collectionNetworkPlanning environmentalRequirements : Bool) :
    collectionMarketSiteComplies industryPlanning collectionNetworkPlanning environmentalRequirements true = false := by
  cases industryPlanning <;> cases collectionNetworkPlanning <;> cases environmentalRequirements <;> decide

example : collectionMarketSiteComplies true true true false = true := by decide
example : collectionMarketSiteComplies true true true true = false := by decide

/- 原文
第十八条　鼓励乡、镇建立废旧农膜回收站（点）和乡村田间垃圾收集设施，所回收的农村废旧农膜、塑料制品以及包装袋等应当定点堆放，定期处理。
-/

/- 回收的农村废旧塑料制品等。选取农村废旧农膜、塑料制品及包装袋等回收后的管理要求，定点堆放并定期处理。 -/
def ruralRecoveredMaterialComplies
    (coveredRecoveredMaterial designatedStorage regularProcessing : Bool) : Bool :=
  !coveredRecoveredMaterial || (designatedStorage && regularProcessing)

theorem designatedStorageRequiresRegularProcessing (regularProcessing : Bool) :
    ruralRecoveredMaterialComplies true true regularProcessing = regularProcessing := by
  cases regularProcessing <;> decide

example : ruralRecoveredMaterialComplies true true true = true := by decide
example : ruralRecoveredMaterialComplies true true false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市再生资源回收利用管理条例»


/- 《齐齐哈尔市再生资源回收利用管理条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-05-17，施行日 2022-05-17
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市再生资源回收利用管理条例».Extra14

/- 原文
第十四条　再生资源回收经营者及流动收购人员不得回收下列物品：
（一）铁路、石油、电力、电信通讯、矿山、水利、测量、军用、消防和城市公用设施等专用器材；
（二）枪支、弹药、危险化学品，危险废物、战争遗留物，有放射性危害（含化学器皿等）的危险品；
（三）列入国家管控目录的各种危险品；
（四）国家规定的文物；
（五）公安机关通报寻查的赃物以及有赃物嫌疑的物品；
（六）标有密级的文件、资料、书刊和图纸；
（七）法律、法规禁止回收的其他物品。
-/

/- 禁止回收的部分法定品类。再生资源经营者或流动收购人员不得回收国家规定文物、通报寻查或涉嫌赃物及标密材料 -/
def prohibitedRecyclingAcquisition (resourceCollector itinerantBuyer protectedCulturalRelic policeSearchedStolenGoods suspectedStolenGoods classifiedMaterials : Bool) : Bool :=
  (resourceCollector || itinerantBuyer) && (protectedCulturalRelic || policeSearchedStolenGoods || suspectedStolenGoods || classifiedMaterials)

theorem prohibitedRecyclingAcquisitionBoundary :
    prohibitedRecyclingAcquisition true true true true true true = true ∧ prohibitedRecyclingAcquisition false false true true true true = false := by decide

example : prohibitedRecyclingAcquisition true true true true true true = true := by decide
example : prohibitedRecyclingAcquisition false false true true true true = false := by decide

/- 原文
第十七条　再生资源回收经营者在再生资源的回收、储存、运输、处理过程中，应当依据国家有关污染防治标准和技术规范，采取覆盖、围挡、保洁以及防扩散、防渗漏等相应措施，防止回收的再生资源发生溅落、溢漏、恶臭扩散、爆炸等污染环境和危害人身、财产安全情况的发生。
-/

/- 各环节的污染防治合规义务。再生资源经营者在回收储存运输处理过程中须依据国家标准规范防治污染 -/
def recyclingOperatorPollutionDuty (recyclingOperator collection storage transport processing nationalPollutionRulesApply : Bool) : Bool :=
  recyclingOperator && (collection || storage || transport || processing) && nationalPollutionRulesApply

theorem recyclingOperatorPollutionDutyBoundary :
    recyclingOperatorPollutionDuty true true true true true true = true ∧ recyclingOperatorPollutionDuty true true true true true false = false := by decide

example : recyclingOperatorPollutionDuty true true true true true true = true := by decide
example : recyclingOperatorPollutionDuty true true true true true false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市再生资源回收利用管理条例».Extra14
